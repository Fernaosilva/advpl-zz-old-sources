#INCLUDE "rwmake.ch"
#include "TOPCONN.CH"              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVR06  º Autor ³ Ricardo Beraldo    º Data ³  20/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Saldo de Contas a Receber.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CYINVR06


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "CR - Saldo a Receber"
Local cPict         := ""
Local titulo       	:= "CR - SALDO A RECEBER"
Local nLin         	:= 56

Local Cabec1       	:= 	"                                                                                                                           CM PRICE       CM PRICE"
Local Cabec2       	:= 	"NOME                                     PRE   NUM. PAR  EMISSAO  VENCTO      PRINCIPAL   CM PRINCIPAL          PRICE    A APROPRIAR     APROPRIADO         RESIDUO         SALDO"
//						"---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
//    				     XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXX XXXXXX XXX XXXXXXXX XXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX XXXXXXXXXXXXXX
//    					 0                                        41  45     52  56       65       74             89             104            119            134            149            164

Local imprime      	:= .T.
Local aOrd 			:= {}

Private lEnd        := .F.
Private lAbortPrint := .F.
//Private CbTxt       := ""
Private limite      := 80
Private tamanho     := "G"

Private nomeprog    := "CYINVR06" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt      	:= Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "CYINVR06" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString 	:= "LEB"

Private cPerg 		:= "INVR06"

//dbSelectArea("")
//dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ValidPerg()

if pergunte(cPerg,.T.)

	if mv_par06 = 1
		titulo 	:= titulo + " [ANALITICO]"                                   
		Cabec1 	:= 	"NOME                                     PRE   NUM. PAR  EMISSAO  VENCTO      PRINCIPAL   CM PRINCIPAL          PRICE       CM PRICE                        RESIDUO         SALDO"
		Cabec2 	:= 	""
	else
		titulo 	:= titulo + " [SINTETICO]"	                                                       
		Cabec2 	:= 	"NOME                                     PRE   NUM.                           PRINCIPAL   CM PRINCIPAL          PRICE    A APROPRIAR     APROPRIADO                         SALDO"
	EndIf
	
	cQry := "SELECT E1.E1_MSFIL,E1.E1_PREFIXO,E1.E1_NUM,E1.E1_PARCELA,E1.E1_CLIENTE,E1.E1_EMISSAO,E1.E1_VENCTO,"      
	cQry += " E1.E1_VALOR,E1.E1_SALDO,E1.E1_CYCMP,E1.E1_CYCCMP,E1.E1_CYPRICE,E1.E1_CYCMJ,E1.E1_CYCCMJ,"      
	cQry += " E1.E1_CYCMFP,E1.E1_CYCCMFP,E1.E1_CYCMFJ,E1.E1_CYCCMFJ,"
	cQry += " A1.A1_NOME"
	cQry += " FROM "+RetSqlName("SE1")+" E1,"+RetSqlName("SA1")+" A1"
	cQry += " WHERE E1.D_E_L_E_T_ <> '*'"
	cQry += " AND E1.E1_MSFIL BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "'"
	cQry += " AND E1.E1_NUM BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "'"
	cQry += " AND E1.E1_SALDO > 0 " 
	cQry += " AND A1.D_E_L_E_T_ <> '*'"
//	cQry += " AND A1.A1_COD (+) = E1.E1_CLIENTE AND A1.A1_LOJA (+) = E1.E1_LOJA"
	cQry += " AND A1.A1_COD*=E1.E1_CLIENTE AND A1.A1_LOJA*=E1.E1_LOJA"

	
	if mv_par05 = 1
		cQry += " ORDER BY E1_MSFIL, E1_NUM, E1_VENCTO"
	else
		cQry += " ORDER BY E1_MSFIL, A1_NOME, E1_NUM, E1_VENCTO"
	EndIf

	cQry := ChangeQuery(cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "SQL", .F., .T.)
	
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
aAdd(aRegs,{cPerg,'03','Contrato De  ?'		,'Contrato'					,'Contrato'					,'mv_ch3','C',06	,0	,0	,'G',''			,'mv_par03',''			,''	,''	,''		,''	,''				,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})
aAdd(aRegs,{cPerg,'04','Contrato Ate ?'		,'Contrato'					,'Contrato'					,'mv_ch4','C',06	,0	,0	,'G',''			,'mv_par04',''			,''	,''	,''		,''	,''				,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})
aAdd(aRegs,{cPerg,'05','Ordem de Impressao ?'	,'Ordem de Impressao ?'		,'Ordem de Impressao ?'		,'mv_ch5','N',01	,0	,0	,'C',''			,'mv_par05','Contrato'	,''	,''	,''		,''	,'Cliente'		,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})
aAdd(aRegs,{cPerg,'06','Analitico/Sintetico ?'	,'Analitico/Sintetico ?'	,'Analitico/Sintetico ?'	,'mv_ch6','N',01	,0	,0	,'C',''			,'mv_par06','Analitico'	,''	,''	,''		,''	,'Sintetico'	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''	,''})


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

//Local nOrdem, cQry

Local _nCoPRINCIPAL := 0, _nCoCMP := 0, _nCoPRICE := 0, _nCoCMJAAP := 0, _nCoCMJAP := 0, _nCoSALDO := 0, _nCoRes := 0, _nCoResP := 0, _nCoResJ := 0
Local _nFiPRINCIPAL := 0, _nFiCMP := 0, _nFiPRICE := 0, _nFiCMJAAP := 0, _nFiCMJAP := 0, _nFiSALDO := 0, _nFiRes := 0, _nFiResP := 0, _nFiResJ := 0
Local _nGePRINCIPAL := 0, _nGeCMP := 0, _nGePRICE := 0, _nGeCMJAAP := 0, _nGeCMJAP := 0, _nGeSALDO := 0, _nGeRes := 0, _nGeResP := 0, _nGeResJ := 0

Local MSFIL_Ant 	:= space(2)
Local PREFIXO_Ant 	:= space(3)
Local NUM_Ant 		:= space(6)
Local NOME_Ant  	:= space(40)
Local _lImprime 	:= .T.

//dbSelectArea(cString)
//dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionamento do primeiro registro e loop principal. Pode-se criar ³
//³ a logica da seguinte maneira: Posiciona-se na filial corrente e pro ³
//³ cessa enquanto a filial do registro for a filial corrente. Por exem ³
//³ plo, substitua o dbGoTop() e o While !EOF() abaixo pela sintaxe:    ³
//³                                                                     ³
//³ dbSeek(xFilial())                                                   ³
//³ While !EOF() .And. xFilial() == A1_FILIAL                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   

// Filtra no LEB os contratos bloqueados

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

	if mv_par06 = 1
		if _lImprime 
			@nLin,000 PSAY SQL->A1_NOME  	
			@nLin,041 PSAY SQL->E1_PREFIXO
			@nLin,045 PSAY SQL->E1_NUM    
        EndIf

		@nLin,052 PSAY SQL->E1_PARCELA        

        _lImprime := .F.
        
		@nLin,056 PSAY STOD(SQL->E1_EMISSAO)
		@nLin,065 PSAY STOD(SQL->E1_VENCTO)
		@nLin,074 PSAY Transform(SQL->E1_SALDO - SQL->E1_CYPRICE,"@E 999,999,999.99")
		@nLin,089 PSAY Transform((SQL->E1_CYCMP + SQL->E1_CYCCMP)+(SQL->E1_CYCMFP + SQL->E1_CYCCMFP),"@E 999,999,999.99")
		@nLin,104 PSAY Transform(SQL->E1_CYPRICE,"@E 999,999,999.99")
	EndIf
	
	if SUBSTR(DTOS(STOD(SQL->E1_VENCTO)),1,6) <= SUBSTR(DTOS(dDataBase),1,6)
		if mv_par06 = 1
			@nLin,119 PSAY Transform((SQL->E1_CYCMJ + SQL->E1_CYCCMJ)+(SQL->E1_CYCMFJ + SQL->E1_CYCCMFJ),"@E 999,999,999.99")
		EndIf
		_nCoCMJAAP 	+= (SQL->E1_CYCMJ + SQL->E1_CYCCMJ)+(SQL->E1_CYCMFJ + SQL->E1_CYCCMFJ)
		_nFiCMJAAP 	+= (SQL->E1_CYCMJ + SQL->E1_CYCCMJ)+(SQL->E1_CYCMFJ + SQL->E1_CYCCMFJ)
		_nGeCMJAAP 	+= (SQL->E1_CYCMJ + SQL->E1_CYCCMJ)+(SQL->E1_CYCMFJ + SQL->E1_CYCCMFJ)
	Else     
		if mv_par06 = 1
			@nLin,119 PSAY Transform((SQL->E1_CYCMJ + SQL->E1_CYCCMJ)+(SQL->E1_CYCMFJ + SQL->E1_CYCCMFJ),"@E 999,999,999.99")
		EndIf
		_nCoCMJAP 	+= (SQL->E1_CYCMJ + SQL->E1_CYCCMJ)+(SQL->E1_CYCMFJ + SQL->E1_CYCCMFJ)
		_nFiCMJAP 	+= (SQL->E1_CYCMJ + SQL->E1_CYCCMJ)+(SQL->E1_CYCMFJ + SQL->E1_CYCCMFJ)
		_nGeCMJAP 	+= (SQL->E1_CYCMJ + SQL->E1_CYCCMJ)+(SQL->E1_CYCMFJ + SQL->E1_CYCCMFJ)
	EndIf

	if mv_par06 = 1
		@nLin,164 PSAY Transform(SQL->E1_SALDO + (SQL->E1_CYCMP+SQL->E1_CYCCMP)+(SQL->E1_CYCMJ+SQL->E1_CYCCMJ) + (SQL->E1_CYCMFP+SQL->E1_CYCCMFP)+(SQL->E1_CYCMFJ+SQL->E1_CYCCMFJ),"@E 999,999,999.99")
   		nLin += 1 // Avanca a linha de impressao
    EndIf
    
	_nCoPRINCIPAL 	+= SQL->E1_SALDO - SQL->E1_CYPRICE 
	_nCoCMP 		+= (SQL->E1_CYCMP + SQL->E1_CYCCMP)+(SQL->E1_CYCMFP + SQL->E1_CYCCMFP)
	_nCoPRICE 		+= SQL->E1_CYPRICE
	_nCoSALDO 		+= SQL->E1_SALDO + (SQL->E1_CYCMP+SQL->E1_CYCCMP)+(SQL->E1_CYCMJ+SQL->E1_CYCCMJ) + (SQL->E1_CYCMFP+SQL->E1_CYCCMFP)+(SQL->E1_CYCMFJ+SQL->E1_CYCCMFJ)
//					   SQL->E1_SALDO + (SQL->E1_CYCMP+SQL->E1_CYCCMP)+(SQL->E1_CYCMJ+SQL->E1_CYCCMJ) + (SQL->E1_CYCMFP+SQL->E1_CYCCMFP)+(SQL->E1_CYCMFJ+SQL->E1_CYCCMFJ)
//					   SE1->E1_SALDO + (SE1->E1_CYCMP+                  SE1->E1_CYCMJ)+                 (SE1->E1_CYCMFP+                   SE1->E1_CYCMFJ)
					   
	_nFiPRINCIPAL 	+= SQL->E1_SALDO - SQL->E1_CYPRICE 
	_nFiCMP 		+= (SQL->E1_CYCMP + SQL->E1_CYCCMP)+(SQL->E1_CYCMFP + SQL->E1_CYCCMFP)
	_nFiPRICE 		+= SQL->E1_CYPRICE
	_nFiSALDO 		+= SQL->E1_SALDO + (SQL->E1_CYCMP+SQL->E1_CYCCMP)+(SQL->E1_CYCMJ+SQL->E1_CYCCMJ) + (SQL->E1_CYCMFP+SQL->E1_CYCCMFP)+(SQL->E1_CYCMFJ+SQL->E1_CYCCMFJ)

	_nGePRINCIPAL 	+= SQL->E1_SALDO - SQL->E1_CYPRICE 
	_nGeCMP 		+= (SQL->E1_CYCMP + SQL->E1_CYCCMP)+(SQL->E1_CYCMFP + SQL->E1_CYCCMFP)
	_nGePRICE 		+= SQL->E1_CYPRICE
	_nGeSALDO 		+= SQL->E1_SALDO + (SQL->E1_CYCMP+SQL->E1_CYCCMP)+(SQL->E1_CYCMJ+SQL->E1_CYCCMJ) + (SQL->E1_CYCMFP+SQL->E1_CYCCMFP)+(SQL->E1_CYCMFJ+SQL->E1_CYCCMFJ)

	MSFIL_Ant 	:= SQL->E1_MSFIL  
	PREFIXO_Ant := SQL->E1_PREFIXO
	NUM_Ant   	:= SQL->E1_NUM    
	NOME_Ant  	:= SQL->A1_NOME  
	   	
   	SQL->(dbSkip()) // Avanca o ponteiro do registro no arquivo
   	
    if NUM_Ant <> SQL->E1_NUM
    
		_lImprime := .T.
		
		if mv_par06 = 2
			@nLin,000 PSAY NOME_Ant
			@nLin,041 PSAY PREFIXO_Ant
			@nLin,045 PSAY NUM_Ant
		Else
			@nLin,040 PSAY "TOTAL CONTRATO: " + NUM_Ant
		EndIf

		_nCoRes  := 0
		_nCoResP := 0
		_nCoResJ := 0
						
		DbSelectArea("LEB")
		DbSetOrder(2)
		If DbSeek(xFilial("LEB")+NUM_Ant)
			If LF8->(DbSeek(xFilial("LF8")+LEB->LEB_PROPOS))
				Do While LF8->LF8_PROPOS == LEB->LEB_PROPOS
					If LF8->LF8_RESIDU == "S"
						_nCoRes += LF8->LF8_RESTOT
						_nCoResP += LF8->LF8_RESTTP
						_nCoResJ += LF8->LF8_RESTTJ
					EndIf
					LF8->(DbSkip())
				EndDo
			EndIf
		EndIf
			
		@nLin,074 PSAY Transform(_nCoPRINCIPAL,					"@E 999,999,999.99")
		
		if mv_par06 = 1	
			@nLin,089 PSAY Transform(_nCoCMP,						"@E 999,999,999.99")
		Else
			@nLin,089 PSAY Transform(_nCoCMP + _nCoResP,			"@E 999,999,999.99")		
    	EndIf
    	
		@nLin,104 PSAY Transform(_nCoPRICE,						"@E 999,999,999.99")
		
		if mv_par06 = 1			
			@nLin,119 PSAY Transform(_nCoCMJAAP + _nCoCMJAP,		"@E 999,999,999.99")
		Else
			@nLin,119 PSAY Transform(_nCoCMJAAP,					"@E 999,999,999.99")
			@nLin,134 PSAY Transform(_nCoCMJAP + _nCoResJ,			"@E 999,999,999.99")
		EndIf
			
		if mv_par06 = 1
			@nLin,149 PSAY Transform(_nCoResP + _nCoResJ, 			"@E 999,999,999.99")
		EndIf
		
		@nLin,164 PSAY Transform(_nCoSALDO + _nCoResP + _nCoResJ,	"@E 999,999,999.99")
	
		_nFiRes		+= _nCoRes
		_nFiResP	+= _nCoResP
		_nFiResJ	+= _nCoResJ
		
		_nGeRes		+= _nCoRes
		_nGeResP	+= _nCoResP		
		_nGeResJ	+= _nCoResJ
				
		nLin += 2
		
		_nCoPRINCIPAL 	:= 0 
		_nCoCMP 		:= 0 
		_nCoPRICE 		:= 0
		_nCoCMJAAP 		:= 0
		_nCoCMJAP 		:= 0
		_nCoSALDO 		:= 0

		_nCoRes  := 0
		_nCoResP := 0
		_nCoResJ := 0
    EndIf
    
	if MSFIL_Ant <> SQL->E1_MSFIL  
		_lImprime := .T.
	   	If nLin > 53 // Salto de Página. Neste caso o formulario tem 55 linhas...
	      	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
    		nLin := 9
		Else
			nLin += 2
			@nLin,000 PSAY "----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
			nLin += 1		
	  	Endif

		@nLin,040 PSAY "TOTAL FILIAL: " + MSFIL_Ant				
 		@nLin,074 PSAY Transform(_nFiPRINCIPAL,					"@E 999,999,999.99")

		if mv_par06 = 1	
			@nLin,089 PSAY Transform(_nFiCMP,						"@E 999,999,999.99")
    	Else
			@nLin,089 PSAY Transform(_nFiCMP + _nFiResP,			"@E 999,999,999.99")    	
    	EndIf
    	
		@nLin,104 PSAY Transform(_nFiPRICE,						"@E 999,999,999.99")

		if mv_par06 = 1	
			@nLin,119 PSAY Transform(_nFiCMJAAP + _nFiCMJAP,		"@E 999,999,999.99")
		Else
			@nLin,119 PSAY Transform(_nFiCMJAAP,					"@E 999,999,999.99")
			@nLin,134 PSAY Transform(_nFiCMJAP + _nFiResJ,			"@E 999,999,999.99")
        EndIf
        
		if mv_par06 = 1
			@nLin,149 PSAY Transform(_nFiResP + _nFiResJ, 			"@E 999,999,999.99")
		EndIf
		
		@nLin,164 PSAY Transform(_nFiSALDO + _nFiResP + _nFiResJ,	"@E 999,999,999.99")
				
		nLin += 1
		@nLin,000 PSAY "----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
		nLin += 2
		
		_nFiPRINCIPAL 	:= 0
		_nFiCMP 		:= 0
		_nFiPRICE 		:= 0
		_nFiCMJAAP 		:= 0
		_nFiCMJAP 		:= 0
		_nFiSALDO 		:= 0	
		_nFiRes	    	:= 0
		_nFiResP    	:= 0
		_nFiResJ    	:= 0				
	EndIf
	       	
EndDo

If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
  	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 9
Else
	nLin += 2
	@nLin,000 PSAY "----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
	nLin += 1
Endif

@nLin,040 PSAY "TOTAL GERAL: "
@nLin,074 PSAY Transform(_nGePRINCIPAL,					"@E 999,999,999.99")

if mv_par06 = 1	
	@nLin,089 PSAY Transform(_nGeCMP,						"@E 999,999,999.99")
Else
	@nLin,089 PSAY Transform(_nGeCMP + _nGeResP,			"@E 999,999,999.99")
EndIf
	
@nLin,104 PSAY Transform(_nGePRICE,						"@E 999,999,999.99")

if mv_par06 = 1	
	@nLin,119 PSAY Transform(_nGeCMJAAP + _nGeCMJAP,		"@E 999,999,999.99")
Else
	@nLin,119 PSAY Transform(_nGeCMJAAP,					"@E 999,999,999.99")
	@nLin,134 PSAY Transform(_nGeCMJAP + _nGeResJ,			"@E 999,999,999.99")
EndIf

if mv_par06 = 1
	@nLin,149 PSAY Transform(_nGeResP + _nGeResJ,  		"@E 999,999,999.99")
EndIf

@nLin,164 PSAY Transform(_nGeSALDO + _nGeResP + _nGeResJ,	"@E 999,999,999.99")

nLin += 1
@nLin,000 PSAY "----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"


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
