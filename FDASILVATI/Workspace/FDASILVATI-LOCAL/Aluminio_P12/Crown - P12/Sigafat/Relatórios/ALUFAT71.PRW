#INCLUDE "rwmake.ch"                
#INCLUDE "TOPCONN.CH"
#include "Font.ch"
#include 'Ap5Mail.ch'


#xtranslate TRACO_BOLD1  => _oPrn:Line( _Linha - 1 , 10 , _Linha - 1 , 3500 ) ; //2340
; _oPrn:Line( _Linha     , 10 , _Linha     , 3500 ) ;
; _oPrn:Line( _Linha + 1 , 10 , _Linha + 1 , 3500 )

#xtranslate TRACO_NORMAL  => _oPrn:Line( _Linha     , 10 , _Linha     , 3500 )

#xtranslate TRACO_QUADRAC => _oPrn:Line( _Linha     , 1010 , _Linha      ,1060)
#xtranslate TRACO_QUADRAD => _oPrn:Line( _Linha     , 1060 , _Linha + 50 ,1060)
#xtranslate TRACO_QUADRAE => _oPrn:Line( _Linha     , 1010 , _Linha + 50 ,1010)
#xtranslate TRACO_QUADRAB => _oPrn:Line( _Linha + 50, 1010 , _Linha + 50 ,1060)
                                                                           
#xtranslate TRACO_QUADRAC1 => _oPrn:Line( _Linha     ,1300 , _Linha      ,1350)
#xtranslate TRACO_QUADRAD1 => _oPrn:Line( _Linha     ,1350 , _Linha + 50 ,1350)
#xtranslate TRACO_QUADRAE1 => _oPrn:Line( _Linha     ,1300 , _Linha + 50 ,1300)
#xtranslate TRACO_QUADRAB1 => _oPrn:Line( _Linha + 50,1300 , _Linha + 50 ,1350)

#xtranslate TRACO_QUADRAC2 => _oPrn:Line( _Linha        ,600  , _Linha       ,2400)
#xtranslate TRACO_QUADRAD2 => _oPrn:Line( _Linha        ,2400 , _Linha + 870 ,2400)
#xtranslate TRACO_QUADRAE2 => _oPrn:Line( _Linha        ,600  , _Linha + 870 , 600)
#xtranslate TRACO_QUADRAB2 => _oPrn:Line( _Linha + 870  ,600  , _Linha + 870 ,2400)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFAT71  ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Rebate's                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ SIGAFAT                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±|              |        |                                                 |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

USER FUNCTION ALUFAT71()

SetPrvt("_cPerg,_cQuery,__nPag,__nPagAnt,_cNomeArq,_aCampos,_cIndex,_aInd,_nQtdTot,_cTipo,_lRet,_nTot")

_cTipo := ''
_nTot := 0

_cPerg      := "ALUFAT71  "
VldPerg()
_cIndex     := ""
_aInd       := {}
_cNomeArq   := ""
_aCampos    := {}
_Linha      := 0
_nOpcA      := 0
_nPag       := 0
_nPagAnt    := 0
_bQebra    := .T.
_bTcq      := .T.
_lRet      := .F.
Pergunte("ALUFAT71")


_oDlg := oSend( MSDialog(), "New", 8, 10, 18, 63,"Relatorio de Rebate's",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
@ 20,18  SAY "Este relatorio tem como funcao, Imprimir o Relatorio de Rebate's "
@ 30,18  SAY "        de acordo com os parametros informados  "
@ 57,170 BMPBUTTON TYPE 05 ACTION (Pergunte("ALUFAT71"))

_bOk     := {||_nOpcA := 1, oSend(_oDlg, "End")}
_bCancel := {||_nOpcA := 0, oSend(_oDlg, "End")}
_bInit   := {|| EnchoiceBar(_oDlg, _bOk, _bCancel) }

oSend( _oDlg, "Activate",,,,.T.,,, _bInit )

If _nOpca == 0
	Return
EndIf

MsAguarde({|| RELFAT71() },"Aguarde","Este processamento poderá levar alguns minutos...")

DBSelectArea("TRBTOT")
Dbcloseare()
DBSelectArea("TRBPBR")
Dbcloseare()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ RELFAT71 ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Filtra as informacoes para geracao do relatorio            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RELFAT71()

_cQuery  := "SELECT * "
_cQuery  += "FROM PBQ"+SUBSTR(cnumemp,1,2)+"0 PBQ "
_cQuery  += "INNER JOIN PBR"+SUBSTR(cnumemp,1,2)+"0 PBR ON "
_cQuery  += " PBR_FILIAL  = PBQ_FILIAL AND "
_cQuery  += " PBR_A_AAMM >= '" +  MV_PAR07+MV_PAR08 + "' AND "
_cQuery  += " PBR_A_AAMM <= '" +  MV_PAR09+MV_PAR10 + "' AND "
_cQuery  += " PBR_A_NUM   = PBQ_A_NUM AND "
_cQuery  += " PBR_A_CDCL  = PBQ_A_CDCL AND "
_cQuery  += " PBR_A_LJCL  = PBQ_A_LJCL AND "
_cQuery  += " PBR.D_E_L_E_T_ <> '*' "
_cQuery  += "WHERE PBQ_FILIAL = '" + xFilial("PBQ") + "'"
_cQuery  += " AND  PBQ_A_NUM >= '" + MV_PAR01 + "'"
_cQuery  += " AND  PBQ_A_NUM <= '" + MV_PAR02 + "'"
_cQuery  += " AND  PBQ_A_CDCL >= '" + MV_PAR03 + "'"
_cQuery  += " AND  PBQ_A_LJCL >= '" + MV_PAR04 + "'"
_cQuery  += " AND  PBQ_A_CDCL <= '" + MV_PAR05 + "'"
_cQuery  += " AND  PBQ_A_LJCL <= '" + MV_PAR06 + "'"
_cQuery  += " AND  PBQ.D_E_L_E_T_ <> '*'"
_cQuery  += " ORDER BY PBQ_A_NUM,PBQ_A_CDCL,PBQ_A_LJCL,PBR_A_SEQ"
_cQuery  := ChangeQuery(_cQuery)
//memowrit(CurDir()+"Query\alufat71"+cEmpant+".sql",_cQuery)//monta query de sql
DBUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBPBR", .F.)

_cQuery  := "SELECT PBQ_A_NUM,PBQ_A_CDCL,PBQ_A_LJCL,PBR_A_TIPO,Sum(PBR_A_TOTR) AS VALTOT,Min(PBR_A_DEST) AS DEST,Sum(PBR_A_VLIP+PBR_A_VLCO) AS VALIMP "
_cQuery  += "FROM PBQ"+SUBSTR(cnumemp,1,2)+"0 PBQ "
_cQuery  += "INNER JOIN PBR"+SUBSTR(cnumemp,1,2)+"0 PBR ON "
_cQuery  += " PBR_FILIAL  = PBQ_FILIAL AND "
_cQuery  += " PBR_A_TOTR <> 0 AND "
_cQuery  += " PBR_A_AAMM >= '" +  MV_PAR07+MV_PAR08 + "' AND "
_cQuery  += " PBR_A_AAMM <= '" +  MV_PAR09+MV_PAR10 + "' AND "
_cQuery  += " PBR_A_NUM   = PBQ_A_NUM AND "
_cQuery  += " PBR_A_CDCL  = PBQ_A_CDCL AND "
_cQuery  += " PBR_A_LJCL  = PBQ_A_LJCL AND "
_cQuery  += " PBR.D_E_L_E_T_ <> '*' "
_cQuery  += "WHERE PBQ_FILIAL = '" + xFilial("PBQ") + "'"
_cQuery  += " AND  PBQ_A_NUM >= '" + MV_PAR01 + "'"
_cQuery  += " AND  PBQ_A_NUM <= '" + MV_PAR02 + "'"
_cQuery  += " AND  PBQ_A_CDCL >= '" + MV_PAR03 + "'"
_cQuery  += " AND  PBQ_A_LJCL >= '" + MV_PAR04 + "'"
_cQuery  += " AND  PBQ_A_CDCL <= '" + MV_PAR05 + "'"
_cQuery  += " AND  PBQ_A_LJCL <= '" + MV_PAR06 + "'"
_cQuery  += " AND  PBQ.D_E_L_E_T_ <> '*'"
_cQuery  += " GROUP BY PBQ_A_NUM,PBQ_A_CDCL,PBQ_A_LJCL,PBR_A_TIPO "
_cQuery  += " ORDER BY PBQ_A_NUM,PBQ_A_CDCL,PBQ_A_LJCL,PBR_A_TIPO "
_cQuery  := ChangeQuery(_cQuery)
//memowrit(CurDir()+"Query\alufat71"+cEmpant+"a.sql",_cQuery)//monta query de sql
DBUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBTOT", .F.)


DBSelectArea("TRBTOT")
DBGotop()
If EOF()
	MSGSTOP("Nao ha dados a serem gerados com estes parametros.")
	Return nil
Endif 

_lRet := .T.

IndRegua("TRBPBR",_cNomeArq,"PBQ_A_NUM,PBQ_A_CDCL,PBQ_A_LJCL,PBR_A_SEQ",,,"Selecionando Registros...")
_oPrn:= TMSPrinter():New("Relatorio de Rebate's")
_oPrn:SetLandscape()      //SetPorTrait - SetLandscape()
_oFont1    := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont2    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont3    := TFont():New("Courier New",9,10,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont4    := TFont():New("Courier New",9,12,.F.,.F.,5,.T.,5,.T.,.F.)
_oFont5    := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)

_oPrn:StartPage()

_nVez := 1
_nValImp := 0

_aTipoReb := {}

DBSelectArea("TRBTOT")
DBGotop()
Do While !Eof()
	
	If _nVez == 1
		_cCabAnt := TRBTOT->PBQ_A_NUM
		CABFAT71()
		_nVez := 0
	Endif
	If TRBTOT->PBQ_A_NUM <> _cCabAnt
		_cCabAnt := TRBTOT->PBQ_A_NUM
		CABFAT71()
	EndIf
	
	//Impressao dos Totais
	_oPrn:Say( _Linha ,0050 , "TOTAL GERAL" , _oFont2 )
	_Linha += 70
	DBSelectArea("TRBTOT")
	_aTipoReb := {}
	_nValImp  := 0
	_nTot     := 0
	Do While !Eof() .AND. TRBTOT->PBQ_A_NUM == _cCabAnt
		_nX := ASCAN( _aTipoReb, { |x|  Trim(x[1]) == TRBTOT->PBR_A_TIPO }  )
		if _nX == 0 .AND. (TRBTOT->PBR_A_TIPO >= '01' .AND. TRBTOT->PBR_A_TIPO <= '99')
			Aadd( _aTipoReb, { TRBTOT->PBR_A_TIPO,TRBTOT->PBQ_A_NUM }  )
		Endif
		If _nPag = 0 .or. _Linha+70+50+70 > 2310
			CABFAT71()
		Endif
		_oPrn:Say( _Linha , 0050 , TRBTOT->DEST + "        " + Transform(TRBTOT->VALTOT , "@E 999,999,999.999") , _oFont3 )
		_Linha += 50
		_nTot    += TRBTOT->VALTOT + TRBTOT->VALIMP
		_nValImp += TRBTOT->VALIMP
		DbSkip()
	Enddo
	If _nValImp <> 0
		_oPrn:Say( _Linha , 0050 , "Recuperacao de Impostos" + Transform(_nValImp , "@E 999,999,999.999") , _oFont3 )
		_Linha += 50
	Endif
	_oPrn:Say( _Linha , 0050 , "TOTAL                  " +Transform(_nTot, "@E 999,999,999.999") , _oFont3 )
	_Linha += 50
	TRACO_NORMAL
	_Linha += 70
	If _nPag = 0 .or. _Linha > 2310
		CABFAT71()
	Endif
	
	//Impressao dos Volumes
	_oPrn:Say( _Linha ,0050 , "VOLUMES"   , _oFont2 )
	_Linha += 70
	_oPrn:Say( _Linha , 0050 , "ANO/MES"  , _oFont3 )
	_oPrn:Say( _Linha , 0350 , "LATAS  "  , _oFont3 )
	_oPrn:Say( _Linha , 0650 , "TAMPAS "  , _oFont3 )
	_Linha += 50
	_nVolLat := 0
	_nVolTAM := 0
	DBSelectArea("TRBPBR")
	DBGotop()
	Do While !Eof()
		If TRBPBR->PBR_A_NUM == _cCabAnt .AND. TRBPBR->PBR_A_TIPO = 'AC'
			If _nPag = 0 .or. _Linha > 2310
				CABFAT71()
			Endif
			_oPrn:Say( _Linha , 0050 , Transform(TRBPBR->PBR_A_AAMM , "9999/99")        , _oFont1 )
			_oPrn:Say( _Linha , 0380 , Transform(TRBPBR->PBR_A_VOLL , "@E 999,999.999") , _oFont1 )
			_oPrn:Say( _Linha , 0680 , Transform(TRBPBR->PBR_A_VOLT , "@E 999,999.999") , _oFont1 )
			_nVolLat += TRBPBR->PBR_A_VOLL
			_nVolTAM += TRBPBR->PBR_A_VOLT
			_nPagAnt := _nPag
			_Linha += 50
		Endif
		DBSelectArea("TRBPBR")
		DbSkip()
	Enddo
	_oPrn:Say( _Linha , 0050 , "TOTAL"                                , _oFont3 )
	_oPrn:Say( _Linha , 0380 , Transform(_nVolLat , "@E 999,999.999") , _oFont1 )
	_oPrn:Say( _Linha , 0680 , Transform(_nVolTAM , "@E 999,999.999") , _oFont1 )
	_Linha += 50
	TRACO_NORMAL
	_Linha += 70
	If _nPag = 0 .or. _Linha > 2310
		CABFAT71()
	Endif
	
	For _xLoop := 1 to Len(_aTipoReb)
		//Impressao do Rebate 1
		_oPrn:Say( _Linha ,0050 , Posicione("PBN",1,XFILIAL("PBN")+_aTipoReb[_xLoop,1],"PBN_A_DEST") , _oFont2 )
		_Linha += 70
		_oPrn:Say( _Linha , 0050 , "ANO/MES"          , _oFont3 )
		_oPrn:Say( _Linha , 0350 , "VL.UNIT.US$"      , _oFont3 )
		_oPrn:Say( _Linha , 0650 , "VL.TOT.US$"       , _oFont3 )
		_oPrn:Say( _Linha , 1050 , "VL.PTAX"          , _oFont3 )
		_oPrn:Say( _Linha , 1350 , "VL.TOT.R$"        , _oFont3 )
		_oPrn:Say( _Linha , 1650 , "NCC"              , _oFont3 )
		_oPrn:Say( _Linha , 1900 , "STATUS NCC"       , _oFont3 )
		_oPrn:Say( _Linha , 2150 , "SLD R$"           , _oFont3 )
		_oPrn:Say( _Linha , 2350 , "VL.PTAX PAG."     , _oFont3 )
		_oPrn:Say( _Linha , 2650 , "VL.PAGAM.R$"      , _oFont3 )
		_oPrn:Say( _Linha , 2950 , "DESCRIÇÃO"        , _oFont3 )
		_oPrn:Say( _Linha , 3250 , "TAMANHO"          , _oFont3 )
		_Linha += 50
		_nVlR1US := 0
		_nVlR1RE := 0
		_nVlR1PG := 0
		DBSelectArea("TRBPBR")
		DBGotop()
		Do While !Eof()
			If TRBPBR->PBR_A_NUM == _cCabAnt .AND. TRBPBR->PBR_A_TIPO == _aTipoReb[_xLoop,1]
				If _nPag = 0 .or. _Linha > 2310
					CABFAT71()
				Endif
				_oPrn:Say( _Linha , 0050 , Transform(TRBPBR->PBR_A_AAMM                       , "9999/99")           , _oFont1 )
				_oPrn:Say( _Linha , 0380 , Transform(TRBPBR->PBR_A_VALR                       , "@E 9,999,999.99999") , _oFont1 )
				_oPrn:Say( _Linha , 0680 , Transform(TRBPBR->PBR_A_TOTR                       , "@E 9,999,999.99999") , _oFont1 )
				_oPrn:Say( _Linha , 1080 , Transform(TRBPBR->PBR_A_PTAR                       , "@E 9,999,999.99999") , _oFont1 )
				_oPrn:Say( _Linha , 1380 , Transform((TRBPBR->PBR_A_TOTR*TRBPBR->PBR_A_PTAR) , "@E 9,999,999.99999") , _oFont1 )
				_oPrn:Say( _Linha , 1650 , Substr(TRBPBR->PBR_A_NCC,1,3) + "/" + Substr(TRBPBR->PBR_A_NCC,4,9)      , _oFont1 )
				_cStatusNCC := ""
				_nSaldoSE1 := 0
				If !Empty(TRBPBR->PBR_A_NCC)
					DbSelectArea("SE1")
					DbSetOrder(1)
					If DbSeek(xFilial("SE1") + TRBPBR->PBR_A_NCC)
						If Empty(SE1->E1_BAIXA)
							_cStatusNCC := "Em aberto"
							_nSaldoSE1  := SE1->E1_SALDO
						Elseif SE1->E1_SALDO == 0
							_cStatusNCC := "Baixado"
						Else
							_cStatusNCC := "Parcial"
							_nSaldoSE1  := SE1->E1_SALDO
						Endif
					Else
						_cStatusNCC := "Nao encontrado"
					Endif
				Endif
				_oPrn:Say( _Linha , 1930 , _cStatusNCC                                                              , _oFont1 )
				If SE1->E1_MOEDA == 2
					_oPrn:Say( _Linha , 2130 , Transform((TRBPBR->PBR_A_PTAP=0,_nSaldoSE1*TRBPBR->PBR_A_PTAR,_nSaldoSE1*TRBPBR->PBR_A_PTAP) , "@E 9,999,999.99999")  , _oFont1 )
				Else
					_oPrn:Say( _Linha , 2130 , Transform(_nSaldoSE1 , "@E 9,999,999.99999")  , _oFont1 )
				Endif
				_oPrn:Say( _Linha , 2380 , Transform(TRBPBR->PBR_A_PTAP                    , "@E 9,999,999.99999")  , _oFont1 )
				_oPrn:Say( _Linha , 2680 , Transform(TRBPBR->PBR_A_TOTR*TRBPBR->PBR_A_PTAP , "@E 9,999,999.99999")  , _oFont1 )
				_oPrn:Say( _Linha , 2980 , Alltrim(TRBPBR->PBR_A_DESG)  , _oFont1 )
				_oPrn:Say( _Linha , 3280 , Alltrim(Posicione("PBO",1,XFILIAL("PBO")+transform(TRBPBR->PBR_A_TAMR, "9999") ,"PBO_A_DESC"))  , _oFont1 )
				_nVlR1US += TRBPBR->PBR_A_TOTR                                                                 
				_nVlR1RE += TRBPBR->PBR_A_TOTR * TRBPBR->PBR_A_PTAR
				_nVlR1PG += TRBPBR->PBR_A_TOTR * TRBPBR->PBR_A_PTAP
				_nPagAnt := _nPag
				_Linha += 50
			Endif
			DBSelectArea("TRBPBR")
			DbSkip()
		Enddo
		_oPrn:Say( _Linha , 0050 , "TOTAL"                                , _oFont3 )
		_oPrn:Say( _Linha , 0680 , Transform(_nVlR1US , "@E 9,999,999.99999") , _oFont1 )
		_oPrn:Say( _Linha , 1380 , Transform(_nVlR1RE , "@E 9,999,999.99999") , _oFont1 )
		_oPrn:Say( _Linha , 2680 , Transform(_nVlR1PG , "@E 9,999,999.99999") , _oFont1 )
		_Linha += 50
		TRACO_NORMAL
		_Linha += 70
		If _nPag = 0 .or. _Linha > 2310
			CABFAT71()
		Endif
	Next _xLoop
	
	
	//Impressao do Acerto Cambial
	_oPrn:Say( _Linha ,0050 , "ACERTO CAMBIAL" , _oFont2 )
	_Linha += 70
	_oPrn:Say( _Linha , 0050 , "ANO/MES"          , _oFont3 )
	_oPrn:Say( _Linha , 0350 , "PTAX FAT"         , _oFont3 )
	_oPrn:Say( _Linha , 0650 , "PTAX REAL"        , _oFont3 )
	_oPrn:Say( _Linha , 1050 , "VALOR US$"        , _oFont3 )
	_oPrn:Say( _Linha , 1350 , "VALOR R$"         , _oFont3 )
	_oPrn:Say( _Linha , 1650 , "NCC/CP"           , _oFont3 )
	_oPrn:Say( _Linha , 1900 , "STATUS NCC/CP"    , _oFont3 )
	_oPrn:Say( _Linha , 2200 , "SLD R$"           , _oFont3 )
	_Linha += 50
	_nVlR1US := 0
	_nVlR1RE := 0
	DBSelectArea("TRBPBR")
	DBGotop()
	Do While !Eof()
		If TRBPBR->PBR_A_NUM == _cCabAnt .AND. TRBPBR->PBR_A_TIPO = 'AC'
			If _nPag = 0 .or. _Linha > 2310
				CABFAT71()
			Endif
			_oPrn:Say( _Linha , 0050 , Transform(TRBPBR->PBR_A_AAMM                                  , "9999/99")              , _oFont1 )
			_oPrn:Say( _Linha , 0380 , Transform(TRBPBR->PBR_A_PTAF                                   , "@E 9,999,999.99999")   , _oFont1 )
			_oPrn:Say( _Linha , 0680 , Transform(TRBPBR->PBR_A_PTAR                                     , "@E 9,999,999.99999") , _oFont1 )
			_oPrn:Say( _Linha , 1080 , Transform(TRBPBR->PBR_A_TOTR , "@E 9,999,999.99999")   , _oFont1 )
			_oPrn:Say( _Linha , 1380 , Transform(TRBPBR->PBR_A_TOTR*TRBPBR->PBR_A_PTAR, "@E 9,999,999.99999") , _oFont1 )
			_oPrn:Say( _Linha , 1650 , Substr(TRBPBR->PBR_A_NCC,1,3) + "/" + Substr(TRBPBR->PBR_A_NCC,4,9)                    , _oFont1 )
			_cStatusNCC := ""
			_nSaldoSE1 := 0
			If !Empty(TRBPBR->PBR_A_NCC)
				DbSelectArea("SE1")
				DbSetOrder(1)
				If DbSeek(xFilial("SE1") + TRBPBR->PBR_A_NCC)
					If Empty(SE1->E1_BAIXA)
						_cStatusNCC := "Em aberto"
						_nSaldoSE1  := SE1->E1_SALDO
					Elseif SE1->E1_SALDO == 0
						_cStatusNCC := "Baixado"
					Else
						_cStatusNCC := "Parcial"
						_nSaldoSE1 := SE1->E1_SALDO
					Endif
				Else
					_cStatusNCC := "Nao encontrado"
				Endif
			Endif
			_oPrn:Say( _Linha , 1930 , _cStatusNCC                                                          , _oFont1 )
			If SE1->E1_MOEDA == 2
				_oPrn:Say( _Linha , 2130 , Transform((TRBPBR->PBR_A_PTAP=0,_nSaldoSE1*TRBPBR->PBR_A_PTAR,_nSaldoSE1*TRBPBR->PBR_A_PTAP) , "@E 9,999,999.99999")  , _oFont1 )
//				_oPrn:Say( _Linha , 2130 , Transform(_nSaldoSE1*TRBPBR->PBR_A_PTAR , "@E 9,999,999.99999")  , _oFont1 )
			Else
				_oPrn:Say( _Linha , 2130 , Transform(_nSaldoSE1 , "@E 9,999,999.99999")  , _oFont1 )
			Endif
			_nVlR1US += TRBPBR->PBR_A_TOTR
			_nVlR1RE += TRBPBR->PBR_A_TOTR * TRBPBR->PBR_A_PTAR
			_nPagAnt := _nPag
			_Linha += 50
		Endif
		DBSelectArea("TRBPBR")
		DbSkip()
	Enddo
	If _nPag = 0 .or. _Linha > 2310
		CABFAT71()
	Endif
	_oPrn:Say( _Linha , 0050 , "TOTAL"                                , _oFont3 )
	_oPrn:Say( _Linha , 1080 , Transform(_nVlR1US , "@E 9,999,999.99999") , _oFont1 )
	_oPrn:Say( _Linha , 1380 , Transform(_nVlR1RE , "@E 9,999,999.99999") , _oFont1 )
	_Linha += 50
	TRACO_NORMAL
	_Linha += 70
	If _nPag = 0 .or. _Linha+70+50 > 2310
		CABFAT71()
	Endif
	If _nValImp <> 0
		//Impressao da Recuperacao de Impostos
		_oPrn:Say( _Linha ,0050 , "RECUPERACAO DE IMPOSTOS" , _oFont2 )
		_Linha += 70
		_oPrn:Say( _Linha , 0050 , "ANO/MES"                 , _oFont1 )
		_oPrn:Say( _Linha , 0250 , "PR.FAT.US$"              , _oFont1 )
		_oPrn:Say( _Linha , 0450 , "PR.FAT.R$"               , _oFont1 )
		_oPrn:Say( _Linha , 0650 , "IPI DEV.US$"             , _oFont1 )
		_oPrn:Say( _Linha , 0850 , "IPI DEV.R$"              , _oFont1 )
		_oPrn:Say( _Linha , 1050 , "IPI REAL US$"            , _oFont1 )
		_oPrn:Say( _Linha , 1250 , "IPI REAL R$"             , _oFont1 )
		_oPrn:Say( _Linha , 1450 , "IPI REP.R$"              , _oFont1 )
		_oPrn:Say( _Linha , 1650 , "TOT IPI US$"             , _oFont1 )
		_oPrn:Say( _Linha , 1850 , "PCOF DEV.US$"            , _oFont1 )
		_oPrn:Say( _Linha , 2050 , "PCOF DEV.R$"             , _oFont1 )
		_oPrn:Say( _Linha , 2250 , "PCOF REAL US$"           , _oFont1 )
		_oPrn:Say( _Linha , 2450 , "PCOF REAL R$"            , _oFont1 )
		_oPrn:Say( _Linha , 2650 , "PCOF REP.R$"             , _oFont1 )
		_oPrn:Say( _Linha , 2850 , "TOT PCOF US$"             , _oFont1 )
		_Linha += 50
		_nVlIPI := 0
		_nVlPCOF := 0
		_nPcofDevUS := 0
		_nPcofRealUS := 0
		DBSelectArea("TRBPBR")
		DBGotop()
		Do While !Eof()
			If TRBPBR->PBR_A_NUM == _cCabAnt .AND. (TRBPBR->PBR_A_VLIP <> 0 .or. TRBPBR->PBR_A_VLCO <> 0)
				If _nPag = 0 .or. _Linha > 2310
					CABFAT71()
				Endif
				_oPrn:Say( _Linha , 0050 , Transform(TRBPBR->PBR_A_AAMM       , "9999/99")           , _oFont1 )
				//Preco faturado em US$
				_oPrn:Say( _Linha , 0280 , Transform(TRBPBR->PBR_A_VALR     , "@E 9,999,999.99999") , _oFont1 )
				//Preco faturado em R$
				*-------------------
				* Alberto - 28/09/07
				*-------------------
				_oPrn:Say( _Linha , 0480 , Transform(TRBPBR->PBR_A_VALR     , "@E 9,999,999.99999") , _oFont1 )
				*-------------------
				//IPI devido em US$
				_oPrn:Say( _Linha , 0680 , Transform(TRBPBR->PBQ_A_IPID   , "@E 9,999,999.99999") , _oFont1 )
				//IPI devido em R$
				_oPrn:Say( _Linha , 0880 , Transform((TRBPBR->PBQ_A_IPID*TRBPBR->PBR_A_PTAF)                                                                        , "@E 9,999,999.99999") , _oFont1 )
				//IPI real em US$
				_oPrn:Say( _Linha , 1080 , Transform((TRBPBR->PBR_A_VALR*TRBPBR->PBQ_A_IPIP/100)                                                                    , "@E 9,999,999.99999") , _oFont1 )
				//IPI real em R$
				_oPrn:Say( _Linha , 1280 , Transform(((TRBPBR->PBR_A_VALR*TRBPBR->PBQ_A_IPIP/100)*TRBPBR->PBR_A_PTAF)                                               , "@E 9,999,999.99999") , _oFont1 )
				//Valor do repasse em R$
				_oPrn:Say( _Linha , 1480 , Transform((((TRBPBR->PBR_A_VALR*TRBPBR->PBQ_A_IPIP/100)*TRBPBR->PBR_A_PTAF)*TRBPBR->PBQ_A_REPP/100)                      , "@E 9,999,999.99999") , _oFont1 )
				//Valor total IPI em US$
				_oPrn:Say( _Linha , 1680 , Transform(TRBPBR->PBR_A_VLIP                  , "@E 9,999,999.99999") , _oFont1 )
				//PIS/COFINS devido em US$
				If TRBPBR->PBQ_A_REPP <> 0
					_nPcofDevUS := TRBPBR->PBR_A_VALR / (1-(TRBPBR->PBR_A_ALQI/100)-(TRBPBR->PBQ_A_PCOF/100)) * (TRBPBR->PBQ_A_PCOF/100)
				Else
					_nPcofDevUS := 0
				Endif
				_oPrn:Say( _Linha , 1880 , Transform(_nPcofDevUS , "@E 9,999,999.99999") , _oFont1 )
				//PIS/COFINS devido em R$
				_oPrn:Say( _Linha , 2080 , Transform((_nPcofDevUS*TRBPBR->PBR_A_PTAF)                                                                        , "@E 9,999,999.99999") , _oFont1 )
				//PIS/COFINS real em US$
				If TRBPBR->PBQ_A_REPP <> 0
					_nPcofRealUS := TRBPBR->PBR_A_VALR / (1-(TRBPBR->PBR_A_ALQI/100)-(TRBPBR->PBQ_A_PCOC/100)) * (TRBPBR->PBQ_A_PCOC/100)
				Else
					_nPcofRealUS := 0
				Endif
				_oPrn:Say( _Linha , 2280 , Transform(_nPcofRealUS, "@E 9,999,999.99999") , _oFont1 )
				//PIS/COFINS real em R$
				_oPrn:Say( _Linha , 2480 , Transform((_nPcofRealUS*TRBPBR->PBR_A_PTAF) , "@E 9,999,999.99999") , _oFont1 )
				//Valor do repasse em R$
				If TRBPBR->PBQ_A_REPP <> 0
					_oPrn:Say( _Linha , 2680 , Transform(((_nPcofRealUS-_nPcofDevUS-TRBPBR->PBQ_A_PCOD)*TRBPBR->PBQ_A_REPP/100)*TRBPBR->PBR_A_PTAF , "@E 9,999,999.99999") , _oFont1 )
				Else
					_oPrn:Say( _Linha , 2680 , Transform(TRBPBR->PBQ_A_REPP , "@E 9,999,999.99999") , _oFont1 )
				Endif
				//Valor total PIS/COFINS em US$
				_oPrn:Say( _Linha , 2880 , Transform(TRBPBR->PBR_A_VLCO                      , "@E 9,999,999.99999") , _oFont1 )
				_nVlIPI  += TRBPBR->PBR_A_VLIP
				_nVlPCOF += TRBPBR->PBR_A_VLCO
				_nPagAnt := _nPag
				_Linha += 50
			Endif
			DBSelectArea("TRBPBR")
			DbSkip()
		Enddo
		If _nPag = 0 .or. _Linha > 2310
			CABFAT71()
		Endif
		_oPrn:Say( _Linha , 0050 , "TOTAL"                                , _oFont1 )
		_oPrn:Say( _Linha , 1680 , Transform(_nVlIPI , "@E 9,999,999.99999") , _oFont1 )
		_oPrn:Say( _Linha , 2880 , Transform(_nVlPCOF , "@E 9,999,999.99999") , _oFont1 )
		_Linha += 50
		TRACO_NORMAL
		_Linha += 70
	Endif

	DBSelectArea("TRBTOT")
	
Enddo


_oPrn:EndPage()
_oPrn:Preview()

_oFont1:End()
_oFont2:End()
_oFont3:End()
_oFont4:End()
_oFont5:End()

MS_FLUSH()                           

Return nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ CABFAT71 ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o cabecalho do relatorio                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CABFAT71()

DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1") + TRBTOT->PBQ_A_CDCL + TRBTOT->PBQ_A_LJCL)

If _Linha <> 0
	_oPrn:EndPage()
Endif
If _nPagAnt = 0
	_nPagAnt += 1
Else
	_nPagAnt := _nPag
Endif
_nPag    += 1
_Linha   := 10
_oPrn:SayBitmap(_Linha,010, "LGRL99.BMP" , 250, 50)
_oPrn:Say( _Linha , 1300 , "PROVISOES E REBATE'S"                         , _oFont2 )
_oPrn:Say( _Linha , 2950 , "PAG........:"                                 , _oFont1 )
_oPrn:Say( _Linha , 3100 , STRZERO(_nPag,3)                                , _oFont1 )
_Linha += 80
_oPrn:Say( _Linha , 0250 , "Numero: " + TRBTOT->PBQ_A_NUM +  "  Cliente/Loja: " + TRBTOT->PBQ_A_CDCL + "/" + TRBTOT->PBQ_A_LJCL + " - " + SA1->A1_NOME , _oFont2 )
_oPrn:Say( _Linha , 2950 , "Emissao: "+DTOC(dDataBase)                                  , _oFont1 )
_Linha += 60
_Linha += 30
TRACO_NORMAL
_Linha += 20

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldPerg  ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas no SX1, caso nao existam					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ SIGAFAT                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldPerg()
_cAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
_aRegs := {}

//Grupo/Ordem/Pergunta/PersPa/Pereng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(_aRegs,{_cPerg,"01","Numero de"     ,"","","mv_ch1","C",06,0,0,"G","","mv_par01",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","PBQ",""})
AADD(_aRegs,{_cPerg,"02","Numero ate"    ,"","","mv_ch2","C",06,0,0,"G","","mv_par02",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","PBQ",""})
AADD(_aRegs,{_cPerg,"03","Cliente de"    ,"","","mv_ch3","C",06,0,0,"G","","mv_par03",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","SA1",""})
AADD(_aRegs,{_cPerg,"04","Loja de"       ,"","","mv_ch4","C",02,0,0,"G","","mv_par04",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"05","Cliente ate"   ,"","","mv_ch5","C",06,0,0,"G","","mv_par05",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","SA1",""})
AADD(_aRegs,{_cPerg,"06","Loja ate"      ,"","","mv_ch6","C",02,0,0,"G","","mv_par06",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"07","Ano de (AAAA)" ,"","","mv_ch7","C",04,0,0,"G","","mv_par07",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"08","Mes de (MM)"   ,"","","mv_ch8","C",02,0,0,"G","","mv_par08",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"09","Ano ate (AAAA)","","","mv_ch9","C",04,5,0,"G","","mv_par09",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"10","Mes ate (MM)"  ,"","","mv_cha","C",02,5,0,"G","","mv_par10",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})


For i:=1 to Len(_aRegs)
	If !dbSeek(_cPerg+_aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(_aRegs[i])
				FieldPut(j,_aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(_cAlias)

Return