#include "rwmake.ch"
#include "tbiconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³  ALUEST05³AUTOR: ³ Ronaldo R.Almeida     ³DATA: ³ 08/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Criacao da prenota entrada para 5a.via                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ ACD / Crown CBV                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function ALUEST05(_cDoc,_cSerie,_lperg)

SetPrvt("_CALIAS,_CINDEX,_NREG,_NRET")

_cAlias     := Alias()
_cIndex     := IndexOrd()
_nReg       := Recno()


_cSerie     := '   '
_cTipo      := ''
_cEspecie   := ''
_cItem      := ''
_cUM        := ''
_lPreNF     := .F.
lMsErroAuto := .F.
_nValMerc   := 0
_nValBrut   := 0
_nItem      := 0


_cProduto  := ''
_nQuant    := 0
_nVunit    := 0
_nTotal    := 0
_cFil      := ''
_dRecb     := dDatabase
_cTpop	   := ''
_nBasICM   := 0
_nBasIPI   := 0
_nVALICM   := 0
_nVALICM   := 0
_cPedido   := ''
_cItPC     := ''
_nValDesc  := 0
_nSeguro   := 0
_nValFre   := 0
_nDespesa  := 0
_cUsaForm  := 'N'

_aCabec    := {}
_aItens    := {}
_aCb1      := {}
_aIt1      := {}

_aIt1 := {}
_aLinha := {}
_nX := 0
_nY := 0
_cDoc := ""
_lOk := .T.
_lperg := If (_lperg == nil,.T.,_lperg)
PRIVATE lMsErroAuto := .F.
Private lMsHelpAuto := .T.

Private _cPerg       := "CRWVIA"

If _lperg
	AJUSTASX1()
	pergunte(_cPerg,.T.)
	
	DbSelectArea("SF2")
	DbSetOrder(1)
	DbGotop()
	_cDoc   := MV_PAR01
	_cDocAte:= MV_PAR02
	_cSerie := MV_PAR03
Endif
DbSelectArea("SF2")
DbSetOrder(1)
DbSeek(xFilial("SF2")+_cDoc+_cSerie)

Do while !eof() .and. xfilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE <= xFilial("SF2")+_cDocAte+_cSerie

	dbSelectArea("SA1")
    dbSetOrder(1)
    DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)

	If SA1->A1_A_IMPE <>"S"
		dbSelectArea("SF2")
		dbskip()
		Loop
	Endif

	dbSelectArea("SF2")
	_lPreNF     := .F.
	lMsErroAuto := .F.
	_nValMerc   := 0
	_nValBrut   := 0
	_nItem      := 0
	
	
	_cProduto  := ''
	_nQuant    := 0
	_nVunit    := 0
	_nTotal    := 0
	_cFil      := ''
	_dRecb     := dDatabase
	_cTpop	   := ''
	_nBasICM   := 0
	_nBasIPI   := 0
	_nVALICM   := 0
	_nVALICM   := 0
	_cPedido   := ''
	_cItPC     := ''
	_nValDesc  := 0
	_nSeguro   := 0
	_nValFre   := 0
	_nDespesa  := 0
	_cUsaForm  := 'N'
	
	_aCabec    := {}
	_aItens    := {}
	_aCb1      := {}
	_aIt1      := {}
	
	_aIt1 := {}
	_aLinha := {}
	_nX := 0
	_nY := 0
	_lOk := .T.
	_cFil      := SF2->F2_FILIAL
	_cDoc      := SF2->F2_DOC
	_cSerie    := SF2->F2_SERIE
	_cCliente  := SF2->F2_CLIENTE
	_cLoja     := SF2->F2_LOJA
	_cTipo     := "B"
	_cEspecie  := "5aVIA"
	_dEmissao  := SF2->F2_EMISSAO
	
	Aadd(_aCb1, {'F1_FILIAL ', _cFil         , Nil})
	Aadd(_aCb1, {'F1_FORMUL ', _cUsaForm     , Nil})
	Aadd(_aCb1, {'F1_DOC    ', _cDoc         , Nil})
	Aadd(_aCb1, {'F1_SERIE  ', _cSerie       , Nil})
	Aadd(_aCb1, {'F1_EMISSAO', _dEmissao     , Nil})
	Aadd(_aCb1, {'F1_FORNECE', _cCliente     , Nil})
	Aadd(_aCb1, {'F1_LOJA   ', _cLoja        , Nil})
	Aadd(_aCb1, {'F1_ESPECIE', _cEspecie     , Nil})
	Aadd(_aCb1, {"F1_CRWREC" , _dRecb        , Nil})
	Aadd(_aCb1, {"F1_TIPO"   , _cTipo        , Nil})
	
	dbSelectArea("SD2")
	dbSetOrder(3)
	dbSeek(xFilial()+_cDoc+_cSerie)
	
	Do While _cDoc = SD2->D2_DOC .and. _cSerie = SD2->D2_SERIE
		
		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek(xFilial()+SD2->D2_TES)
		
		If found() .and. SF4->F4_A_EMB = "S"
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial()+SD2->D2_COD)
			
			_cItem = Strzero((_nItem += 1), 4)
			
			_cUM      := ALLTRIM(SD2->D2_UM)
			_cProduto := ALLTRIM(SD2->D2_COD)
			_nQuant   := SD2->D2_QUANT
			_nVUnit   := SD2->D2_PRCVEN
			_nTotal   := SD2->D2_TOTAL
			
			aadd(_aIt1, {})
			aadd(_aIt1[len(_aIt1)],  {'D1_FILIAL' , _cFil         , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_DOC'    , _cDoc         , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_SERIE'  , _cSerie       , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_FORNECE', _cCliente     , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_LOJA'   , _cLoja        , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_UM'     , _cUM          , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_ITEM'   , _cItem        , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_LOCAL'    ,ALLTRIM(SB1->B1_LOCPAD)  , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_COD'    , _cProduto     , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_CDESCRI', ALLTRIM(SB1->B1_DESC)     , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_QUANT'  , _nQuant       , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_VUNIT'  , _nVUnit       , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_TOTAL'  , _nTotal       , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_VALDESC', _nValDesc     , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_SEGURO',  _nSeguro      , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_VALFRE',  _nValFre      , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_DESPESA', _nDespesa     , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_EMISSAO', _dEmissao     , Nil})
			aadd(_aIt1[len(_aIt1)],  {'D1_DTDIGIT', _dRecb        , Nil})
			aadd(_aIt1[len(_aIt1)],  {'D1_TIPO'    , _cTipo       , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_NFORI'   , _cDoc        , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_SERIORI' , _cSerie      , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_ITEMORI' , SD2->D2_ITEM , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_IDENTB6' , SD2->D2_IDENTB6   , NIL})
			
			_nValMerc  += SD2->D2_TOTAL
			_nValBrut  += SD2->D2_TOTAL
			
			_lPreNF   := .T.
		Endif
		
		DbSelectArea("SD2")
		dbSkip()
	Enddo
	
	DbSelectArea("SF1")
	DbSetOrder(1)
	DbGotop()
	
	IF _lPreNF .AND. ! DbSeek(xFilial("SF1")+_cDoc+_cSerie+_cCliente+_cLoja)
		
		MATA140(_aCb1,_aIt1)
		
		If lMsErroAuto
			Mostraerro()
			
			DbSelectArea( _cAlias )
			DbSetOrder( _cIndex )
			DbGoto( _nReg )
			
			Return .f.
		Else
			For _nI:=1 to Len(_aIt1)
				Dbselectarea("SD1")
				dbsetorder(1)
				If Dbseek(xfilial("SD1")+_aIt1[_nI][2][2]+_aIt1[_nI][3][2]+_aIt1[_nI][4][2]+_aIt1[_nI][5][2]+_aIt1[_nI][9][2])
					RecLock("SD1",.F.)
					SD1->D1_IDENTB6 :=_aIt1[_nI][24][2]
					MsUnlock()
				Endif
			Next
		EndIf
	Endif
	DbSelectArea("SF2")
	dbSkip()
Enddo

DbSelectArea( _cAlias )
DbSetOrder( _cIndex )
DbGoto( _nReg )

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Luiz Cesar             ³ Data ³ 12/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
*/

Static Function AjustaSX1 ()
Local	_lRet		:=	.T.
PutSx1(_cPerg,"01","NF de      ?    ","","","mv_ch1","C",06,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"02","NF ate     ?    ","","","mv_ch2","C",06,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"03","Serie       ?   ","","","mv_ch3","C",03,0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","","",{"",""},{},{})
Return (_lRet)

