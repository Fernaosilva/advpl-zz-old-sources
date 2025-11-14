#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

User Function AGEFP01C()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AGEFP01  ³ Autor ³ PRIMA - Paulo Melo    ³ Data ³18/04/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta Consumo Mensal                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PRIMA                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
// 1.Alteracao
// 18/06.2004 - Inclusão da Quantidade por período
// 18/06/2004 - Alterações no Layout do Relatorio para

// PRIMA 20181015 ALTERADO D3_CF PARA RE0 / RE1 

ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


// 04/11/2003 11:20 Implementacao do tratamento de GRUPO
// 17/05/2004
// 18/05/2004



cSB1UseCodigo	:= "INABXXN10005X8"

cSD1Usa						 := "Nao"			// Verifica se quer Considerar entradas por compra
aSD1Usa := {"Sim","Nao"}

cEmpresa := "NITERE_P"
aEmpresa := {"NITERE_F","NITERE_P"}
cExibeTerceiro := "Nao"
aExibeTerceiro := {"Sim","Nao"}

cExporta := "Nao"
aExporta := {"Sim","Nao"}

cSB2SB9  := "FECHAMENTO"//MLS          19/11/04
aSB2SB9  := {"ATUAL","FECHAMENTO"}//MLS  19/11/04


_cNomeCampo		    := ""
aAGE1Campos		    := {}
_dDataMovimento     := Ctod("  /  /  ")
_dDeDataCompra      := Ctod("  /  /  ")
_dAteDataCompra     := Ctod("  /  /  ")
_cTipoConsidera     := " MP                                                                                                                                                      "
_cTipoNaoConsidera  := "                                                                                  "
_cMatPrimaProprio	:= "S"
_cPA_PIConsidera    := "N"
_nTotal		:= 0
_nCrtica1	:= 0
_nPadrao1	:= 0
_nPadrao2	:= 0
_nPadrao3	:= 0
_nPadrao4	:= 0
_nPadrao5	:= 0
_nSEMPadrao	:= 0
cALMOX      := "01 03 10 12 20 21 25 28 30 31 32 40 50 51 71 73 "


// Variaveis totalizadoras do relatorio
QTDE0030  :=   0
QTDE3160  :=   0
QTDE6190  :=   0
QTDE91180 :=   0
QTDE180x  :=   0

QTDE181540 := 0
QTDE541900 := 0
QTDE900    := 0




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Interface                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 201,195 To 429,605 Dialog mkwdlg Title OemToAnsi("Aging Inventory com Quantidade ")

@ 10,9 Say OemToAnsi("Empresa") Size 91,10
@ 20,9 Say OemToAnsi("Informe data final do Periodo")  Size 82,8
@ 30,9 Say OemToAnsi("Considera Material de Terceiro") Size 91,10
@ 40,9 Say OemToAnsi("Considerar TIPOS ")              Size 82,8
@ 50,9 Say OemToAnsi("Exporta Arquivos")               Size 82,8
@ 60,9 Say OemToAnsi("Saldo Atual/Fechamento")         Size 82,8
@ 70,9 Say OemToAnsi("Considerar Almoxarifado ")       Size 82,8
@ 80,9 Say OemToAnsi("Considerar Codigo Material ")    Size 82,8
@ 90,9 Say OemToAnsi("Considerara Compras ")    Size 82,8



@ 10,100 ComboBox cEmpresa Items aEmpresa    Size 76,10
@ 20,100 Get _dDataMovimento     Size 76,10
@ 30,100 ComboBox cExibeTerceiro Items aExibeTerceiro    Size 76,10
@ 40,100 Get _cTipoConsidera        Size 76,10
@ 50,100 ComboBox cExporta Items aExporta   Size 76,10
@ 60,100 ComboBox cSB2SB9 Items aSB2SB9   Size 76,10
@ 70,100 Get cALMOX                       SIZE 76,10
@ 80,100 Get cSB1UseCodigo                SIZE 76,10
@ 90,100 ComboBox cSD1Usa  Items aSD1Usa    Size 76,10





@ 100,107 BmpButton Type 1 Action Confirma()
@ 100,152 BmpButton Type 2 Action Close(mkwdlg)
Activate Dialog mkwdlg
Return()





Static Function Confirma()

//IF cSB2SB9='atual'
//   _dDataMovimento:=date()
//ENDIF

CriaTmp()

_nTotal		:= 0
_nCrtica1	:= 0
_nPadrao1	:= 0
_nPadrao2	:= 0
_nPadrao3	:= 0
_nPadrao4	:= 0
_nPadrao5	:= 0

_nSEMPadrao	:= 0

// Inicia processo para capturar saldo no periodo informado

Processa( {|| BuscaSB9Saldo() },"Busca Saldos no Periodo" )
dbSelectArea("TMPSB91")
dbGotop()
If eof()
	MsgBox("Nao foi encontrado saldos de fechamento no periodo informado")
	FechaArquivo()
	Return()
Endif
DbSelectArea("QUERY1")
DbCloseArea()



// PROCESSA Da data informada a 30 DIAS
_dDeDataCompra	:= _dDataMovimento
_dAteDataCompra := _dDeDataCompra - 30
Processa( {|| BuscaSD1Entrada("QTDE00_30") },"Atualiza arquivo com acumulados" )
Processa( {|| SD3Query("QTDE00_30") },"Producoes Atualiza arquivo com acumulados" )


// PROCESSA de 31 a 60 DIAS
_dDeDataCompra	:= _dAteDataCompra - 1
_dAteDataCompra := _dAteDataCompra - 30
Processa( {|| BuscaSD1Entrada("QTDE31_60") },"Atualiza arquivo com acumulados" )
Processa( {|| SD3Query("QTDE31_60") },"Producoes Atualiza arquivo com acumulados" )

// PROCESSA de 61 a 90 DIAS
_dDeDataCompra	:= _dAteDataCompra - 1
_dAteDataCompra := _dAteDataCompra - 30
Processa( {|| BuscaSD1Entrada("QTDE61_90") },"Atualiza arquivo com acumulados" )
Processa( {|| SD3Query("QTDE61_90") },"Producoes Atualiza arquivo com acumulados" )

// PROCESSA de 91 a 180 DIAS
_dDeDataCompra	:= _dAteDataCompra - 1
_dAteDataCompra := _dAteDataCompra - 90
Processa( {|| BuscaSD1Entrada("QTDE91_180") },"Atualiza arquivo com acumulados" )
Processa( {|| SD3Query("QTDE91_180") },"Producoes Atualiza arquivo com acumulados" )

******************************************************************************************************************************


// PROCESSA de 181 a 360 DIAS
_dDeDataCompra	:= _dAteDataCompra - 1
_dAteDataCompra := _dAteDataCompra - 180
Processa( {|| BuscaSD1Entrada("QTDE81_540") },"Atualiza arquivo com acumulados" )
Processa( {|| SD3Query("QTDE81_540") },"Producoes Atualiza arquivo com acumulados" )

// PROCESSA de 361 a 540 DIAS
_dDeDataCompra	:= _dAteDataCompra - 1
_dAteDataCompra := _dAteDataCompra - 180
Processa( {|| BuscaSD1Entrada("QTDE41_900") },"Atualiza arquivo com acumulados" )
Processa( {|| SD3Query("QTDE41_900") },"Producoes Atualiza arquivo com acumulados" )
******************************************************************************************************************************
// PROCESSA de 540 em diante
_dDeDataCompra	:= _dAteDataCompra - 1
_dAteDataCompra := _dAteDataCompra - 2500
Processa( {|| BuscaSD1Entrada("QTDE900") },"Atualiza arquivo com acumulados" )
Processa( {|| SD3Query("QTDE900") },"Producoes Atualiza arquivo com acumulados" )


/*
// PROCESSA de 180 em diante
_dDeDataCompra	:= _dAteDataCompra - 1
_dAteDataCompra := _dAteDataCompra - 2500
Processa( {|| BuscaSD1Entrada("QTDE180") },"Atualiza arquivo com acumulados" )
Processa( {|| SD3Query("QTDE180") },"Producoes Atualiza arquivo com acumulados" )
*/


Processa( {|| SB9SemEntrada() },"Inclui Saldos sem Entradas" )
Processa( {|| Distribui() },"Distribui Saldos nos Periodos" )
Processa( {|| GeraMaster() },"Aglutina Distribuicao" )
Processa( {|| S2OMAENT() },"Somando Entradas do master" )
Processa( {|| GeraTipo() },"Aglutina por Tipo" )
Processa( {|| GeraGrupo() },"Aglutina por Grupo" )

dbSelectArea('MASTER')
dbGoTop()
COPY TO MASTER

dbSelectArea('MASTER')
dbGoTop()





@ 01,1 TO 500,790 DIALOG oDlg3 TITLE " Aging Inventory        Quantidade de registros = " + StrZero(_nTotal,5)
oFont := CreatFontw("Courier New",0,-12)
@ 02,3 TO 230,395 BROWSE "MASTER" FIELDS aAGE1Campos OBJECT oBrw
//oBrw:oBrowse:oFont := oFonte
@ 235,200 BUTTON "_WEEK"      SIZE 30,15 ACTION Imp1WEEK()
@ 235,320 BMPBUTTON TYPE 01              ACTION Close(oDlg3)
// @ 235,360 BUTTON "_Impressao" SIZE 30,15 ACTION Imp1MASTER()
   @ 235,360 BUTTON "_Impressao" SIZE 30,15 ACTION Imp1QTD_MASTER()



ACTIVATE DIALOG oDlg3 CENTERED

If cExporta == "Sim"
	dbSelectArea('MASTER')
	COPY TO MASTER  // copy to MASTER.dbf
	MsgBox("Foi gerado arquivo com detalhes de nome \SIGAADV\MASTER.DBF")
Endif
FechaArquivo()
Return()









/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CriaTmp   ³ Autor ³ Paulo Melo            ³ Data ³10/01/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria Arquivo Temporario                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CriaTmp()

aAGE1Campos := {}


aAdd( aAGE1Campos, { "CODIGO"  ,"Codigo"     , "" } )
aAdd( aAGE1Campos, { "NOME"    ,"Descricao"  , "" } )
aAdd( aAGE1Campos, { "TIPO"    ,"Tipo"       , "" } )
aAdd( aAGE1Campos, { "GRUPO"   ,"Grupo"      , "" } )

IF cSB2SB9=='ATUAL'
	aAdd( aAGE1Campos, { "CUSTOSB9"  ,"Custo SB2","@E 99,999,999.99"} )
ELSE
	aAdd( aAGE1Campos, { "CUSTOSB9"  ,"Custo SB9","@E 99,999,999.99"} )
ENDIF

aAdd( aAGE1Campos, { "SALDO"  ,"QTD Saldo na Data","@E 99,999,999.99"} )
aAdd( aAGE1Campos, { "TOTALSB9"  ,"R$ Valor Saldo","@E 99,999,999.99"} )
aAdd( aAGE1Campos, { "SOMAENT"  ,"R$ Soma Entrada","@E 99,999,999.99"} )
aAdd( aAGE1Campos, { "DIFEREN"  ,"DIFERENCA","@E 99,999,999.99"} )

aAdd( aAGE1Campos, { "QTD00_30"  ,"Saldo 0/30 Dias","@E 999,999.99"} )
aAdd( aAGE1Campos, { "QTD31_60"  ,"Saldo 31/60 Dias","@E 999,999.99"} )
aAdd( aAGE1Campos, { "QTD61_90"  ,"Saldo 61/90 Dias","@E 999,999.99"} )
aAdd( aAGE1Campos, { "QTD91_180"  ,"Saldo 91/180 Dias","@E 999,999.99"} )
aAdd( aAGE1Campos, { "QTD180"  ,"Saldo 180 Dias em diante","@E 999,999.99"} )

aAdd( aAGE1Campos, { "QTD181_540"  ,"Saldo 181/540 Dias ","@E 999,999.99"} )
aAdd( aAGE1Campos, { "QTD541_900"  ,"Saldo 541/900 Dias ","@E 999,999.99"} )
aAdd( aAGE1Campos, { "QTD900"      ,"Saldo 900 Dias em diante","@E 999,999.99"} )

aAdd( aAGE1Campos, { "S"    ,"!"  , "" } )

aAGE1  := {}

aAdd( aAGE1, { "CODIGO"    ,"C"  ,15,0 } )
aAdd( aAGE1, { "NOME"      ,"C"  ,50,0 } )
aAdd( aAGE1, { "TIPO"      ,"C"  ,2,0  } )
aAdd( aAGE1, { "GRUPO"     ,"C"  ,4,0  } )
aAdd( aAGE1, { "SALDO"     ,"N"  ,13,3 } )
aAdd( aAGE1, { "CUSTOSB9"  ,"N"  ,16,4 } )
aAdd( aAGE1, { "TOTALSB9"  ,"N"  ,16,4 } )
aAdd( aAGE1, { "SOMAENT"   ,"N"  ,16,4 } )

aAdd( aAGE1, { "QTDE00_30"    ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTDE31_60"    ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTDE61_90"    ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTDE91_180"   ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTDE180"      ,"N"  ,16,4 } )

aAdd( aAGE1, { "QTDE81_540"    ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTDE41_900"    ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTDE900"       ,"N"  ,16,4 } )


aAdd( aAGE1, { "QTD00_30"     ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTD31_60"     ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTD61_90"     ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTD91_180"    ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTD180"       ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTD181_540"   ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTD541_900"   ,"N"  ,16,4 } )
aAdd( aAGE1, { "QTD900"       ,"N"  ,16,4 } )

aAdd( aAGE1, { "VLR00_30"     ,"N"  ,16,4 } )
aAdd( aAGE1, { "VLR31_60"     ,"N"  ,16,4 } )
aAdd( aAGE1, { "VLR61_90"     ,"N"  ,16,4 } )
aAdd( aAGE1, { "VLR91_180"    ,"N"  ,16,4 } )
aAdd( aAGE1, { "VLR180"       ,"N"  ,16,4 } )
aAdd( aAGE1, { "VLR181_540"   ,"N"  ,16,4 } )
aAdd( aAGE1, { "VLR541_900"   ,"N"  ,16,4 } )
aAdd( aAGE1, { "VLR900"       ,"N"  ,16,4 } )

aAdd( aAGE1, { "DIFEREN"    ,"N"  ,16,4 } )
aAdd( aAGE1, { "S"      ,"C"  ,1,0 } )

AGE1   := CriaTrab( aAGE1, .t. )
dbUseArea(.T.,,AGE1,"AGE1",.F.,.F.)
cKey   := "CODIGO"
cCond  := ""
cIndex := CriaTrab(NIL,.F.)
IndRegua( "AGE1" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")


aTMPSB91  := {}
aAdd( aTMPSB91, { "CODIGO"      ,"C"  ,15,0 } )
aAdd( aTMPSB91, { "QTSALDO"      ,"N"  ,14,3 } )
aAdd( aTMPSB91, { "VALORTOT"      ,"N"  ,14,3 } )
TMPSB91   := CriaTrab( aTMPSB91, .t. )
dbUseArea(.T.,,TMPSB91,"TMPSB91",.F.,.F.)
cKey   := "CODIGO"
cCond  := ""
cIndex := CriaTrab(NIL,.F.)
IndRegua( "TMPSB91" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")



// TIPO aglutina lancamentos
TIPO   := CriaTrab( aAGE1, .t. )
dbUseArea(.T.,,TIPO,"TIPO",.F.,.F.)
cKey   := "TIPO"
cCond  := ""
cIndex := CriaTrab(NIL,.F.)
IndRegua( "TIPO" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")



// MASTER RECECE O RESULTADO EM VALOR
MASTER   := CriaTrab( aAGE1, .t. )
dbUseArea(.T.,,MASTER,"MASTER",.F.,.F.)
cKey   := "CODIGO"
cCond  := ""
cIndex := CriaTrab(NIL,.F.)
IndRegua( "MASTER" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")


// GRUPO aglutina lancamentos
fGRUPO   := CriaTrab( aAGE1, .t. )
dbUseArea(.T.,,fGRUPO,"fGRUPO",.F.,.F.)
cKey   := "GRUPO"
cCond  := ""
cIndex := CriaTrab(NIL,.F.)
IndRegua( "fGRUPO" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")
Return()





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SD3Query  ³ Autor ³ Paulo Melo            ³ Data ³22/10/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Query para arquivo de movimentacao de fabrica               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SD3Query(_cNomeCampo)
// Prepara a QUERY para movimentacao fabrica SD3
cArq    := CriaTrab(NIL,.f.)
cQuery3 :=           "SELECT SD3.D3_COD CODIGO ,SD3.D3_OP OP ,SD3.D3_QUANT QUANTIDADE ,SD3.D3_EMISSAO EMISSAO ,SD3.D3_ESTORNO ESTORNO "
cQuery3 := cQuery3 + "  FROM "
cQuery3 := cQuery3 + RetSqlName("SD3") + ' SD3 '
//cQuery3 := cQuery3 + "  WHERE LEFT(SD3.D3_CF,2)='PR'" 28/12/04
cQuery3 := cQuery3 + "  WHERE (LEFT(SD3.D3_CF,2)=('PR') OR D3_CF='RE0'  OR D3_CF='RE1') " //28/12/04         // PRIMA 20181015    cQuery3 := cQuery3 + "  WHERE (LEFT(SD3.D3_CF,2)=('PR') OR D3_CF='DE0'  OR D3_CF='DE6') " //28/12/04
cQuery3 := cQuery3 + "  AND   SD3.D_E_L_E_T_ <> '*' "
cQuery3 := cQuery3 + "  AND   SD3.D3_FILIAL = '" +XFILIAL("SD3") + "' "
cQuery3 := cQuery3 + "  AND   SD3.D3_EMISSAO BETWEEN " + Dtos(_dAteDataCompra) + " AND "  + Dtos(_dDeDataCompra)
cQuery3 := cQuery3 + "  AND   SD3.D3_ESTORNO <> 'S' "
TCQUERY cQuery3 ALIAS QUERY3 NEW
// Atualiza arquivo com acumulados
dbSelectArea('QUERY3')
dbGotop()
ProcRegua(RECCOUNT())
dbGoTop()
While !eof()
	IncProc("Producoes   " )
	
	// Verifica se o codigo existe no SALDO DE FECHAMENTO
	// Verifica nivel da OP
	//If Substr(QUERY3->OP,9,3) <> "001"
	//   dbSelectArea('QUERY3')
	//   dbSkip()
	//   Loop
	//Endif
	

// Trata Filtro por codigo Material  - cSB1UseCodigo
If !Empty(cSB1UseCodigo)
			If AllTrim(cSB1UseCodigo) <> AllTrim(QUERY3->CODIGO)
						dbSelectArea('QUERY3')
						dbSkip()
						Loop
			Endif
Endif			



	dbSelectArea('TMPSB91')
	If !dbSeek(QUERY3->CODIGO)
		// Nao existe no fechamento, entao desconsidera o codigo
		dbSelectArea('QUERY3')
		dbSkip()
		Loop
	Endif
	
	dbSelectArea("AGE1")
	If !dbSeek(QUERY3->CODIGO)
		dbSelectArea('SB1')
		dbSetOrder(1)
		dbSeek(Xfilial('SB1') + QUERY3->CODIGO)
		dbSelectArea("AGE1")
		RecLock('AGE1',.T.)
		CODIGO		    := QUERY3->CODIGO
		&_cNomeCampo 	:= QUERY3->QUANTIDADE
		SALDO      	    := TMPSB91->QTSALDO
		CUSTOSB9        := TMPSB91->VALORTOT / TMPSB91->QTSALDO
		TOTALSB9        := TMPSB91->VALORTOT
		NOME 	        := SB1->B1_DESC
		TIPO            := SB1->B1_TIPO
		GRUPO           := SB1->B1_GRUPO
		SOMAENT    	    := QUERY3->QUANTIDADE
		AGE1->(MsUnlock())
	Else
		dbSelectArea("AGE1")
		RecLock('AGE1',.F.)
		&_cNomeCampo 	:= &_cNomeCampo + QUERY3->QUANTIDADE
		SOMAENT    	:= SOMAENT + QUERY3->QUANTIDADE
		AGE1->(MsUnlock())
	Endif
	dbSelectArea('QUERY3')
	dbSkip()
Enddo
DbSelectArea("QUERY3")
DbCloseArea()
Return()














Static Function BuscaSD1Entrada(_cNomeCampo)
// Prepara a QUERY
// Leitura das entradas no periodo
cArq    := CriaTrab(NIL,.f.)
cQuery1 :=           "SELECT SD1.D1_COD CODIGO, SD1.D1_QUANT QTD_ENT, SD1.D1_DTDIGIT DT_ENT, SD1.D1_TES TES "
cQuery1 := cQuery1 + "  FROM "
cQuery1 := cQuery1 + RetSqlName("SD1") + ' SD1'
cQuery1 := cQuery1 + "  WHERE SD1.D1_TIPO = 'N' "
cQuery1 := cQuery1 + "  AND   SD1.D_E_L_E_T_ <> '*' "
cQuery1 := cQuery1 + "  AND   SD1.D1_FILIAL = '" +XFILIAL("SD1") + "' "
cQuery1 := cQuery1 + "  AND   SD1.D1_DTDIGIT BETWEEN " + Dtos(_dAteDataCompra) + " AND "  + Dtos(_dDeDataCompra)
TCQUERY cQuery1 ALIAS QUERY1 NEW



// Verifica se quer Considerar entradas por compra
	If cSD1Usa == "Nao"
				DbSelectArea("QUERY1")
				DbCloseArea()
				Return()
	Endif


// Atualiza arquivo com acumulados
dbSelectArea('QUERY1')
dbGotop()
ProcRegua(RECCOUNT())
dbGoTop()
While !eof()
	IncProc("Entradas  " )//IncProc("Entradas  " +Dtoc(_dAteDataCompra) + " / " + Dtoc(_dDeDataCompra) + "  Codigo " + QUERY1->CODIGO )//IncProc("Entradas  " +Dtoc(_dAteDataCompra) + " / " + Dtoc(_dDeDataCompra) + "  Codigo " + QUERY1->CODIGO )//IncProc("Entradas  " +Dtoc(_dAteDataCompra) + " / " + Dtoc(_dDeDataCompra) + "  Codigo " + QUERY1->CODIGO )


// Trata Filtro por codigo Material  - cSB1UseCodigo
If !Empty(cSB1UseCodigo)
			If AllTrim(cSB1UseCodigo) <> AllTrim(QUERY1->CODIGO)
						dbSelectArea('QUERY1')
						dbSkip()
						Loop
			Endif
Endif			



	// Verifica se o codigo existe no SALDO DE FECHAMENTO
	dbSelectArea('TMPSB91')
	If !dbSeek(QUERY1->CODIGO)
		// Nao existe no fechamento, entao desconsidera o codigo
		dbSelectArea('QUERY1')
		dbSkip()
		Loop
	Endif
	
	/////////////////////////////////////////////////////////////////
	// VERIFICAR SE A TES DO MOVIMENTO ESTA ATUALIZANDO ESTOQUE
	////////////////////////////////////////////////////////////////
	dbSelectArea("SF4")
	dbSeek(xFilial("SF4") + QUERY1->TES)
If SF4->F4_ESTOQUE <> "S"
	// TES Não Movimenta Estoque
  	dbSelectArea('QUERY1')
	  dbSkip()
	  Loop
EndIf
	
	dbSelectArea("AGE1")
	If !dbSeek(QUERY1->CODIGO)
		dbSelectArea('SB1')
		dbSetOrder(1)
		dbSeek(Xfilial('SB1') + QUERY1->CODIGO)
		dbSelectArea("AGE1")
		RecLock('AGE1',.T.)
		CODIGO		    := QUERY1->CODIGO
		&_cNomeCampo 	:= QUERY1->QTD_ENT
		SALDO      	:= TMPSB91->QTSALDO
		CUSTOSB9       := TMPSB91->VALORTOT / TMPSB91->QTSALDO
		TOTALSB9       := TMPSB91->VALORTOT
		NOME 	        := SB1->B1_DESC
		TIPO           := SB1->B1_TIPO
		GRUPO          := SB1->B1_GRUPO
		SOMAENT    	:= QUERY1->QTD_ENT
		AGE1->(MsUnlock())
	Else
		dbSelectArea("AGE1")
		RecLock('AGE1',.F.)
		&_cNomeCampo 	:= &_cNomeCampo + QUERY1->QTD_ENT
		SOMAENT    	:= SOMAENT + QUERY1->QTD_ENT
		AGE1->(MsUnlock())
	Endif
	dbSelectArea('QUERY1')
	dbSkip()
Enddo
DbSelectArea("QUERY1")
DbCloseArea()
Return()





Static Function BuscaSB9Saldo()
cArq    := CriaTrab(NIL,.f.)

IF cSB2SB9= 'FECHAMENTO'
	
	cQuery1 :="SELECT SB9.B9_COD CODIGO, SB9.B9_DATA  PERIODO , SB9.B9_QINI QTSALDO, SB9.B9_VINI1 TOTAL, SB9.B9_LOCAL ALMOX "
	cQuery1 := cQuery1 + "  FROM "
	cQuery1 := cQuery1 + RetSqlName("SB9") + ' SB9 ' +", "+ RetSqlName("SB1") + ' SB1 '+ "  "
	cQuery1 := cQuery1 + "  WHERE SB9.B9_QINI<>0        "
	cQuery1 := cQuery1 + "  AND   SB9.B9_COD=SB1.B1_COD "
	// cQuery1 := cQuery1 + "  AND SUBSTRING(SB1.B1_CONTA,1,8) <> '11161095' "
	cQuery1 := cQuery1 + "  AND   SB9.B9_FILIAL = '" +XFILIAL("SB9") + "' "
	cQuery1 := cQuery1 + "  AND   SB9.B9_DATA = '" + DTOS(_dDataMovimento) + "' "
	cQuery1 := cQuery1 + "  AND   SB9.D_E_L_E_T_ <>'*'  "
	cQuery1 := cQuery1 + "  AND   SB1.D_E_L_E_T_ <>'*'  "
	cQuery1 := cQuery1 + "  AND   SB9.B9_QINI  >0       "
	cQuery1 := cQuery1 + "  AND   SB9.B9_VINI1 >0       "
	cQuery1:=ChangeQuery(cQuery1)
	TCQUERY cQuery1 ALIAS QUERY1 NEW
	
	
ENDIF

IF cSB2SB9= 'ATUAL'
	
	cQuery1 := " SELECT SB2.B2_COD AS CODIGO, " +DTOS(DATE())+ " AS  PERIODO , "
	cQuery1 += "        SB2.B2_QFIM AS QTSALDO, SB2.B2_VFIM1 AS TOTAL, SB2.B2_LOCAL AS ALMOX "
	cQuery1 += " FROM  " + RetSqlName("SB2") + ' SB2 ' +", "+ RetSqlName("SB1") + ' SB1 '+ "  "
	cQuery1 += " WHERE SB2.B2_QFIM<>0  "
	cQuery1 += " AND   SB2.B2_COD=SB1.B1_COD "
	// cQuery1 := cQuery1 + "  AND SUBSTRING(SB1.B1_CONTA,1,8) <> '11161095' "
	cQuery1 += " AND   SB2.B2_FILIAL = '" +XFILIAL("SB9") + "' "
	cQuery1 += " AND   SB2.D_E_L_E_T_ <>'*'  "
	cQuery1 += " AND   SB1.D_E_L_E_T_ <>'*'  "
	cQuery1 += " AND   SB2.B2_QFIM  >0       "
	cQuery1 += " AND   SB2.B2_VFIM1 >0       "
	
	
	cQuery1:=ChangeQuery(cQuery1)
	TCQUERY cQuery1 ALIAS QUERY1 NEW
	/*
	SELECT SB9.B9_COD CODIGO, SB9.B9_DATA  PERIODO , SB9.B9_QINI QTSALDO, SB9.B9_VINI1 TOTAL, SB9.B9_LOCAL ALMOX
	FROM
	SB9010 SB9  , SB1010 SB1
	WHERE SB9.B9_QINI<>0
	AND   SB9.B9_COD=SB1.B1_COD
	AND SUBSTRING(SB1.B1_CONTA,1,8) <> '11161095'
	AND   SB9.B9_FILIAL = '01'
	AND   SB9.B9_DATA = 20041031
	and B1_TIPO IN('01','02','06','07')
	AND SB9.B9_LOCAL='01'
	AND SB9.D_E_L_E_T_ <>'*'
	AND SB1.D_E_L_E_T_ <>'*'
	AND SB9.B9_QINI <> 0
	AND SB9.B9_VINI1 <>0
	
	*/
	
	
ENDIF


dbSelectArea('QUERY1')
dbGotop()
ProcRegua(RECCOUNT())
dbGoTop()
While !eof()
	IncProc("Saldo Codigo "  )//IncProc("Saldo Codigo " + AllTrim(QUERY1->CODIGO) )

	// Trata Filtro por codigo Material  - cSB1UseCodigo
	If !Empty(cSB1UseCodigo)
	 		If AllTrim(cSB1UseCodigo) <> AllTrim(QUERY1->CODIGO)
		 				dbSelectArea('QUERY1')
			 			dbSkip()
				 		Loop
		 	Endif
Endif			



	dbSelectArea('SB1')
	dbSetOrder(1)
	dbSeek(Xfilial('SB1') + QUERY1->CODIGO)
	// Trata Empresas // cEmpresa
	//Do Case
	//	Case cEmpresa == "NITERE_P"
	//If SB1->B1_TIPO $ "03|04|05"
	If SB1->B1_TIPO $(_cTipoConsidera)
		//
	else
		dbSelectArea('QUERY1')
		dbSkip()
		Loop
	Endif
	//If AllTrim(QUERY1->ALMOX) == "01"  .or. AllTrim(QUERY1->ALMOX) == "99"
	If AllTrim(QUERY1->ALMOX) $(cALMOX)
		//
	else
		dbSelectArea('QUERY1')
		dbSkip()
		Loop
	Endif
	//Endcase
	
	// Verifica se quer incluir ou nao o material de terceiro
	If cExibeTerceiro == "Nao"
		IF ALLTRIM(SB1->B1_CONTA)=="11161095"
			dbSelectArea('QUERY1')
			dbSkip()
			Loop
		Endif
	Endif
	
	// Tipos de materiais para nao serem considerados
	If SB1->B1_TIPO $ _cTipoConsidera
		//
	else
		dbSelectArea('QUERY1')
		dbSkip()
		Loop
	Endif
	
	
	dbSelectArea("TMPSB91")
	If !dbSeek(QUERY1->CODIGO)
		RecLock('TMPSB91',.T.)
		CODIGO		:= QUERY1->CODIGO
		QTSALDO 	:= QUERY1->QTSALDO
		VALORTOT   := QUERY1->TOTAL
		TMPSB91->(MsUnlock())
	Else
		RecLock('TMPSB91',.F.)
		QTSALDO	 	:= QTSALDO  + QUERY1->QTSALDO
		VALORTOT       := VALORTOT + QUERY1->TOTAL
		TMPSB91->(MsUnlock())
	Endif
	dbSelectArea('QUERY1')
	dbSkip()
Enddo
Return()









Static Function FechaArquivo()

DbSelectArea("AGE1")
DbCloseArea()
DbSelectArea("TIPO")
DbCloseArea()
DbSelectArea("fGRUPO")
DbCloseArea()
DbSelectArea("TMPSB91")
DbCloseArea()
dbSelectArea( "MASTER")
DbCloseArea()
//DbSelectArea("QUERY1")
//DbCloseArea()
Return()






///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////



Static Function Imp1MASTER()

SetPrvt("titulo,aLinha,nomeprog,lAbortPrint,nLastKey,cbtxt,cbcont,cabec1,cabec2,li,nCaract,m_pag,wnrel,cPerg,cString,aOrd,Tamanho,nPag,aReturn")
SetPrvt("CDESC1,CDESC2,CDESC3,_cAtualCod,_cAtualQTD,_cAtualValor,_cAtualLinha,_cTotalQTD,_cTotalValor")


// Variaveis totalizadoras do relatorio
VLR0030   :=   0
VLR3160   :=   0
VLR6190   :=   0
VLR91180  :=   0
VLR180x   :=   0

VLR181540 := 0
VLR541900 := 0
VLR900x   := 0

QTD0030  := 0
QTD3160  := 0
QTD6190  := 0
QTD91180 := 0
QTD180x  := 0

QTD181540 := 0
QTD541900 := 0
QTD900x   := 0


// -16 caracteres na Descricao
cabec1      := OemToAnsi("Codigo          Descricao                          Tipo Grupo     1 a 30 Dias !!     31 a 60 Dias !!    61 a 90 Dias !!     91 a 180 Dias !!    181 a 360 Dias  !!    361 a 540 Dias  !!    541 Dias em Diante")
cabec2      := OemToAnsi("                                                                  Valor em R$ !!      Valor em R$ !!      Valor em R$!!       Valor em R$ !!       Valor em R$  !!       Valor em R$  !!        Valor em R$   ")

titulo      := OemToAnsi("INVENTORY  AGING      Data Base de Fechamento  " + Dtoc(_dDataMovimento)) + "           Valores em R$"
aReturn     := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
aLinha      := { }
nomeprog    := "AGE01"
lAbortPrint := .F.
nLastKey    := 0
cbtxt    := SPACE(10)
cbcont   := 0
//cabec2   := ""
li       := 80
nCaract  := 15
m_pag    := 1
wnrel    := "AGE01"
cPerg    := ""
cString  := "SB1"
aOrd     := {}
Tamanho  := "G"
nPag     := 62
wnrel    := Setprint(cString, wnrel,cPerg, @Titulo, cDesc1, cDesc2, cDesc3, .f., aOrd, .t., Tamanho)

If LastKey() == 27 .Or. nLastkey == 27
	Return
EndIf
SetDefault(aReturn, cString)
If LastKey() == 27 .Or. nLastkey == 27
	Return
EndIf
nCaract    := IIF( aReturn[4]==1,15,18 )
// esta opção na impressão esta tratando VALORES. VAMOS CRIAR A FUNÇÃO  Imp5Detail PARA PROCESSAR QUANTIDADE       Processa( {|| Imp2Detail()},"Impressao em andamento" )
Processa( {|| Imp2Detail()},"Impressao em andamento" )
Return



Static Function Imp2Detail()
dbSelectarea("MASTER")
dbGotop()
ProcRegua(RecCount())
dbGotop()
@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
li := 9
While !Eof()
	IncProc()
	If li >= 55
		Roda(cbcont,cbtxt,tamanho)
		@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
		Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
		li := 9
	EndIf
	@ li, 0  pSay CODIGO +" "+ SubStr(NOME,1,34)+" "+TIPO+" " + GRUPO +" " + ;
	Transform(VLR00_30 ,"@E  99,999,999,999.99")+" !! " + transform(VLR31_60 ,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(VLR61_90 ,"@E  99,999,999,999.99")+" !! " + transform(VLR91_180,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(VLR181_540,"@E  99,999,999,999.99")+" !! " + transform(VLR541_900,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(VLR900   ,"@E  99,999,999,999.99")
	
	//	@ li, 0  pSay CODIGO +" "+ SubStr(NOME,1,34)+" "+TIPO+" " + GRUPO +" " +;
	//	Transform(VLR181_540,"@E 999,999,999.99")+ " !!" + transform(VLR541_900,"@E 99,999,999,999.99")+ " !" +transform(QTD41_900,"@E 99,999,999.99") +" !!" + Transform(VLR900,"@E 999,999,999.99")+" !" + Transform(QTD900,"@E 99,999,999.99");
	
	
	
	VLR0030  :=   VLR0030 + MASTER->VLR00_30
	VLR3160  :=   VLR3160 + MASTER->VLR31_60
	VLR6190  :=   VLR6190 + MASTER->VLR61_90
	VLR91180 :=   VLR91180+ MASTER->VLR91_180
	VLR180x  :=   VLR180x + MASTER->VLR180
	
	VLR181540 :=   VLR181540 + MASTER->VLR181_540
	VLR541900 :=   VLR541900 + MASTER->VLR541_900
	VLR900x   :=   VLR900x   + MASTER->VLR900
	
	
	
	QTD0030  :=   QTD0030  + MASTER->QTD00_30
	QTD3160  :=   QTD3160  + MASTER->QTD31_60
	QTD6190  :=   QTD6190  + MASTER->QTD61_90
	QTD91180 :=   QTD91180 + MASTER->QTD91_180
	QTD180x  :=   QTD180x  + MASTER->QTD180
	
	QTD181540 :=   QTD181540  + MASTER->QTD61_90
	QTD541900 :=   QTD541900  + MASTER->QTD91_180
	QTD900x   :=   QTD900x    + MASTER->QTD180
	
	
	dbSkip()
	li := li + 1
	If li >= 55
		Roda(cbcont,cbtxt,tamanho)
		@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
		Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
		li := 9
	EndIf
Enddo

li := li + 1
If li >= 55
	Roda(cbcont,cbtxt,tamanho)
	@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
	Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
	li := 9
EndIf

//@ li, 0  pSay "                                                            --------------                 ---------------                 ---------------                 ------------------                 ---------------                                  "
li := li + 1
If li >= 55
	Roda(cbcont,cbtxt,tamanho)
	@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
	Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
	li := 9
EndIf

//@ li+1, 81  pSay Transform(VLR0030,"@E 999,999,999.9999")
//@ li+1,101  pSay Transform(VLR3160,"@E 999,999,999.9999")
//@ li+1,122  pSay Transform(VLR6190,"@E 999,999,999.9999")
//@ li+1,142  pSay Transform(VLR91180,"@E 999,999,999.9999")
//@ li+1,163  pSay Transform(VLR180x,"@E 999,999,999.9999")

//QTD0030  :=   QTD0030  + MASTER->QTDE00_30
//QTD3160  :=   QTD3160  + MASTER->QTDE31_60
//QTD6190  :=   QTD6190  + MASTER->QTDE61_90
//QTD91180 :=   QTD91180 + MASTER->QTDE91_180
//QTD180x  :=   QTD180x  + MASTER->QTDE180


//@ li, 0  pSay "                                                           " +  Transform(VLR0030,"@E 999,999,999.99")+" !" + Transform(QTD0030,"@E 99,999,999.99") +" !!" + transform(VLR3160,"@E 999,999,999.99")+" !"+ Transform(QTD3160,"@E 99,999,999.99") +" !!"+;
//                                                Transform(VLR6190,"@E 999,999,999.99")+ " !" + Transform(QTD6190,"@E 99,999,999.99")+" !!" + transform(VLR91180,"@E 99,999,999,999.99")+ " !" +transform(QTD91180,"@E 99,999,999.99") +" !!" + Transform(VLR180x,"@E 999,999,999.99")+" !" + Transform(QTD180x,"@E 999,999,999.99")

@ li, 0  pSay "                                                           " +;
Transform(VLR0030  ,"@E 99,999,999,999.99")+"    " + transform(VLR3160 ,"@E 99,999,999,999.99")+"    " +;     //12
Transform(VLR6190  ,"@E 99,999,999,999.99")+"    " + transform(VLR91180,"@E 99,999,999,999.99")+"    " +; //34
Transform(VLR181540,"@E 99,999,999,999.99")+"      " +Transform(VLR541900,"@E 99,999,999,999.99")+"      " +; //56
Transform(VLR900x  ,"@E 99,999,999,999.99")                                                                                //7




li := li + 2
If li >= 55
	Roda(cbcont,cbtxt,tamanho)
	@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
	Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
	li := 9
EndIf

TipoTotal()
GrupoTotal()



li := li + 2
If li >= 55
	Roda(cbcont,cbtxt,tamanho)
	@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
	Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
	li := 9
EndIf

//VLR181540 := 0
//VLR541900 := 0
//VLR900x   := 0


@ li, 01 pSay "Total Geral R$ " + Transform(VLR0030+VLR3160+VLR6190+VLR91180+VLR181540+VLR541900+VLR900x,"@E 999,999,999.9999")


@ LI+3,01 PSAY "Empresa                     : " + cEMPRESA
@ LI+4,01 PSAY "Considera material terceiro : " + cEXIBETERCEIRO
@ LI+5,01 PSAY "Considera tipos             : " + _cTIPOCONSIDERA
@ LI+6,01 PSAY "Tipo saldo                  : " + cSB2SB9
@ LI+7,01 PSAY "Considera Almoxarifado      : " + cALMOX

//@ li+1, 01 pSay "Total Geral Quant. " + Transform(QTD0030+QTD3160+QTD6190+QTD91180+QTD180x,"@E 999,999,999.9999")

Roda(cbcont,cbtxt,tamanho)
Set Device To Screen
If aReturn[5] == 1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif
MS_FLUSH()
dbSelectarea("MASTER")
dbGotop()
dbSelectArea('AGE1')
Return()




Static Function TipoTotal()
dbSelectarea("TIPO")
dbGotop()
ProcRegua(RecCount())
dbGotop()

li := li + 2
If li >= 55
	Roda(cbcont,cbtxt,tamanho)
	@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
	Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
	li := 9
EndIf

While !Eof()
	IncProc()
	If li >= 55
		Roda(cbcont,cbtxt,tamanho)
		@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
		Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
		li := 9
	EndIf
	@ li, 00 pSay "Totalizacao por Tipos"
	//      @ li, 69 pSay TIPO + Space(10) +  Transform(VLR00_30,"@E 999,999,999.9999")+"    " +transform(VLR31_60,"@E 999,999,999.9999")+"     "+;
	//                                                Transform(VLR61_90,"@E 999,999,999.9999")+"    " +transform(VLR91_180,"@E 999,999,999.9999")+"    "+;
	//                                                Transform(VLR180,"@E 999,999,999.9999")
	
	@ li, 0  pSay "Totalização por Tipos                              "+TIPO+"      " + ;
	Transform(VLR00_30  ,"@E  99,999,999,999.99")+" !! " + transform(VLR31_60  ,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(VLR61_90  ,"@E  99,999,999,999.99")+" !! " + transform(VLR91_180 ,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(VLR181_540,"@E  99,999,999,999.99")+" !! " + transform(VLR541_900,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(VLR900    ,"@E  99,999,999,999.99")
	
	
	//	Transform(VLR180,"@E 999,999,999.99")+" !" + Transform(QTD180,"@E 999,999,999.99");
	
	
	
	
	dbSkip()
	li := li + 1
	If li >= 55
		Roda(cbcont,cbtxt,tamanho)
		@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
		Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
		li := 9
	EndIf
Enddo
Return()



Static Function GrupoTotal()
dbSelectarea("fGrupo")
dbGotop()
ProcRegua(RecCount())
dbGotop()

li := li + 2
If li >= 55
	Roda(cbcont,cbtxt,tamanho)
	@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
	Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
	li := 9
EndIf

While !Eof()
	IncProc()
	If li >= 55
		Roda(cbcont,cbtxt,tamanho)
		@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
		Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
		li := 9
	EndIf
	@ li, 00 pSay "Totalizacao por Grupos"
	//      @ li, 74 pSay Grupo+Space(3) +  Transform(VLR00_30,"@E 999,999,999.9999")+"    " +transform(VLR31_60,"@E 999,999,999.9999")+"     "+;
	//                                                Transform(VLR61_90,"@E 999,999,999.9999")+"    " +transform(VLR91_180,"@E 999,999,999.9999")+"    "+;
	//                                                Transform(VLR180,"@E 999,999,999.9999")
	
	@ li, 0  pSay "Totalização por Grupos                                "+Grupo+" " +;
	Transform(VLR00_30  ,"@E  99,999,999,999.99")+" !! " + transform(VLR31_60  ,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(VLR61_90  ,"@E  99,999,999,999.99")+" !! " + transform(VLR91_180 ,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(VLR181_540,"@E  99,999,999,999.99")+" !! " + transform(VLR541_900,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(VLR900    ,"@E  99,999,999,999.99")
	
	
	
	dbSkip()
	li := li + 1
	If li >= 55
		Roda(cbcont,cbtxt,tamanho)
		@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
		Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
		li := 9
	EndIf
Enddo
Return()







////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// 18/05/2005
// Distribui o Saldo nos Peridos

Static Function Distribui()
// Busca padroes no arquivo resultante resultante
dbSelectArea('AGE1')
dbGotop()
ProcRegua(RECCOUNT())
dbGoTop()
_nSaldoTMP	:= 0
While !eof()
	IncProc()
	// Ira Reduzir o SALDO do fechamento dos periodos ate o zeramento total do SALDO
	// Guarda o valor do saldo para reduzir nos periodos
	_nSaldoTMP	:= AGE1->SALDO
	If AGE1->QTDE00_30 <> 0         // Somente continua se este periodo tiver saldo
		// O Periodo tem saldo para reduzir
		// Verifica quem tem valor maior o SALDO ou o Saldo do Periodo
		If _nSaldoTMP >= AGE1->QTDE00_30
			// Diminui a variavel Atualiza a variavel
			_nSaldoTMP := _nSaldoTMP - AGE1->QTDE00_30
			RecLock('AGE1',.F.)
			VLR00_30  :=   AGE1->QTDE00_30 * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
		Else
			RecLock('AGE1',.F.)
			VLR00_30  :=   _nSaldoTMP * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
			// Zera a variavel acumuladora
			_nSaldoTMP := 0
			dbSkip()
			Loop
		Endif
	Endif
	
	// PERIDODO DE 31 / 60
	If AGE1->QTDE31_60 <> 0         // Somente continua se este periodo tiver saldo
		// O Periodo tem saldo para reduzir
		// Verifica quem tem valor maior o SALDO ou o Saldo do Periodo
		If _nSaldoTMP >= AGE1->QTDE31_60
			// Diminui a variavel Atualiza a variavel
			_nSaldoTMP := _nSaldoTMP - AGE1->QTDE31_60
			RecLock('AGE1',.F.)
			VLR31_60  :=   AGE1->QTDE31_60 * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
		Else
			RecLock('AGE1',.F.)
			VLR31_60  :=   _nSaldoTMP * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
			// Zera a variavel acumuladora
			_nSaldoTMP := 0
			dbSkip()
			Loop
		Endif
	Endif
	
	// PERIDODO DE 61 / 90
	If AGE1->QTDE61_90 <> 0         // Somente continua se este periodo tiver saldo
		// O Periodo tem saldo para reduzir
		// Verifica quem tem valor maior o SALDO ou o Saldo do Periodo
		If _nSaldoTMP >= AGE1->QTDE61_90
			// Diminui a variavel Atualiza a variavel
			_nSaldoTMP := _nSaldoTMP - AGE1->QTDE61_90
			RecLock('AGE1',.F.)
			VLR61_90  :=   AGE1->QTDE61_90 * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
		Else
			RecLock('AGE1',.F.)
			VLR61_90  :=   _nSaldoTMP * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
			// Zera a variavel acumuladora
			_nSaldoTMP := 0
			dbSkip()
			Loop
		Endif
	Endif
	
	
	// PERIDODO DE 91 / 180
	If AGE1->QTDE91_180 <> 0         // Somente continua se este periodo tiver saldo
		// O Periodo tem saldo para reduzir
		// Verifica quem tem valor maior o SALDO ou o Saldo do Periodo
		If _nSaldoTMP >= AGE1->QTDE91_180
			// Diminui a variavel Atualiza a variavel
			_nSaldoTMP := _nSaldoTMP - AGE1->QTDE91_180
			RecLock('AGE1',.F.)
			VLR91_180  :=   AGE1->QTDE91_180 * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
		Else
			RecLock('AGE1',.F.)
			VLR91_180  :=   _nSaldoTMP * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
			// Zera a variavel acumuladora
			_nSaldoTMP := 0
			dbSkip()
			Loop
		Endif
	Endif
	
	// PERIDODO DE 180  EM DIANTE
	If AGE1->QTDE180 <> 0         // Somente continua se este periodo tiver saldo
		// O Periodo tem saldo para reduzir
		// Verifica quem tem valor maior o SALDO ou o Saldo do Periodo
		If _nSaldoTMP >= AGE1->QTDE180
			// Diminui a variavel Atualiza a variavel
			_nSaldoTMP := _nSaldoTMP - AGE1->QTDE180
			RecLock('AGE1',.F.)
			VLR180    :=   AGE1->QTDE180 * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
		Else
			RecLock('AGE1',.F.)
			VLR180    :=  _nSaldoTMP * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
			// Zera a variavel acumuladora
			_nSaldoTMP := 0
			dbSkip()
			Loop
		Endif
	Endif
	**********************************************************************************************
	// PERIDODO DE 181 / 540
	If AGE1->QTDE81_540 <> 0         // Somente continua se este periodo tiver saldo
		// O Periodo tem saldo para reduzir
		// Verifica quem tem valor maior o SALDO ou o Saldo do Periodo
		If _nSaldoTMP >= AGE1->QTDE81_540
			// Diminui a variavel Atualiza a variavel
			_nSaldoTMP := _nSaldoTMP - AGE1->QTDE81_540
			RecLock('AGE1',.F.)
			VLR61_90  :=   AGE1->QTDE81_540 * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
		Else
			RecLock('AGE1',.F.)
			VLR181_540  :=   _nSaldoTMP * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
			// Zera a variavel acumuladora
			_nSaldoTMP := 0
			dbSkip()
			Loop
		Endif
	Endif
	
	
	// PERIDODO DE 541 / 900
	If AGE1->QTDE41_900 <> 0         // Somente continua se este periodo tiver saldo
		// O Periodo tem saldo para reduzir
		// Verifica quem tem valor maior o SALDO ou o Saldo do Periodo
		If _nSaldoTMP >= AGE1->QTDE41_900
			// Diminui a variavel Atualiza a variavel
			_nSaldoTMP := _nSaldoTMP - AGE1->QTDE41_900
			RecLock('AGE1',.F.)
			VLR541_900  :=   AGE1->QTDE41_900 * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
		Else
			RecLock('AGE1',.F.)
			VLR541_900  :=   _nSaldoTMP * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
			// Zera a variavel acumuladora
			_nSaldoTMP := 0
			dbSkip()
			Loop
		Endif
	Endif
	
	// PERIDODO DE 900  EM DIANTE
	If AGE1->QTDE900 <> 0         // Somente continua se este periodo tiver saldo
		// O Periodo tem saldo para reduzir
		// Verifica quem tem valor maior o SALDO ou o Saldo do Periodo
		If _nSaldoTMP >= AGE1->QTDE900
			// Diminui a variavel Atualiza a variavel
			_nSaldoTMP := _nSaldoTMP - AGE1->QTDE900
			RecLock('AGE1',.F.)
			VLR900    :=   AGE1->QTDE900 * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
		Else
			RecLock('AGE1',.F.)
			VLR900    :=  _nSaldoTMP * AGE1->CUSTOSB9
			AGE1->(MsUnlock())
			// Zera a variavel acumuladora
			_nSaldoTMP := 0
			dbSkip()
			Loop
		Endif
	Endif
	**********************************************************************************************
	
	// VERIFICA SE FICOU RESIDUO DO SALDO, HAVENDO DESCARREGA O SALDO NA ULTIMA ENTRADA
	// PERIDODO DE 180  EM DIANTE
	If _nSaldoTMP <> 0
		RecLock('AGE1',.F.)
		VLR900    :=    VLR900 + (_nSaldoTMP * AGE1->CUSTOSB9)
		AGE1->(MsUnlock())
	Endif
	dbSelectArea('AGE1')
	dbSkip()
Enddo
Return()








Static Function GeraMaster()
_CustoAtu := 0
// Aglutina codigos iguais
dbSelectArea("AGE1")
dbGotop()
ProcRegua(RECCOUNT())
dbGotop()
While !eof()
	IncProc()
	dbSelectArea("MASTER")
	If !dbSeek(AGE1->CODIGO)
		dbSelectArea("MASTER")
		RecLock('MASTER',.T.)
		CODIGO	    := AGE1->CODIGO
		NOME	    := AGE1->NOME
		TIPO        := AGE1->TIPO
		GRUPO       := AGE1->GRUPO
		SALDO	    := AGE1->SALDO
		SOMAENT	    := AGE1->SOMAENT
		QTDE00_30	:= AGE1->QTDE00_30
		QTDE31_60	:= AGE1->QTDE31_60
		QTDE61_90	:= AGE1->QTDE61_90
		QTDE91_180	:= AGE1->QTDE91_180
		QTDE180	    := AGE1->QTDE180
		
		QTDE81_540	:= AGE1->QTDE81_540
		QTDE41_900	:= AGE1->QTDE41_900
		QTDE900	    := AGE1->QTDE900
		
		
		VLR00_30	:= AGE1->VLR00_30
		VLR31_60	:= AGE1->VLR31_60
		VLR61_90	:= AGE1->VLR61_90
		VLR91_180	:= AGE1->VLR91_180
		VLR180  	:= AGE1->VLR180
		
		VLR181_540	:= AGE1->VLR181_540
		VLR541_900	:= AGE1->VLR541_900
		VLR900  	:= AGE1->VLR900
		
		
		CUSTOSB9	:= AGE1->CUSTOSB9
		TOTALSB9	:= AGE1->TOTALSB9
		
		//Criado por Allan - Prima em 23/08/2004
		If AGE1->CUSTOSB9 > 0
			QTD00_30	:= AGE1->VLR00_30/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD31_60	:= AGE1->VLR31_60/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD61_90	:= AGE1->VLR61_90/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD91_180	:= AGE1->VLR91_180/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD180	:= AGE1->VLR180/AGE1->CUSTOSB9
		EndIf
		
		
		If AGE1->CUSTOSB9 > 0
			QTD181_540	:= AGE1->VLR181_540/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD541_900	:= AGE1->VLR541_900/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD900	:= AGE1->VLR900/AGE1->CUSTOSB9
		EndIf
		
		
		
		
		S      	:= AGE1->S
		MASTER->(MsUnlock())
	Else
		dbSelectArea("MASTER")
		RecLock('MASTER',.F.)
		QTDE00_30	:= QTDE00_30 + AGE1->QTDE00_30
		QTDE31_60	:= QTDE31_60 + AGE1->QTDE31_60
		QTDE61_90	:= QTDE61_90 + AGE1->QTDE61_90
		QTDE91_180	:= QTDE91_180 + AGE1->QTDE91_180
		QTDE180	:= QTDE180 + AGE1->QTDE180
		
		QTDE81_540	:= QTDE81_540 + AGE1->QTDE81_540
		QTDE41_900	:= QTDE41_900 + AGE1->QTDE41_900
		QTDE900	:= QTDE900 + AGE1->QTDE900
		
		
		VLR00_30	:= VLR00_30  + AGE1->VLR00_30
		VLR31_60	:= VLR31_60  + AGE1->VLR31_60
		VLR61_90	:= VLR61_90  + AGE1->VLR61_90
		VLR91_180	:= VLR91_180 + AGE1->VLR91_180
		VLR180  	:= VLR180    + AGE1->VLR180
		
		VLR181_540	:= VLR181_540  + AGE1->VLR181_540
		VLR541_900	:= VLR541_900  + AGE1->VLR541_900
		VLR900  	:= VLR900      + AGE1->VLR900
		
		
		
		//Criado por Allan - Prima em 23/08/2004
		If AGE1->CUSTOSB9 > 0
			QTD00_30	:= AGE1->VLR00_30/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD31_60	:= AGE1->VLR31_60/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD61_90	:= AGE1->VLR61_90/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD91_180	:= AGE1->VLR91_180/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD180	:= AGE1->VLR180/AGE1->CUSTOSB9
		EndIf
		
		If AGE1->CUSTOSB9 > 0
			QTD181_540	:= AGE1->VLR181_540/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD541_900	:= AGE1->VLR541_900/AGE1->CUSTOSB9
		EndIf
		If AGE1->CUSTOSB9 > 0
			QTD900	:= AGE1->VLR900/AGE1->CUSTOSB9
		EndIf
		
		
		
		
		MASTER->(MsUnlock())
	Endif
	dbSelectArea("AGE1")
	dbSkip()
Enddo
Return()



/*

DESABILITADO EM 20041119
Static Function VerCusto(_cCodigo,_dDeData,_dAteData)
Custo := 0

cArq    := CriaTrab(NIL,.f.)

cCust := "SELECT SB9.B9_VINI1 Total, SB9.B9_QINI QTSALDO"
cCust := cCust + "  FROM "
cCust := cCust + RetSqlName("SB9") + ' SB9 WHERE'
cCust := cCust + "  SB9.D_E_L_E_T_ <> '*' "
cCust := cCust + "  AND   SB9.B9_FILIAL = '" +XFILIAL("SB9") + "' "
cCust := cCust + "  AND   SB9.B9_COD = '"    + _cCodigo + "' "
cCust := cCust + "  AND   SB9.B9_QINI > 0"
cCust := cCust + "  AND   SB9.B9_DATA BETWEEN " + Dtos(_dAteData) + " AND "  + Dtos(_dDeData)

TCQUERY cCust ALIAS Cust NEW

_TotQtd := 0
_TotVal := 0

dbSelectArea("Cust")
dbGotop()
While !EOF()
_TotQtd := _TotQtd + Cust->Total
_TotVal := _totVal + Cust->QTSALDO
DbSkip()
Enddo

Custo := _TotVal/_TotQtd
DbSelectArea("Cust")
DbCloseArea()
Return(Custo)

*/


Static Function S2OMAENT()
dbSelectArea('MASTER')
dbGotop()
ProcRegua(RECCOUNT())
dbGoTop()
While !eof()
	IncProc()
	RecLock('MASTER',.F.)
	// Soma as entrada nos peridos
	//SOMAENT	:= (QTDE00_30 + QTDE31_60 + QTDE61_90 + QTDE91_180 + QTDE180)
	SOMAENT	:= (QTDE00_30 + QTDE31_60 + QTDE61_90 + QTDE91_180 + QTDE180 + QTDE81_540 + QTDE41_900 + QTDE900)
	
	// Calcula as diferencas
	DIFEREN	:= TOTALSB9 - SOMAENT
	
	MASTER->(MsUnlock())
	dbSkip()
Enddo
Return()






//////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////
// ESte bloco trata componentes que nao tiveram entrada por nota fiscal mais tem saldo no
// SB9, proveniente de uma entrada interna de saldo inicial

Static Function SB9SemEntrada()

dbSelectArea('TMPSB91')
dbGotop()
ProcRegua(RECCOUNT())
dbGoTop()
While !eof()
	IncProc()
	dbSelectArea('AGE1')
	If !dbSeek(TMPSB91->CODIGO)
		// Nao achou faz inclusao manual
		dbSelectArea('SB1')
		dbSetOrder(1)
		dbSeek(Xfilial('SB1') + TMPSB91->CODIGO)
		
		
		dbSelectArea('AGE1')
		RecLock('AGE1',.T.)
		NOME 	      := SB1->B1_DESC
		TIPO        := SB1->B1_TIPO
		GRUPO       := SB1->B1_GRUPO
		CODIGO      := TMPSB91->CODIGO
		SALDO       := TMPSB91->QTSALDO
		CUSTOSB9    := TMPSB91->VALORTOT / TMPSB91->QTSALDO
		TOTALSB9    := TMPSB91->VALORTOT
		AGE1->(MsUnlock())
	Endif
	dbSelectArea('TMPSB91')
	dbSkip()
Enddo
Return()








Static Function GeraTipo()
// Aglutina Tipos iguais
dbSelectArea("MASTER")
dbGotop()
ProcRegua(RECCOUNT())
dbGotop()
While !eof()
	IncProc()
	dbSelectArea("TIPO")
	If !dbSeek(MASTER->TIPO)
		dbSelectArea("TIPO")
		RecLock('TIPO',.T.)
		CODIGO	    := MASTER->CODIGO
		NOME	    := MASTER->NOME
		TIPO       := MASTER->TIPO
		GRUPO      := MASTER->GRUPO
		SALDO	    := MASTER->SALDO
		SOMAENT	:= MASTER->SOMAENT
		QTDE00_30	:= MASTER->QTDE00_30
		QTDE31_60	:= MASTER->QTDE31_60
		QTDE61_90	:= MASTER->QTDE61_90
		QTDE91_180	:= MASTER->QTDE91_180
		QTDE180	:= MASTER->QTDE180
		
		
		QTDE81_540	:= MASTER->QTDE81_540
		QTDE41_900	:= MASTER->QTDE41_900
		QTDE900	    := MASTER->QTDE900
		
		
		
		//Criado por Allan - Prima em 23/08/2004
		QTD00_30	:= MASTER->QTD00_30
		QTD31_60	:= MASTER->QTD31_60
		QTD61_90	:= MASTER->QTD61_90
		QTD91_180	:= MASTER->QTD91_180
		QTD180	    := MASTER->QTD180
		
		QTD181_540	:= MASTER->QTD181_540
		QTD541_900	:= MASTER->QTD541_900
		QTD900	    := MASTER->QTD900
		
		
		VLR00_30	:= MASTER->VLR00_30
		VLR31_60	:= MASTER->VLR31_60
		VLR61_90	:= MASTER->VLR61_90
		VLR91_180	:= MASTER->VLR91_180
		VLR180  	:= MASTER->VLR180
		
		VLR181_540	:= MASTER->VLR181_540
		VLR541_900	:= MASTER->VLR541_900
		VLR900  	:= MASTER->VLR900
		
		
		
		CUSTOSB9	:= MASTER->CUSTOSB9
		TOTALSB9	:= MASTER->TOTALSB9
		
		S      	:= MASTER->S
		TIPO->(MsUnlock())
	Else
		dbSelectArea("TIPO")
		RecLock('TIPO',.F.)
		QTDE00_30	:= QTDE00_30 + MASTER->QTDE00_30
		QTDE31_60	:= QTDE31_60 + MASTER->QTDE31_60
		QTDE61_90	:= QTDE61_90 + MASTER->QTDE61_90
		QTDE91_180	:= QTDE91_180 + MASTER->QTDE91_180
		QTDE180	:= QTDE180 + MASTER->QTDE180
		
		QTDE81_540	:= QTDE81_540 + MASTER->QTDE81_540
		QTDE41_900	:= QTDE41_900 + MASTER->QTDE41_900
		QTDE900	    := QTDE900 + MASTER->QTDE900
		
		
		//Criado por Allan - Prima em 23/08/2004
		QTD00_30	:= QTD00_30 + MASTER->QTD00_30
		QTD31_60	:= QTD31_60 + MASTER->QTD31_60
		QTD61_90	:= QTD61_90 + MASTER->QTD61_90
		QTD91_180	:= QTD91_180 + MASTER->QTD91_180
		QTD180	    := QTD180 + MASTER->QTD180
		
		QTD181_540	:= QTD181_540 + MASTER->QTD181_540
		QTD541_900	:= QTD541_900 + MASTER->QTD541_900
		QTD900	    := QTD900 + MASTER->QTD900
		
		
		
		VLR00_30	:= VLR00_30  + MASTER->VLR00_30
		VLR31_60	:= VLR31_60  + MASTER->VLR31_60
		VLR61_90	:= VLR61_90  + MASTER->VLR61_90
		VLR91_180	:= VLR91_180 + MASTER->VLR91_180
		VLR180  	:= VLR180    + MASTER->VLR180
		
		VLR181_540	:= VLR181_540  + MASTER->VLR181_540
		VLR541_900	:= VLR541_900  + MASTER->VLR541_900
		VLR900  	:= VLR900    + MASTER->VLR900
		
		
		
		TIPO->(MsUnlock())
	Endif
	dbSelectArea("MASTER")
	dbSkip()
Enddo
Return()





Static Function GeraGrupo()
// Aglutina Grupo iguais
dbSelectArea("MASTER")
dbGotop()
ProcRegua(RECCOUNT())
dbGotop()
While !eof()
	IncProc()
	dbSelectArea("fGrupo")
	If !dbSeek(MASTER->GRUPO)
		dbSelectArea("fGrupo")
		RecLock('fGrupo',.T.)
		CODIGO	    := MASTER->CODIGO
		NOME	    := MASTER->NOME
		TIPO       := MASTER->TIPO
		GRUPO      := MASTER->GRUPO
		SALDO	    := MASTER->SALDO
		SOMAENT	:= MASTER->SOMAENT
		QTDE00_30	:= MASTER->QTDE00_30
		QTDE31_60	:= MASTER->QTDE31_60
		QTDE61_90	:= MASTER->QTDE61_90
		QTDE91_180	:= MASTER->QTDE91_180
		QTDE180	:= MASTER->QTDE180
		
		QTDE81_540	:= MASTER->QTDE81_540
		QTDE41_900	:= MASTER->QTDE41_900
		QTDE900	    := MASTER->QTDE900
		
		
		//Criado por Allan - Prima em 23/08/2004
		QTD00_30	:= MASTER->QTD00_30
		QTD31_60	:= MASTER->QTD31_60
		QTD61_90	:= MASTER->QTD61_90
		QTD91_180	:= MASTER->QTD91_180
		QTD180	    := MASTER->QTD180
		
		QTD181_540	:= MASTER->QTD181_540
		QTD541_900	:= MASTER->QTD541_900
		QTD900	    := MASTER->QTD900
		
		
		VLR00_30	:= MASTER->VLR00_30
		VLR31_60	:= MASTER->VLR31_60
		VLR61_90	:= MASTER->VLR61_90
		VLR91_180	:= MASTER->VLR91_180
		VLR180  	:= MASTER->VLR180
		
		VLR181_540	:= MASTER->VLR181_540
		VLR541_900	:= MASTER->VLR541_900
		VLR900  	:= MASTER->VLR900
		
		
		
		CUSTOSB9	:= MASTER->CUSTOSB9
		TOTALSB9	:= MASTER->TOTALSB9
		S      	:= MASTER->S
		fGrupo->(MsUnlock())
	Else
		dbSelectArea("fGrupo")
		RecLock('fGrupo',.F.)
		QTDE00_30	:= QTDE00_30 + MASTER->QTDE00_30
		QTDE31_60	:= QTDE31_60 + MASTER->QTDE31_60
		QTDE61_90	:= QTDE61_90 + MASTER->QTDE61_90
		QTDE91_180	:= QTDE91_180 + MASTER->QTDE91_180
		QTDE180	:= QTDE180 + MASTER->QTDE180
		
		QTDE81_540	:= QTDE81_540 + MASTER->QTDE81_540
		QTDE41_900	:= QTDE41_900 + MASTER->QTDE41_900
		QTDE900	    := QTDE900 + MASTER->QTDE900
		
		
		//Criado por Allan - Prima em 23/08/2004
		QTD00_30	:= QTD00_30 + MASTER->QTD00_30
		QTD31_60	:= QTD31_60 + MASTER->QTD31_60
		QTD61_90	:= QTD61_90 + MASTER->QTD61_90
		QTD91_180	:= QTD91_180 + MASTER->QTD91_180
		QTD180	    := QTD180 + MASTER->QTD180
		
		QTD181_540	:= QTD181_540 + MASTER->QTD181_540
		QTD541_900	:= QTD541_900 + MASTER->QTD541_900
		QTD900	    := QTD900 + MASTER->QTD900
		
		
		VLR00_30	:= VLR00_30  + MASTER->VLR00_30
		VLR31_60	:= VLR31_60  + MASTER->VLR31_60
		VLR61_90	:= VLR61_90  + MASTER->VLR61_90
		VLR91_180	:= VLR91_180 + MASTER->VLR91_180
		VLR180  	:= VLR180    + MASTER->VLR180
		
		VLR181_540	:= VLR181_540  + MASTER->VLR181_540
		VLR541_900	:= VLR541_900  + MASTER->VLR541_900
		VLR900  	:= VLR900    + MASTER->VLR180
		
		
		fGrupo->(MsUnlock())
	Endif
	dbSelectArea("MASTER")
	dbSkip()
Enddo
Return()


/*

_dDeDataCompra	:= _dDataMovimento
_dAteDataCompra := _dDeDataCompra - 30
_CustoAtu := VerCusto(AGE1->CODIGO,_dDeDataCompra,_dAteDataCompra)
dbSelectArea("MASTER")
If _CustoAtu > 0
QTD00_30	:= AGE1->VLR00_30/_CustoAtu
EndIf

_dDeDataCompra	:= _dAteDataCompra - 1
_dAteDataCompra := _dAteDataCompra - 30
_CustoAtu := VerCusto(AGE1->CODIGO,_dDeDataCompra,_dAteDataCompra)
dbSelectArea("MASTER")
If _CustoAtu > 0
QTD31_60	:= AGE1->VLR31_60/_CustoAtu
EndIf

_dDeDataCompra	:= _dAteDataCompra - 1
_dAteDataCompra := _dAteDataCompra - 30
_CustoAtu := VerCusto(AGE1->CODIGO,_dDeDataCompra,_dAteDataCompra)
dbSelectArea("MASTER")
If _CustoAtu > 0
QTD61_90	:= AGE1->VLR61_90/_CustoAtu
EndIf

_dDeDataCompra	:= _dAteDataCompra - 1
_dAteDataCompra := _dAteDataCompra - 30
_CustoAtu := VerCusto(AGE1->CODIGO,_dDeDataCompra,_dAteDataCompra)
dbSelectArea("MASTER")
If _CustoAtu > 0
QTD91_180	:= AGE1->VLR91_180/_CustoAtu
EndIf

_dDeDataCompra	:= _dAteDataCompra - 1
_dAteDataCompra := _dAteDataCompra - 30
_CustoAtu := VerCusto(AGE1->CODIGO,_dDeDataCompra,_dAteDataCompra)
dbSelectArea("MASTER")
If _CustoAtu > 0
QTD180	:= AGE1->VLR180/_CustoAtu
EndIf

*/





//------------------------WEEK
Static Function Imp1WEEK()
aWEEK1              := {}
aWEEKCampos		    := {}

aAdd( aWEEKCampos, { "TIPO"    ,"C"  ,2,0  } )
aAdd( aWEEKCampos, { "FAIXA"   ,"C"  ,20,0 } )
aAdd( aWEEKCampos, { "CODIGO"  ,"C"  ,15,0 } )
aAdd( aWEEKCampos, { "NOME"    ,"C"  ,50,0 } )
aAdd( aWEEKCampos, { "VALOR"   ,"N"  ,16,4 } )

WEEK1   := CriaTrab( aWEEKCampos, .t. )
dbUseArea(.T.,,WEEK1,"WEEK1",.F.,.F.)
cKey   := "TIPO+CODIGO"
cCond  := ""
cIndex := CriaTrab(NIL,.F.)
IndRegua( "WEEK1" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")

//----------------------------
dbSelectArea("MASTER")
dbGotop()
ProcRegua(RECCOUNT())
dbGotop()
While !eof()
	IncProc()
	dbSelectArea("MASTER")
	
	//If !dbSeek(MASTER->CODIGO)
	
	dbSelectArea("WEEK1")
	
	//00A30
	RecLock('WEEK1',.T.)
	IF MASTER->TIPO <> 'PA' .OR. MASTER->TIPO <> 'PI'
	   TIPO   :='MP'
	   ELSE
	   TIPO   :=MASTER->TIPO
	ENDIF   
	CODIGO :=MASTER->CODIGO
	NOME   :=MASTER->NOME
	FAIXA  :="00A30"
	VALOR  :=MASTER->VLR00_30
	WEEK1->(MsUnlock())
	//31A60
	RecLock('WEEK1',.T.)
	IF MASTER->TIPO <> 'PA' .OR. MASTER->TIPO <> 'PI'
	   TIPO   :='MP'
	   ELSE
	   TIPO   :=MASTER->TIPO
	ENDIF   
	TIPO   :=MASTER->TIPO
	CODIGO :=MASTER->CODIGO
	NOME   :=MASTER->NOME
	FAIXA  :="31A60"
	VALOR  :=MASTER->VLR31_60
	WEEK1->(MsUnlock())
	//61A90
	RecLock('WEEK1',.T.)
	IF MASTER->TIPO <> 'PA' .OR. MASTER->TIPO <> 'PI'
	   TIPO   :='MP'
	   ELSE
	   TIPO   :=MASTER->TIPO
	ENDIF   
	TIPO   :=MASTER->TIPO
	CODIGO :=MASTER->CODIGO
	NOME   :=MASTER->NOME
	FAIXA  :="61A90"
	VALOR  :=MASTER->VLR61_90
	WEEK1->(MsUnlock())
	//91A180
	RecLock('WEEK1',.T.)
	IF MASTER->TIPO <> 'PA' .OR. MASTER->TIPO <> 'PI'
	   TIPO   :='MP'
	   ELSE
	   TIPO   :=MASTER->TIPO
	ENDIF   
	TIPO   :=MASTER->TIPO
	CODIGO :=MASTER->CODIGO
	NOME   :=MASTER->NOME
	FAIXA  :="91A180"
	VALOR  :=MASTER->VLR91_180
	WEEK1->(MsUnlock())
	//181A360
	RecLock('WEEK1',.T.)
	IF MASTER->TIPO <> 'PA' .OR. MASTER->TIPO <> 'PI'
	   TIPO   :='MP'
	   ELSE
	   TIPO   :=MASTER->TIPO
	ENDIF   
	TIPO   :=MASTER->TIPO
	CODIGO :=MASTER->CODIGO
	NOME   :=MASTER->NOME
	FAIXA  :="181A360"
	VALOR  :=MASTER->VLR181_540
	WEEK1->(MsUnlock())
	//361A540
	RecLock('WEEK1',.T.)
	IF MASTER->TIPO <> 'PA' .OR. MASTER->TIPO <> 'PI'
	   TIPO   :='MP'
	   ELSE
	   TIPO   :=MASTER->TIPO
	ENDIF   
	TIPO   :=MASTER->TIPO
	CODIGO :=MASTER->CODIGO
	NOME   :=MASTER->NOME
	FAIXA  :="361A540"
	VALOR  :=MASTER->VLR541_900
	WEEK1->(MsUnlock())
	//+540
	RecLock('WEEK1',.T.)
	IF MASTER->TIPO <> 'PA' .OR. MASTER->TIPO <> 'PI'
	   TIPO   :='MP'
	   ELSE
	   TIPO   :=MASTER->TIPO
	ENDIF   
	TIPO   :=MASTER->TIPO
	CODIGO :=MASTER->CODIGO
	NOME   :=MASTER->NOME
	FAIXA  :="+540"
	VALOR  :=MASTER->VLR900
	WEEK1->(MsUnlock())
	
	//Endif
	dbSelectArea("MASTER")
	dbSkip()
Enddo
dbSelectArea("WEEK1")
COPY TO WEEK1
//WEEK1->(DbCloseArea())
//MSGALET("GERADO WEEK1.DBF")
RETURN

//----------------------------


















//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////





Static Function Imp1QTD_MASTER()

SetPrvt("titulo,aLinha,nomeprog,lAbortPrint,nLastKey,cbtxt,cbcont,cabec1,cabec2,li,nCaract,m_pag,wnrel,cPerg,cString,aOrd,Tamanho,nPag,aReturn")
SetPrvt("CDESC1,CDESC2,CDESC3,_cAtualCod,_cAtualQTD,_cAtualValor,_cAtualLinha,_cTotalQTD,_cTotalValor")


// Variaveis totalizadoras do relatorio
VLR0030   :=   0
VLR3160   :=   0
VLR6190   :=   0
VLR91180  :=   0
VLR180x   :=   0

VLR181540 := 0
VLR541900 := 0
VLR900x   := 0

QTD0030  := 0
QTD3160  := 0
QTD6190  := 0
QTD91180 := 0
QTD180x  := 0

QTD181540 := 0
QTD541900 := 0
QTD900x   := 0


// -16 caracteres na Descricao
cabec1      := OemToAnsi("Codigo          Descricao                          Tipo Grupo     1 a 30 Dias !!     31 a 60 Dias !!    61 a 90 Dias !!     91 a 180 Dias !!    181 a 360 Dias  !!    361 a 540 Dias  !!    541 Dias em Diante")
cabec2      := OemToAnsi("                                                                  Saldo Quant.!!      Saldo Quant.!!     Saldo Quant.!!       Saldo Quant.!!        Saldo Quant.!!       Saldo Quant. !!        Saldo Quant   ")

titulo      := OemToAnsi("INVENTORY  AGING      Data Base de Fechamento  " + Dtoc(_dDataMovimento)) + "           Saldo Quantidade"
aReturn     := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
aLinha      := { }
nomeprog    := "AGE01"
lAbortPrint := .F.
nLastKey    := 0
cbtxt    := SPACE(10)
cbcont   := 0
//cabec2   := ""
li       := 80
nCaract  := 15
m_pag    := 1
wnrel    := "AGE01"
cPerg    := ""
cString  := "SB1"
aOrd     := {}
Tamanho  := "G"
nPag     := 62
wnrel    := Setprint(cString, wnrel,cPerg, @Titulo, cDesc1, cDesc2, cDesc3, .f., aOrd, .t., Tamanho)

If LastKey() == 27 .Or. nLastkey == 27
	Return
EndIf
SetDefault(aReturn, cString)
If LastKey() == 27 .Or. nLastkey == 27
	Return
EndIf
nCaract    := IIF( aReturn[4]==1,15,18 )
// esta opção na impressão esta tratando VALORES. VAMOS CRIAR A FUNÇÃO  Imp5Detail PARA PROCESSAR QUANTIDADE       Processa( {|| Imp2QTDDetail()},"Impressao em andamento" )
Processa( {|| Imp2QTDDetail()},"Impressao em andamento" )
Return














Static Function Imp2QTDDetail()
dbSelectarea("MASTER")
dbGotop()
ProcRegua(RecCount())
dbGotop()
@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
li := 9
While !Eof()
	IncProc()
	If li >= 55
		Roda(cbcont,cbtxt,tamanho)
		@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
		Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
		li := 9
	EndIf
	@ li, 0  pSay CODIGO +" "+ SubStr(NOME,1,34)+" "+TIPO+" " + GRUPO +" " + ;
	Transform(QTD00_30 ,"@E  99,999,999,999.99")+" !! " + transform(QTD31_60 ,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(QTD61_90 ,"@E  99,999,999,999.99")+" !! " + transform(QTD91_180,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(QTD181_540,"@E  99,999,999,999.99")+" !! " + transform(QTD541_900,"@E 99,999,999,999.99")+" !! "+  	;
	Transform(QTD900   ,"@E  99,999,999,999.99")
	
	//	@ li, 0  pSay CODIGO +" "+ SubStr(NOME,1,34)+" "+TIPO+" " + GRUPO +" " +;
	//	Transform(VLR181_540,"@E 999,999,999.99")+ " !!" + transform(VLR541_900,"@E 99,999,999,999.99")+ " !" +transform(QTD41_900,"@E 99,999,999.99") +" !!" + Transform(VLR900,"@E 999,999,999.99")+" !" + Transform(QTD900,"@E 99,999,999.99");
	
	
	
	VLR0030  :=   VLR0030 + MASTER->VLR00_30
	VLR3160  :=   VLR3160 + MASTER->VLR31_60
	VLR6190  :=   VLR6190 + MASTER->VLR61_90
	VLR91180 :=   VLR91180+ MASTER->VLR91_180
	VLR180x  :=   VLR180x + MASTER->VLR180
	
	VLR181540 :=   VLR181540 + MASTER->VLR181_540
	VLR541900 :=   VLR541900 + MASTER->VLR541_900
	VLR900x   :=   VLR900x   + MASTER->VLR900
	
	
	
	QTD0030  :=   QTD0030  + MASTER->QTD00_30
	QTD3160  :=   QTD3160  + MASTER->QTD31_60
	QTD6190  :=   QTD6190  + MASTER->QTD61_90
	QTD91180 :=   QTD91180 + MASTER->QTD91_180
	QTD180x  :=   QTD180x  + MASTER->QTD180
	
	QTD181540 :=   QTD181540  + MASTER->QTD61_90
	QTD541900 :=   QTD541900  + MASTER->QTD91_180
	QTD900x   :=   QTD900x    + MASTER->QTD180
	
	
	dbSkip()
	li := li + 1
	If li >= 55
		Roda(cbcont,cbtxt,tamanho)
		@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
		Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
		li := 9
	EndIf
Enddo

li := li + 1
If li >= 55
	Roda(cbcont,cbtxt,tamanho)
	@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
	Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
	li := 9
EndIf

//@ li, 0  pSay "                                                            --------------                 ---------------                 ---------------                 ------------------                 ---------------                                  "
li := li + 1
If li >= 55
	Roda(cbcont,cbtxt,tamanho)
	@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
	Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
	li := 9
EndIf

//@ li+1, 81  pSay Transform(VLR0030,"@E 999,999,999.9999")
//@ li+1,101  pSay Transform(VLR3160,"@E 999,999,999.9999")
//@ li+1,122  pSay Transform(VLR6190,"@E 999,999,999.9999")
//@ li+1,142  pSay Transform(VLR91180,"@E 999,999,999.9999")
//@ li+1,163  pSay Transform(VLR180x,"@E 999,999,999.9999")

//QTD0030  :=   QTD0030  + MASTER->QTDE00_30
//QTD3160  :=   QTD3160  + MASTER->QTDE31_60
//QTD6190  :=   QTD6190  + MASTER->QTDE61_90
//QTD91180 :=   QTD91180 + MASTER->QTDE91_180
//QTD180x  :=   QTD180x  + MASTER->QTDE180


//@ li, 0  pSay "                                                           " +  Transform(VLR0030,"@E 999,999,999.99")+" !" + Transform(QTD0030,"@E 99,999,999.99") +" !!" + transform(VLR3160,"@E 999,999,999.99")+" !"+ Transform(QTD3160,"@E 99,999,999.99") +" !!"+;
//                                                Transform(VLR6190,"@E 999,999,999.99")+ " !" + Transform(QTD6190,"@E 99,999,999.99")+" !!" + transform(VLR91180,"@E 99,999,999,999.99")+ " !" +transform(QTD91180,"@E 99,999,999.99") +" !!" + Transform(VLR180x,"@E 999,999,999.99")+" !" + Transform(QTD180x,"@E 999,999,999.99")

@ li, 0  pSay "                                                           " +;
Transform(QTD0030  ,"@E 99,999,999,999.99")+"    " + transform(QTD3160 ,"@E 99,999,999,999.99")+"    " +;     //12
Transform(QTD6190  ,"@E 99,999,999,999.99")+"    " + transform(QTD91180,"@E 99,999,999,999.99")+"    " +; //34
Transform(QTD181540,"@E 99,999,999,999.99")+"      " +Transform(QTD541900,"@E 99,999,999,999.99")+"      " +; //56
Transform(QTD900x  ,"@E 99,999,999,999.99")                                                                                //7




li := li + 2
If li >= 55
	Roda(cbcont,cbtxt,tamanho)
	@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
	Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
	li := 9
EndIf

TipoTotal()
GrupoTotal()



li := li + 2
If li >= 55
	Roda(cbcont,cbtxt,tamanho)
	@ 00, 000 PSAY Chr(15)                // Compressao de Impressao
	Cabec( titulo, cabec1, cabec2, nomeprog, tamanho, nCaract )
	li := 9
EndIf

//VLR181540 := 0
//VLR541900 := 0
//VLR900x   := 0


@ li, 01 pSay "Total Geral R$ " + Transform(VLR0030+VLR3160+VLR6190+VLR91180+VLR181540+VLR541900+VLR900x,"@E 999,999,999.9999")


@ LI+3,01 PSAY "Empresa                     : " + cEMPRESA
@ LI+4,01 PSAY "Considera material terceiro : " + cEXIBETERCEIRO
@ LI+5,01 PSAY "Considera tipos             : " + _cTIPOCONSIDERA
@ LI+6,01 PSAY "Tipo saldo                  : " + cSB2SB9
@ LI+7,01 PSAY "Considera Almoxarifado      : " + cALMOX

//@ li+1, 01 pSay "Total Geral Quant. " + Transform(QTD0030+QTD3160+QTD6190+QTD91180+QTD180x,"@E 999,999,999.9999")

Roda(cbcont,cbtxt,tamanho)
Set Device To Screen
If aReturn[5] == 1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif
MS_FLUSH()
dbSelectarea("MASTER")
dbGotop()
dbSelectArea('AGE1')
Return()




