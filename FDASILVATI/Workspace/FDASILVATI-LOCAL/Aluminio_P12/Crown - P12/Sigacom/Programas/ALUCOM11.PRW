#include "rwmake.ch"
#include "tbiconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUCOM11 ³AUTOR: ³ Alberto               ³DATA: ³ 21/12/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Criacao da prenota entrada de importacao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³       Crown                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA    ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Sidnei Lima  ³ 25/04/18 ³ Adicionado campo do Imposto de Importação. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function ALUCOM11()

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
PRIVATE lMsErroAuto := .F.
Private lMsHelpAuto := .T.

Private _cPerg       := "ALUCOM11"

AJUSTASX1()
pergunte(_cPerg,.T.)
	
_cDoc    := MV_PAR01
_cSerie  := MV_PAR02
_cFornece:= MV_PAR03
_cLoja   := MV_PAR04
_cSerieDest:= MV_PAR05

DbSelectArea("SF1")
DbSetOrder(1)   //F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA

//Pesquisa nota fiscal de destino
If DbSeek(xFilial("SF1")+_cDoc+_cSerieDest+_cFornece+_cLoja)
   Alert("Nota Fiscal de destino já existe.Favor verificar nota: "+_cDoc+" Serie:"+_cSerieDest)
   Return(.t.)
Endif

//Localiza nota fiscal de origem
If DbSeek(xFilial("SF1")+_cDoc+_cSerie+_cFornece+_cLoja)


	dbSelectArea("SA2")
    dbSetOrder(1)
    DbSeek(xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA)

	dbSelectArea("SF1")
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
	_cFil      := SF1->F1_FILIAL
	_cTipo     := "N"
	_cEspecie  := "SPED"
	_dEmissao  := SF1->F1_EMISSAO
	
	Aadd(_aCb1, {'F1_FILIAL ', _cFil         , Nil})
	Aadd(_aCb1, {'F1_FORMUL ', _cUsaForm     , Nil})
	Aadd(_aCb1, {'F1_DOC    ', _cDoc         , Nil})
	Aadd(_aCb1, {'F1_SERIE  ', _cSerieDest   , Nil})
	Aadd(_aCb1, {'F1_EMISSAO', _dEmissao     , Nil})
	Aadd(_aCb1, {'F1_FORNECE', _cFornece     , Nil})
	Aadd(_aCb1, {'F1_LOJA   ', _cLoja        , Nil})
	Aadd(_aCb1, {'F1_ESPECIE', _cEspecie     , Nil})
	Aadd(_aCb1, {"F1_CRWREC" , _dRecb        , Nil})
	Aadd(_aCb1, {"F1_TIPO"   , _cTipo        , Nil})
	Aadd(_aCb1, {"F1_II"     , SF1->F1_II    , Nil})
	Aadd(_aCb1, {"F1_BASIMP5", SF1->F1_BASIMP5, Nil})
	Aadd(_aCb1, {"F1_BASIMP6", SF1->F1_BASIMP6, Nil})
	Aadd(_aCb1, {"F1_VALIMP5", SF1->F1_VALIMP5, Nil})
	Aadd(_aCb1, {"F1_VALIMP6", SF1->F1_VALIMP6, Nil})
	Aadd(_aCb1, {"F1_IPI"    , SF1->F1_IPI    , Nil})
	Aadd(_aCb1, {"F1_ICMS"   , SF1->F1_ICMS   , Nil})
	Aadd(_aCb1, {"F1_FOB_R"  , SF1->F1_FOB_R  , Nil})
	Aadd(_aCb1, {"F1_SEGURO" , SF1->F1_SEGURO , Nil})
	Aadd(_aCb1, {"F1_CIF"    , SF1->F1_CIF    , Nil})
	
	dbSelectArea("SD1")
	dbSetOrder(1)  //D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	dbSeek(xFilial("SD1")+_cDoc+_cSerie+_cFornece+_cLoja)
	
	Do While _cDoc+_cSerie+_cFornece+_cLoja = SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
		
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial()+SD1->D1_COD)
			
			_cItem = Strzero((_nItem += 1), 4)
			
			aadd(_aIt1, {})
			aadd(_aIt1[len(_aIt1)],  {'D1_FILIAL' , _cFil         , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_DOC'    , _cDoc         , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_SERIE'  , _cSerie       , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_FORNECE', _cFornece     , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_LOJA'   , _cLoja        , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_UM'     , SD1->D1_UM    , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_ITEM'   , _cItem        , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_LOCAL'  , ALLTRIM(SB1->B1_LOCPAD)  , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_COD'    , SD1->D1_COD   , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_CDESCRI', SD1->D1_CDESCRI, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_QUANT'  , SD1->D1_QUANT , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_VUNIT'  , SD1->D1_VUNIT , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_TOTAL'  , SD1->D1_TOTAL , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_VALDESC', SD1->D1_VALDESC, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_SEGURO',  SD1->D1_SEGURO , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_VALFRE',  SD1->D1_VALFRE , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_DESPESA', SD1->D1_DESPESA, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_EMISSAO', SD1->D1_EMISSAO, Nil})
			aadd(_aIt1[len(_aIt1)],  {'D1_DTDIGIT', _dRecb        , Nil})
			aadd(_aIt1[len(_aIt1)],  {'D1_TIPO'   , _cTipo       , NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_CONHEC' , SD1->D1_CONHEC, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_BASEICM', SD1->D1_BASEICM, NIL})
//			aadd(_aIt1[len(_aIt1)],  {'D1_PICM'   , SD1->D1_PICM, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_VALICM' , SD1->D1_VALICM, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_BASEIPI', SD1->D1_BASEIPI, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_IPI'    , SD1->D1_IPI, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_VALIPI' , SD1->D1_VALIPI, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_BASIMP5', SD1->D1_BASIMP5, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_BASIMP6', SD1->D1_BASIMP6, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_VALIMP5', SD1->D1_VALIMP5, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_VALIMP6', SD1->D1_VALIMP6, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_ALQIMP5', SD1->D1_ALQIMP5, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_ALQIMP6', SD1->D1_ALQIMP6, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_ALIQSOL', SD1->D1_ALIQSOL, NIL})
			aadd(_aIt1[len(_aIt1)],  {'D1_II', SD1->D1_II, NIL})// Sidnei Lima  - 25/04/18 - Adicionado campo do Imposto de Importação.
			
			_lPreNF   := .T.
		
		DbSelectArea("SD1")
		dbSkip()
	Enddo
	
	DbSelectArea("SF1")
	DbSetOrder(1)
	DbGotop()
	
	IF _lPreNF .AND. ! DbSeek(xFilial("SF1")+_cDoc+_cSerieDest+_cFornece+_cLoja)
		
		MATA140(_aCb1,_aIt1)
		
		If lMsErroAuto
			Mostraerro()
			
			DbSelectArea( _cAlias )
			DbSetOrder( _cIndex )
			DbGoto( _nReg )
			
			Return .f.
        Else
            Alert("Pre nota gravada com sucesso.")

		EndIf
	Endif
Endif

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
PutSx1(_cPerg,"01","NF Origem   ?    ","","","mv_ch1","C",09,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"02","Serie Origem?    ","","","mv_ch2","C",03,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"03","Fornecedor?      ","","","mv_ch3","C",06,0,0,"C","NaoVazio()"	,"SA2","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o Fornecedor para o Filtro.     " 	, "                                       "									 },{},{})
PutSx1(_cPerg,"04","Loja?            ","","","mv_ch4","C",02,0,0,"C","NaoVazio()"	,""   ,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe a loja Fornecedor para o Filtro." 	, "                                    	  "									 },{},{})
PutSx1(_cPerg,"05","Serie Destino?   ","","","mv_ch5","C",03,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","",{"",""},{},{})
Return (_lRet)

