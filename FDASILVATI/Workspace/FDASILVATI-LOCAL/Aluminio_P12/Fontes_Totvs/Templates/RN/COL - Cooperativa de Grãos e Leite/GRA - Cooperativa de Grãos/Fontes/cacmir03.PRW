#include "Protheus.ch"
#include "TopConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CACMIR03 ³ Autor ³MARCO AURELIO (TRT005) ³ Data ³ 25/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao do Extrato da Entrada                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cooperativa de Graos e Leite                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CACMIR03()

CHKTEMPLATE("COL")

aOrd        := {}
cDesc1      := "Este programa tem como objetivo imprimir o "
cDesc2      := "Extrato de Entradas de Graos"
cDesc3      := "de acordo com os parametros informados pelo usuario."
cPict       := ""
lEnd        := .F.
lAbortPrint := .F.
limite      := 80
tamanho     := "P"
nomeprog    := "CACMIR03"
nTipo       := 18  //18 - NORMAL   15 - COMPRIMIDO
aReturn     := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
nLastKey    := 0
Titulo      := "Extrato da Entrada de Graos"
nLin        := 80
cbtxt       := Space(10)
cbcont      := 00
CONTFL      := 01
m_pag       := 01
imprime     := .T.
cPerg       := "CAMR03"
wnrel       := Cperg  // Coloque aqui o nome do arquivo usado para impressao em disco
Cabec1      := ""
Cabec2      := ""
cString     := "LBT"

dbSelectArea(cString)
dbSetOrder(1)

AjustaSX1(cPerg)

if !Pergunte(cPerg,.t.)
	Return
Endif

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

Processa({|| RptProc("Aguarde, Selecionando Dados...")})
return

/*
Função RPTPROC   -- apenas para usar barra de progressão na rotina de impressão
*/

Static function RptProc
local cQuery
cQuery := "SELECT"
cQuery += " LBT_FORNEC, LBT_LOJA, LBT_PROPRI, LBT_DATA,  LBT_HORA, LBT_QTDTOT,  LBT_UMIDAD, LBT_DESCUM,"
cQuery += " LBT_TRANSP, LBT_PLACA, LBT_CIDADE, LBT_ESTADO, LBT_KGTRIG, LBT_TRIGUI, LBT_PH, "
cQuery += " LBT_SECAGE, LBT_IMPURE, LBT_AVARIA, LBT_OUTROS, LBT_NFFORN, LBT_QTDREA"
cQuery += " ,LBT_ROMANE,LBT_STATUS,LBT_PRODUT,LBT_TIPOGR,LBT_CODOP,LBT_DESCAR,LBT_PDESCA,LBT_QTDDES,LBT_GRAOS"
cQuery += " FROM "
cQuery += " " + RetSqlName("LBT") + " LBT"
cQuery += " WHERE"
cQuery += " LBT.D_E_L_E_T_ <> '*' AND "
cQuery += " LBT_FILIAL = '" + XFILIAL("LBT") + "' "
cQuery += "  AND LBT_DATA BETWEEN  '" +Dtos(mv_par01)+ "' AND '" +Dtos(mv_par02) + "' "
IF AllTrim(MV_PAR03) <> ""
	cQuery += " AND LBT_FORNEC = '" + AllTrim(MV_PAR03) + "'"
Endif
IF AllTrim(MV_PAR03) <> "" .AND. AllTrim(MV_PAR04) <> ""
	cQuery += " AND LBT_LOJA = '" + ALLTRIM(MV_PAR04) + "'"
Endif
cQuery += " AND LBT_STATUS IN ('EA','EN','RM','CF')"
cQuery += " ORDER BY"
cQuery += "  LBT_FORNEC,LBT_LOJA,LBT_DATA,LBT_NFFORN"
TCQUERY cQuery ALIAS RQRY NEW
DbGoTop()

// cQuery += " LBT.LBT_NFFORN <> ' ' AND " 

cForn :=  cLoja := ""
nTotSec := 0 // Total de secagem
nTotLiq := 0 // Total de liquido
nTotBrut:= 0 // Total de bruto
nQTDDES:= 0 // Total de descarte
nQtdGRA:= 0 // Total de grãos aptos
nRmn   := 0 // número de romaneios por página (máximo três (3)

WHILE !EOF()
	
	IF nLin > 55 .or. cForn+cLoja <> RQRY->LBT_FORNEC+RQRY->LBT_LOJA .or. nRmn > 2
		
		cNomFor:=POSICIONE("SA2",1,xFilial("SA2")+RQRY->LBT_FORNEC+RQRY->LBT_LOJA,"A2_NOME")	//C	40		Nom Produtor	@!
		cabec1:="Cod.   Lj   Nome Fornecedor                Propriedade"
		cabec2:=RQRY->LBT_FORNEC+space(2)+RQRY->LBT_LOJA+space(2)+SubStr(cNomFor,1,32)+space(2)+SubStr(RQRY->LBT_PROPRIE,1,30)
		cForn := RQRY->LBT_FORNEC   ; cLoja := RQRY->LBT_LOJA
		
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	endif
	
	nRmn++
	@nLin,00 PSay "Romaneio St Produto         Descricao                 Grupo do Grao"
	//                       1         2         3         4         5         6         7
	//             01234567890123456789012345678901234567890123456789012345678901234567890123456789
	//             XXXXXXXX XX XXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXX XXXX/XXXXXXXXXXXXXXXXXXX
	nLin ++
	@ nLin,00 PSAY RQRY->LBT_ROMANE
	@ nLin,09 PSAY RQRY->LBT_STATUS
	@ nLin,12 PSAY RQRY->LBT_PRODUT
	@ nLin,28 PSAY Left(POSICIONE("SB1",1,xFilial("SB1")+RQRY->LBT_PRODUT,"B1_DESC"),25)
	@ nLin,54 PSay RQRY->LBT_TIPOGR+"/"+Left(POSICIONE("SBM",1,xFilial("SBM")+RQRY->LBT_TIPOGR,"BM_DESC"),19)
	nLin ++
	nLin++
	
	@ nLin,00 PSAY "Transportador                            Placa    Cidade               Estado"
	nLin ++
	@ nLin,00 PSAY alltrim(RQRY->LBT_TRANSP)
	@ nLin,41 PSAY alltrim(RQRY->LBT_PLACA)
	@ nLin,50 PSAY alltrim(RQRY->LBT_CIDADE)
	@ nLin,72 PSAY alltrim(RQRY->LBT_ESTADO)
	nLin++
	nLin++
	@ nLin,00 PSAY "Operação"
	@ nLin,30 PSAY "Nf Forn."
	@ nLin,42 PSAY "Data     Hora"
	@ nLin,65 PSAY "Peso Bruto"
	nLin++
	//              XXXXXX/XXXXXXXXXXXXXXXXXXXX
	//                        1         2
	//              01234567890123456789012345678
	@ nLin,00 PSAY RQRY->LBT_CODOP
	@ nLin,06 PSAY "/"
	@ nLin,07 PSAY POSICIONE("SF4",1,xFilial("SF4")+RQRY->LBT_CODOP,"F4_TEXTO")
	//
	@ nLin,30 PSAY RQRY->LBT_NFFORN
	cData:=SUBSTR(RQRY->LBT_DATA,7,2)+"/"+SUBSTR(RQRY->LBT_DATA,5,2)+"/"+SUBSTR(RQRY->LBT_DATA,3,2)
	@ nLin,42 PSAY cData
	@ nLin,52 PSAY RQRY->LBT_HORA
	@ nLin,60 PSAY TRANSFORM(RQRY->LBT_QTDTOT,"@E 999,999,999,999")	//N	12	3	Peso Total	@E 999,999,999.999
	nLin++
	nLin++
	@ nLin,00 PSAY "Umidade e (%)"
	@ nLin,17 PSAY "Secagem"
	@ nLin,27 PSAY "Impureza"
	@ nLin,38 PSAY "Avaria"
	@ nLin,48 PSAY "Outros"
	@ nLin,65 PSAY "Peso Liquido"
	nLin++
	@ nLin,00 PSAY TRANSFORM(RQRY->LBT_UMIDAD,"@E 99.99")		//C	5	0	Umidade (%)	@E 99.99
	@ nLin,07 PSAY TRANSFORM(RQRY->LBT_DESCUM,"@E 99.99")		//N	5	2	Um Desconto	@E 99.99
	@ nLin,15 PSAY TRANSFORM((RQRY->LBT_SECAGE/60)*RQRY->LBT_QTDREA,"@E 99,999.99")	//N	7	4	Secagem	@E 999.9999
	@ nLin,28 PSAY TRANSFORM(RQRY->LBT_IMPURE,"@E 99.99")		//N	5	2	Impureza	@E 99.99
	@ nLin,38 PSAY TRANSFORM(RQRY->LBT_AVARIA,"@! 99.99")		//N	5	2	Avariados	@! 99.99
	@ nLin,48 PSAY TRANSFORM(RQRY->LBT_OUTROS,"@E 99.99")		//N	5	2	OutrosDescon	@E 99.99
	@ nLin,60 PSAY TRANSFORM(RQRY->LBT_QTDREA,"@E 999,999,999,999")	//N	12	3	Qtd Real	@E 999,999,999.999
	nLin++
	
	If !Empty(RQRY->LBT_DESCAR)
		nLin++
		@ nLin,00 PSAY "Cod. Descarte    Descricao                  % Desc   Qtde Descart    Graos Aptos "
		//              XXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXX  99.999  9.999.999.999  9.999.999.999
		//                        1         2         3         4         5         6         7         8
		//              012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		//
		nLin++
		@ nLin,00 PSAY RQRY->LBT_DESCAR
		@ nLin,17 PSAY Left(POSICIONE("SB1",1,xFilial("SB1")+RQRY->LBT_DESCAR,"B1_DESC"),25)
		@ nLin,44 PSAY TRANSFORM(RQRY->LBT_PDESCA,"@E 99.999")
		@ nLin,52 PSAY TRANSFORM(RQRY->LBT_QTDDES,"@E 9,999,999,999")
		@ nLin,67 PSAY TRANSFORM(RQRY->LBT_GRAOS,"@E 9,999,999,999")
		nLin++
		
		If SB1->B1_TRIGO == "S"
			nLin++
			@ nLin,00 PSAY "Indice PH"
			
			If !Empty(RQRY->LBT_TRIGUI)
				@ nLin,15 PSAY "(%) de Triguilho 		    Qtde Descarte (KG)"
			EndIf
			nLin++
			
			@ nLin,00 PSAY TRANSFORM(RQRY->LBT_PH,"@! 99.999")
			
			If !Empty(RQRY->LBT_TRIGUI)
				@ nLin,26 PSAY TRANSFORM(RQRY->LBT_TRIGUI,"@E 99.99")
				@ nLin,39 PSAY TRANSFORM(RQRY->LBT_KGTRIG,"@E 999,999,999,999")
			EndIf
			nLin++
			
		EndIf
		
	EndIf

	@ nLin,00 PSAY REPLICATE("_",80)
	nLin++
	nLin++
	nTotSec += ROUND((RQRY->LBT_SECAGE/60)*RQRY->LBT_QTDREA,2)
	nTotLiq += ROUND(RQRY->LBT_QTDREA,2)
	nTotBrut+= ROUND(RQRY->LBT_QTDTOT,3)
	nQTDDES += ROUND(RQRY->LBT_QTDDES,0)
	nQtdGRA += ROUND(RQRY->LBT_GRAOS,0)
	
	DBSKIP()
	
ENDDO
If (nTotSec+nTotBrut+nTotLiq+nQtdDes+nQtdGra) >0
	@ nLin,00 PSAY "Totais"
	@ nLin,17 PSAY "Secagem"
	@ nLin,40 PSAY "Peso Bruto"
	@ nLin,65 PSAY "Peso Liquido"
	nLin++
	@ nLin,10 PSAY nTotSec PICTURE "@E 999,999,999.99"
	@ nLin,35 PSAY nTotBrut PICTURE "@E 999,999,999,999"
	@ nLin,62 PSAY nTotLiq PICTURE "@E 999,999,999,999"
	If nQTDDES <> 0 .Or. nQtdGRA <> 0
		nLin++
		nLin++
		@ nLin,38 PSAY "Qtd Descarte"
		@ nLin,66 PSAY "Graos Aptos"
		nLin++
		@ nLin,37 PSAY TRANSFORM(nQTDDES,"@E 9,999,999,999")
		@ nLin,64 PSAY TRANSFORM(nQtdGRA,"@E 9,999,999,999")
	EndIf
EndIf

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

DbSelectArea("RQRY")
DbCloseArea()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1     ºAutor  ³                  º Data ³           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criacao do grupo de perguntas ref. a este relatorio no SX1  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ COL_GRA                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1(cPerg)

Local aArea	   := GetArea()
Local aHelpP01	:= {}
Local aHelpE01	:= {}
Local aHelpS01	:= {}
Local aHelpP02	:= {}
Local aHelpE02	:= {}
Local aHelpS02	:= {}
Local aHelpP03	:= {}
Local aHelpE03	:= {}
Local aHelpS03	:= {}
Local aHelpP04	:= {}
Local aHelpE04	:= {}
Local aHelpS04	:= {}
Local nTamSX1   := Len(SX1->X1_GRUPO)

dbSelectArea("SX1")
dbSetOrder(1)
If MsSeek(PADR(cPerg,nTamSX1)+"01") .And. Upper(Trim(X1_VAR01)) == "MV_PAR1"
	While !Eof() .And. Trim(X1_GRUPO) == cPerg
		RecLock("SX1",.F.)
		dbDelete()
		MsUnLock()
		dbSkip()
	EndDo		
EndIf

/*-----------------------MV_PAR01--------------------------*/
PutSx1(	cPerg,"01","Data Inicial ?","¿Fecha Inicial ?","Initial date ?","mv_ch1",;
		"D",8,0,0,"G","NaoVazio()","","","","mv_par01","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

Aadd( aHelpP01, "Informe a data inicial para a filtragem " )
Aadd( aHelpP01, "dos dados.	                             " )

Aadd( aHelpE01, "Enter initial date to filter data.      " )

Aadd( aHelpS01, "Informe la fecha inicial para filtrado  " )
Aadd( aHelpS01, "de los datos.	                         " )

PutSX1Help("P."+cPerg+"01.",aHelpP01,aHelpE01,aHelpS01)

/*-----------------------MV_PAR02--------------------------*/
PutSx1(	cPerg,"02","Data Final ?","¿Fecha Final ?","Final date ?","mv_ch2",;
		"D",8,0,0,"G","NaoVazio()","","","","mv_par02","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

Aadd( aHelpP02, "Informe a data final para a filtragem   " )
Aadd( aHelpP02, "dos dados.	                             " )

Aadd( aHelpE02, "Enter final date to filter data.        " )

Aadd( aHelpS02, "Informe la fecha final para filtrado    " )
Aadd( aHelpS02, "de los datos.	                         " )

PutSX1Help("P."+cPerg+"02.",aHelpP02,aHelpE02,aHelpS02)

/*-----------------------MV_PAR03--------------------------*/
PutSx1(	cPerg,"03","Fornecedor ?","¿Proveedor ?","Supplier ?","mv_ch3",;
		"C",TamSx3("A2_COD")[1],0,0,"G","","LBT","","","mv_par03","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

Aadd( aHelpP03, "Informe o Fornecedor a ser considerado  " )
Aadd( aHelpP03, "na selecao dos dados ou deixe em branco " )
Aadd( aHelpP03, "para todos.                             " )

Aadd( aHelpE03, "Enter supplier to add when selecting    " )
Aadd( aHelpE03, "data or leave blank for all.            " )

Aadd( aHelpS03, "Informe el proveedor que se considerara " )
Aadd( aHelpS03, "en la seleccion de datos o deje en      " )
Aadd( aHelpS03, "blanco para todos.                      " )

PutSX1Help("P."+cPerg+"03.",aHelpP03,aHelpE03,aHelpS03)

/*-----------------------MV_PAR04--------------------------*/
PutSx1(	cPerg,"04","Loja ?","¿Tienda ?","Unit ?","mv_ch4",;
		"C",TamSx3("A2_LOJA")[1],0,0,"G","","","","","mv_par04","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

Aadd( aHelpP04, "Informe a Loja a ser considerada na     " )
Aadd( aHelpP04, "selecao dos dados ou deixe em branco    " )
Aadd( aHelpP04, "para todas.                             " )

Aadd( aHelpE04, "Enter unit or leave blank for all.      " )

Aadd( aHelpS04, "Informe la tienda que se considerara en " )
Aadd( aHelpS04, "la seleccion de datos o deje en blanco  " )
Aadd( aHelpS04, "para todas.                             " )

PutSX1Help("P."+cPerg+"04.",aHelpP04,aHelpE04,aHelpS04)

RestArea(aArea)
Return
