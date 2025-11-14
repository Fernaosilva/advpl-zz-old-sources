#include "protheus.ch"
#include "tbiConn.ch"
#include "topconn.ch"
#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFIN35 ³ Autor ³ Alex Borges da Silva  ³ Data ³ 02/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa que efetua baixa de títulos a pagar de borderô    ³±±     
±±º          ³ em moeda estrangeira.	                         		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padrao para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN - CONTAS A PAGAR                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³09/12/14³Chamado 311185. Correção para retornar o nome do ³±±
±±³            ³        ³banco.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³09/12/14³Chamado 311185. Correção para retornar o nome do ³±±
±±³            ³        ³banco.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³09/01/14³Chamado 312695. Estava imprimindo apenas 1 regis-³±±
±±³            ³        ³-ro no relatório.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User function ALUFIN35

cPerg := "ALUFIN35"

AJUSTASX1(cPerg)
If pergunte(cPerg,.T.)
	Processa({||ExportDados()}, "Exportando Dados..." )

EndIf

Return

Static Function ExportDados


cQuery := " SELECT E2_A_PREIC, " 
cQuery += "        (CASE WHEN E2_SALDO > 0 THEN 'EM ABERTO' ELSE 'PAGO' END) STATUS, "
cQuery += "        E2_NOMFOR, "
cQuery += "        (CASE "
cQuery += "    			WHEN E2_A_TPIMP = 'M' THEN 'MATERIA PRIMA' "
cQuery += "  			WHEN E2_A_TPIMP = 'C' THEN 'MATERIAL CONSUMO' "
cQuery += "    			WHEN E2_A_TPIMP = 'A' THEN 'ATIVO FIXO' "
cQuery += "    			WHEN E2_A_TPIMP = 'S' THEN 'SERVICO' "	   
cQuery += "    			ELSE 'OUTROS' "
cQuery += "  	   END) PRODUTO , "
cQuery += "        E2_PREFIXO, "
cQuery += "        E2_NUM, "
cQuery += "        E2_PARCELA, "
cQuery += "        E2_TIPO, "
cQuery += "        E2_VENCTO, "
cQuery += "        E2_X_MODOP, "
cQuery += "        E2_MOEDA, "
cQuery += "        E2_VALOR, "
cQuery += "        E2_A_DTFEC, "
cQuery += "        E2_BAIXA, "
cQuery += "        E2_A_DTCRE, "
cQuery += "        E2_BCOPAG, "
cQuery += "        E2_A_TXCAM, "
cQuery += "        E2_VLCRUZ, " 
cQuery += "        E2_A_MODCA " 
cQuery += "   FROM "+RetSqlName("SE2")
cQuery += "  WHERE E2_FILIAL = '"+xFilial("SE2")+"'
cQuery += "    AND E2_BAIXA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'
cQuery += "    AND E2_VENCTO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'
cQuery += "    AND E2_FORNECE BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'
cQuery += "    AND E2_A_PREIC BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' 
cQuery += "    AND E2_NUM BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"'
cQuery += "    AND E2_MOEDA > 1 "
cQuery += "    AND E2_TIPO <> 'PA' "
cQuery += "    AND D_E_L_E_T_ = '' "

cQuery := ChangeQuery(cQuery)

If Select("TMX") > 0
	TMX->(dbCloseArea())
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TMX", .F., .T.)  

aDadosXls := {}
dbSelectArea("TMX")
While !Eof() 
    // Busca o número das Invoices pelo número do Processo	
	cInvoices := ""
 	cInvoices := u_BusInvoi(TMX->E2_A_PREIC)
	
	cMoeda := ALLTRIM(GETMV("MV_SIMB"+cValToChar(TMX->E2_MOEDA)))
	
   	cDataVencimento := SUBSTR(TMX->E2_VENCTO,7,2)  + "/" + SUBSTR(TMX->E2_VENCTO,5,2)  + "/" + SUBSTR(TMX->E2_VENCTO,1,4)
	cDataFechamento := SUBSTR(TMX->E2_A_DTFEC,7,2) + "/" + SUBSTR(TMX->E2_A_DTFEC,5,2) + "/" + SUBSTR(TMX->E2_A_DTFEC,1,4)
	cDataBaixa      := SUBSTR(TMX->E2_BAIXA,7,2)   + "/" + SUBSTR(TMX->E2_BAIXA,5,2)   + "/" + SUBSTR(TMX->E2_BAIXA,1,4) 
	cDataCredito    := SUBSTR(TMX->E2_A_DTCRE,7,2) + "/" + SUBSTR(TMX->E2_A_DTCRE,5,2) + "/" + SUBSTR(TMX->E2_A_DTCRE,1,4)
	
	//cNomBanco := ALLTRIM(Posicione("SA6",1,xFilial("SA6")+TMX->E2_BCOPAG,"A6_NREDUZ"))  // Alex Borges  - 09/12/14 - Chamado 311185
	cQuery1 := "SELECT A6_NREDUZ "
	cQuery1 += "  FROM "+RetSqlName("SA6")
	cQuery1 += " WHERE A6_FILIAL = '"+xFilial("SE2")+"' "
	cQuery1 += "   AND A6_COD    = '"+TMX->E2_BCOPAG+"' "
	cQuery1 += "   AND A6_BLOCKED = '2' "
	cQuery1 += "   AND D_E_L_E_T_ <> '*' "
	cQuery1 += "   AND ROWNUM = 1 "

	cQuery1 := ChangeQuery(cQuery1)

	If Select("TMPSA6") > 0
		TMPSA6->(dbCloseArea())
	EndIf
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery1), "TMPSA6", .F., .T.)
	
	dbSelectArea("TMPSA6")
	While !Eof() 
		cNomBanco := TMPSA6->A6_NREDUZ
		TMPSA6->(dbSkip())
	EndDo
	
	dbSelectArea("TMX") //Alex Borges - 09/01/14 - Chamado 312695
	
	ProcRegua(1)
	Aadd(aDadosXls , {TMX->E2_A_PREIC,       TMX->STATUS,         TMX->E2_PREFIXO,;
	                  TMX->E2_NUM,           TMX->E2_PARCELA,     TMX->E2_TIPO,;	
	                  TMX->E2_NOMFOR, ;
	                  TMX->PRODUTO,          cInvoices,           cDatavencimento, ;
	                  TMX->E2_X_MODOP,       cMoeda ,             Transform(TMX->E2_VALOR, "@E 9,999,999.99999") , ;
	                  cDataFechamento,       cDataBaixa,          cDataCredito, ;
	                  cNomBanco,             TMX->E2_A_TXCAM,     Transform(TMX->E2_A_TXCAM*TMX->E2_VALOR, "@E 9,999,999.99999"), ;
	                  TMX->E2_A_MODCA})
	
	TMX->(DbSkip())
EndDo 


If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf

_aCabec := {}	
_aCabec := { "NUM PROCESSO" ,      "STATUS" ,      "PREFIXO", ;
			 "NUM TIT",            "PARCELA",      "TIPO",;
             "FORNECEDOR" ,  ; 
             "PRODUTO" ,           "INVOICES" ,    "VENCIMENTO" ,  ;
             "MODALIDADE PGTO" ,   "MOEDA",  	   "VALOR EM ME",  ;
             "DATA FECHAMENTO",    "DATA DEBITO",  "DATA CREDITO", ;
             "BANCO",              "TAXA CAMBIO",  "VALOR EM R$",  ;
             "MODALIDADE" }

DlgToExcel({ { "ARRAY" , , _aCabec , aDadosXls } })


Return


Static Function AJUSTASX1(_cPerg)

//Cria as Perguntas no SX1
PutSX1(_cPerg,"01","Data Débito De:"        ,"","","MV_CH1" ,"D",08,0,0,"G","","","",,"MV_PAR01","","","","","","","","","","","","","","","","","")
PutSX1(_cPerg,"02","Data Débito Ate:"       ,"","","MV_CH2" ,"D",08,0,0,"G","NaoVazio()","","",,"MV_PAR02","","","","","","","","","","","","","","","","","")
PutSX1(_cPerg,"03","Data Vencimento De:"    ,"","","MV_CH3" ,"D",08,0,0,"G","","","",,"MV_PAR03","","","","","","","","","","","","","","","","","")
PutSX1(_cPerg,"04","Data Vencimento Ate:"   ,"","","MV_CH4" ,"D",08,0,0,"G","NaoVazio()","","",,"MV_PAR04","","","","","","","","","","","","","","","","","")
PutSx1(_cPerg,"05","Fornecedor De:"         ,"","","MV_CH5" ,"C",06,0,0,"G",""	        ,"SA2","","","MV_PAR05","","","","","","","","","","","","","","","","","")
PutSx1(_cPerg,"06","Fornecedor Ate:"        ,"","","MV_CH6" ,"C",06,0,0,"G","NaoVazio()"	,"SA2","","","MV_PAR06","","","","","","","","","","","","","","","","","")
PutSX1(_cPerg,"07","Num Processo De:"       ,"","","MV_CH7" ,"C",17,0,0,"G","","","",,"MV_PAR07","","","","","","","","","","","","","","","","","")
PutSX1(_cPerg,"08","Num Processo Ate:"      ,"","","MV_CH8" ,"C",17,0,0,"G","NaoVazio()","","",,"MV_PAR08","","","","","","","","","","","","","","","","","")
PutSX1(_cPerg,"09","Num Titulo De:"         ,"","","MV_CH9" ,"C",09,0,0,"G","","","",,"MV_PAR09","","","","","","","","","","","","","","","","","")
PutSX1(_cPerg,"10","Num Titulo Ate:"        ,"","","MV_CH10","C",09,0,0,"G","NaoVazio()","","",,"MV_PAR10","","","","","","","","","","","","","","","","","")

Return  


User Function BusInvoi(cProcess)

cString := ""

dbSelectArea("SW9")
dBsetOrder(3)
If dBseek(xFilial("SW9")+cProcess)
	While !Eof() .AND. SW9->W9_HAWB = cProcess
		If !(SW9->W9_INVOICE $ cString)
			cString+= IIF(Empty(cString),ALLTRIM(SW9->W9_INVOICE),"/"+ALLTRIM(SW9->W9_INVOICE))  
		EndIf
		SW9->(dbSkip())
	EndDo
EndIF
dbSelectArea("TMX")

Return cString


