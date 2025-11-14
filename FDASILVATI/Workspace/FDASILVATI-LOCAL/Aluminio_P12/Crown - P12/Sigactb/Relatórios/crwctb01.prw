#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#include "Font.ch"
#INCLUDE "avprint.ch"


#xtranslate TRACO_BOLD1  => oPrn:Line( Linha - 1 , 10 , Linha - 1 , 2340 ) ;
; oPrn:Line( Linha     , 10 , Linha     , 2340 ) ;
; oPrn:Line( Linha + 1 , 10 , Linha + 1 , 2340 )

#xtranslate TRACO_NORMAL => oPrn:Line( Linha     , 10 , Linha     , 2340 )

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Função    ¦ CRWCTB01 ¦ Autor ¦ Felipe                ¦ Data ¦ 27/12/05 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Relatório de diferencas de lotes                           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ Sigactb                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/

USER FUNCTION CRWCTB01()
*
SetPrvt("cPerg,cQuery,nPag,cNomeArq,aCampos,cIndex,aInd,nQtdTot")
*
//=//=//=//=//=//=//=//=//=//=//=//=//
//           PARAMETROS             //
//=//=//=//=//=//=//=//=//=//=//=//=//
//                                  //
// MV_PAR01 - Data de?              //
// MV_PAR02 - Data Até?             //
//                                  //
//=//=//=//=//=//=//=//=//=//=//=//=//

cPerg      := "CTB01     "
VldPerg()
cIndex     := ""
aInd       := {}
cNomeArq   := ""
aCampos    := {}
Linha      := 0
nOpcA      := 0
nPag       := 0
MV_PAR01   := DATE()
MV_PAR02   := DATE()

oDlg := oSend( MSDialog(), "New", 8, 10, 18, 63,"Diferencas entre Lotes",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
@ 20,18  SAY "Este relatorio tem como funcao , Imprimir um  Relatorio    "
@ 30,18  SAY "que liste as diferencas entre debito e credito nos lotes   "
@ 57,170 BMPBUTTON TYPE 05 ACTION (Pergunte("CTB01"))

bOk     := {||nOpcA := 1, oSend(oDlg, "End")}
bCancel := {||nOpcA := 0, oSend(oDlg, "End")}
bInit   := {|| EnchoiceBar(oDlg, bOk, bCancel) }

oSend( oDlg, "Activate",,,,.T.,,, bInit )

If nOpca == 0
	Return
EndIf

MsAguarde({|| FilCtb01() },"Aguarde","Este processamento podera levar alguns minutos...")

DBSelectArea("TCQ")
Dbcloseare()
DBSelectArea("DIFLOT")
Use
Ferase(cNomeArq+".DBF")         // Elimina arquivos de Trabalho
Ferase(cNomeArq+OrdBagExt())    // Elimina arquivos de Trabalho

Return Nil


*-------------------------*
Static Function FilCtb01()
*-------------------------*
cQuery  := "SELECT * "
cQuery  += "FROM CT2"+SUBSTR(cnumemp,1,2)+"0 "
cQuery  += "WHERE CT2_FILIAL = '"+xFilial("CT2")+"' AND "
cQuery  += "CT2_DATA BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' AND "
CQuery  += "D_E_L_E_T_ <> '*' "
cQuery  += "ORDER BY CT2_FILIAL,CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,CT2_TPSALD,CT2_EMPORI,CT2_FILORI,CT2_MOEDLC"
cQuery  := ChangeQuery(cQuery)
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F.)

DBSelectArea("TCQ")
DBGotop()
If EOF()
	MSGSTOP("Nao ha dados a serem gerados com estes parametros.")
	Return nil
Endif

cNomeArq := ""
aCampos  := {}
AADD(aCampos, { "DATALAN"  , "C",08,0})
AADD(aCampos, { "LOTE"     , "C",06,0})
AADD(aCampos, { "SBLOTE"   , "C",03,0})
AADD(aCampos, { "VALCRED"  , "N",17,2})
AADD(aCampos, { "VALDEBI"  , "N",17,2})
AADD(aCampos, { "DIFERENCA", "N",17,2})
cNomeArq := CriaTrab(aCampos)
dbUseArea( .T.,, cNomeArq, "DIFLOT", .F. , .F. )
IndRegua("DIFLOT",cNomeArq,"DATALAN+LOTE+SBLOTE",,,"Selecionando Registros...")

DBSelectArea("TCQ")
DBGotop()
DO WHILE !EOF()
	_cDatLote := TCQ->CT2_DATA
	_cNumLote := TCQ->CT2_LOTE
	_cSbLote  := TCQ->CT2_SBLOTE
	_cTotDebi := 0
	_cTotCred := 0
	WHILE _cDatLote = TCQ->CT2_DATA .AND. _cNumLote = TCQ->CT2_LOTE .AND. _cSbLote = TCQ->CT2_SBLOTE
		IF TCQ->CT2_DC = "1"
			_cTotDebi := _cTotDebi + TCQ->CT2_VALOR
			DBSKIP()
			LOOP
		ELSEIF TCQ->CT2_DC = "2"
			_cTotCred := _cTotCred + TCQ->CT2_VALOR
			DBSKIP()
			LOOP
		ELSE
			DBSKIP()
			LOOP
		ENDIF
	END
	
	IF _cTotDebi <> _cTotCred
		
		DbSelectArea("DIFLOT")
		DbSetOrder(1)
		Reclock("DIFLOT",.T.)
		DATALAN   := _cDatLote
		LOTE      := _cNumLote
		SBLOTE    := _cSbLote
		VALDEBI   := _cTotDebi
		VALCRED   := _cTotCred
		DIFERENCA := _cTotDebi - _cTotCred
		IF DIFERENCA < 0
			DIFERENCA := DIFERENCA * (-1)
		ENDIF
		MsUnlock()
		
	ENDIF
	
	DbSelectArea("TCQ")
	LOOP
	
ENDDO

DBSelectArea("DIFLOT")
DBGotop()
If EOF()
	MSGSTOP("Nao ha dados a serem gerados com estes parametros.")
	Return nil
Endif

IndRegua("DIFLOT",cNomeArq,"DATALAN+LOTE+SBLOTE",,,"Selecionando Registros...")

oPrn:= TMSPrinter():New("Relatorio de Diferencas entre Lotes Contabeis")
oPrn:SetPorTrait()      //SetPorTrait - SetLandscape()
AVPRINT oPrn NAME "Relatorio de Diferencas entre Lotes Contabeis"
*
oFont1    := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
oFont2    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
oFont3    := TFont():New("Courier New",9,12,.F.,.T.,5,.F.,5,.T.,.F.)
oFont4    := TFont():New("Courier New",9,12,.F.,.F.,5,.T.,5,.T.,.F.)
oFont5    := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)

AVPAGE

DBSelectArea("DIFLOT")
DBGotop()
CTB01CAB()
DO WHILE !EOF()
	
	IF nPag = 0 .or. Linha > 2730
		CTB01CAB()
	ENDIF
	
	oPrn:Say( Linha , 0010 , SUBSTR(DIFLOT->DATALAN,7,2)+"/"+SUBSTR(DIFLOT->DATALAN,5,2)+"/"+SUBSTR(DIFLOT->DATALAN,1,4) , oFont3 )
	oPrn:Say( Linha , 0450 , DIFLOT->LOTE                                        , oFont3 )
	oPrn:Say( Linha , 0900 , DIFLOT->SBLOTE                                      , oFont3 )
	oPrn:Say( Linha , 1125 , Transform(DIFLOT->VALDEBI   , "@E 99,999,999.99")  , oFont3 )
	oPrn:Say( Linha , 1550 , Transform(DIFLOT->VALCRED   , "@E 99,999,999.99")  , oFont3 )
	oPrn:Say( Linha , 2000 , Transform(DIFLOT->DIFERENCA , "@E 99,999,999.99")  , oFont3 )
	
	Linha += 50
	DBSelectArea("DIFLOT")
	DBSkip()
	
ENDDO

AVENDPAGE
AVENDPRINT

oFont1:End()
oFont2:End()
oFont3:End()
oFont4:End()
oFont5:End()
MS_FLUSH()

Return nil


*-------------------------*
Static FUNCTION CTB01CAB()
*-------------------------*
If Linha <> 0
	AVNEWPAGE
Endif
nPag   += 1
Linha  := 10


oPrn:Say( Linha , 010  , "CROWN/CRWCTB01"                               , oFont1 )
oPrn:Say( Linha , 650  , "DIFERENCAS ENTRE LOTES CONTABEIS"             , oFont2 )
oPrn:Say( Linha , 2110 , "PAG........:"                                 , oFont1 )
oPrn:Say( Linha , 2270 , STRZERO(nPag,3)                                , oFont1 )
Linha += 70
oPrn:Say( Linha , 10   , "De: "+DTOC(MV_PAR01)+" Até: "+DTOC(MV_PAR02)  , oFont1 )
oPrn:Say( Linha , 2110 , "Emissao: "+DTOC(dDataBase)                    , oFont1 )
Linha += 60
TRACO_BOLD1
Linha += 20
oPrn:Say( Linha , 0010 , "DATA DO LOTE"                                 , oFont2 )
oPrn:Say( Linha , 0450 , "NUMERO LOTE"                                  , oFont2 )
oPrn:Say( Linha , 0900 , "SUBLOTE"                                      , oFont2 )
oPrn:Say( Linha , 1250 , "DEBITO"                                       , oFont2 )
oPrn:Say( Linha , 1650 , "CREDITO"                                      , oFont2 )
oPrn:Say( Linha , 2050 , "DIFERENCA"                                    , oFont2 )
Linha += 70
TRACO_BOLD1
Linha += 30

Return Nil



//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//
// Função....: VldPerg                             //
// Data......: 03/02/05                            //
// Descrição.: Verifica as perguntas incluindo-as  //
//             caso não existam                    //
// Uso.......: CRWCTB01                            //
//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//=//
*-----------------------*
Static Function VldPerg()
*-----------------------*
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := cPerg
aRegs := {}

//          Grupo/Ordem/Pergunta/PersPa/Pereng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Data De?  ","","","mv_ch1","D",08,0,0,"G","","mv_par01",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data Até? ","","","mv_ch2","D",08,0,0,"G","","mv_par02",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})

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
