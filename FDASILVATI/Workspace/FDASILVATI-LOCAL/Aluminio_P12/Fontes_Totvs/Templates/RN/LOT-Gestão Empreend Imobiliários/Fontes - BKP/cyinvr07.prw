#INCLUDE "rwmake.ch"
#include "TOPCONN.CH"              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVR07  º Autor ³ Ricardo Beraldo    º Data ³  20/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Saldo de Contas ja Recebidos.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/         

Template Function CYINVR07


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "CR - Recebimentos"
Local cPict         := ""
Local titulo       	:= "CR - RECEBIMENTOS"
Local nLin         	:= 80

Local Cabec1       	:= 	"                                            Nº             DATA    DATA      DATA        VALOR                                      CM PRICE                                        JUROS                         VALOR  "
Local Cabec2       	:= 	"NOME                                  PRE CONTR. PAR TD  EMISSAO  VENCTO    PAGTO      PRINCIPAL   CM PRINCIPAL          PRICE     APROPRIADO      CM ATRASO          MULTA        DE MORA       DESCONTO       RECEBIDO "
//						"-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
//    				     XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXX XXXXXX XXX XX XXXXXXXX XXXXXXXX XXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX
//    					 1   5      11  15                                       56       65       75       83             98             114            129            144            159            174            189            204

Local imprime      	:= .T.
Local aOrd 			:= {}

ChkTemplate("LOT")

Private lEnd        := .F.
Private lAbortPrint := .F.
//Private CbTxt       := ""
Private limite      := 80
Private tamanho     := "G"
Private nomeprog    := "CYINVR07" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt      	:= Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "CYINVR07" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString 	:= "SE1"

Private cPerg 		:= "INVR07"

// Variaveis para controle dos tipos de documentos no E5
/*		IF E5_TIPODOC $ "JRüMT/J2üM2"
			nSaldo += IIF(nMoedaTit < 2.And.(cPaisLoc=="BRA".Or.Empty(E5_BANCO)),E5_VALOR,E5_VLMOED2)
		ElseIF E5_TIPODOC $ "VLüDCüBA/V2/D2üCP/LJ"
			nSaldo -= IIF(nMoedaTit < 2.And.(cPaisLoc=="BRA".Or.Empty(E5_BANCO)),E5_VALOR,E5_VLMOED2)
		Elseif E5_TIPODOC $ "CMüC2üCX"
			nSaldo += E5_VLMOED2
*/
Private _cBAIXA			:= "'VL/BA/V2/D2/CP/LJ'"
Private _cSQLBAIXA		:= "'VL','BA','V2','D2','CP','LJ'"
Private _cESTORNO		:= "'ES'"
Private _cSQLESTORNO	:= ",'ES'"

//dbSelectArea("")
//dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ValidPerg()

if pergunte(cPerg,.T.)

	wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

	If nLastKey == 27
		Return
	Endif

	SetDefault(aReturn,cString)

	If nLastKey == 27
	   Return
	Endif

	nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
VERIFICA AS PERGUNTAS INCLUINDO-AS CASO NAO EXISTAM		
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg()
Local _sAlias := Alias()
Local i := 0
Local j := 0
dbSelectArea("SX1")
dbSetOrder(1)

aRegs:={}

aAdd(aRegs,{cPerg,'01','Filial De  ?'			,'Filial De  ?'				,'Filial De  ?'				,'mv_ch1','C',02	,0 	,0	,'G',''			,'mv_par01','' 			,''	,''	,''		,''	,''				,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})
aAdd(aRegs,{cPerg,'02','Filial Ate ?'			,'Filial Ate ?'				,'Filial Ate ?'				,'mv_ch2','C',02	,0 	,0	,'G','naovazio'	,'mv_par02','' 			,''	,''	,'ZZ'	,''	,''				,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})
aAdd(aRegs,{cPerg,'03','Dt.Recebimento De  ?'	,'Dt.Recebimento De  ?'		,'Dt.Recebimento De  ?'		,'mv_ch3','D',08	,0	,0	,'G',''			,'mv_par03',''			,''	,''	,''		,''	,''				,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})
aAdd(aRegs,{cPerg,'04','Dt.Recebimento Ate ?'	,'Dt.Recebimento Ate ?'		,'Dt.Recebimento Ate ?'		,'mv_ch4','D',08	,0	,0	,'G',''			,'mv_par04',''			,''	,''	,''		,''	,''				,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})
aAdd(aRegs,{cPerg,'05','Contrato De  ?'		,'Contrato'					,'Contrato'					,'mv_ch5','C',06	,0	,0	,'G',''			,'mv_par05',''			,''	,''	,''		,''	,''				,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})
aAdd(aRegs,{cPerg,'06','Contrato Ate ?'		,'Contrato'					,'Contrato'					,'mv_ch6','C',06	,0	,0	,'G',''			,'mv_par06',''			,''	,''	,''		,''	,''				,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})
aAdd(aRegs,{cPerg,'07','Ordem de Impressao ?'	,'Ordem de Impressao ?'		,'Ordem de Impressao ?'		,'mv_ch7','N',01	,0	,0	,'C',''			,'mv_par07','Contrato'	,''	,''	,''		,''	,'Cliente'		,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})
aAdd(aRegs,{cPerg,'08','Analitico/Sintetico ?'	,'Analitico/Sintetico ?'	,'Analitico/Sintetico ?'	,'mv_ch8','N',01	,0	,0	,'C',''			,'mv_par08','Analitico'	,''	,''	,''		,''	,'Sintetico'	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})


//aAdd(aRegs,{cPerg,'02","Ate Data ? ","¨Fecha Fin         ?","To Date  ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","31/12/10","","","","","","","","","","",""})
//aAdd(aRegs,{cPerg,"04","Considera Anuladas?","¨Considera Anuladas ?","Consider deleted?","mv_ch4","N",1,0,0,"C","","mv_par04","Sim","Si","Yes","","","Nao","No","No","","","","","","",""})
//aAdd(aRegs,{cPerg,"01","Contrato","Contrato","Contrato","mv_ch1","N",1,0,0,"C","","mv_par01","IVA Vendas","IVA Ventas","IVA Sales","","","IVA Compras","IVA Compras","IVA Purchase","","","Resumen","Resumo","Summary","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next  

dbSelectArea(_sAlias)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  28/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cQry := ""

Local _nFiCYPRINC := 0, _nFiCYCMP := 0, _nFiCYPRICE := 0, _nFiCYCMJ := 0, _nFiCYCMATR := 0, _nFiVLMULTA := 0, _nFiVLJUROS := 0, _nFiVLDESCO := 0, _nFiVALOR := 0
Local _nBaCYPRINC := 0, _nBaCYCMP := 0, _nBaCYPRICE := 0, _nBaCYCMJ := 0, _nBaCYCMATR := 0, _nBaVLMULTA := 0, _nBaVLJUROS := 0, _nBaVLDESCO := 0, _nBaVALOR := 0
Local _nCoCYPRINC := 0, _nCoCYCMP := 0, _nCoCYPRICE := 0, _nCoCYCMJ := 0, _nCoCYCMATR := 0, _nCoVLMULTA := 0, _nCoVLJUROS := 0, _nCoVLDESCO := 0, _nCoVALOR := 0
Local _nPaCYPRINC := 0, _nPaCYCMP := 0, _nPaCYPRICE := 0, _nPaCYCMJ := 0, _nPaCYCMATR := 0, _nPaVLMULTA := 0, _nPaVLJUROS := 0, _nPaVLDESCO := 0, _nPaVALOR := 0
Local _nGeCYPRINC := 0, _nGeCYCMP := 0, _nGeCYPRICE := 0, _nGeCYCMJ := 0, _nGeCYCMATR := 0, _nGeVLMULTA := 0, _nGeVLJUROS := 0, _nGeVLDESCO := 0, _nGeVALOR := 0
	
Local MSFIL_Ant 	:= space(2)
Local BANCO_Ant  	:= space(3)
Local CONTRATO_Ant 	:= space(9)
Local PARCELA_Ant 	:= space(3)
Local NOME_Ant  	:= space(40)
Local SEQ_Ant 		:= 0
Local _nQtdParc		:= 0
Local _lImpContrato := .F.

//dbSelectArea(cString)
//dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(RecCount())

cQry := "SELECT E1.E1_MSFIL,E1.E1_PREFIXO,E1.E1_NUM,E1.E1_PARCELA,E1.E1_CLIENTE,E1.E1_EMISSAO,E1.E1_VENCTO,"      
cQry += " E1.E1_VALOR,E1.E1_SALDO,E1.E1_CYCMP,E1.E1_CYCCMP,E1.E1_CYPRICE,E1.E1_CYCMJ,E1.E1_CYCCMJ,"      
cQry += " E1.E1_CYCMFP,E1.E1_CYCCMFP,E1.E1_CYCMFJ,E1.E1_CYCCMFJ,"

cQry += " E5.E5_DATA,E5.E5_VALOR,E5.E5_TIPODOC,E5.E5_SITUACA,E5.E5_SEQ,E5.E5_BANCO,E5.E5_AGENCIA,E5.E5_CONTA,"
cQry += " E5.E5_VLJUROS,E5.E5_VLMULTA,E5.E5_VLDESCO,E5.E5_CYPRINC,E5.E5_CYPRICE,"
cQry += " E5.E5_CYACRES,E5.E5_CYCMATR,E5.E5_CYCMP,E5.E5_CYCMJ,E5.E5_CYCMFP,E5.E5_CYCMFJ,"	
cQry += " E5.E5_CYESTOR,"	
cQry += " A1.A1_NOME"      
	
cQry += " FROM "+RetSqlName("SE1")+" E1,"+RetSqlName("SE5")+" E5,"+RetSqlName("SA1")+" A1"
cQry += " WHERE E1.D_E_L_E_T_ <> '*'"
cQry += " AND E1.E1_MSFIL BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
cQry += " AND E1.E1_NUM BETWEEN '"   + mv_par05 + "' AND '" + mv_par06 + "'"

cQry += " AND E5.E5_PREFIXO = E1.E1_PREFIXO "
cQry += " AND E5.E5_NUMERO  = E1.E1_NUM "
cQry += " AND E5.E5_PARCELA = E1.E1_PARCELA "
cQry += " AND E5.E5_CLIFOR  = E1.E1_CLIENTE "
cQry += " AND E5.E5_LOJA    = E1.E1_LOJA "  
	        
if len(trim(DTOS(mv_par03))) > 0 .or. len(trim(DTOS(mv_par04))) > 0
	cQry += " AND E5.E5_DATA BETWEEN '" + DTOS(mv_par03) + "' AND '" + DTOS(mv_par04) + "'"
EndIf
	
cQry += " AND E5.E5_TIPODOC IN (" + _cSQLBAIXA + _cSQLESTORNO + ")"

cQry += " AND A1.D_E_L_E_T_ <> '*'"
//cQry += " AND A1.A1_COD (+) = E1.E1_CLIENTE AND A1.A1_LOJA (+) = E1.E1_LOJA "
//cQry += " AND A1.A1_COD *= E1.E1_CLIENTE AND A1.A1_LOJA *= E1.E1_LOJA "
cQry += " AND A1.A1_COD=E1.E1_CLIENTE AND A1.A1_LOJA=E1.E1_LOJA "

if mv_par07 = 1
	cQry += " ORDER BY E1.E1_MSFIL, E5.E5_BANCO, E1.E1_PREFIXO, E1.E1_NUM, E1.E1_VENCTO, E5.E5_SEQ, E5.E5_DATA "
else
	cQry += " ORDER BY E1.E1_MSFIL, E5.E5_BANCO, A1.A1_NOME, E1.E1_PREFIXO, E1.E1_NUM, E1.E1_VENCTO, E5.E5_SEQ, E5.E5_DATA"
EndIf

cQry := ChangeQuery(cQry)
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "SQL", .F., .T.)
                                   
SQL->(dbGoTop())
While !SQL->(EOF())

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Verifica o cancelamento pelo usuario...                             ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   	If lAbortPrint
      	@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      	Exit
   	Endif

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Impressao do cabecalho do relatorio. . .                            ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      	nLin := 9
   	Endif

   	// Coloque aqui a logica da impressao do seu programa...
   	// Utilize PSAY para saida na impressora. Por exemplo:
   
   	// @nLin,00 PSAY SA1->A1_COD

	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	BEFORE
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

	// Quebra por FILIAL	
	if MSFIL_Ant <> SQL->E1_MSFIL  
		@nLin,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
		nLin += 1	
		@nLin,000 PSAY "FILIAL: " + SQL->E1_MSFIL  
		nLin += 1
		@nLin,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
		nLin += 1
		_lImpContrato := .T.
	EndIf


    // Quebra por BANCO
    if BANCO_Ant <> SQL->E5_BANCO
		@nLin,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
		nLin += 1	
		@nLin,010 PSAY "BANCO: " + SQL->E5_BANCO
		nLin += 1
		@nLin,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
		nLin += 1
		_lImpContrato := .T.
    EndIf
        

    // Quebra por CONTRATO
    if CONTRATO_Ant <> SQL->E1_PREFIXO+SQL->E1_NUM .or. _lImpContrato
		@nLin,000 PSAY substr(SQL->A1_NOME,1,37)                     
		@nLin,038 PSAY SQL->E1_PREFIXO
		@nLin,042 PSAY SQL->E1_NUM    
		_lImpContrato := .F.
	EndIf
          

	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	DETAIL
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	@nLin,049 PSAY SQL->E1_PARCELA	

	@nLin,053 PSAY SQL->E5_TIPODOC	
	@nLin,056 PSAY STOD(SQL->E1_EMISSAO)
	@nLin,065 PSAY STOD(SQL->E1_VENCTO)
	@nLin,075 PSAY STOD(SQL->E5_DATA)
	@nLin,083 PSAY Transform(SQL->E5_CYPRINC,"@E 999,999,999.99")					// Valor do Principal
	@nLin,098 PSAY Transform(SQL->E5_CYCMP + SQL->E5_CYCMFP,"@E 999,999,999.99")	// CM do Principal
	@nLin,114 PSAY Transform(SQL->E5_CYPRICE,"@E 999,999,999.99")					// Valor da Price
	@nLin,129 PSAY Transform(SQL->E5_CYCMJ + SQL->E5_CYCMFJ,"@E 999,999,999.99")	// CM da Price
	@nLin,144 PSAY Transform(SQL->E5_CYCMATR,"@E 999,999,999.99")					// CM de Atraso
	@nLin,159 PSAY Transform(SQL->E5_VLMULTA-SQL->E5_CYCMATR,"@E 999,999,999.99")	// Multa (subtrai o E5_CYCMATR pq esta embutido no E5_MULTA o valor da CM de Atraso
	@nLin,174 PSAY Transform(SQL->E5_VLJUROS-SQL->E5_CYACRES,"@E 999,999,999.99")	// Juros (subtrai o E5_CYACRES pq esta embutido no E5_JUROS o valor das Correcoes Monetarias
	@nLin,189 PSAY Transform(SQL->E5_VLDESCO,"@E 999,999,999.99")					// Desconto
	@nLin,204 PSAY Transform(SQL->E5_VALOR,"@E 999,999,999.99")					// ValRec

	nLin += 1        

	// Totalizadores FILIAL
	If SQL->E5_TIPODOC $ &(_cBAIXA)
		_nFiCYPRINC   	+= SQL->E5_CYPRINC 
		_nFiCYCMP		+= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nFiCYPRICE 	+= SQL->E5_CYPRICE
		_nFiCYCMJ 		+= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nFiCYCMATR		+= SQL->E5_CYCMATR
		if LEN(TRIM(SQL->E5_CYESTOR)) = 0  
			_nFiVLMULTA		+= SQL->E5_VLMULTA-SQL->E5_CYCMATR
			_nFiVLJUROS		+= SQL->E5_VLJUROS-SQL->E5_CYACRES
			_nFiVLDESCO		+= SQL->E5_VLDESCO
		EndIf
		_nFiVALOR		+= SQL->E5_VALOR
   	ElseIf SQL->E5_TIPODOC $ &(_cESTORNO)
		_nFiCYPRINC   	-= SQL->E5_CYPRINC 
		_nFiCYCMP		-= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nFiCYPRICE 	-= SQL->E5_CYPRICE
		_nFiCYCMJ 		-= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nFiCYCMATR		-= SQL->E5_CYCMATR
		_nFiVLMULTA		-= SQL->E5_VLMULTA-SQL->E5_CYCMATR
		_nFiVLJUROS		-= SQL->E5_VLJUROS-SQL->E5_CYACRES
		_nFiVLDESCO		-= SQL->E5_VLDESCO
		_nFiVALOR		-= SQL->E5_VALOR   		
   	EndIf

	// Totalizadores BANCO    
	If SQL->E5_TIPODOC $ &(_cBAIXA)
		_nBaCYPRINC   	+= SQL->E5_CYPRINC 
		_nBaCYCMP		+= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nBaCYPRICE 	+= SQL->E5_CYPRICE
		_nBaCYCMJ 		+= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nBaCYCMATR		+= SQL->E5_CYCMATR
		if LEN(TRIM(SQL->E5_CYESTOR)) = 0  
			_nBaVLMULTA		+= SQL->E5_VLMULTA-SQL->E5_CYCMATR
			_nBaVLJUROS		+= SQL->E5_VLJUROS-SQL->E5_CYACRES
			_nBaVLDESCO		+= SQL->E5_VLDESCO
		EndIf
		_nBaVALOR		+= SQL->E5_VALOR
	ElseIf SQL->E5_TIPODOC $ &(_cESTORNO)
		_nBaCYPRINC   	-= SQL->E5_CYPRINC 
		_nBaCYCMP		-= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nBaCYPRICE 	-= SQL->E5_CYPRICE
		_nBaCYCMJ 		-= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nBaCYCMATR		-= SQL->E5_CYCMATR
		_nBaVLMULTA		-= SQL->E5_VLMULTA-SQL->E5_CYCMATR
		_nBaVLJUROS		-= SQL->E5_VLJUROS-SQL->E5_CYACRES
		_nBaVLDESCO		-= SQL->E5_VLDESCO
		_nBaVALOR		-= SQL->E5_VALOR
	EndIf
		                            

	// Totalizadores CONTRATO   
	If SQL->E5_TIPODOC $ &(_cBAIXA)									
		_nCoCYPRINC   	+= SQL->E5_CYPRINC 
		_nCoCYCMP		+= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nCoCYPRICE 	+= SQL->E5_CYPRICE
		_nCoCYCMJ 		+= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nCoCYCMATR		+= SQL->E5_CYCMATR
		if LEN(TRIM(SQL->E5_CYESTOR)) = 0  
			_nCoVLMULTA		+= SQL->E5_VLMULTA-SQL->E5_CYCMATR
			_nCoVLJUROS		+= SQL->E5_VLJUROS-SQL->E5_CYACRES
			_nCoVLDESCO		+= SQL->E5_VLDESCO
		EndIf
		_nCoVALOR		+= SQL->E5_VALOR
	ElseIf SQL->E5_TIPODOC $ &(_cESTORNO)
		_nCoCYPRINC   	-= SQL->E5_CYPRINC 
		_nCoCYCMP		-= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nCoCYPRICE 	-= SQL->E5_CYPRICE
		_nCoCYCMJ 		-= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nCoCYCMATR		-= SQL->E5_CYCMATR
		_nCoVLMULTA		-= SQL->E5_VLMULTA-SQL->E5_CYCMATR
		_nCoVLJUROS		-= SQL->E5_VLJUROS-SQL->E5_CYACRES
		_nCoVLDESCO		-= SQL->E5_VLDESCO
		_nCoVALOR		-= SQL->E5_VALOR
	EndIf	

	// Totalizadores PARCELA
	If SQL->E5_TIPODOC $ &(_cBAIXA)		
		_nPaCYPRINC   	+= SQL->E5_CYPRINC 
		_nPaCYCMP		+= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nPaCYPRICE 	+= SQL->E5_CYPRICE
		_nPaCYCMJ 		+= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nPaCYCMATR		+= SQL->E5_CYCMATR
		if LEN(TRIM(SQL->E5_CYESTOR)) = 0  
			_nPaVLMULTA		+= SQL->E5_VLMULTA-SQL->E5_CYCMATR
			_nPaVLJUROS		+= SQL->E5_VLJUROS-SQL->E5_CYACRES
			_nPaVLDESCO		+= SQL->E5_VLDESCO
		EndIf
		_nPaVALOR		+= SQL->E5_VALOR

		_nQtdParc		+= 1

	ElseIf SQL->E5_TIPODOC $ &(_cESTORNO)
		_nPaCYPRINC   	-= SQL->E5_CYPRINC 
		_nPaCYCMP		-= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nPaCYPRICE 	-= SQL->E5_CYPRICE
		_nPaCYCMJ 		-= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nPaCYCMATR		-= SQL->E5_CYCMATR
		_nPaVLMULTA		-= SQL->E5_VLMULTA-SQL->E5_CYCMATR
		_nPaVLJUROS		-= SQL->E5_VLJUROS-SQL->E5_CYACRES
		_nPaVLDESCO		-= SQL->E5_VLDESCO
		_nPaVALOR		-= SQL->E5_VALOR

		_nQtdParc		+= 1

	EndIf                                    
                           
	// Totalizadores GERAL 
	If SQL->E5_TIPODOC $ &(_cBAIXA)	
		_nGeCYPRINC   	+= SQL->E5_CYPRINC 
		_nGeCYCMP		+= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nGeCYPRICE 	+= SQL->E5_CYPRICE
		_nGeCYCMJ 		+= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nGeCYCMATR		+= SQL->E5_CYCMATR
		if LEN(TRIM(SQL->E5_CYESTOR)) = 0  		
			_nGeVLMULTA		+= SQL->E5_VLMULTA-SQL->E5_CYCMATR
			_nGeVLJUROS		+= SQL->E5_VLJUROS-SQL->E5_CYACRES	
			_nGeVLDESCO		+= SQL->E5_VLDESCO
		EndIf
		_nGeVALOR		+= SQL->E5_VALOR
	ElseIf SQL->E5_TIPODOC $ &(_cESTORNO)
		_nGeCYPRINC   	-= SQL->E5_CYPRINC 
		_nGeCYCMP		-= SQL->E5_CYCMP + SQL->E5_CYCMFP
		_nGeCYPRICE 	-= SQL->E5_CYPRICE
		_nGeCYCMJ 		-= SQL->E5_CYCMJ + SQL->E5_CYCMFJ
		_nGeCYCMATR		-= SQL->E5_CYCMATR
		_nGeVLMULTA		-= SQL->E5_VLMULTA-SQL->E5_CYCMATR
		_nGeVLJUROS		-= SQL->E5_VLJUROS-SQL->E5_CYACRES	
		_nGeVLDESCO		-= SQL->E5_VLDESCO
		_nGeVALOR		-= SQL->E5_VALOR
	EndIf			

	MSFIL_Ant 	 := SQL->E1_MSFIL  
	BANCO_ANT	 := SQL->E5_BANCO
	CONTRATO_Ant := SQL->E1_PREFIXO+SQL->E1_NUM
	PARCELA_Ant  := SQL->E1_PARCELA
	SEQ_Ant 	 := SQL->E5_SEQ
	NOME_Ant  	 := SQL->A1_NOME  
   	
   	SQL->(dbSkip()) // Avanca o ponteiro do registro no arquivo


	/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	AFTER
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

    // Quebra por PARCELA
    if PARCELA_Ant <> SQL->E1_PARCELA
	   
		if _nQtdParc > 1	// Imprime total de parcelas caso exista mais de um E5_TIPODOC para a mesma parcela
			if mv_par08 = 1		// Analitico
				@nLin,065 PSAY "TOTAL PARCELA: " + PARCELA_Ant
				@nLin,083 PSAY Transform(_nPaCYPRINC	,"@E 999,999,999.99")
				@nLin,098 PSAY Transform(_nPaCYCMP		,"@E 999,999,999.99")
				@nLin,114 PSAY Transform(_nPaCYPRICE	,"@E 999,999,999.99")
				@nLin,129 PSAY Transform(_nPaCYCMJ		,"@E 999,999,999.99")
				@nLin,144 PSAY Transform(_nPaCYCMATR	,"@E 999,999,999.99")
				@nLin,159 PSAY Transform(_nPaVLMULTA	,"@E 999,999,999.99")
				@nLin,174 PSAY Transform(_nPaVLJUROS	,"@E 999,999,999.99")
				@nLin,189 PSAY Transform(_nPaVLDESCO	,"@E 999,999,999.99")
				@nLin,204 PSAY Transform(_nPaVALOR		,"@E 999,999,999.99")
				nLin += 1        
			EndIf
    	EndIf
    	
		_nQtdParc	:= 0
	
		_nPaCYPRINC   	:= 0
		_nPaCYCMP		:= 0
		_nPaCYPRICE 	:= 0
		_nPaCYCMJ 		:= 0
		_nPaCYCMATR		:= 0
		_nPaVLMULTA		:= 0
		_nPaVLJUROS		:= 0
		_nPaVLDESCO		:= 0
		_nPaVALOR		:= 0
    EndIf

	    
    // Quebra por CONTRATO
    if CONTRATO_Ant <> SQL->E1_PREFIXO+SQL->E1_NUM
	   	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
    	  	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      		nLin := 9
   		Endif
		
		if mv_par08 = 1		// Analitico
			@nLin,083 PSAY "--------------"
			@nLin,098 PSAY "--------------"
			@nLin,114 PSAY "--------------"
			@nLin,129 PSAY "--------------"
			@nLin,144 PSAY "--------------"
			@nLin,159 PSAY "--------------"
			@nLin,174 PSAY "--------------"
			@nLin,189 PSAY "--------------"
			@nLin,204 PSAY "--------------"
			nLin += 1	
			@nLin,026 PSAY "TOTAL CONTRATO: " + SUBSTR(CONTRATO_Ant,4,9)
			@nLin,083 PSAY Transform(_nCoCYPRINC	,"@E 999,999,999.99")
			@nLin,098 PSAY Transform(_nCoCYCMP		,"@E 999,999,999.99")
			@nLin,114 PSAY Transform(_nCoCYPRICE	,"@E 999,999,999.99")
			@nLin,129 PSAY Transform(_nCoCYCMJ		,"@E 999,999,999.99")
			@nLin,144 PSAY Transform(_nCoCYCMATR	,"@E 999,999,999.99")
			@nLin,159 PSAY Transform(_nCoVLMULTA	,"@E 999,999,999.99")
			@nLin,174 PSAY Transform(_nCoVLJUROS	,"@E 999,999,999.99")
			@nLin,189 PSAY Transform(_nCoVLDESCO	,"@E 999,999,999.99")
			@nLin,204 PSAY Transform(_nCoVALOR		,"@E 999,999,999.99")
			
			nLin += 1
			@nLin,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
			nLin += 2		    
		Else
			@nLin,083 PSAY Transform(_nCoCYPRINC	,"@E 999,999,999.99")
			@nLin,098 PSAY Transform(_nCoCYCMP		,"@E 999,999,999.99")
			@nLin,114 PSAY Transform(_nCoCYPRICE	,"@E 999,999,999.99")
			@nLin,129 PSAY Transform(_nCoCYCMJ		,"@E 999,999,999.99")
			@nLin,144 PSAY Transform(_nCoCYCMATR	,"@E 999,999,999.99")
			@nLin,159 PSAY Transform(_nCoVLMULTA	,"@E 999,999,999.99")
			@nLin,174 PSAY Transform(_nCoVLJUROS	,"@E 999,999,999.99")
			@nLin,189 PSAY Transform(_nCoVLDESCO	,"@E 999,999,999.99")
			@nLin,204 PSAY Transform(_nCoVALOR		,"@E 999,999,999.99")
			nLin += 2
		EndIf
		
		_nCoCYPRINC   	:= 0
		_nCoCYCMP		:= 0
		_nCoCYPRICE 	:= 0
		_nCoCYCMJ 		:= 0
		_nCoCYCMATR		:= 0
		_nCoVLMULTA		:= 0
		_nCoVLJUROS		:= 0
		_nCoVLDESCO		:= 0
		_nCoVALOR		:= 0

		_nPaCYPRINC   	:= 0
		_nPaCYCMP		:= 0
		_nPaCYPRICE 	:= 0
		_nPaCYCMJ 		:= 0
		_nPaCYCMATR		:= 0
		_nPaVLMULTA		:= 0
		_nPaVLJUROS		:= 0
		_nPaVLDESCO		:= 0
		_nPaVALOR		:= 0
		
		_nQtdParc		:= 0

    EndIf



    // Quebra por BANCO
    if BANCO_Ant <> SQL->E5_BANCO
	   	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
    	  	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      		nLin := 9
   		Endif
		nLin += 1
		@nLin,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
		nLin += 1	
		@nLin,010 PSAY "TOTAL BANCO: " + BANCO_Ant
		@nLin,083 PSAY Transform(_nBaCYPRINC	,"@E 999,999,999.99")
		@nLin,098 PSAY Transform(_nBaCYCMP		,"@E 999,999,999.99")
		@nLin,114 PSAY Transform(_nBaCYPRICE	,"@E 999,999,999.99")
		@nLin,129 PSAY Transform(_nBaCYCMJ		,"@E 999,999,999.99")
		@nLin,144 PSAY Transform(_nBaCYCMATR	,"@E 999,999,999.99")
		@nLin,159 PSAY Transform(_nBaVLMULTA	,"@E 999,999,999.99")
		@nLin,174 PSAY Transform(_nBaVLJUROS	,"@E 999,999,999.99")
		@nLin,189 PSAY Transform(_nBaVLDESCO	,"@E 999,999,999.99")
		@nLin,204 PSAY Transform(_nBaVALOR		,"@E 999,999,999.99")

		nLin += 1
		@nLin,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
		nLin += 1
		
		_nBaCYPRINC   	:= 0
		_nBaCYCMP		:= 0
		_nBaCYPRICE 	:= 0
		_nBaCYCMJ 		:= 0
		_nBaCYCMATR		:= 0
		_nBaVLMULTA		:= 0
		_nBaVLJUROS		:= 0
		_nBaVLDESCO		:= 0
		_nBaVALOR		:= 0
		
		_nCoCYPRINC   	:= 0
		_nCoCYCMP		:= 0
		_nCoCYPRICE 	:= 0
		_nCoCYCMJ 		:= 0
		_nCoCYCMATR		:= 0
		_nCoVLMULTA		:= 0
		_nCoVLJUROS		:= 0
		_nCoVLDESCO		:= 0
		_nCoVALOR		:= 0

		_nPaCYPRINC   	:= 0
		_nPaCYCMP		:= 0
		_nPaCYPRICE 	:= 0
		_nPaCYCMJ 		:= 0
		_nPaCYCMATR		:= 0
		_nPaVLMULTA		:= 0
		_nPaVLJUROS		:= 0
		_nPaVLDESCO		:= 0
		_nPaVALOR		:= 0		

		_nQtdParc		:= 0
    EndIf


	// Quebra por FILIAL	
	if MSFIL_Ant <> SQL->E1_MSFIL  
	   	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
    	  	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      		nLin := 9
   		Endif
		nLin += 1
		@nLin,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
		nLin += 1	
		@nLin,000 PSAY "TOTAL FILIAL: " + MSFIL_Ant
		@nLin,083 PSAY Transform(_nFiCYPRINC	,"@E 999,999,999.99")
		@nLin,098 PSAY Transform(_nFiCYCMP		,"@E 999,999,999.99")
		@nLin,114 PSAY Transform(_nFiCYPRICE	,"@E 999,999,999.99")
		@nLin,129 PSAY Transform(_nFiCYCMJ		,"@E 999,999,999.99")
		@nLin,144 PSAY Transform(_nFiCYCMATR	,"@E 999,999,999.99")
		@nLin,159 PSAY Transform(_nFiVLMULTA	,"@E 999,999,999.99")
		@nLin,174 PSAY Transform(_nFiVLJUROS	,"@E 999,999,999.99")
		@nLin,189 PSAY Transform(_nFiVLDESCO	,"@E 999,999,999.99")
		@nLin,204 PSAY Transform(_nFiVALOR		,"@E 999,999,999.99")

		_nFiCYPRINC   	:= 0
		_nFiCYCMP		:= 0
		_nFiCYPRICE 	:= 0
		_nFiCYCMJ 		:= 0
		_nFiCYCMATR		:= 0
		_nFiVLMULTA		:= 0
		_nFiVLJUROS		:= 0
		_nFiVLDESCO		:= 0
		_nFiVALOR		:= 0

		_nBaCYPRINC   	:= 0
		_nBaCYCMP		:= 0
		_nBaCYPRICE 	:= 0
		_nBaCYCMJ 		:= 0
		_nBaCYCMATR		:= 0
		_nBaVLMULTA		:= 0
		_nBaVLJUROS		:= 0
		_nBaVLDESCO		:= 0
		_nBaVALOR		:= 0
		
		_nCoCYPRINC   	:= 0
		_nCoCYCMP		:= 0
		_nCoCYPRICE 	:= 0
		_nCoCYCMJ 		:= 0
		_nCoCYCMATR		:= 0
		_nCoVLMULTA		:= 0
		_nCoVLJUROS		:= 0
		_nCoVLDESCO		:= 0
		_nCoVALOR		:= 0

		_nPaCYPRINC   	:= 0
		_nPaCYCMP		:= 0
		_nPaCYPRICE 	:= 0
		_nPaCYCMJ 		:= 0
		_nPaCYCMATR		:= 0
		_nPaVLMULTA		:= 0
		_nPaVLJUROS		:= 0
		_nPaVLDESCO		:= 0
		_nPaVALOR		:= 0		
		
		_nQtdParc		:= 0
						
		nLin += 1
		@nLin,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
		nLin += 1
		
	EndIf
	       	
EndDo

If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
  	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 9
Endif
nLin += 2
@nLin,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
nLin += 1
@nLin,000 PSAY "TOTAL GERAL: "
@nLin,083 PSAY Transform(_nGeCYPRINC	,"@E 999,999,999.99")
@nLin,098 PSAY Transform(_nGeCYCMP		,"@E 999,999,999.99")
@nLin,114 PSAY Transform(_nGeCYPRICE	,"@E 999,999,999.99")
@nLin,129 PSAY Transform(_nGeCYCMJ		,"@E 999,999,999.99")
@nLin,144 PSAY Transform(_nGeCYCMATR	,"@E 999,999,999.99")
@nLin,159 PSAY Transform(_nGeVLMULTA	,"@E 999,999,999.99")
@nLin,174 PSAY Transform(_nGeVLJUROS	,"@E 999,999,999.99")
@nLin,189 PSAY Transform(_nGeVLDESCO	,"@E 999,999,999.99")
@nLin,204 PSAY Transform(_nGeVALOR		,"@E 999,999,999.99")
nLin += 1
@nLin,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"


SQL->(DbCloseArea())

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
