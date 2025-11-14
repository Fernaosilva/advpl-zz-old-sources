#INCLUDE "RWMAKE.CH"

User Function SFI_609()
Local aCampos     := {}
Local cX2_PATH    := ""
Local cX2_ARQUIVO := ""
Local lOk         := .F.
Local i			  := 0

dbSelectArea("SIX")
If !dbSeek("SFI")
	RecLock("SIX", .T.)
	Replace INDICE      With "SFI"
	Replace ORDEM       With "1"
	Replace CHAVE       With "FI_FILIAL+DTOS(FI_DTMOVTO)+FI_PDV"
	Replace DESCRICAO   With "DATA DO MOVIMENTO+PDV"
	Replace PROPRI      With "S"
	dbCommit()
	lOk := .T.
EndIf

dbSelectArea("SX2")
dbSeek("SF1")								// O Arquivo SFI Vai Ser Baseado no SF1
cX2_PATH    := SX2->X2_PATH
cX2_ARQUIVO := SX2->X2_ARQUIVO
If !dbSeek("SFI")
	RecLock("SX2", .T.)
	Replace X2_CHAVE    With "SFI"
	Replace X2_PATH     With cX2_PATH
	Replace X2_ARQUIVO  With "SFI"+Substr(cX2_ARQUIVO,4)
	Replace X2_NOME     With "RESUMO REDUCAO Z"
	Replace X2_MODO     With "C"
	Replace X2_TTS      With "N"
	dbCommit()
	lOk := .T.
EndIf

dbSelectArea("SX7")
If !dbSeek("FI_DTMOVTO")
	RecLock("SX7",.T.)
	Replace X7_CAMPO	With "FI_DTMOVTO"
	Replace X7_SEQUENC	With "001" 
	Replace X7_REGRA 	With "LJ200NUM(M->FI_DTMOVTO)"
	Replace X7_CDOMIN 	With "FI_NUMERO"
	Replace X7_TIPO		With "P"
	Replace X7_SEEK 	With "N"
	Replace X7_PROPRI 	With "U"
	MsUnlock()
Endif


dbSelectArea("SX3")
AAdd(aCampos, {"SFI", "01", "FI_FILIAL",  "C",  2, 0, "Filial",       "Filial do Sistema",         "@!",                   Repl(Chr(128),15),           1, Chr(128)+Chr(128), "N"})
AAdd(aCampos, {"SFI", "02", "FI_DTMOVTO", "D",  8, 0, "Data Movto.",  "Data do Movimento",         "",                     Repl(Chr(128),14)+Chr(160), 1, Chr(131)+Chr(128), "S"})
AAdd(aCampos, {"SFI", "03", "FI_NUMERO",  "C",  6, 0, "Numero",        "Numero do Mapa Resumo",     "999999",              Repl(Chr(128),14)+Chr(160), 1, Chr(254)+Chr(192), "S"})
AAdd(aCampos, {"SFI", "04", "FI_PDV",     "C", 10, 0, "Numero PDV",   "Numero do PDV",             "@!",                   Repl(Chr(128),14)+Chr(160), 1, Chr(147)+Chr(128), "S"})
AAdd(aCampos, {"SFI", "05", "FI_SERPDV",  "C", 20, 0, "N. Serie PDV", "Numero de Serie do PDV",    "@!",                   Repl(Chr(128),14)+Chr(160), 1, Chr(147)+Chr(128), "N"})
AAdd(aCampos, {"SFI", "06", "FI_NUMREDZ", "C",  5, 0, "Reducao Z",    "Numero da Reducao Z",       "99999",                Repl(Chr(128),14)+Chr(160), 1, Chr(147)+Chr(128), "S"})
AAdd(aCampos, {"SFI", "07", "FI_GTINI",   "N", 17, 2, "G.T. Inicial", "Grande Total (GT) Inicial", "@E 99,999,999,999.99", Repl(Chr(128),14)+Chr(160), 1, Chr(155)+Chr(128), "N"})
AAdd(aCampos, {"SFI", "08", "FI_GTFINAL", "N", 17, 2, "G.T. Final",   "Grande Total (GT) Final",   "@E 99,999,999,999.99", Repl(Chr(128),14)+Chr(160), 1, Chr(155)+Chr(128), "N"})
AAdd(aCampos, {"SFI", "09", "FI_NUMINI",  "C",  6, 0, "Num.DF Inic.", "Num. do Doc.Fiscal Inic.",  "",                     Repl(Chr(128),14)+Chr(160), 1, Chr(155)+Chr(128), "N"})
AAdd(aCampos, {"SFI", "10", "FI_NUMFIM",  "C",  6, 0, "Num.DF Final", "Num. do Doc. Fiscal Final", "",                     Repl(Chr(128),14)+Chr(160), 1, Chr(155)+Chr(128), "N"})
AAdd(aCampos, {"SFI", "11", "FI_CANCEL",  "N",  8, 2, "Cancelamento", "Cancelamento",              "@E 9,999.99",          Repl(Chr(128),14)+Chr(160), 1, Chr(146)+Chr(192), "N"})
AAdd(aCampos, {"SFI", "12", "FI_VALCON",  "N", 10, 2, "Valor Cont.",  "Valor Contabil",            "@E 999,999.99",        Repl(Chr(128),14)+Chr(160), 1, Chr(146)+Chr(192), "N"})
AAdd(aCampos, {"SFI", "13", "FI_SUBTRIB", "N", 10, 2, "Subst.Tribut", "Subst.Tributaria",          "@E 999,999.99",        Repl(Chr(128),14)+Chr(160), 1, Chr(146)+Chr(192), "N"})
AAdd(aCampos, {"SFI", "14", "FI_DESC",    "N",  8, 2, "Desconto",     "Desconto",                  "@E 9,999.99",          Repl(Chr(128),14)+Chr(160), 1, Chr(146)+Chr(192), "N"})
AAdd(aCampos, {"SFI", "15", "FI_ISENTO",  "N", 10, 2, "Isento",       "Valor isento de tribut.",   "@E 999,999.99",        Repl(Chr(128),14)+Chr(160), 1, Chr(146)+Chr(192), "N"})
AAdd(aCampos, {"SFI", "16", "FI_NTRIB",   "N", 10, 2, "Nao Trib.",    "Valor Nao Tributado",       "@E 999,999.99",        Repl(Chr(128),14)+Chr(160), 1, Chr(146)+Chr(192), "N"})
AAdd(aCampos, {"SFI", "17", "FI_BAS7",    "N", 10, 2, "Base 7%",      "Base 7%",                   "@E 999,999.99",        Repl(Chr(128),14)+Chr(160), 1, Chr(146)+Chr(192), "N"})
AAdd(aCampos, {"SFI", "18", "FI_BAS12",   "N", 10, 2, "Base 12%",     "Base 12%",                  "@E 999,999.99",        Repl(Chr(128),14)+Chr(160), 1, Chr(146)+Chr(192), "N"})
AAdd(aCampos, {"SFI", "19", "FI_BAS18",   "N", 10, 2, "Base 18%",     "Base 18%",                  "@E 999,999.99",        Repl(Chr(128),14)+Chr(160), 1, Chr(146)+Chr(192), "N"})
AAdd(aCampos, {"SFI", "20", "FI_BAS25",   "N", 10, 2, "Base 25%",     "Base 25%",                  "@E 999,999.99",        Repl(Chr(128),14)+Chr(160), 1, Chr(146)+Chr(192), "N"})
AAdd(aCampos, {"SFI", "21", "FI_IMPDEBT", "N", 10, 2, "Imp Debitado", "Imposto Debitado",          "@E 999,999.99",        Repl(Chr(128),14)+Chr(160), 1, Chr(146)+Chr(192), "N"})


For i := 1 To Len(aCampos)
	If !dbSeek("SFI"+StrZero(i,2))
		RecLock("SX3", .T.)
		Replace X3_ARQUIVO  With aCampos[i][ 1]
		Replace X3_ORDEM    With aCampos[i][ 2]
		Replace X3_CAMPO    With aCampos[i][ 3]
		Replace X3_TIPO     With aCampos[i][ 4]
		Replace X3_TAMANHO  With aCampos[i][ 5]
		Replace X3_DECIMAL  With aCampos[i][ 6]
		Replace X3_TITULO   With aCampos[i][ 7]
		Replace X3_DESCRIC  With aCampos[i][ 8]
		Replace X3_PICTURE  With aCampos[i][ 9]
		Replace X3_USADO    With aCampos[i][10]
		Replace X3_NIVEL    With aCampos[i][11]
		Replace X3_RESERV   With aCampos[i][12]
		Replace X3_BROWSE   With aCampos[i][13]
		dbCommit()
		lOk := .T.
	EndIf
	If aCampos[i][3] == "FI_DTMOVTO"
		Replace X3_TRIGGER 	With "S"
	Endif
Next

If lOk
   MsgAlert(OEMToAnsi("Atualiza‡„o do Arquivo SFI Efetuada Com Sucesso!!!"), OEMToAnsi("Aten‡„o"))
Else
   MsgAlert(OEMToAnsi("N„o Foi Necessaria Nenhuma Atualiza‡„o do Arquivo SFI!!!"), OEMToAnsi("Aten‡„o"))
EndIf

Return()
