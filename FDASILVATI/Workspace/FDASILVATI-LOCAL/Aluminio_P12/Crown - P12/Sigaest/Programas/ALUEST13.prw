#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUEST13 ³AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 09/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Relatorio para listagem do processamento dos arquivos      ³±±
±±³          ³ XML processados pelo sistema                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUEST13()

Local cDesc1         	:= "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         	:= "de acordo com os parametros informados pelo usuario."
Local cDesc3         	:= ""
Local cPict          	:= ""
Local titulo       		:= "Relatório de Arquivos XML Processados"
Local nLin         		:= 80
Local imprime      		:= .T.
Local aOrd 				:= {}
Local Cabec2       		:= ""
Local Cabec1       		:= "NF/Serie           |Chave XML/NFE                                    |Data Dig |Hora"
				 //        "123456789d123456789v123456789t123456789q123456789c123456789s123456789s123456789o123456789n123456789C123456789d123456789v123456789t123456789q123456789c123456789s123456789s123456789o123456789n123456789D123456789d123456789v"

Private lEnd         	:= .F.
Private lAbortPrint  	:= .F.
Private CbTxt        	:= ""
Private limite          := 80
Private tamanho         := "M"
Private nomeprog        := "ALEST13r" 
Private nTipo           := 18
Private aReturn         := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    	:= 0
Private cbtxt      		:= Space(10)
Private cbcont     		:= 00
Private CONTFL     		:= 01
Private m_pag      		:= 01
Private wnrel      		:= "ALEST13r" 
Private cPerg      		:= "ALEST13p"
Private cString 		:= "ZZB"

ALEST13p(cPerg)
//pergunte(cPerg,.F.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return()


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  09/06/10   º±±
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

Local nOrdem

_cForn 		:= ""
_nTotal 	:= 0
_nTotalG	:= 0
_nTotalA	:= 0
_nTotalM	:= 0
_aExcel		:= {}

_cQuery := " "
_cQuery += " Select " 

if mv_par01 == 1 //Sintetico
	_cQuery += " F1_FORNECE, F1_LOJA, ZZB_FORNEC, Count(F1_CHVNFE) Total "
else  //Analitico
	_cQuery += " * " 
endif

_cQuery += " from " + RetSqlName("SF1") + " SF1 "
_cQuery += "   Inner Join " + RetSqlName("SD1") + " SD1 "
_cQuery += "    on SD1.D_E_L_E_T_ <> '*' and D1_DOC = F1_DOC and D1_SERIE = F1_SERIE and D1_FILIAL = F1_FILIAL "
_cQuery += "    and D1_FORNECE = F1_FORNECE "

_cQuery += "   Full Join " + RetSqlName("ZZB") + " ZZB "
_cQuery += "    on ZZB.D_E_L_E_T_ <> '*' and ZZB_DOC = F1_DOC and ZZB_SERIE = F1_SERIE "
_cQuery += "    and ZZB_FORNEC = (F1_FORNECE||F1_LOJA) "
//_cQuery += "    and ZZB_FIL = F1_FILIAL "

_cQuery += " where SF1.D_E_L_E_T_ <> '*' "
_cQuery += " and F1_DTDIGIT between '" + dtos(mv_par02) + "' and '" + dtos(mv_par03) + "' "
_cQuery += " and F1_FORNECE between '" + mv_par04 + "' and '" + mv_par05 + "' "
_cQuery += " and F1_FILIAL = '" + xFilial("SF1") + "' "
_cQuery += " and F1_ESPECIE = '" + mv_par08 + "' "

if mv_par06 == 2  //So manual
	_cQuery += " and F1_CHVNFE = ' ' "
endif

if mv_par06 == 3 //So XML
	_cQuery += " and F1_CHVNFE <> ' ' "
endif

if mv_par01 == 1 //Sintetico
	_cQuery += " Group By F1_FORNECE, F1_LOJA, ZZB_FORNEC "
	_cQuery += " ORDER BY F1_FORNECE, F1_LOJA "
else  //Analitico
	_cQuery += " order by F1_FORNECE, F1_LOJA, F1_EMISSAO, F1_DOC "
endif

_cQuery:=Changequery(_cQuery)
//MemoWrite("ALUEST13.SQL", _cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,_cQuery), 'TRB1', .F., .T.)

if mv_par01 == 1
	AAdd(_aExcel, {"Fornecedor", "Loja", "Nome", "Entrada", "Quantidade"} )
else
	AAdd(_aExcel, {"Fornecedor", "Loja", "Nome", "Nota", "Serie", "Chave NFe", "Data Digitação", "Hora", "Entrada" } )
endif

dbSelectArea("TRB1")
SetRegua(RecCount())
dbGoTop()

While !EOF()

   	If lAbortPrint
      	@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      	Exit
   	Endif

   	If nLin > 55
      	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
    	nLin := 8
   	Endif

	if _cForn <> (TRB1->F1_FORNECE + TRB1->F1_LOJA)

		DbSelectArea("SA2")
		DbSetOrder(1)
		DbGoTop()
		DbSeek(xFilial("SA2") + TRB1->F1_FORNECE + TRB1->F1_LOJA)
		
		nLin++
		@nLin,001 PSAY TRB1->F1_FORNECE +"/"+ TRB1->F1_LOJA + " - " + SA2->A2_NOME
		nLin++

	endif

	if mv_par01 == 1 //Sintetico

		if empty(TRB1->ZZB_FORNECE)
		   	@nLin,005 PSAY "Entrada(s) Manual(is): " 
		   	@nLin,035 PSAY str(TRB1->TOTAL)
		   	_nTotalM += (TRB1->TOTAL)
		Else
		   	@nLin,005 PSAY "Entrada(s) Automática(s): " 
		   	@nLin,035 PSAY str(TRB1->TOTAL)
		   	_nTotalA += (TRB1->TOTAL)
		endif
		
		_nTotal += (TRB1->TOTAL)

		AAdd(_aExcel, {TRB1->F1_FORNECE, TRB1->F1_LOJA, SA2->A2_NOME, iIf(empty(TRB1->ZZB_FORNECE),;
						"Manual","Automática"), TRB1->TOTAL} )

	else  //Analitico

		@nLin,005 PSAY TRB1->F1_DOC + "/" + TRB1->F1_SERIE

		if !empty(TRB1->F1_CHVNFE)
			@nLin,020 PSAY TRB1->F1_CHVNFE
		else
			@nLin,020 PSAY "Entrada Manual"
		endif

		//@nLin,070 PSAY DTOC(stod(TRB1->ZZB_DATA))
		@nLin,070 PSAY DTOC(stod(TRB1->F1_DTDIGIT))
		@nLin,080 PSAY TRB1->ZZB_HORA

		AAdd(_aExcel, {TRB1->F1_FORNECE, TRB1->F1_LOJA, SA2->A2_NOME, TRB1->F1_DOC, TRB1->F1_SERIE,;
						"'" + TRB1->F1_CHVNFE + "'", DTOC(stod(TRB1->F1_DTDIGIT)), TRB1->ZZB_HORA, ;
						iIf(empty(TRB1->F1_CHVNFE),"Manual","Automática") } )

	endif

	_cForn := TRB1->F1_FORNECE + TRB1->F1_LOJA

   	nLin++

	dbSelectArea("TRB1")
	dbSkip()

	if mv_par01 == 1 //Sintetico
		if eof() .or. _cForn <> (TRB1->F1_FORNECE + TRB1->F1_LOJA)
			_nTotalG += _nTotal
			@nLin,005 PSAY "Total: " 
			@nLin,035 PSAY str(_nTOTAL)
			_nTotal	:= 0
			nLin++
		endif
	endif

End

dbSelectArea("TRB1")
DbCloseArea()

if mv_par01 == 1 //Sintetico
	nLin++
	nLin++
	@nLin,001 PSAY "Totais"
	nLin++
	@nLin,005 PSAY "Entrada(s) Automática(s): " 
	@nLin,035 PSAY str(_nTotalA)
	nLin++
	@nLin,005 PSAY "Entrada(s) Manual(is): " 
	@nLin,035 PSAY Str(_nTotalM)
	nLin++
	@nLin,005 PSAY "Total: " 
	@nLin,035 PSAY str(_nTotalA + _nTotalM)
endif

if mv_par07 == 2
	DlgToExcel({ {"ARRAY", "Controle de XML", {}, _aExcel} }) 
endif

SET DEVICE TO SCREEN

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return()



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALEST13p ³AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 09/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Criacao das perguntas para o Relatorio                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function ALEST13p(cPerg)

cPerg := Padr(cPerg,10)

DbSelectArea("SX1")
DbSetOrder(1)

If ! DbSeek(cPerg+"01",.t.)
	Reclock("SX1",.t.)
	SX1->X1_GRUPO   := cPerg
	SX1->X1_ORDEM   := "01"
	SX1->X1_PERGUNT := "Tipo: "
	SX1->X1_VARIAVL := "Mv_ch1"
	SX1->X1_TIPO    := "N"
	SX1->X1_TAMANHO := 01
	SX1->X1_DECIMAL := 0
	SX1->X1_PRESEL  := 0
	SX1->X1_GSC     := "C"
	SX1->X1_VALID   := ""
	SX1->X1_VAR01   := "mv_par01"
	SX1->X1_DEF01   := "Sintetico"
	SX1->X1_DEF02   := "Analitico"
	SX1->X1_F3      := ""
EndIf

If ! DbSeek(cPerg+"02",.t.)
	Reclock("SX1",.t.)
	SX1->X1_GRUPO   := cPerg
	SX1->X1_ORDEM   := "02"
	SX1->X1_PERGUNT := "Da Data: "
	SX1->X1_VARIAVL := "Mv_ch2"
	SX1->X1_TIPO    := "D"
	SX1->X1_TAMANHO := 08
	SX1->X1_DECIMAL := 0
	SX1->X1_PRESEL  := 0
	SX1->X1_GSC     := "G"
	SX1->X1_VALID   := ""
	SX1->X1_VAR01   := "mv_par02"
	SX1->X1_DEF01   := ""
	SX1->X1_F3      := ""
EndIf

If ! DbSeek(cPerg+"03",.t.)
	Reclock("SX1",.t.)
	SX1->X1_GRUPO   := cPerg
	SX1->X1_ORDEM   := "03"
	SX1->X1_PERGUNT := "Até Data: "
	SX1->X1_VARIAVL := "Mv_ch3"
	SX1->X1_TIPO    := "D"
	SX1->X1_TAMANHO := 08
	SX1->X1_DECIMAL := 0
	SX1->X1_PRESEL  := 0
	SX1->X1_GSC     := "G"
	SX1->X1_VALID   := ""
	SX1->X1_VAR01   := "mv_par03"
	SX1->X1_DEF01   := ""
	SX1->X1_F3      := ""
EndIf

If ! DbSeek(cPerg+"04",.t.)
	Reclock("SX1",.t.)
	SX1->X1_GRUPO   := cPerg
	SX1->X1_ORDEM   := "04"
	SX1->X1_PERGUNT := "Do Fornecedor: "
	SX1->X1_VARIAVL := "Mv_ch4"
	SX1->X1_TIPO    := "C"
	SX1->X1_TAMANHO := 06
	SX1->X1_DECIMAL := 0
	SX1->X1_PRESEL  := 0
	SX1->X1_GSC     := "G"
	SX1->X1_VALID   := ""
	SX1->X1_VAR01   := "mv_par04"
	SX1->X1_DEF01   := ""
	SX1->X1_F3      := "SA2"
EndIf

If ! DbSeek(cPerg+"05",.t.)
	Reclock("SX1",.t.)
	SX1->X1_GRUPO   := cPerg
	SX1->X1_ORDEM   := "05"
	SX1->X1_PERGUNT := "Até Fornecedor: "
	SX1->X1_VARIAVL := "Mv_ch5"
	SX1->X1_TIPO    := "C"
	SX1->X1_TAMANHO := 06
	SX1->X1_DECIMAL := 0
	SX1->X1_PRESEL  := 0
	SX1->X1_GSC     := "G"
	SX1->X1_VALID   := ""
	SX1->X1_VAR01   := "mv_par05"
	SX1->X1_DEF01   := ""
	SX1->X1_F3      := "SA2"
EndIf

If ! DbSeek(cPerg+"06",.t.)
	Reclock("SX1",.t.)
	SX1->X1_GRUPO   := cPerg
	SX1->X1_ORDEM   := "06"
	SX1->X1_PERGUNT := "Notas: "
	SX1->X1_VARIAVL := "Mv_ch6"
	SX1->X1_TIPO    := "N"
	SX1->X1_TAMANHO := 01
	SX1->X1_DECIMAL := 0
	SX1->X1_PRESEL  := 0
	SX1->X1_GSC     := "C"
	SX1->X1_VALID   := ""
	SX1->X1_VAR01   := "mv_par06"
	SX1->X1_DEF01   := "Todas"
	SX1->X1_DEF02   := "Sem XML"
	SX1->X1_DEF03   := "Com XML"
	SX1->X1_F3      := ""
EndIf

If ! DbSeek(cPerg+"07",.t.)
	Reclock("SX1",.t.)
	SX1->X1_GRUPO   := cPerg
	SX1->X1_ORDEM   := "07"
	SX1->X1_PERGUNT := "Exporta Excel: "
	SX1->X1_VARIAVL := "Mv_ch7"
	SX1->X1_TIPO    := "N"
	SX1->X1_TAMANHO := 01
	SX1->X1_DECIMAL := 0
	SX1->X1_PRESEL  := 0
	SX1->X1_GSC     := "C"
	SX1->X1_VALID   := ""
	SX1->X1_VAR01   := "mv_par07"
	SX1->X1_DEF01   := "Não"
	SX1->X1_DEF02   := "Sim"
	SX1->X1_F3      := ""
EndIf

If !DbSeek(cPerg+"08",.t.)
	Reclock("SX1",.t.)
	SX1->X1_GRUPO   := cPerg
	SX1->X1_ORDEM   := "08"
	SX1->X1_PERGUNT := "Especie NF: "
	SX1->X1_VARIAVL := "Mv_ch8"
	SX1->X1_TIPO    := "C"
	SX1->X1_TAMANHO := 05
	SX1->X1_DECIMAL := 0
	SX1->X1_PRESEL  := 0
	SX1->X1_GSC     := "C"
	SX1->X1_VALID   := ""
	SX1->X1_VAR01   := "mv_par08"
	SX1->X1_DEF01   := ""
	SX1->X1_F3      := "42"
EndIf

return()