#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "Protheus.ch"
#include "Font.ch"
#include 'Ap5Mail.ch'
            
#xtranslate TRACO_BOLD1  => _oPrn:Line( Linha - 1 , 10 , Linha - 1 , 3500 ) ;
; _oPrn:Line( Linha     , 10 , Linha     , 3500 ) ;
; _oPrn:Line( Linha + 1 , 10 , Linha + 1 , 3500 )

#xtranslate TRACO1_NORMAL => _oPrn:Line( _nLin , 1600 , _nLin , 2300 )
#xtranslate TRACO2_NORMAL => _oPrn:Line( 2900  , 60   , 2900  , 2420 )
#xtranslate TRACO3_NORMAL => _oPrn:Line( 2900  , 760  , Linha + 3000  ,  760 )
#xtranslate TRACO4_NORMAL => _oPrn:Line( 2900  , 1720 , Linha + 3000  , 1720 )

#xtranslate TRACO_QUADRAC => _oPrn:Line( Linha       , 60   , Linha        ,3450)
#xtranslate TRACO_QUADRAE => _oPrn:Line( Linha       , 60   , Linha + 2250 ,60  )
#xtranslate TRACO_QUADRAD => _oPrn:Line( Linha       , 3450 , Linha + 2250 ,3450)
#xtranslate TRACO_QUADRAB => _oPrn:Line( Linha + 2250, 60   , Linha + 2250 ,3450)
                                                                           
#xtranslate TRACO_QUADRAC1 => _oPrn:Line( Linha1      , 1900 , Linha1      , 2200)
#xtranslate TRACO_QUADRAD1 => _oPrn:Line( Linha1      , 2200 , Linha1 + 75 , 2200)
#xtranslate TRACO_QUADRAE1 => _oPrn:Line( Linha1      , 1900 , Linha1 + 75 , 1900)
#xtranslate TRACO_QUADRAB1 => _oPrn:Line( Linha1 + 75 , 1900 , Linha1 + 75 , 2200)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUCOM41 ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 09/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Evolucao de Precos							    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A033/10 - TABELA DE PRECOS - Chamado 268694			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM41()

//Declaracao das variaveis
Private _cPerg  := "Z_ALUCOM41"
Private _nLin   := 5000
Private _nOpcA  := 0
Private Linha   := 110
Private Linha1  := 580
Private _aItens := {}

//Cria grupo de perguntas
COM41PER()

//Carrega os parametros
Pergunte("Z_ALUCOM41",.F.)

//Monta Tela Inicial
_oDlg := oSend( MSDialog(), "New", 8, 10, 18, 63,"Relatório de Evolução de Preços",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
@ 01,002  SAY "Essa rotina tem como função imprimir o Relatório de Evolução de Preços,  "
@ 02,002  SAY "com base nos parâmetros informados"
@ 50,170 BMPBUTTON TYPE 05 ACTION (Pergunte("Z_ALUCOM41"))

bOk     := {||_nOpcA := 1, oSend(_oDlg, "End")}
bCancel := {||_nOpcA := 0, oSend(_oDlg, "End")}
bInit   := {|| EnchoiceBar(_oDlg, bOk, bCancel) }
oSend( _oDlg, "Activate",,,,.T.,,, bInit )

//Se cancelou
If _nOpca == 0
	Return
EndIf
	
//Gera Relatorio
MsAguarde({|| COM41REL()},"Aguarde","Gerando Relatório de Evolução de Preços...")

//Fecha alias temporario
If Select("ARQTMP") > 0
	ARQTMP->(dbCloseArea())
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM41REL ³ Autor ³ Felipe Geraldo        ³ Data ³ 09/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa o relatorio											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM41REL()

//Variaveis Locais
Local _cFornec := ""
Local _cQuery  := ""
Local _cTpComp := ""
Local _cTpTran := ""
Local _cPrdAnt := ""
Local _nQtdReg := 0
Local _nPrcAnt := 0
Local _lFirst  := .T.

//Fecha alias temporario
If Select("ARQTMP") > 0
	ARQTMP->(dbCloseArea())
EndIf

//Query para filtrar os dados
_cQuery := " SELECT PC6.* , PC7.* "
_cQuery += " FROM " + RetSqlName("PC6") + " PC6 "
_cQuery += " INNER JOIN " + RetSqlName("PC7") + " PC7 "
_cQuery += " ON  PC6_FILIAL = PC7_FILIAL "
_cQuery += " AND PC6_CODTAB = PC7_CODTAB "
_cQuery += " AND PC7_CODPRO >= '" + MV_PAR07 + "' "
_cQuery += " AND PC7_CODPRO <= '" + MV_PAR08 + "' "
_cQuery += " AND PC7.D_E_L_E_T_ = ' ' "
_cQuery += " WHERE PC6.D_E_L_E_T_ = ' '
_cQuery += " AND PC6_FILIAL = '" + xFilial("PC6") + "' "
_cQuery += " AND PC6_CODTAB >= '" + MV_PAR01 + "' "
_cQuery += " AND PC6_CODTAB <= '" + MV_PAR02 + "' "
_cQuery += " AND PC6_CODFOR >= '" + MV_PAR03 + "' "
_cQuery += " AND PC6_CODFOR <= '" + MV_PAR04 + "' "
_cQuery += " AND PC6_LOJFOR >= '" + MV_PAR05 + "' "
_cQuery += " AND PC6_LOJFOR <= '" + MV_PAR06 + "' "
_cQuery += " AND PC6_DATDE  >= '" + DtoS(MV_PAR09) + "' "
_cQuery += " AND PC6_DATATE <= '" + DtoS(MV_PAR10) + "' "
If MV_PAR11 = 1
	_cQuery += " AND PC6_APROVA = 'S' "
EndIf
_cQuery  += " ORDER BY PC6_CODFOR,PC6_LOJFOR,PC7_CODPRO,PC7_TPCOMP,PC7_TPTRAN,PC6_DATDE,PC6_DATATE
_cQuery  := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUCOM41.SQL",_cQuery)
dbUseArea( .T., "TOPCONN" , TCGENQRY(,,_cQuery) , "ARQTMP" , .F. )

//Se a query nao retornou nenhum registro
dbSelectArea("ARQTMP")
ARQTMP->(dbGoTop())
dbEval( {|| _nQtdReg++ })
If _nQtdReg = 0
	MsgStop("Nao há dados a serem gerados com estes parametros.")
	Return nil
EndIf

//Inicializacao dos Objetos
_oPrn:= TMSPrinter():New("Evolução de Preços - Suprimentos")
_oPrn:SetLandscape() //SetPorTrait()
_oPrn:StartPage()
_oFont1 := TFont():New("Arial",9,08,.F.,.F.,5,.F.,5,.T.,.F.)
_oFont2 := TFont():New("Arial",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont3 := TFont():New("Arial",9,10,.F.,.F.,5,.F.,5,.T.,.F.)
_oFont4 := TFont():New("Arial",9,10,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont5 := TFont():New("Arial",9,14,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont6 := TFont():New("Arial",9,16,.F.,.T.,5,.T.,5,.T.,.F.)

//Percorre os registros
dbSelectArea("ARQTMP")
ARQTMP->(dbGoTop())
ProcRegua(_nQtdReg)
While ARQTMP->(!Eof())
    
	//Atualiza a regua
	IncProc( "Fornecedor/Produto: " + ARQTMP->PC6_CODFOR + "/" + ARQTMP->PC7_CODPRO )

	//Imprime Cabecalho
	If _nLin >= 2200
		If !_lFirst
			//Finaliza Pagina
			_oPrn:EndPage()
		EndIf
		//Imprime cabecalho
		COM41CAB()
	EndIf
	
	//Variaveis para calculo da variacao de precos do produto
	If Empty(_cPrdAnt) .OR. Alltrim(_cPrdAnt) <> Alltrim(ARQTMP->PC7_CODPRO)
		_cPrdAnt := ARQTMP->PC7_CODPRO
		_nPrcAnt := 0
	EndIf
	
	//Se mudou o fornecedor
	If Empty(_cFornec) .OR. _cFornec <> ARQTMP->PC6_CODFOR + ARQTMP->PC6_LOJFOR
		_cPrdAnt := ARQTMP->PC7_CODPRO
		_nPrcAnt := 0
		_cFornec := ARQTMP->PC6_CODFOR + ARQTMP->PC6_LOJFOR
		_cTpComp := Alltrim(GetAdvFVal("SX5","X5_DESCRI",xFilial("SX5") + "ZS" + Alltrim(ARQTMP->PC7_TPCOMP) , 1 ,"" ))
		_cTpTran := Alltrim(GetAdvFVal("SX5","X5_DESCRI",xFilial("SX5") + "ZT" + Alltrim(ARQTMP->PC7_TPTRAN) , 1 ,"" ))
		If !_lFirst
			_nLin += 25
		EndIf
		_oPrn:Say( _nLin , 100 , "FORNECEDOR:" , _oFont4 )
		_oPrn:Say( _nLin , 400 , _cFornec + " - " + Alltrim(ARQTMP->PC6_NOMFOR) , _oFont3 ) 
		_nLin += 50
		_oPrn:Say( _nLin , 100 , "Produto"    , _oFont4 )
		_oPrn:Say( _nLin ,1075 , "Un."        , _oFont4 )
		_oPrn:Say( _nLin ,1150 , "Tp.Compra"  , _oFont4 )
		_oPrn:Say( _nLin ,1550 , "Tp.Modal"   , _oFont4 )
		_oPrn:Say( _nLin ,1750 , "Tab.Preço"  , _oFont4 )
		_oPrn:Say( _nLin ,1950 , "Dt.Inicio"  , _oFont4 )
		_oPrn:Say( _nLin ,2100 , "Dt.Fim"     , _oFont4 )
		_oPrn:Say( _nLin ,2230 , "Tp.Frete"   , _oFont4 )
		_oPrn:Say( _nLin ,2400 , "Cond.Pgto"  , _oFont4 )
		_oPrn:Say( _nLin ,2600 , "Moeda"      , _oFont4 )
		_oPrn:Say( _nLin ,2725 , "Preço"      , _oFont4 )
		_oPrn:Say( _nLin ,2980 , "Variação R$", _oFont4 )
		_oPrn:Say( _nLin ,3220 , "Variação %" , _oFont4 )
		_nLin += 50
		
		//Adiciona no array p/ exportar p/ Excel
		Aadd(_aItens,{"FORNECEDOR: " + _cFornec + " - " + Alltrim(ARQTMP->PC6_NOMFOR) ,"","","","","","","","","","","","" })

	EndIf
	
	//Imprime Detalhes
	_oPrn:Say( _nLin , 100 , Alltrim(ARQTMP->PC7_CODPRO) + " - " + Alltrim(Substr(ARQTMP->PC7_DESCRI,1,50)) , _oFont1 )
	_oPrn:Say( _nLin ,1075 , ARQTMP->PC7_UM , _oFont1 )
	_oPrn:Say( _nLin ,1150 , If(Len(_cTpComp)>22,Substr(_cTpComp,1,22),_cTpComp) , _oFont1 )
	_oPrn:Say( _nLin ,1550 , If(Len(_cTpTran)>10,Substr(_cTpTran,1,10),_cTpTran) , _oFont1 )
	_oPrn:Say( _nLin ,1750 , ARQTMP->PC7_CODTAB + Iif(ARQTMP->PC6_APROVA=="S","","*") , _oFont1 )
	_oPrn:Say( _nLin ,1950 , DtoC(StoD(ARQTMP->PC6_DATDE))  , _oFont1 )
	_oPrn:Say( _nLin ,2100 , DtoC(StoD(ARQTMP->PC6_DATATE)) , _oFont1 )
	_oPrn:Say( _nLin ,2230 , IIf(ARQTMP->PC7_TPFRET=="C","CIF",Iif(ARQTMP->PC7_TPFRET=="F","FOB","")) , _oFont1 )
	_oPrn:Say( _nLin ,2400 , ARQTMP->PC7_CONDPG , _oFont1 )
	_oPrn:Say( _nLin ,2600 , Iif(ARQTMP->PC7_MOEDA=1,"R$","US$") , _oFont1 )	
	_oPrn:Say( _nLin ,2725 , Alltrim(Transform( ARQTMP->PC7_PRECO , "@E 99,999,999,999.99999")) , _oFont1 )
	If _nPrcAnt > 0
		_oPrn:Say( _nLin ,3000 , Alltrim(Transform( ARQTMP->PC7_PRECO - _nPrcAnt , "@E 99,999,999,999.99999")) , _oFont1 )
		If ARQTMP->PC7_PRECO - _nPrcAnt = 0
			_oPrn:Say( _nLin ,3300 , "0%" , _oFont1 )
		Else
			_oPrn:Say( _nLin ,3300 , Alltrim(Transform( ROUND(((ARQTMP->PC7_PRECO / _nPrcAnt)-1)*100,0) , "@E 9999%")) , _oFont1 )
		EndIf
	Else
		_oPrn:Say( _nLin ,3060 , "-" , _oFont1 )
		_oPrn:Say( _nLin ,3300 , "-" , _oFont1 )
	EndIf

	//Adiciona no array p/ exportar p/ Excel
	If _nPrcAnt > 0
		Aadd(_aItens,{ Alltrim(ARQTMP->PC7_CODPRO) + " - " + Alltrim(ARQTMP->PC7_DESCRI) ,;
						ARQTMP->PC7_UM ,;
						Alltrim(_cTpComp) ,;
						Alltrim(_cTpTran) ,;
						ARQTMP->PC7_CODTAB + Iif(ARQTMP->PC6_APROVA=="S","","*") ,;
						DtoC(StoD(ARQTMP->PC6_DATDE)) ,;
						DtoC(StoD(ARQTMP->PC6_DATATE)) ,;
						IIf(ARQTMP->PC7_TPFRET=="C","CIF",Iif(ARQTMP->PC7_TPFRET=="F","FOB","")) ,;
						ARQTMP->PC7_CONDPG ,;
						Iif(ARQTMP->PC7_MOEDA=1,"R$","US$") ,;
						Alltrim(Transform( ARQTMP->PC7_PRECO , "@E 99,999,999,999.99999")) ,;
						Alltrim(Transform(ARQTMP->PC7_PRECO-_nPrcAnt,"@E 99,999,999,999.99999")) ,;
						IIf(ARQTMP->PC7_PRECO-_nPrcAnt=0,"0%",Alltrim(Transform( ROUND(((ARQTMP->PC7_PRECO/_nPrcAnt)-1)*100,0),"@E 9999%")) ) })
	Else
		Aadd(_aItens,{ Alltrim(ARQTMP->PC7_CODPRO) + " - " + Alltrim(ARQTMP->PC7_DESCRI) ,;
						ARQTMP->PC7_UM ,;
						Alltrim(_cTpComp) ,;
						Alltrim(_cTpTran) ,;
						ARQTMP->PC7_CODTAB + Iif(ARQTMP->PC6_APROVA=="S","","*") ,;
						DtoC(StoD(ARQTMP->PC6_DATDE)) ,;
						DtoC(StoD(ARQTMP->PC6_DATATE)) ,;
						IIf(ARQTMP->PC7_TPFRET=="C","CIF",Iif(ARQTMP->PC7_TPFRET=="F","FOB","")) ,;
						ARQTMP->PC7_CONDPG ,;
						Iif(ARQTMP->PC7_MOEDA=1,"R$","US$") ,;
						Alltrim(Transform( ARQTMP->PC7_PRECO , "@E 99,999,999,999.99999")) ,;
						"-" ,;
						"-" })
	EndIf
	
	//Atualiza variaveis
	_nPrcAnt := ARQTMP->PC7_PRECO
	_lFirst  := .F.
	_nLin    += 50

	//Proximo registro
	dbSelectArea("ARQTMP")
	ARQTMP->(dbSkip())
	
End

//Se Exporta p/ Excel
If MV_PAR12 = 1 .AND. Len(_aItens) > 0
	COM41EXC()
EndIf

// Visualiza antes de imprimir
_oPrn:Preview()

//Encerra os objetos
_oFont1:End()
_oFont2:End()
_oFont3:End()
_oFont4:End()
_oFont5:End()
_oFont6:End()

MS_FLUSH()                           

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM41CAB ³ Autor ³ Felipe Geraldo        ³ Data ³ 09/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o cabecalho											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM41CAB()

Local _cRazSoc := Alltrim(SM0->M0_NOMECOM)

_oPrn:StartPage()
_nLin := 150

TRACO_QUADRAC
TRACO_QUADRAE
TRACO_QUADRAD
TRACO_QUADRAB

_oPrn:Say( _nLin , 800 , _cRazSoc , _oFont6 )
_nLin += 100
_oPrn:Say( _nLin , 1200  , "EVOLUÇÃO DE PREÇOS - SUPRIMENTOS"  , _oFont5 )
_nLin += 100

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM41EXC ³ Autor ³ Felipe Geraldo        ³ Data ³ 13/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exporta dados para MSExcel								    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM41EXC()

//Variaveis locais
Local _aCabec := {}

//Valida se MSExcel esta instalado
If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf
	
//Monta o cabecalho
_aCabec := { "Produto","Un.","Tp.Compra","Tp.Modal","Tab.Preço","Dt.Inicio","Dt.Fim","Tp.Frete","Cond.Pgto","Moeda","Preço","Variação R$","Variação %"}

//Abre MSExcel com os dados
DlgToExcel({ { "ARRAY" , , _aCabec , _aItens } }) 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM41PER ³ Autor ³ Felipe Geraldo        ³ Data ³ 09/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas no SX1, caso nao existam					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM41PER()

Local _aAlias := GetArea()
Local _aRegs  := {}

//Grupo/Ordem/Pergunta/PersPa/Pereng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(_aRegs,{_cPerg,"01","Da Tabela"                ,"","","MV_CH1","C",03,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"02","Ate Tabela"               ,"","","MV_CH2","C",03,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"03","Do Fornecedor"            ,"","","MV_CH3","C",06,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
AADD(_aRegs,{_cPerg,"04","Ate Fornecedor"           ,"","","MV_CH4","C",06,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
AADD(_aRegs,{_cPerg,"05","Da Loja"                  ,"","","MV_CH5","C",02,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"06","Ate Loja"                 ,"","","MV_CH6","C",02,0,0,"G","","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"07","Do Produto"               ,"","","MV_CH7","C",15,0,0,"G","","MV_PAR07","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(_aRegs,{_cPerg,"08","Ate Produto"              ,"","","MV_CH8","C",15,0,0,"G","","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(_aRegs,{_cPerg,"09","Da Data"                  ,"","","MV_CH9","D",08,0,0,"G","","MV_PAR09","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"10","Ate Data"                 ,"","","MV_CHA","D",08,0,0,"G","","MV_PAR10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"11","Apenas Tabelas Aprovadas?","","","MV_CHB","N",01,0,0,"C","","MV_PAR11","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"12","Exporta Excel?"           ,"","","MV_CHC","N",01,0,0,"C","","MV_PAR12","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

dbSelectArea("SX1")
dbSetOrder(1)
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

RestArea(_aAlias)

Return