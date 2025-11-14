#INCLUDE "UPDNGCH.CH"
#Include "Protheus.ch"

#define UPDVERSAO 1
#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_RESERV_NAOUSADO "€€"
#define X3_RESERV_USADO "þÀ"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDMNT08  ³ Autor ³Evaldo Cevinscki Jr.   ³ Data ³14/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update para compatibilizar as tabelas ST9 e TT8 com relacao ³±±
±±³          ³as informacoes de Media e Capacidade maxima                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT - Frota                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT08()
Local cModulo := "MNT" 
Local bPrepar := {|| UPDMNT08INI() }
Local nVersao := UPDVERSAO
Local bFinish := {|| UPDMNT08FIM() }   
Private lTT8

NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)	

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDMNT08INI³Autor ³Evaldo Cevinscki Jr.   ³ Data ³14/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que atualiza Tabela TT8 - Tanque                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT08                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDMNT08INI()

If NGCADICBASE('TT8_CODCOM','A','TT8',.F.)
	lTT8 := .t.

	cAlias := GetNextAlias()
	
	cQuery := "SELECT A.T9_FILIAL,B.TQN_CODCOM,A.T9_CODBEM "
	cQuery += " FROM " + RetSqlName("ST9")+" A," + RetSqlName("TQN")+" B" 
	cQuery += " WHERE "
	cQuery += " A.T9_CODBEM NOT IN(SELECT C.TT8_CODBEM FROM " + RetSqlName("TT8")+" C WHERE C.D_E_L_E_T_<>'*')"
	cQuery += " AND (A.T9_CATBEM ='2' OR A.T9_CATBEM ='4') " 
	cQuery += " AND B.TQN_FILIAL=A.T9_FILIAL "
	cQuery += " AND B.TQN_FROTA=A.T9_CODBEM AND A.D_E_L_E_T_<>'*' AND B.D_E_L_E_T_<>'*'"
	cQuery += " GROUP BY A.T9_FILIAL,B.TQN_CODCOM,A.T9_CODBEM"
	cQuery += " ORDER BY A.T9_FILIAL,A.T9_CODBEM,B.TQN_CODCOM"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)
	
	cMsg 	:= ""
	While !Eof()                   
	    
		dbSelectArea("TT8")
		dbSetOrder(01)
		If !dbSeek((cAlias)->T9_FILIAL+(cAlias)->T9_CODBEM+(cAlias)->TQN_CODCOM)
			RecLock("TT8",.t.)
			TT8->TT8_FILIAL := (cAlias)->T9_FILIAL
			TT8->TT8_CODBEM := (cAlias)->T9_CODBEM
			TT8->TT8_CODCOM := (cAlias)->TQN_CODCOM
			DbSelectArea("ST9")
			DbSetOrder(1)
			If DbSeek((cAlias)->T9_FILIAL+(cAlias)->T9_CODBEM)
				TT8->TT8_CAPMAX := ST9->T9_CAPMAX
				TT8->TT8_MEDIA  := ST9->T9_MEDIA
			EndIf	
		   TT8->(MsUnlock())
		Endif
		cMsg += CRLF+(cAlias)->T9_CODBEM
		NGDBSELSKIP(cAlias)		   
	End
	(cAlias)->(DbCloseArea())
Else
	lTT8 := .f.
EndIf
	
If lTT8
	NGUpdObserv("Bens que tiveram seu respectivo Tanque atualizado:"+CRLF+cMsg)
EndIf
Return lTT8 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDMNT08FIM³Autor ³Evaldo Cevinscki Jr.   ³ Data ³14/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Mensagem                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT08                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDMNT08FIM()

If !lTT8
	NGUpdObserv("Deverá ser rodado primeiro o UPDMNT21")
EndIf   

DbSelectArea("SX1")
DbSetOrder(01)
If !DbSeek("MNTNGUPD08"+"01")
   aPerg := {}
   Aadd(aPerg,{"Indica que o UPDMNT08 já rodou","C",1,0,"","","G"})   
	NgChkSx1("MNTNGUPD08",aPerg)
EndIf

Return lTT8
