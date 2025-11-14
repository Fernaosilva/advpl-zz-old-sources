#include 'protheus.ch'
#INCLUDE "rwmake.ch"   
#INCLUDE "ARGRG1122.ch"  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณ ARGRG1122 บTOTVS   ณ					 บ Data ณ  10/09/12    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออออนฑฑ
ฑฑบDescricao ณ Programa de impressao do relatorio de apoio ao artigo fiscalบฑฑ
ฑฑ             RG 1122-01 referente aos pre็os de transferencias           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ RDMAKE PADRAO                                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ARGRG1122 ()

Local cDesc1  	 := STR0001 //"Este relatorio ira imprimir os pre็os de transferencia para apoio a RG1122-01"
Local cDesc2  	 := ""
Local cDesc3  	 := ""
Local cPerg   	 := "ARGRG1122"
Local nLin      := 80
Local Cabec1    := STR0002 //"-------------- Fornecedor ----------------------"
Local Cabec2    := STR0003 //"Codigo  Razon Social             				"
local Cabec3    := STR0004 //"------No.Docto----- -----Fecha-------                                                               Nro.                                       ------------MONEDA EXTR.------------- -------------- PESOS ----------------"
Local Cabec4    := STR0005 //" TP    Numero        Emision   Contab Cuenta               Descr.                                   Despacho          Reventa         Cantidad         FOB Unit.           FOB Total          FOB Unit.          FOB Total"
Local Cabec5    := STR0006 //"------ ------------ -------- -------- -------------------- ---------------------------------------- ----------------- --------- -------------- ------------------ ------------------ ------------------ ------------------"


Local lContinua := .T.
Local aOrd      := {}
Local aAreaAtu  := GetArea() 

Private lAbortPrint := .F.
Private Tamanho  	:= "G"
Private NomeProg 	:= "ARGRG1122"
Private nTipo    	:= 0
Private m_pag		:= 1
Private aReturn  	:= { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1} 
Private nLastKey    := 0
Private wnrel    	:= "ARGRG1122" 
Private cString     := " " 
Private Titulo  	:= STR0007 //"Opera็๕es internacionais - Pre็os de transferencia"

DbSelectarea("SB5")
if !SB5->(Fieldpos("B5_TPORIG")) > 0
	MSGALERT (STR0008) //"Deve ser executado o Update UPDRG1122 previamente para uso deste relatorio"
EndIf	

If cPaisLoc <> 'ARG'
	MSGALERT (STR0009) //"Programa especifico para o localizado Argentina")
	Return
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Carrega o grupo de perguntas.                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte(cPerg,.F.)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                         
wnrel  := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RptStatus({|| RunReport(Cabec1,Cabec2,Cabec3,Cabec4,Cabec5,Titulo,nLin) },Titulo)

RestArea(aAreaAtu)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณRunReport บTOTVS   ณ					 บ Data ณ  10/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao que monta o layout de impressใo                     บฑฑ
ฑฑบ          ณ conforme os parametros informados                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Funcao Principal                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RunReport(Cabec1,Cabec2,Cabec3,Cabec4,Cabec5,Titulo,nLin)
Local cAliasQry := GetNextAlias()
Local cChavNF	:= '' 
local nFilial   := ''
Local cFornece  := ''
Local cLoja	    := ''
Local nDoc		:= ''
Local nSerie	:= ''
Local cEspecie  := ''

//                                                                                                    1         1         1         1         1         1         1         1         1         1         2         2         2
//          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2"
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890"
//-------------- Fornecedor ----------------------
//Codigo  Razon Social             				      
//123456  1234567890123456789012345678901234567890 

//-------------------------------------------------------------------------------------------------------- ITEM ---------------------------------------------------------------------------------------------------------------- 
//------No.Docto----- -----Fecha-----                                                                 Nro.                                       ------------MONEDA EXTR.------------- -------------- PESOS ----------------
// TP    Numero       Emision  Contab   Cuenta               Descr.                    				  Despacho	        Reventa         Cantidad         FOB Unit.           FOB Total          FOB Unit.          FOB Total 
// 12345 123456789012 99/99/99 99/99/99 12345678901234567890 1234567890123456789012345678901234567890 12345678901234567 FABRICADO 123.456.789,01 123.456.789.012,34 123.456.789.012,34 123.456.789.012,34 123.456.789.012,34 


//---------------------------------------- COMPROBANTE -------------------------------------------------
//------No.Docto-----        Fecha                           FOB Total     Cotizacion          FOB Total
// TP    Numero        Cuota Vencto   Bem Troca/Uso             MEX                                PESOS
//------ ------------  ----- -------- ------------- ------------------ -------------- ------------------
//NF     321213213211    12  99/99/99 B.Cambio      123.456.789.012,34 1.234.567,8901 123.456.789.012,34

//-------------------------------------------- CANCELACION ----------------------------------------------
//                                                             Importe                           Importe 
//Comprobante      fecha    Banco                                  MEX         Cambio              PESOS   
//123 123456789012 99/99/99 123 12345678901234567890 123.456.789.012,34 1.234.567,8901 123.456.789.012,34


//------------------ SALDO ANTECIPOS ------------------------
//Moneda            Importe                          Importe 
//                     MEX        Cambio               PESOS   
//12345  123.456.789.012,34 1.234.567,8901 123.456.789.012,34


cQuery := " SELECT F1_FILIAL, F1_FORNECE, F1_LOJA, F1_DOC, F1_SERIE, F1_ESPECIE, F1_TPVENT, A2_COD, A2_NOME, F1_ESPECIE, D1_EMISSAO, F1_DTLANC, B1_CONTA, CT1_DESC01, D1_CONHEC, B5_TPORIG, " 
cQuery += " D1_QUANT,  D1_VUNIT, D1_TOTAL, F1_TXMOEDA, F1_MOEDA "
cQuery += " FROM "        
cQuery += RetSqlName("SF1") + " SF1 " 
cQuery += " LEFT JOIN "+RetSqlName("SA2")+ " ON A2_COD = F1_FORNECE AND A2_LOJA = F1_LOJA "
cQuery += " LEFT JOIN "+RetSqlName("SD1")+ " ON D1_FILIAL = F1_FILIAL AND D1_FORNECE = F1_FORNECE AND D1_LOJA    = F1_LOJA AND D1_DOC = F1_DOC AND D1_SERIE = F1_SERIE "
cQuery += " LEFT JOIN "+RetSqlName("SB5")+ " ON B5_FILIAL = F1_FILIAL AND B5_COD = D1_COD "
cQuery += " LEFT JOIN "+RetSqlName("SB1")+ " ON B1_FILIAL = D1_FILIAL AND B1_COD = D1_COD "
cQuery += " LEFT JOIN "+RetSqlName("CT1")+ " ON CT1_FILIAL = B1_FILIAL AND CT1_CONTA = B1_CONTA "
// cQuery += " LEFT JOIN "+RetSqlName("SE2")+ " ON E2_FILIAL = F1_FILIAL AND E2_PREFIXO = F1_SERIE AND E2_NUM = F1_DOC "
cQuery += " WHERE A2_TIPO = 'E' "
cQuery += "   AND (F1_ESPECIE = 'NF' OR F1_ESPECIE = 'NDP' OR F1_ESPECIE = 'NCI' OR F1_ESPECIE = 'NCP' OR F1_ESPECIE = 'NDI') "
cQuery += "   AND F1_DTLANC BETWEEN "+Dtos(MV_PAR01)+" AND "+Dtos(MV_PAR02)
//cQuery += "   AND E2_ORDPAGO <> '' "
cQuery += " ORDER BY 1,2,3,4,5"
cQuery := ChangeQuery(cQuery)     

DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)
TcSetField(cAliasQry,"D1_EMISSAO  ","D",TamSX3("D1_EMISSAO")[1],TamSX3("D1_EMISSAO")[2])
TcSetField(cAliasQry,"F1_DTLANC","D",TamSX3("F1_DTLANC")[1],TamSX3("F1_DTLANC")[2])
TcSetField(cAliasQry,"D1_QUANT","N",TamSX3("D1_QUANT")[1],TamSX3("D1_QUANT")[2])
TcSetField(cAliasQry,"D1_VUNIT","N",TamSX3("D1_VUNIT")[1],TamSX3("D1_VUNIT")[2])
TcSetField(cAliasQry,"D1_TOTAL","N",TamSX3("D1_TOTAL")[1],TamSX3("D1_TOTAL")[2])

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SetRegua(RecCount())      

While (cAliasQry)->(!Eof())

	If cChavNF <> '' .And. cChavNF <> (cAliasQry)->(F1_FILIAL+F1_FORNECE+F1_LOJA+F1_DOC+F1_SERIE)
		//TOTAL
		nLin:=CompRG1122 (nFilial,cFornece,cLoja,nDoc,nSerie,cEspecie,cTpvent,nLin)
		nLin:=CancRG1122 (nLin,nFilial,nSerie,nDoc)
		nLin:= 80
	EndIF
	If nLin > 55 //determina tamanho da linha
		Cabec(Titulo,"","",NomeProg,Tamanho,nTipo) 
		nLin := 8 
//		@nLin  ,00 PSAY "          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2"
//		nLin++
//		@nLin  ,00 PSAY "01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890"
//	    nLin++
		@nLin  ,00 PSAY cabec1
		@nLin+1,00 PSAY cabec2
		@nLin+2,00 PSAY (cAliasQry)->A2_COD + "  " + Posicione('SA2',1,xFilial('SA2')+(cAliasQry)->A2_COD,'A2_NOME')
		@nLin+5,00 PSAY cabec3
		@nLin+6,00 PSAY cabec4
		@nLin+7,00 PSAY cabec5
		nLin := nLin + 8
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o cancelamento pelo usuario...                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lAbortPrint
		@nLin,00 PSAY STR0022 //"*** CANCELADO PELO OPERADOR ***"  	
		Exit
	Endif 
	nTaxMoe := Iif(MV_PAR04 == 2,Iif((cAliasQry)->F1_TXMOEDA>0,(cAliasQry)->F1_TXMOEDA,RecMoeda((cAliasQry)->D1_EMISSAO,(cAliasQry)->F1_MOEDA)),RecMoeda(dDataBase,(cAliasQry)->F1_MOEDA))
	dDatMoe := Iif(MV_PAR04 == 1, dDataBase, (cAliasQry)->D1_EMISSAO) 
	nMoeda  := Iif(Empty(MV_PAR03),1,MV_PAR03)		
	@ nLin,000 PSay (cAliasQry)->F1_ESPECIE
	@ nLin,007 PSay (cAliasQry)->F1_DOC
	@ nLin,020 Psay (cAliasQry)->D1_EMISSAO
	@ nLin,029 Psay (cAliasQry)->F1_DTLANC
	@ nLin,038 Psay (cAliasQry)->B1_CONTA
	@ nLin,059 Psay (cAliasQry)->CT1_DESC01 
	@ nLin,100 Psay (cAliasQry)->D1_CONHEC	
	@ nLin,118 Psay iif((cAliasQry)->B5_TPORIG == 'F','FABRICADO',IIf((cAliasQry)->B5_TPORIG == 'R','REVENTA','OTROS'))	
	@ nLin,128 Psay Transform((cAliasQry)->D1_QUANT						,"@E 999,999,999.99")    
	@ nLin,142 Psay Transform(xMoeda((cAliasQry)->D1_VUNIT,(cAliasQry)->F1_MOEDA,nMoeda,dDatMoe,, nTaxMoe ) ,"@E 999,999,999,999.99")
	@ nLin,162 Psay Transform(xMoeda((cAliasQry)->D1_TOTAL,(cAliasQry)->F1_MOEDA,nMoeda,dDatMoe,, nTaxMoe )	,"@E 999,999,999,999.99")	
	@ nLin,181 Psay Transform((cAliasQry)->D1_VUNIT * nTaxMoe					,"@E 999,999,999,999.99")	
	@ nLin,200 Psay Transform((cAliasQry)->D1_TOTAL	* nTaxMoe					,"@E 999,999,999,999.99")  
	nLin++
	cChavNF := (cAliasQry)->F1_FILIAL+F1_FORNECE+F1_LOJA+F1_DOC+F1_SERIE	 
	nFilial := (cAliasQry)->F1_FILIAL
	cFornece:= (cAliasQry)->F1_FORNECE
	cLoja	:= (cAliasQry)->F1_LOJA
	nDoc	:= (cAliasQry)->F1_DOC
	nSerie	:= (cAliasQry)->F1_SERIE
	cEspecie:= (cAliasQry)->F1_ESPECIE
	cTpvent := (cAliasQry)->F1_TPVENT
	(cAliasQry)->(dbSkip())
EndDo 
If cChavNF <> '' 
	//TOTAL
	nLin:=CompRG1122 (nFilial,cFornece,cLoja,nDoc,nSerie,cEspecie,cTpvent,nLin)
	nLin:=CancRG1122 (nLin,nFilial,nSerie,nDoc)
EndIf	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return Nil

//========================================================================
// Monta comprovantes
//========================================================================
Static Function CompRG1122 (nFilial,cFornece,cLoja,nDoc,nSerie,cEspecie,cTpvent,nLin)
Local cCab01
Local cCab02
local cCab03
local cCab04
//                                                                                                    1         1         1         1         1         1         1         1         1         1         2         2         2
//                 1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2"
//       01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890"
cCab01:= STR0010 //"---------------------------------------- COMPROBANTE -------------------------------------------------"
cCab02:= STR0011 //"------No.Docto-----        Fecha                           FOB Total     Cotizacion          FOB Total"
cCab03:= STR0012 //" TP    Numero        Cuota Vencto   Bem Troca/Uso             MEX                                PESOS"
cCab04:= STR0013 //"------ ------------  ----- -------- ------------- ------------------ -------------- ------------------"
				 //"NF     321213213211    12  99/99/99 B.Cambio      123.456.789.012,34 1.234.567,8901 123.456.789.012,34"

@nLin+1,00 PSAY cCab01
@nLin+2,00 PSAY cCab02
@nLin+3,00 PSAY cCab03
@nLin+4,00 PSAY cCab04
nLin := nLin + 5

dbselectarea("SE2")
Dbsetorder(6)
dbSeek(xFilial('SE2')+cFornece+cLoja+nSerie+nDoc)
while SE2->(!EOF())	.and. SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM) == xFilial('SE2')+cFornece+cLoja+nSerie+nDoc
	If nLin > 55 //determina tamanho da linha
		Cabec(Titulo,"","",NomeProg,Tamanho,nTipo) 
		nLin := 8 
		@nLin+1,00 PSAY cCab01
		@nLin+2,00 PSAY cCab02
		@nLin+3,00 PSAY cCab03
		@nLin+4,00 PSAY cCab04
		nLin := nLin + 5
	Endif 
	nMoeda  := Iif(Empty(MV_PAR03),1,MV_PAR03)	
	dDatMoe := Iif(MV_PAR04 == 1, dDataBase, SE2->E2_EMIS1) 
	nTaxMoe := Iif(MV_PAR04 == 2,Iif(SE2->E2_TXMOEDA>0,SE2->E2_TXMOEDA,RecMoeda(SE2->E2_EMIS1,SE2->E2_MOEDA)),RecMoeda(dDatMoe,nMoeda))
	@ nLin,000 PSay cEspecie
	@ nLin,007 PSay nDoc
	@ nLin,023 Psay SE2->E2_PARCELA
	@ nLin,027 Psay SE2->E2_VENCTO
	@ nLin,036 Psay cTpvent
	@ nLin,050 Psay Transform(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,nMoeda,dDatMoe,, nTaxMoe ) ,"@E 999,999,999,999.99")    
	@ nLin,069 Psay Transform(nTaxMoe														,"@E 9,999,999.9999")    
	@ nLin,084 Psay Transform(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,nMoeda,dDatMoe,, nTaxMoe ) * nTaxMoe,"@E 999,999,999,999.99")    
	nLin++
	SE2->(dbskip())
EndDo 
Return nLin

//========================================================================
// Monta Cancelamentos
//========================================================================
Static Function CancRG1122 (nLin,cFilF1,cSerie,cDoc)
Local cabec1
Local cabec2
Local cabec3
Local cabec4
Local Lindet
Local cQry		:= GetNextAlias()
Local aSldPA	:= {}
Local nMoeda	:= Iif(Empty(MV_PAR03),1,MV_PAR03)
Local dDataMoe	:= dDataBase
Local nTaxMoe 	:= 0
Local nMoedaSEK:= 0

cabec1:=STR0014 //"-------------------------------------------- CANCELACION ----------------------------------------------"
Cabec2:=STR0015 //"                                                             Importe                           Importe "
cabec3:=STR0016 //"Comprobante      Fecha    Banco                                  MEX         Cambio              PESOS "
cabec4:=STR0017 //"--- ------------ -------- ------------------------ ------------------ -------------- ------------------"
Lindet:=		  "123 123456789012 99/99/99 123 12345678901234567890 123.456.789.012,34 1.234.567,8901 123.456.789.012,34"

@nLin+1,00 PSAY cabec1
@nLin+2,00 PSAY cabec2
@nLin+3,00 PSAY cabec3
@nLin+4,00 PSAY cabec4
nLin += 5

BEGINSQL Alias cQry
	SELECT 
		SEK.EK_ORDPAGO, SEK.EK_NUM, SEK.EK_VALOR, SEK.EK_TIPODOC, SEK.EK_TIPO,SEK.EK_EMISSAO,
		SEK.EK_MOEDA, SEK.EK_TXMOE02, SEK.EK_TXMOE03, SEK.EK_TXMOE04, SEK.EK_TXMOE05,
		SEK.EK_BANCO, SEK.EK_AGENCIA, SEK.EK_CONTA
	FROM 
		%Table:SEK% SEK
	WHERE 
		(SEK.EK_TIPODOC = %Exp:'CP'% OR SEK.EK_TIPODOC = %Exp:'PA'% OR SEK.EK_TIPO = %Exp:'PA'%) AND 
		SEK.%NotDel% AND
	 	SEK.EK_ORDPAGO IN 
	 		(
	 		SELECT 
	 			DISTINCT SE2.E2_ORDPAGO	
	 		FROM 
	 			%Table:SE2% SE2 
	 		WHERE 
	 			SE2.E2_FILIAL = %Exp:cFilF1% AND 
	 			SE2.E2_PREFIXO = %Exp:PadR(cSerie,TamSX3("E2_PREFIXO")[1])% AND 
	 			SE2.E2_NUM = %Exp:PadR(cDoc,TamSX3("E2_NUM")[1])% AND 
	 			SE2.E2_ORDPAGO <> %Exp:''% AND 
	 			SE2.E2_BAIXA <> %Exp:''% AND 
	 			SE2.%NotDel%
	 		)
EndSQL   

While !(cQry)->(Eof())

   nMoedaSEK := IIf((cQry)->EK_MOEDA == "1",1,(cQry)->&("EK_TXMOE0"+AllTrim((cQry)->EK_MOEDA)))
	dDatMoe := Iif(MV_PAR04 == 1, dDataBase, StoD((cQry)->EK_EMISSAO))
	nTaxMoe := Iif(MV_PAR04 == 2,Iif(nMoedaSEK > 0,nMoedaSEK,RecMoeda((cQry)->EK_EMISSAO,(cQry)->EK_MOEDA)),RecMoeda(dDatMoe,nMoeda))

	If (cQry)->EK_TIPODOC $ MVPAGANT .And. (cQry)->EK_TIPO $ MVPAGANT
		aAdd(aSldPA,{AllTrim(STR(nMoeda)),xMoeda((cQry)->EK_VALOR,Val((cQry)->EK_MOEDA),nMoeda,dDatMoe,, nTaxMoe),nTaxMoe,xMoeda((cQry)->EK_VALOR,Val((cQry)->EK_MOEDA),nMoeda,dDatMoe,, nTaxMoe)*nTaxMoe})
		(cQry)->(dbSkip())
		Loop
	Else
		aAdd(aSldPA,{,,,})		
	EndIf

	@nLin,000 PSAY IIf((cQry)->EK_TIPO $ MVPAGANT, "PA", "OP")
	@nLin,004 PSAY (cQry)->EK_ORDPAGO
	@nLin,017 PSAY StoD((cQry)->EK_EMISSAO)
	@nLin,026 PSAY (cQry)->EK_BANCO + " " + Posicione("SA6",1,xFilial("SA6")+(cQry)->(EK_BANCO+EK_AGENCIA+EK_CONTA),"A6_NREDUZ")
	@nLin,051 PSAY Transform(xMoeda((cQry)->EK_VALOR,Val((cQry)->EK_MOEDA),nMoeda,dDatMoe,, nTaxMoe),"@E 999,999,999,999.99")
	@nLin,070 PSAY Transform(nTaxMoe,"@E 9,999,999.9999")
	@nLin,085 PSAY Transform(xMoeda((cQry)->EK_VALOR,Val((cQry)->EK_MOEDA),nMoeda,dDatMoe,, nTaxMoe)*nTaxMoe,"@E 999,999,999,999.99")
   nLin++
	(cQry)->(dbSkip())
EndDo

(cQry)->(DbCloseArea())

nLin := SaldRG1122(nLin,aSldPA)

Return nLin

//========================================================================
// Monta Saldo Antecipos
//========================================================================
Static Function SaldRG1122 (nLin,aInfo)
Local cabec1
Local cabec2
Local cabec3
Local cabec4
Local nX	:= 0

cabec1:=STR0018 //"------------------ SALDO ANTECIPOS ------------------------"
cabec2:=STR0019 //"Moneda            Importe                          Importe "
cabec3:=STR0020 //"                     MEX        Cambio               PESOS "
cabec4:=STR0021 //"------ ------------------ -------------- ------------------"
//lindet:="12345  123.456.789.012,34 1.234.567,8901 123.456.789.012,34"

@nLin+1,00 PSAY cabec1
@nLin+2,00 PSAY cabec2
@nLin+3,00 PSAY cabec3
@nLin+4,00 PSAY cabec4
nLin += 5

For nX := 1 To Len(aInfo)
	@nLin,000 PSAY aInfo[nX][1]
	@nLin,007 PSAY Transform(aInfo[nX][2],"@E 999,999,999,999.99")
	@nLin,026 PSAY Transform(aInfo[nX][3],"@E 9,999,999.9999")
	@nLin,041 PSAY Transform(aInfo[nX][4],"@E 999,999,999,999.99")
	nLin++
Next nX

nLin := nLin + 8

Return nLin