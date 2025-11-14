#INCLUDE "protheus.ch"

#DEFINE CTR_CHAVE  1
#DEFINE CTR_CODIGO 2
#DEFINE CTR_TITULO 3
#DEFINE CTR_DESCR  4
#DEFINE CTR_QTD    4

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMCTRL   ºAutor  ³Marcello            ºFecha ³ 29/06/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Classe para manutencao dos controles sobre as acoes dos     º±±
±±º          ³objetos do BPM.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM - Controles                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class BPMCtrls
	Data aCtrls  //chave,letra,titulo,descricao
	
	Method New() Constructor
	Method InicCtrl()
	Method Free()
	Method RetCtrls(cOpc)
	Method ChvRetTitulo(cChave)
	Method ChvRetDescr(cChave)
	Method ChvRetCodigo(cChave)
	Method CodRetTitulo(cCod)
	Method CodRetDescr(cCod)
	Method CodRetChave(cCod)
EndClass

Method New() Class BPMCtrls
	::InicCtrl()
Return

Method InicCtrl() Class BPMCtrls
	Local aArea     := {}
	Local cQuery    := ""
	Local cAliasSX5 := ""
	Local cDescr    := ""
	Local cIdioma   := ""
	Local cCpoDes   := ""
	Local nPos      := 0

	aArea := GetArea()
	cIdioma := Upper(__Language)
	Do Case
		Case cIdioma == "PORTUGUESE"
			cCpoDes := "X5_DESCRI"
		Case cIdioma == "SPANISH"
			cCpoDes := "X5_DESCSPA"
		Case cIdioma == "ENGLISH"
			cCpoDes := "X5_DESCENG"
		OtherWise
			cCpoDes := "X5_DESCRI"
	EndCase
	::aCtrls := {}
	cQuery := "select X5_CHAVE," + cCpoDes + " as X5DESCR from " + RetSqlName("SX5") + " where "
	cQuery += " X5_FILIAL = '" + xFilial("SX5") + "'"
	cQuery += " and x5_tabela = 'B0'"
	cQuery += " and D_E_L_E_T_ = ''"
	cAliasSX5 := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSX5,.F.,.T.)
	DbSelectArea(cAliasSX5)
	If Eof()
		DbCloseArea()
		BPMCriaSX5()
		cQuery := "select X5_CHAVE," + cCpoDes + " as X5DESCR from " + RetSqlName("SX5") + " where "
		cQuery += " X5_FILIAL = '" + xFilial("SX5") + "'"
		cQuery += " and x5_tabela = 'B0'"
		cQuery += " and D_E_L_E_T_ = ''"
		cAliasSX5 := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasSX5,.F.,.T.)
	Endif
	While !Eof()
		cDescr := AllTrim((cAliasSX5)->X5DESCR)
		//Codigo
		nPos := At("|",cDescr)
		cCodigo := Substr(cDescr,1,nPos-1)
		cCodigo := AllTrim(cCodigo)
		cDescr  := Substr(cDescr,nPos + 1)
		//Titulo
		nPos := At("|",cDescr)
		cTitulo := Substr(cDescr,1,nPos-1)
		cTitulo := AllTrim(cTitulo)
		cDescr  := Substr(cDescr,nPos + 1)
		//Descricao
		cDescr  := AllTrim(cDescr)
		Aadd(::aCtrls,Array(CTR_QTD))
		nPos := Len(::aCtrls)
		::aCtrls[nPos,CTR_CHAVE]  := AllTrim((cAliasSX5)->X5_CHAVE)
		::aCtrls[nPos,CTR_CODIGO] := cCodigo
		::aCtrls[nPos,CTR_TITULO] := cTitulo
		::aCtrls[nPos,CTR_DESCR]  := cDescr
		DbSkip()
	Enddo
	DbCloseArea()
	RestArea(aArea)
Return
/**/
Method Free() Class BPMCtrls
	::aCtrls := {}
	::aCtrls := Nil
Return
/**/
Method RetCtrls(cOpc) Class BPMCtrls
	Local aRet := {}
	Local nG   := 0
	Local nPos := 0
	
	Default cOpc := "TIT"
	
	Do Case
		Case cOpc == "CHV"
			nPos := CTR_CHAVE
		Case cOpc == "COD"
			nPos := CTR_CODIGO
		Case cOpc == "TIT"
			nPos := CTR_TITULO
		Case cOpc == "DES"
			nPos := CTR_DESCR
	EndCase
	For nG := 1 To Len(::aCtrls)
		Aadd(aRet,::aCtrls[nG,nPos])
	Next
Return(aClone(aRet))
/**/
Method ChvRetTitulo(cChave) Class BPMCtrls
	Local cRet := ""
	Local nPos := 0
	
	Default cChave := ""
	
	nPos := Ascan(::aCtrls,{|ctrl| ctrl[CTR_CHAVE] == cChave})
	If nPos > 0
		cRet := ::aCtrls[nPos,CTR_TITULO]
	Endif
Return(cRet)
/**/
Method ChvRetDescr(cChave) Class BPMCtrls
	Local cRet := ""
	Local nPos := 0
	
	Default cChave := ""
	
	nPos := Ascan(::aCtrls,{|ctrl| ctrl[CTR_CHAVE] == cChave})
	If nPos > 0
		cRet := ::aCtrls[nPos,CTR_DESCR]
	Endif
Return(cRet)
/**/
Method ChvRetCodigo(cChave) Class BPMCtrls
	Local cRet := ""
	Local nPos := 0
	
	Default cChave := ""
	
	nPos := Ascan(::aCtrls,{|ctrl| ctrl[CTR_CHAVE] == cChave})
	If nPos > 0
		cRet := ::aCtrls[nPos,CTR_CODIGO]
	Endif
Return(cRet)
/**/
Method CodRetTitulo(cCod) Class BPMCtrls
	Local cRet := ""
	Local nPos := 0
	
	Default cCod := ""
	
	nPos := Ascan(::aCtrls,{|ctrl| ctrl[CTR_CODIGO] == cCod})
	If nPos > 0
		cRet := ::aCtrls[nPos,CTR_TITULO]
	Endif
Return(cRet)
/**/
Method CodRetDescr(cCod) Class BPMCtrls
	Local cRet := ""
	Local nPos := 0
	
	Default cCod := ""
	
	nPos := Ascan(::aCtrls,{|ctrl| ctrl[CTR_CODIGO] == cCod})
	If nPos > 0
		cRet := ::aCtrls[nPos,CTR_DESCR]
	Endif
Return(cRet)
/*
Method ChvRetCodigo(cCod) Class BPMCtrls
	Local cRet := ""
	Local nPos := 0
	
	Default cCod := ""
	
	nPos := Ascan(::aCtrls,{|ctrl| ctrl[CTR_CODIGO] == cCod})
	If nPos > 0
		cRet := ::aCtrls[nPos,CTR_CHAVE]
	Endif
Return(cRet)*/