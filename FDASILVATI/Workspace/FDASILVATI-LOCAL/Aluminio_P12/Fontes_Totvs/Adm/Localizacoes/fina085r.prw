#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 29/12/99
#include "FINA085R.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ FUNCAO   ณ FINA085R ณ AUTOR ณ Percy Arias Horna     ณ DATA ณ 21.06.01   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ DESCRICAOณ Efetivar a Ordem de Pago                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ USO      ณ Generico - Localizacoes                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADOR  ณ DATA   ณ BOPS ณ  MOTIVO DA ALTERACAO                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ              ณ        ณ      ณ                                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Fina085R()
Local nLastKey
Local aCampos := {}
Local aCpos   := {}
Local cFiltro	:=	''
Local nX 		:= 1
#IFDEF TOP
	Local nI := 0
#ENDIF

Private cMarcaEK := ""
Private lCheckMarca := .F.
Private cLibOrd := GetMV("MV_LIBORD")
Private blSeek := {|cAlias, nOrden, xKey, lSoft| (cAlias)->(dbSetOrder(nOrden)), (calias)->(dbSeek(xkey, lSoft)) }
Private lLancPad70 := .F.
Private lLancPad71 := .F.
Private lDigita  
Private lAglutina
Private lGeraLanc
Private nHdlPrv    := 1
Private nTotalLanc := 0
Private cLoteCom   := ""
Private cArquivo   := ""
Private nLinha     := 2
Private lLanctOk
Private aRecnoSEK	:=	{}
nLastKey := 0
AjustaSX1("FIN85R")
IF !Pergunte("FIN85R",.T.)
	Return
Endif

If nLastKey == 27
	Return
Endif

Private nDecs := MsDecimais(VAL(SEK->EK_MOEDA))
lDigita   	:= If(mv_par02==1,.T.,.F.)
lAglutina 	:= If(mv_par03==1,.T.,.F.)
lGeraLanc 	:= If(mv_par01==1,.T.,.F.)

aCampos := {}
AADD(aCampos,{ "MARKA"     , "C", 2, 0 })
AADD(aCampos,{ "NUMERO"   , "C", TAMSX3("EK_ORDPAGO")[1], 0 })
AADD(aCampos,{ "PROVEEDOR", "C", TAMSX3("EK_FORNECE")[1], 0 })
AADD(aCampos,{ "SUCURSAL" , "C", TAMSX3("EK_LOJA")[1], 0 })
AADD(aCampos,{ "TOTALBRUT", "N", 17, nDecs})
AADD(aCampos,{ "TOTALDESC", "N", 17, nDecs })
AADD(aCampos,{ "TOTALREDU", "N", 17, nDecs })
AADD(aCampos,{ "TOTALNETO", "N", 17, nDecs })
AADD(aCampos,{ "EMISION"  , "D",  8, 0 })
AADD(aCampos,{ "CANCELADA", "C",  1, 0 })
AADD(aCampos,{ "RECIBO"	  , "C",  TAMSX3("EK_DOCREC")[1], 0 })
AADD(aCampos,{ "DATRECIBO", "D",  8, 0 })
	
cArqTrab  := CriaTrab(aCampos,.T.)
cIndOrdPag:= CriaTrab(Nil,.F.)

cIndArqTmp:=CriaTrab(Nil,.F.)
dbUseArea(.T.,__LocalDriver, cArqTrab,"TRB",.F.,.F.)
IndRegua("TRB",cIndOrdPag,"NUMERO",,,OemToAnsi(STR0001)) //"Seleccionando Registros..."

If ExistBlock('F085RFLT')
	cFiltro	:=	ExecBlock('F085RFLT',.F.,.F.)
Endif
DbSelectArea("SEK")
#IFNDEF TOP
	If FieldPos('EK_FORNEPG') > 0 .And. FieldPos('EK_LOJAPG') > 0
		cChave	:=	"EK_FILIAL+EK_FORNEPG+EK_LOJAPG+EK_ORDPAGO"
	Else
		cChave	:=	"EK_FILIAL+EK_FORNECE+EK_LOJA+EK_ORDPAGO"	
	Endif
	cCond	:='EK_ORDPAGO>="'+mv_par04+'".And.EK_ORDPAGO<="'+mv_par05+'".And.EK_FILIAL=="'+xFilial("SEK")+'"'
	If !Empty(cFiltro)
		cCond	+= ".And. ( "+cFiltro+")"
    Endif
	IndRegua("SEK",cIndArqTmp,cChave,,cCond,"Testando")

	nIndex := RetIndex("SEK")
	dbSelectArea("SEK")
	DbSetIndex(cIndArqTmp+OrdBagExt())
	dbSetOrder(nIndex+1)
	dbGoTop()
	Processa({|| GeraTRB("SEK") })
	Retindex("SEK")
	Ferase(cIndArqTmp+OrdBagExt())
	DbSelectArea("TRB")
#ELSE
	aStru	:=	SEK->(DbStruct())
	cQuery:= "SELECT * "
	cQuery+= " FROM " + RetSqlName("SEK")
	cQuery+= " WHERE EK_FILIAL = '" + xFilial("SEK") + "'"   
	cQuery+= " AND EK_ORDPAGO >= '" + mv_par04 + "' AND EK_ORDPAGO <= '"+ mv_par05 + "'"
	cQuery+= " AND D_E_L_E_T_ <> '*' "
	if !Empty(cFiltro)
		cQuery+= " AND (" + cFiltro + ")"
	Endif
	If FieldPos('EK_FORNEPG') > 0 .And. FieldPos('EK_LOJAPG') > 0
		cQuery+= " ORDER BY EK_FILIAL,EK_FORNEPG,EK_LOJAPG,EK_ORDPAGO DESC"
	Else
		cQuery+= " ORDER BY EK_FILIAL,EK_FORNECE,EK_LOJA,EK_ORDPAGO DESC"
	Endif
	cQuery:= ChangeQuery(cQuery)

	MsAguarde({ | | dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SEKTMP', .T., .T.) },"Por favor aguarde","Seleccionando registros en el Servidor...")

	For nI := 1 to Len(aStru)
		If aStru[ni,2] != 'C'
			TCSetField('SEKTMP', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
		Endif
	Next
	DbSelectArea("SEKTMP")
	Processa({|| GeraTRB("SEKTMP") })
	DbSelectArea("SEKTMP")
	DbCloseArea()
	DbSelectArea("TRB")
#ENDIF

DbSelectArea("TRB")
dbGoTop()
nSaveOrder:=Indexord()
If BOF() .and. EOF()
	Help(" ",1,"RECNO")
Else
	AADD(aCpos,{ "MARKA"    , "","" })
	AADD(aCpos,{ "NUMERO"   , "", OemToAnsi(STR0014) }) //"Ord. de Pago"
	AADD(aCpos,{ "PROVEEDOR", "", OemToAnsi(STR0015) }) //"Proveedor"
	AADD(aCpos,{ "SUCURSAL" , "", OemToAnsi(STR0016) }) //"Suc."
	AADD(aCpos,{ "TOTALBRUT", "", OemToAnsi(STR0017),PesqPict("SEK","EK_VALOR",17,nDecs) }) //"Total Bruto"
	AADD(aCpos,{ "TOTALDESC", "", OemToAnsi(STR0019),PesqPict("SEK","EK_VALOR",17,nDecs) }) //"Total Desc. PAs"
	AADD(aCpos,{ "TOTALREDU", "", OemToAnsi(STR0020),PesqPict("SEK","EK_VALOR",17,nDecs) }) //"Total Reducido"
	AADD(aCpos,{ "TOTALNETO", "", OemToAnsi(STR0021),PesqPict("SEK","EK_VALOR",17,nDecs) }) //"Total Neto"
	AADD(aCpos,{ "EMISION"  , "", OemToAnsi(STR0022) }) //"Emitida"
	AADD(aCpos,{ "RECIBO"	 , "", OemToAnsi(STR0023) }) //"Doc. Recebimento"
	AADD(aCpos,{ "DATRECIBO", "", OemToAnsi(STR0024) }) //"Data Recebimento"
	
	cCadastro := OemToAnsi(STR0001)                               //"Efetivar Ordem de Pago"
	aPos:= {  8,  4, 11, 74 }
	
	Private aRotina := MenuDef()
	
	cMarcaEK := GetMark()
	MarkBrow("TRB","MARKA","DATRECIBO",aCpos,,cMarcaEK,"A085rMarkAll()",,,,"a085rMark()")

	//Deslockear os registros lockeados
	DbSelectArea("SEK")
	For nX:= 1 To Len(aRecnoSEK)
		MsGoto(aRecnoSEK[nX])
		MsRUnlock(aRecnoSEK[nX])
	Next	

EndIf
TRB->(DbCloseArea())
Ferase(cIndOrdPag+OrdBagExt())
Ferase(cArqTrab+OrdBagExt())
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหอออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณa085RPesq บAutor  ณPercy Arias Horna    บData ณ  21/06/01   บฑฑ
ฑฑศออออออออออฯออออออออออสอออออออฯอออออออออออออออออออออสอออออฯอออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function a085rPesq()
Local cCampo
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis utilizadas no programa atraves da funcao    ณ
//ณ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ณ
//ณ identificando as variaveis publicas do sistema utilizadas no codigo ณ
//ณ Incluido pelo assistente de conversao do AP5 IDE                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SetPrvt("CCAMPO,CORD,AORD,")

cCampo := Space(TamSX3("EK_ORDPAGO")[1])
cOrd   := OemToAnsi(STR0005)    //"Orden de Pago"
aOrd   :={}
Aadd(aOrd,OemToAnsi(STR0005))  //"Orden de Pago"
@ 5, 5 TO 68, 400 DIALOG oDlg TITLE OemToAnsi(STR0006) //"Orden de Pago"
@ 1.6 , 002 COMBOBOX cOrd ITEMS aOrd  SIZE 165,44
@ 15  , 002 GET cCampo SIZE 165,10
@ 1.6 , 170 BMPBUTTON TYPE 1 ACTION Buscar(cCampo)
@ 14.6, 170 BMPBUTTON TYPE 2 ACTION oDlg:End()
ACTIVATE DIALOG oDlg CENTERED
Return

Static Function Buscar(pCampo)
	DbSelectArea("TRB")
	TRB->(dbSeek(pCampo))
	oDlg:End()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออออออหอออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณa085rMarkAll บAutor  ณPercy Arias Horna    บData ณ  22/06/01   บฑฑ
ฑฑศออออออออออฯอออออออออออออสอออออออฯอออออออออออออออออออออสอออออฯอออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function a085rMarkAll()
Local nRecno	:=	0
DbSelectArea("TRB")
nRecno	:=	REcno()
DbGoTop()
While !EOF()
	//Pois o click na bMarkAll, chama tanto a markall como a makr
	If nRecno <> Recno()
		a085rMark(.T.)
	Endif
	DbSkip()
Enddo
DbGoTo(nRecno)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณa085rMark บAutor  ณPercy Arias Horna   บFecha ณ  22/06/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de marca da MarkBrowse, definida aqui para tratar os บฑฑ
ฑฑบ          ณ locks do SEK a efeitos ad concorrencia de processos.       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function a085rMark(lAll)
Local lRet	 :=	.F.
Local nX	 :=	0 
Local lAchou := .F.

lAll	:=	Iif(lAll==Nil,.F.,lAll)
            
If ( Eval ( blSeek, 'SEK', 1, xFilial('SEK')+TRB->NUMERO,.T. ) )
	lAchou := .T.
EndIf

DbSelectArea("TRB")
//Nao usamos o lInvete pois tem problemas...

If Empty(TRB->DATRECIBO)
	If IsMark("MARKA",cMarcaEK)
		Replace MARKA With "  "
		MsRUnLock(TRB->(RECNO()))
		If lAchou
			dbSelectArea("SEK")
			While EK_ORDPAGO == TRB->NUMERO .AND. !EOF()
				Replace EK_OK With "  "
				MsRUnLock(SEK->(RECNO()))
				nX := aScan(aRecNoSEK, RecNo() )
				aDel(aRecNoSEK, nX)
				aSize(aRecNoSEK, Len(aRecNoSEK)-1)
				DbSkip()
			Enddo
			dbSelectArea("TRB")
		EndIf
		lCheckMarca := .F.
	Else
		For nX	:=	0	To 1 STEP 0.2
			If MsRLock()
				Replace MARKA With cMarcaEK
				nX	:=	1
				lRet:=	.T.
				lCheckMarca := .T.
				If lAchou
					dbSelectArea("SEK")
					While EK_ORDPAGO == TRB->NUMERO .AND. !EOF()
						If MsRLock()
							Replace EK_OK With cMarcaEK
							AAdd(aRecNoSEK,Recno())
						EndIf
						DbSkip()
					Enddo
					dbSelectArea("TRB")
				EndIf
			Else
				Inkey(0.2)
			Endif
		Next
		If !lRet .And. !lAll
			MsgAlert(OemToAnsi(STR0007)) //"A Ordem de Pagamento est  em uso e nao pode ser marcado no momento"
		Endif
	Endif
Else
	lCheckMarca := .F.
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณa085rEfetiva  บAutor  ณPercy Arias Horna   บFecha ณ  22/06/01   บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de Efetivacao das Ordens de Pagamento.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function a085rEfetiva()
Local cDocumento
Local dData      
Private aOrdPago := {}

If !lCheckMarca
	MsgAlert(OemToAnsi(STR0010)) //"Nao foi selecionado nenhuma Ordem de Pagamento!"
	Return
Endif

dbSelectArea("TRB")
DbGoTop()
Do while !TRB->(EOF())
	If IsMark("MARKA",cMarcaEK)
		AADD(aOrdPago,{TRB->NUMERO,TRB->MARKA})
	EndIf
	Skip
Enddo

cDocumento  := Space(TamSX3("EK_DOCREC")[1])
dData       := Date()   //CToD(Space(TamSX3("EK_DTREC")[1]))

@ 5, 5 TO 78, 400 DIALOG oDlg TITLE OemToAnsi(STR0003) //"Efetivar"
@ 3   ,005 SAY OemtoAnsi(STR0008) SIZE 30,7		//	Documento
@ 4.6 ,050 GET cDocumento         SIZE 100,10
@ 16.5,005 SAY OemtoAnsi(STR0009) SIZE 30,7		//	Data
@ 18  ,050 GET dData              SIZE 40 ,10
@ 2   ,170 BMPBUTTON TYPE 1 ACTION a085rEfetA(cDocumento,dData)
@ 15  ,170 BMPBUTTON TYPE 2 ACTION oDlg:End()
ACTIVATE DIALOG oDlg CENTERED

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณa085rEfetA    บAutor  ณPercy Arias Horna   บFecha ณ  22/06/01   บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de confirmacao da efetivacao das Ordens de Pagamento.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function a085rEfetA(pDocumento,pData)
Local i
Local cAlias	:= ""
Local cKeyImp	:= "" 

SEK->(DbSeek(xFilial("SEK")+aOrdPago[1][1]))


	cLibOrd := If(cLibOrd=Nil,"N",cLibOrd)

	If  cLibOrd = "N"
		MsgAlert(OemToAnsi(STR0011)) //"Verificar parametro MV_LIBORD, operacao cancelada!"
		Return	
	Endif
	
	If Len(LTrim(pDocumento)) <= 0
		MsgAlert(OemToAnsi(STR0012)) //"Dados em branco!"
		Return
	Endif
	
	If pData < SEK->EK_DTDIGIT
		MsgAlert(OemToAnsi(STR0028)) //Verificar a data que foi gerada a OP
		Return
	Endif	

	If lGeraLanc
		//+--------------------------------------------------------------+
		//ฆ Nao Gerar os lancamento Contabeis On-Line                    ฆ
		//+--------------------------------------------------------------+
		lLancPad70 := VerPadrao("570")
	EndIf

	For i = 1 To Len(aOrdPago)
		If (aOrdPago[i][2] == cMarcaEK)
			If ( Eval ( blSeek, 'SEK', 1, xFilial('SEK')+aOrdPago[i][1],.T. ) )
				If lLancPad70
						//+--------------------------------------------------------------+
						//ฆ Posiciona numero do Lote para Lancamentos do Financeiro      ฆ
						//+--------------------------------------------------------------+
						dbSelectArea("SX5")
						dbSeek(xFilial()+"09FIN")
						cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"FIN")
						nHdlPrv:=HeadProva(cLoteCom,"FINA85R",Subs(cUsuario,7,6),@cArquivo)
						If nHdlPrv <= 0
							Help(" ",1,"A100NOPROV")
						EndIf
				EndIf

				Do While SEK->EK_ORDPAGO = aOrdPago[i][1] .And. SEK->(!EOF())
					RecLock("SEK",.F.)
					Replace EK_DOCREC With pDocumento ,;
					        EK_DTREC  With pData
		            MsUnlock()

					If nHdlPrv > 0 .and. lLancPad70
						//+--------------------------------------------------+
						//ฆ Gera Lancamento Contab. para Orden de Pago.      ฆ
						//+--------------------------------------------------+
						If lLancPad70
							//SEK->(DbSetOrder(1))
							//SEK->(DbSeek(xFilial("SEK")+cOrdPago,.F.))
							SA2->(DbsetOrder(1))
							SA2->(DbSeek(xFilial("SA2")+SEK->EK_FORNECE+SEK->EK_LOJA) )
							SA6->(DbsetOrder(1))
							SA6->(DbSeek(xFilial("SA6")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA,.F.))

							Do Case
								Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NCP")) )
									cAlias := "SF2"
								Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NDI")) )
									cAlias := "SF2"         
								Otherwise
									cAlias := "SF1"    
							EndCase
							cKeyImp := 	xFilial(cAlias)	+;
										SEK->EK_NUM		+;
										SEK->EK_PREFIXO	+;
										SEK->EK_FORNECE	+;
										SEK->EK_LOJA
							If ( cAlias == "SF1" )
								cKeyImp += SE1->E1_TIPO
							Endif
							Posicione(cAlias,1,cKeyImp,"F"+SubStr(cAlias,3,1)+"_VALIMP1")
							
							nTotalLanc := nTotalLanc + DetProva(nHdlPrv,"570","FINA085",cLoteCom,@nLinha)
                        EndIf
       		   
       				EndIf
					SEK->(DbSkip())
				EndDo
				
				//+-----------------------------------------------------+
				//ฆ Atualiza TRB para efeito no MarkBrowse              ฆ
				//+-----------------------------------------------------+
				dbSelectArea("TRB")
				If ( Eval ( blSeek, 'TRB', 1, aOrdPago[i][1],.F. ) )	
					Replace DATRECIBO With pData,;
							MARKA With "  ",;
				   		 	RECIBO With pDocumento
				EndIf               

				If nHdlPrv > 0 .and. lLancPad70 

					//+-----------------------------------------------------+
					//ฆ Envia para Lancamento Contabil, se gerado arquivo   ฆ
					//+-----------------------------------------------------+
					RodaProva(nHdlPrv,nTotalLanc)

					//+-----------------------------------------------------+
					//ฆ Envia para Lancamento Contabil, se gerado arquivo   ฆ
					//+-----------------------------------------------------+
					lLanctOk := cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,lDigita,lAglutina)

					If lLanctOk
						SEK->(DbSeek(xFilial("SEK")+aOrdPago[i][1]))
						Do while aOrdPago[i][1]==SEK->EK_ORDPAGO.AND.SEK->(!EOF())
							RecLock("SEK",.F.)
							Replace SEK->EK_LA With "S"
							MsUnLock()
							SEK->(DbSkip())
						Enddo
					EndIf
				EndIf
			EndIf   
		Endif
	Next
		
	oDlg:End()
	lCheckMarca := .F.
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณa085rCancela  บAutor  ณPercy Arias Horna   บFecha ณ  26/06/01   บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de cancelamento da efetivacao das Ordens de Pagamento.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function a085rCancela()
Local nRegs

	cLibOrd := If(cLibOrd=Nil,"N",cLibOrd)

	If  cLibOrd = "N"
		MsgAlert(OemToAnsi(STR0011)) //"Verificar parametro MV_LIBORD, operacao cancelada!"
		Return	
	Endif

	If Empty(TRB->DATRECIBO)
		MsgAlert(OemToAnsi(STR0027)) //"Item NAO pode ser apagado!, ainda NAO foi efetivado"	
		Return
	EndIf

	nTotalLanc := 0

	If lGeraLanc
		//+--------------------------------------------------------------+
		//ฆ Nao Gerar os lancamento Contabeis On-Line                    ฆ
		//+--------------------------------------------------------------+
		lLancPad71 := VerPadrao("571")
	EndIf

	nRegs := TRB->NUMERO
	If ( Eval ( blSeek, 'SEK', 1, xFilial('SEK')+nRegs,.F. ) ) 
		If lLancPad71
				//+--------------------------------------------------------------+
				//ฆ Posiciona numero do Lote para Lancamentos do Financeiro      ฆ
				//+--------------------------------------------------------------+
				dbSelectArea("SX5")
				dbSeek(xFilial()+"09FIN")
				cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"FIN")
				nHdlPrv:=HeadProva(cLoteCom,"FINA85R",Subs(cUsuario,7,6),@cArquivo)
				If nHdlPrv <= 0
					Help(" ",1,"A100NOPROV")
				EndIf
		EndIf
		//"ฟDeseja apagar este item?","ATENCAO!"
		If MsgBox(OemToAnsi(STR0025),OemToAnsi(STR0026),"YESNO" )
			Begin Transaction
			Do While SEK->EK_ORDPAGO = nRegs .And. SEK->(!EOF())
				RecLock("SEK",.F.)
				Replace EK_DOCREC With Space(TamSX3("EK_DOCREC")[1]),;
					EK_DTREC  With CtoD(Space(8))
				MsUnlock()  
				If nHdlPrv > 0 .and. lLancPad71
					//+--------------------------------------------------+
					//ฆ Gera Lancamento Contab. para Orden de Pago.      ฆ
					//+--------------------------------------------------+
					If lLancPad71

						SA2->(DbsetOrder(1))
						SA2->(DbSeek(xFilial("SA2")+SEK->EK_FORNECE+SEK->EK_LOJA) )
						SA6->(DbsetOrder(1))
						SA6->(DbSeek(xFilial("SA6")+SEK->EK_BANCO+SEK->EK_AGENCIA+SEK->EK_CONTA,.F.))

						Do Case
							Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NCP")) )
								cAlias := "SF2"
							Case ( Alltrim(SEK->EK_TIPO) == Alltrim(GetSESnew("NDI")) )
								cAlias := "SF2"         
							Otherwise
								cAlias := "SF1"    
						EndCase
						cKeyImp := 	xFilial(cAlias)	+;
									SEK->EK_NUM		+;
									SEK->EK_PREFIXO	+;
									SEK->EK_FORNECE	+;
									SEK->EK_LOJA
						If ( cAlias == "SF1" )
							cKeyImp += SE1->E1_TIPO
						Endif
						Posicione(cAlias,1,cKeyImp,"F"+SubStr(cAlias,3,1)+"_VALIMP1")
						
						nTotalLanc := nTotalLanc + DetProva(nHdlPrv,"571","FINA085",cLoteCom,@nLinha)
            	EndIf
       		   
       		EndIf		        
				SEK->(DbSkip())
			EndDo
			RecLock("TRB",.F.)	
			Replace RECIBO    With Space(TamSX3("EK_DOCREC")[1]),;
					DATRECIBO With Ctod(Space(8))
		        MsUnlock() 
					If nHdlPrv > 0 .and. lLancPad71 
	
						//+-----------------------------------------------------+
						//ฆ Envia para Lancamento Contabil, se gerado arquivo   ฆ
						//+-----------------------------------------------------+
						RodaProva(nHdlPrv,nTotalLanc)   
						
						//+-----------------------------------------------------+
						//ฆ Envia para Lancamento Contabil, se gerado arquivo   ฆ
						//+-----------------------------------------------------+
						lLanctOk := cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,lDigita,lAglutina)						
					EndIf		        
			End Transaction
		EndIf
	Endif		

		
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ GeraTRB  ณ Autor ณ Percy Arias Horna     ณ Data ณ 22/06/01 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Genera el archivo de trabajo.                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ FINA085R                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function GeraTRB(cAlias)
Local nTB

DbGoTop()
ProcRegua(Reccount())
DO WHILE !EOF()
	nTB:=0
	IF !EK_CANCEL
		cOrdAnt   := EK_ORDPAGO
		cForAnt   := EK_FORNECE
		cLojaAnt  := EK_LOJA
		TRB->(DbAppend())
		TRB->PROVEEDOR := EK_FORNECE
		TRB->SUCURSAL  := EK_LOJA
		TRB->EMISION   := EK_DTDIGIT
		TRB->NUMERO    := EK_ORDPAGO
		TRB->RECIBO    := EK_DOCREC
		TRB->DATRECIBO := EK_DTREC
		Do While EK_ORDPAGO==cOrdAnt.And.!(cAlias)->(EOF())
			IncProc()
			If EK_TIPODOC<>"TB" .And. !(EK_TIPO $ MVPAGANT)
				nTB	+= xMoeda(EK_VALOR,Max(Val(EK_MOEDA),1),VAL(EK_MOEDA),EK_DTDIGIT,2)
			Endif
			DbSelectArea(cAlias)
			DbSkip()
		Enddo
		TRB->TOTALBRUT	:=	nTB
	Else
		IncProc()
		(cAlias)->(DbSkip())
	Endif
Enddo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX1 บAutor  ณPaulo Augusto       บ Date ณ 02/05/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAjusta as perguntas no SX1.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Ordem Pago                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ             
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  

Static Function AjustaSX1(cPerg)

Local aArea	  := GetArea()
Local aHelp	  := {}    
Local nTamSX3 := TamSX3("EK_ORDPAGO")[1]    
aHelpPor	:= {}
aHelpIng	:= {}
aHelpEsp	:= {}
aHelpPor1	:= {}
aHelpIng1	:= {}
aHelpEsp1	:= {}  

Aadd( aHelpPor, "Informe o codigo inicial da ordem " )
Aadd( aHelpPor, "pago."                              )

Aadd( aHelpIng, "Enter the payment order initial" )
Aadd( aHelpIng, "code."                           )

Aadd( aHelpEsp, "Informe el codigo inicial de la orden de " )
Aadd( aHelpEsp, "pago."                                     )    

Aadd( aHelpPor1, "Informe o codigo final da ordem " )
Aadd( aHelpPor1, "pago." )

Aadd( aHelpIng1, "Enter the payment order final" )
Aadd( aHelpIng1, "code." )

Aadd( aHelpEsp1, "Informe el codigo final de la orden de " )
Aadd( aHelpEsp1, "pago." )

DbSelectArea("SX1")
DbSetOrder(1)
If DbSeek("FIN85R04") .and. X1_TIPO <> "C"
	RecLock("SX1",.F.)
	Replace X1_TIPO With "C"
	dbCommit()        
	MsUnLock()
Else
	PutSx1( "FIN85R", "04","De Ordem de Pago  	?	","De Orden de Pago ?"	,"From Payment Order  ?","mv_ch4","C",nTamSX3,0,1,"G","NaoVazio","","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp) 
EndIf        

DbSelectArea("SX1")
DbSetOrder(1)
If DbSeek("FIN85R05") .and. X1_TIPO <> "C"
	RecLock("SX1",.F.)
	Replace X1_TIPO With "C"
	dbCommit()        
	MsUnLock()
Else
	PutSx1( "FIN85R", "05","Ate Ordem de Pago  	?	","A Orden de Pago  ?"	,"To Payment Order    ?","mv_ch5","C",nTamSX3,0,1,"G","NaoVazio","","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor1,aHelpIng,aHelpEsp1)
EndIf

RestArea(aArea)

Return .T.                                                       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMenuDef   ณ Autor ณ Ana Paula N. Silva     ณ Data ณ21/11/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Utilizacao de menu Funcional                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณArray com opcoes da rotina.                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณParametros do array a Rotina:                               ณฑฑ
ฑฑณ          ณ1. Nome a aparecer no cabecalho                             ณฑฑ
ฑฑณ          ณ2. Nome da Rotina associada                                 ณฑฑ
ฑฑณ          ณ3. Reservado                                                ณฑฑ
ฑฑณ          ณ4. Tipo de Transao a ser efetuada:                        ณฑฑ
ฑฑณ          ณ		1 - Pesquisa e Posiciona em um Banco de Dados     ณฑฑ
ฑฑณ          ณ    2 - Simplesmente Mostra os Campos                       ณฑฑ
ฑฑณ          ณ    3 - Inclui registros no Bancos de Dados                 ณฑฑ
ฑฑณ          ณ    4 - Altera o registro corrente                          ณฑฑ
ฑฑณ          ณ    5 - Remove o registro corrente do Banco de Dados        ณฑฑ
ฑฑณ          ณ5. Nivel de acesso                                          ณฑฑ
ฑฑณ          ณ6. Habilita Menu Funcional                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function MenuDef()
Local aRotina := { { OemToAnsi(STR0002),'a085rPesq()'   ,0 ,1},;    //"Buscar"
	              { OemToAnsi(STR0003),'a085rEfetiva()' ,0 ,4},;   //"Efetivar"
	              { OemToAnsi(STR0004),'a085rCancela()' ,0 ,4} }   //"Cancelar"    
Return(aRotina)