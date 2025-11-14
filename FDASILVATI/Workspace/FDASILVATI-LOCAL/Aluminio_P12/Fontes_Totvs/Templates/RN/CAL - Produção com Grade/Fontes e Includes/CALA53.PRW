#INCLUDE "CALA53.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CALA53   ³ Autor ³                       ³ Data ³ 30/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ranking de Produtos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Departamento de Vendas                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CALA53()

cPerg := "CALA53"

GeraX1()
IF !Pergunte(cPerg,.T.) 	/// le parametros na funcao GeraX1()
	return
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString   	:= "SD2"
cTitulo		:= STR0001 + SUBSTR(DTOS(MV_PAR03),7,2) + "/" + SUBSTR(DTOS(MV_PAR03),5,2) + "/" + SUBSTR(DTOS(MV_PAR03),1,4) + STR0002 + SUBSTR(DTOS(MV_PAR04),7,2) + "/" + SUBSTR(DTOS(MV_PAR04),5,2) + "/" + SUBSTR(DTOS(MV_PAR04),1,4) //"Ranking de Produtos      "###" até "
Wnrel		:= "CALA53"
cDesc1  	:= STR0003 //"Emite Ranking de Produtos"
cDesc2  	:= ""
cDesc3  	:= ""
lHabilDict	:= .F.
aOrdemIndex := NIL
lHabilCompr	:= .T.
cTamRelato	:= "M"
aReturn  := { STR0004, 1,STR0005, 2, 2, 1,"",0 } //"Especial"###"Administracao"
nLastKey    := 0
//                        1         2         3         4         5         6         7         8         9         0         1         2         3
//              012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
cCabec1		:=  " __________________________________________________________________________________________________________________________________ "
cCabec2		:=  " |    |    | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 | 26 | 27 | 28 | 29 | 30 | 31 | 32 | 33 | 34 | 35 | 36 | 37 |    |    |"
NomeProg	:= "CALA53"
nTipo		:= 15
nLin 		:= 80
m_pag      	:= 01
lAbortPrint := .F.

WNREL := SetPrint(cString,NomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lHabilDict,aOrdemIndex,lHabilCompr,cTamRelato)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| CImp()},cTitulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ cImp     ³ Autor ³                       ³ Data ³ 30/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicio da Impressao                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CImp()

If mv_par07 == 1
	
	cSql := " SELECT C.X5_CHAVE AS CODLIN, C.X5_DESCRI AS LINHA, SUBSTRING(A.C6_PRODUTO,1,7) AS PRODUTO, SUBSTRING(A.C6_PRODUTO,11,3)AS TAMANHO, "
	cSql += " B.B4_DESC AS DESCRICAO, SUM(A.C6_QTDVEN) AS PARES "
	cSql += " FROM "  + RetSQLName("SC6") + " A , "  + RetSQLName("SB4") + " B, "  + RetSQLName("SX5") + " C, "  + RetSQLName("SC5") + " D "
	cSql += " WHERE A.C6_FILIAL= '" + XFILIAL("SC6") + "' "
	cSql += "  AND  B.B4_FILIAL= '" + XFILIAL("SB4") + "' "
	cSql += "  AND  C.X5_FILIAL= '" + XFILIAL("SX5") + "' "
	cSql += "  AND  D.C5_FILIAL= '" + XFILIAL("SC5") + "' "
	cSql += "  AND  A.C6_NUM = D.C5_NUM "
	cSql += "  AND SUBSTRING(A.C6_PRODUTO,1,7) =   B.B4_COD "
	cSql += "  AND B.B4_TIPO               =   'PA' "
	cSql += "  AND C.X5_TABELA             =   'IR' "
	cSql += "  AND B.B4_LINREF             =   C.X5_CHAVE "
	cSql += "  AND C.X5_CHAVE              BETWEEN  '" + mv_par01 + "' AND '" + mv_par02 + "' "
	cSql += "  AND D.C5_EMISSAO BETWEEN '" + DTOS(mv_par03) + "' AND '" + DTOS(mv_par04) + "' "
	cSql += "  AND A.C6_PRODUTO NOT LIKE 'SA%' "
	cSql += "  AND A.C6_PRODUTO            BETWEEN  '" + mv_par05 + "' AND '" + mv_par06 + "' "
	cSql += "  AND NOT EXISTS ( SELECT D1_NFORI FROM "  + RetSQLName("SD1") + " WHERE D1_NFORI = C6_NOTA AND D_E_L_E_T_ = '' AND D1_TIPO = 'D' ) "
	cSql += "  AND A.D_E_L_E_T_ = '' AND D.D_E_L_E_T_ = '' AND B.D_E_L_E_T_ = '' AND C.D_E_L_E_T_ = '' "
	cSql += " GROUP BY C.X5_CHAVE, C.X5_DESCRI, SUBSTRING(A.C6_PRODUTO,1,7), SUBSTRING(A.C6_PRODUTO,11,3), B.B4_DESC "
	cSql += " ORDER BY C.X5_CHAVE, C.X5_DESCRI, SUBSTRING(A.C6_PRODUTO,1,7), SUBSTRING(A.C6_PRODUTO,11,3), B.B4_DESC "
	
	TCQUERY cSql NEW ALIAS "PED"
	
ElseIf mv_par07 == 2
	
	
	cSql := " SELECT C.X5_CHAVE AS CODLIN, C.X5_DESCRI AS LINHA, SUBSTRING(A.C6_PRODUTO,1,7) AS PRODUTO, SUBSTRING(A.C6_PRODUTO,11,3)AS TAMANHO, "
	cSql += " B.B4_DESC AS DESCRICAO, SUM(A.C6_QTDVEN) AS PARES "
	cSql += " FROM "  + RetSQLName("SC6") + " A , "  + RetSQLName("SB4") + " B, "  + RetSQLName("SX5") + " C, "  + RetSQLName("SC5") + " D "
	cSql += " WHERE A.C6_FILIAL= '" + XFILIAL("SC6") + "' "
	cSql += "  AND  B.B4_FILIAL= '" + XFILIAL("SB4") + "' "
	cSql += "  AND  C.X5_FILIAL= '" + XFILIAL("SX5") + "' "
	cSql += "  AND  D.C5_FILIAL= '" + XFILIAL("SC5") + "' "
	cSql += "  AND  A.C6_NUM = D.C5_NUM "
	cSql += "  AND SUBSTRING(A.C6_PRODUTO,1,7) =   B.B4_COD "
	cSql += "  AND B.B4_TIPO               =   'PA' "
	cSql += "  AND C.X5_TABELA             =   'IR' "
	cSql += "  AND B.B4_LINREF             =   C.X5_CHAVE "
	cSql += "  AND C.X5_CHAVE              BETWEEN  '" + mv_par01 + "' AND '" + mv_par02 + "' "
	cSql += "  AND D.C5_EMISSAO BETWEEN '" + DTOS(mv_par03) + "' AND '" + DTOS(mv_par04) + "' "
	cSql += "  AND A.C6_PRODUTO NOT LIKE 'SA%' "
	cSql += "  AND A.C6_PRODUTO            BETWEEN  '" + mv_par05 + "' AND '" + mv_par06 + "' "
	cSql += "  AND A.C6_NUMOP <> '' "
	cSql += "  AND A.C6_DATFAT = '' "
	cSql += "  AND NOT EXISTS ( SELECT D1_NFORI FROM "  + RetSQLName("SD1") + " WHERE D1_NFORI = C6_NOTA AND D_E_L_E_T_ = '' AND D1_TIPO = 'D' ) "
	cSql += "  AND A.D_E_L_E_T_ = '' AND D.D_E_L_E_T_ = '' AND B.D_E_L_E_T_ = '' AND C.D_E_L_E_T_ = '' "
	cSql += " GROUP BY C.X5_CHAVE, C.X5_DESCRI, SUBSTRING(A.C6_PRODUTO,1,7), SUBSTRING(A.C6_PRODUTO,11,3), B.B4_DESC "
	cSql += " ORDER BY C.X5_CHAVE, C.X5_DESCRI, SUBSTRING(A.C6_PRODUTO,1,7), SUBSTRING(A.C6_PRODUTO,11,3), B.B4_DESC "
	
	TCQUERY cSql NEW ALIAS "PED"
	
Else
	
	cSql := " SELECT C.X5_CHAVE AS CODLIN, C.X5_DESCRI AS LINHA, SUBSTRING(A.C6_PRODUTO,1,7) AS PRODUTO, SUBSTRING(A.C6_PRODUTO,11,3)AS TAMANHO, "
	cSql += " B.B4_DESC AS DESCRICAO, SUM(A.C6_QTDVEN) AS PARES "
	cSql += " FROM "  + RetSQLName("SC6") + " A , "  + RetSQLName("SB4") + " B, "  + RetSQLName("SX5") + " C, "  + RetSQLName("SC5") + " D "
	cSql += " WHERE A.C6_FILIAL= '" + XFILIAL("SC6") + "' "
	cSql += "  AND  B.B4_FILIAL= '" + XFILIAL("SB4") + "' "
	cSql += "  AND  C.X5_FILIAL= '" + XFILIAL("SX5") + "' "
	cSql += "  AND  D.C5_FILIAL= '" + XFILIAL("SC5") + "' "
	cSql += "  AND  A.C6_NUM = D.C5_NUM "
	cSql += "  AND SUBSTRING(A.C6_PRODUTO,1,7) =   B.B4_COD "
	cSql += "  AND B.B4_TIPO               =   'PA' "
	cSql += "  AND C.X5_TABELA             =   'IR' "
	cSql += "  AND B.B4_LINREF             =   C.X5_CHAVE "
	cSql += "  AND C.X5_CHAVE              BETWEEN  '" + mv_par01 + "' AND '" + mv_par02 + "' "
	cSql += "  AND D.C5_EMISSAO BETWEEN '" + DTOS(mv_par03) + "' AND '" + DTOS(mv_par04) + "' "
	cSql += "  AND A.C6_PRODUTO NOT LIKE 'SA%' "
	cSql += "  AND A.C6_PRODUTO            BETWEEN  '" + mv_par05 + "' AND '" + mv_par06 + "' "
	cSql += "  AND A.C6_NUMOP  = '' "
	cSql += "  AND A.C6_DATFAT = '' "
	cSql += "  AND NOT EXISTS ( SELECT D1_NFORI FROM "  + RetSQLName("SD1") + " WHERE D1_NFORI = C6_NOTA AND D_E_L_E_T_ = '' AND D1_TIPO = 'D' ) "
	cSql += "  AND A.D_E_L_E_T_ = '' AND D.D_E_L_E_T_ = '' AND B.D_E_L_E_T_ = '' AND C.D_E_L_E_T_ = '' "
	cSql += " GROUP BY C.X5_CHAVE, C.X5_DESCRI, SUBSTRING(A.C6_PRODUTO,1,7), SUBSTRING(A.C6_PRODUTO,11,3), B.B4_DESC "
	cSql += " ORDER BY C.X5_CHAVE, C.X5_DESCRI, SUBSTRING(A.C6_PRODUTO,1,7), SUBSTRING(A.C6_PRODUTO,11,3), B.B4_DESC "
	
	TCQUERY cSql NEW ALIAS "PED"
	
EndIf

DbSelectArea("PED")
DbGoTop()

SetRegua(Reccount())
While !EOF()
	If lAbortPrint
		@nLin,00 PSAY STR0006 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	If nLin >= 60
		nLin:=Cabec(cTitulo,cCabec1,cCabec2,NomeProg,cTamRelato,nTipo)+1
	EndIf
	
	_Linha         :=  PED->CODLIN
	_total_linha   :=  0
	_imprime       :=  0
	_16tot         :=  "    "
	_16b           :=  0
	_17tot         :=  "    "
	_17b           :=  0
	_18tot         :=  "    "
	_18b           :=  0
	_19tot         :=  "    "
	_19b           :=  0
	_20tot         :=  "    "
	_20b           :=  0
	_21tot         :=  "    "
	_21b           :=  0
	_22tot         :=  "    "
	_22b           :=  0
	_23tot         :=  "    "
	_23b           :=  0
	_24tot         :=  "    "
	_24b           :=  0
	_25tot         :=  "    "
	_25b           :=  0
	_26tot         :=  "    "
	_26b           :=  0
	_27tot         :=  "    "
	_27b           :=  0
	_28tot         :=  "    "
	_28b           :=  0
	_29tot         :=  "    "
	_29b           :=  0
	_30tot         :=  "    "
	_30b           :=  0
	_31tot         :=  "    "
	_31b           :=  0
	_32tot         :=  "    "
	_32b           :=  0
	_33tot         :=  "    "
	_33b           :=  0
	_34tot         :=  "    "
	_34b           :=  0
	_35tot         :=  "    "
	_35b           :=  0
	_36tot         :=  "    "
	_36b           :=  0
	_37tot         :=  "    "
	_37b           :=  0
	
	While !EOF() .AND. _Linha == PED->CODLIN
		
		_imprime       :=  0
		_Produto       :=  PED->PRODUTO
		_total_produto :=  0
		_16            :=  "    "
		_16a           :=  0
		_17            :=  "    "
		_17a           :=  0
		_18            :=  "    "
		_18a           :=  0
		_19            :=  "    "
		_19a           :=  0
		_20            :=  "    "
		_20a           :=  0
		_21            :=  "    "
		_21a           :=  0
		_22            :=  "    "
		_22a           :=  0
		_23            :=  "    "
		_23a           :=  0
		_24            :=  "    "
		_24a           :=  0
		_25            :=  "    "
		_25a           :=  0
		_26            :=  "    "
		_26a           :=  0
		_27            :=  "    "
		_27a           :=  0
		_28            :=  "    "
		_28a           :=  0
		_29            :=  "    "
		_29a           :=  0
		_30            :=  "    "
		_30a           :=  0
		_31            :=  "    "
		_31a           :=  0
		_32            :=  "    "
		_32a           :=  0
		_33            :=  "    "
		_33a           :=  0
		_34            :=  "    "
		_34a           :=  0
		_35            :=  "    "
		_35a           :=  0
		_36            :=  "    "
		_36a           :=  0
		_37            :=  "    "
		_37a           :=  0
		
    	@ nLin,042 PSAY  PED->PRODUTO                                        // Codigo do produto
		@ nLin,052 PSAY  PED->DESCRICAO                                      // Descrição do produto

		While !EOF() .AND. _Linha+_Produto == PED->CODLIN+PED->PRODUTO
			
			If PED->TAMANHO = '16'
				_16 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_16a := PED->PARES
				_16b := _16b + _16a
			ElseIf PED->TAMANHO = '17'
				_17 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_17a := PED->PARES
				_17b := _17b + _17a
			ElseIf PED->TAMANHO = '18'
				_18 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_18a := PED->PARES
				_18b := _18b + _18a
			ElseIf PED->TAMANHO = '19'
				_19 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_19a := PED->PARES
				_19b := _19b + _19a
			ElseIf PED->TAMANHO = '20'
				_20 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_20a := PED->PARES
				_20b := _20b + _20a
			ElseIf PED->TAMANHO = '21'
				_21 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_21a := PED->PARES
				_21b := _21b + _21a
			ElseIf PED->TAMANHO = '22'
				_22 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_22a := PED->PARES
				_22b := _22b + _22a
			ElseIf PED->TAMANHO = '23'
				_23 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_23a := PED->PARES
				_23b := _23b + _23a
			ElseIf PED->TAMANHO = '24'
				_24 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_24a := PED->PARES
				_24b := _24b + _24a
			ElseIf PED->TAMANHO = '25'
				_25 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_25a := PED->PARES
				_25b := _25b + _25a
			ElseIf PED->TAMANHO = '26'
				_26 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_26a := PED->PARES
				_26b := _26b + _26a
			ElseIf PED->TAMANHO = '27'
				_27 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_27a := PED->PARES
				_27b := _27b + _27a
			ElseIf PED->TAMANHO = '28'
				_28 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_28a := PED->PARES
				_28b := _28b + _28a
			ElseIf PED->TAMANHO = '29'
				_29 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_29a := PED->PARES
				_29b := _29b + _29a
			ElseIf PED->TAMANHO = '30'
				_30 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_30a := PED->PARES
				_30b := _30b + _30a
			ElseIf PED->TAMANHO = '31'
				_31 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_31a := PED->PARES
				_31b := _31b + _31a
			ElseIf PED->TAMANHO = '32'
				_32 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_32a := PED->PARES
				_32b := _32b + _32a
			ElseIf PED->TAMANHO = '33'
				_33 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_33a := PED->PARES
				_33b := _33b + _33a
			ElseIf PED->TAMANHO = '34'
				_34 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_34a := PED->PARES
				_34b := _34b + _34a
			ElseIf PED->TAMANHO = '35'
				_35 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_35a := PED->PARES
				_35b := _35b + _35a
			ElseIf PED->TAMANHO = '36'
				_36 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_36a := PED->PARES
				_36b := _36b + _36a
			ElseIf PED->TAMANHO = '37'
				_37 := Right(Space(04)+AllTrim(Str(PED->PARES)),4)
				_37a := PED->PARES
				_37b := _37b + _37a
			EndIf
			
			_16tot := IIF(_16b==0,"    ",Right(Space(04)+AllTrim(Str(_16b)),4))
			_17tot := IIF(_17b==0,"    ",Right(Space(04)+AllTrim(Str(_17b)),4))
			_18tot := IIF(_18b==0,"    ",Right(Space(04)+AllTrim(Str(_18b)),4))
			_19tot := IIF(_19b==0,"    ",Right(Space(04)+AllTrim(Str(_19b)),4))
			_20tot := IIF(_20b==0,"    ",Right(Space(04)+AllTrim(Str(_20b)),4))
			_21tot := IIF(_21b==0,"    ",Right(Space(04)+AllTrim(Str(_21b)),4))
			_22tot := IIF(_22b==0,"    ",Right(Space(04)+AllTrim(Str(_22b)),4))
			_23tot := IIF(_23b==0,"    ",Right(Space(04)+AllTrim(Str(_23b)),4))
			_24tot := IIF(_24b==0,"    ",Right(Space(04)+AllTrim(Str(_24b)),4))
			_25tot := IIF(_25b==0,"    ",Right(Space(04)+AllTrim(Str(_25b)),4))
			_26tot := IIF(_26b==0,"    ",Right(Space(04)+AllTrim(Str(_26b)),4))
			_27tot := IIF(_27b==0,"    ",Right(Space(04)+AllTrim(Str(_27b)),4))
			_28tot := IIF(_28b==0,"    ",Right(Space(04)+AllTrim(Str(_28b)),4))
			_29tot := IIF(_29b==0,"    ",Right(Space(04)+AllTrim(Str(_29b)),4))
			_30tot := IIF(_30b==0,"    ",Right(Space(04)+AllTrim(Str(_30b)),4))
			_31tot := IIF(_31b==0,"    ",Right(Space(04)+AllTrim(Str(_31b)),4))
			_32tot := IIF(_32b==0,"    ",Right(Space(04)+AllTrim(Str(_32b)),4))
			_33tot := IIF(_33b==0,"    ",Right(Space(04)+AllTrim(Str(_33b)),4))
			_34tot := IIF(_34b==0,"    ",Right(Space(04)+AllTrim(Str(_34b)),4))
			_35tot := IIF(_35b==0,"    ",Right(Space(04)+AllTrim(Str(_35b)),4))
			_36tot := IIF(_36b==0,"    ",Right(Space(04)+AllTrim(Str(_36b)),4))
			_37tot := IIF(_37b==0,"    ",Right(Space(04)+AllTrim(Str(_37b)),4))
			
			_imprime := 1
			_total_produto   :=  _total_produto + PED->PARES
			_total_linha     :=  _total_linha + PED->PARES
			
			IncRegua()
			DbSkip()
			
		End
		
		nLin++
		@ nLin,001 PSAY "__________________________________________________________________________________________________________________________________"
		nLin++
		//Teste   "|    |    | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 | 26 | 27 | 28 | 29 | 30 | 31 | 32 | 33 | 34 | 35 | 36 | 37 |    |    |"
		@ nLin,001 PSAY "|    |    |"+ _16 + "|"+ _17 + "|"+ _18 + "|"+ _19 + "|"+ _20 + "|"+ _21 + "|"+ _22 + "|"+ _23 + "|"+ _24 + "|"+ _25 + "|"+ _26 + "|"+ _27 + "|"+ _28 + "|"+ _29 + "|"+ _30 + "|"+ _31 + "|"+ _32 + "|"+ _33 + "|"+ _34 + "|"+ _35 + " |"+ _36 + "|"+ _37 + "|    |    |"
		nLin++
		@ nLin,001 PSAY "----------------------------------------------------------------------------------------------------------------------------------"
		nLin++
		@ nLin,080  PSAY  STR0007 //"Total do Produto"
		@ nLin,100 PSAY  _total_produto
		nLin++
		
		If nLin >= 60
			nLin:=Cabec(cTitulo,cCabec1,cCabec2,NomeProg,cTamRelato,nTipo)+1
		EndIf
		
	End
	
	If nLin >= 60
		
		nLin:=Cabec(cTitulo,cCabec1,cCabec2,NomeProg,cTamRelato,nTipo)+1
		@ nLin,063 PSAY  PED->CODLIN                                         // Linha do produto
		@ nLin,067 PSAY  PED->LINHA                                          // Descrição da linha
		nLin++
		@ nLin,080 PSAY  STR0008 //"Total da Linha : "
		@ nLin,100 PSAY  _total_linha
		nLin++
		
	Else
		
		@ nLin,001 PSAY "__________________________________________________________________________________________________________________________________ "
		nLin++
		@ nLin,001 PSAY "|    |    | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 | 26 | 27 | 28 | 29 | 30 | 31 | 32 | 33 | 34 | 35 | 36 | 37 |    |    |"
		nLin++
		@ nLin,001 PSAY "----------------------------------------------------------------------------------------------------------------------------------"
		nLin++
		@ nLin,001 PSAY "|    |    |"+ _16tot + "|"+ _17tot + "|"+ _18tot + "|"+ _19tot + "|"+ _20tot + "|"+ _21tot + "|"+ _22tot + "|"+ _23tot + "|"+ _24tot + "|"+ _25tot + "|"+ _26tot + "|"+ _27tot + "|"+ _28tot + "|"+ _29tot + "|"+ _30tot + "|"+ _31tot + "|"+ _32tot + "|"+ _33tot + "|"+ _34tot + "|"+ _35tot + "|"+ _36tot + "|"+ _37tot + "|    |    |"
		nLin++
		@ nLin,001 PSAY "----------------------------------------------------------------------------------------------------------------------------------"
		nLin++
		nLin++
		@ nLin,057 PSAY  SUBSTR(PED->CODLIN,1,3)                                         // Linha do produto
		@ nLin,061 PSAY  SUBSTR(PED->LINHA,1,25)                                         // Descrição da linha
		@ nLin,080 PSAY  STR0008 //"Total da Linha : "
		@ nLin,100 PSAY  _total_linha
		nLin++
	EndIf
	
End

PED->(DbCloseArea())

SET DEVICE TO SCREEN

If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraX1   ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraX1()
Local i, j
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

AADD(aRegs,{cPerg,"01",STR0009,STR0009,STR0009,"mv_ch1","C",02,0,0,"G","","mv_par01",""     ,"","","","",""           ,"","","","",""           ,"","","","","","","","","","","","","",""   ,""}) //"Da Linha      ?"
AADD(aRegs,{cPerg,"02",STR0010,STR0010,STR0010,"mv_ch2","C",02,0,0,"G","","mv_par02",""     ,"","","","",""           ,"","","","",""           ,"","","","","","","","","","","","","",""   ,""}) //"Ate a Linha   ?"
AADD(aRegs,{cPerg,"03",STR0011,STR0011,STR0011,"mv_ch3","D",08,0,0,"G","","mv_par03",""     ,"","","","",""           ,"","","","",""           ,"","","","","","","","","","","","","",""   ,""}) //"Da Data       ?"
AADD(aRegs,{cPerg,"04",STR0012,STR0012,STR0012,"mv_ch4","D",08,0,0,"G","","mv_par04",""     ,"","","","",""           ,"","","","",""           ,"","","","","","","","","","","","","",""   ,""}) //"Ate a Data    ?"
AADD(aRegs,{cPerg,"05",STR0013,STR0013,STR0013,"mv_ch5","C",12,0,0,"G","","mv_par05",""     ,"","","","",""           ,"","","","",""           ,"","","","","","","","","","","","","","SB1",""}) //"Do Produto    ?"
AADD(aRegs,{cPerg,"06",STR0014,STR0014,STR0014,"mv_ch6","C",12,0,0,"G","","mv_par06",""     ,"","","","",""           ,"","","","",""           ,"","","","","","","","","","","","","","SB1",""}) //"Ate o Produto ?"
AADD(aRegs,{cPerg,"07",STR0015,STR0015,STR0015,"mv_ch7","N",01,0,0,"C","","mv_par07",STR0016,STR0016,STR0016,"","",STR0017,STR0017,STR0017,"","",STR0018,STR0018,STR0018,"","","","","","","","","","","",""   ,""}) //"Situacao      ?"###"Todos"###"Em Produção"###"Em Carteira"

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
