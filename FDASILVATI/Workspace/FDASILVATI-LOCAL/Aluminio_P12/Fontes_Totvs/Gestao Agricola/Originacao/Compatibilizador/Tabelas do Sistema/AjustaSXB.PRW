#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function OGAjusSXB()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXB()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJRNJJ"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. XB_ALIAS = cAlias
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
		dbSkip()
	EndDo
EndIf
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "RE"
	XB_DESCRI := "Contrato por Romaneio"
	XB_CONTEM := ""
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Contrato por Romaneio"
	XB_CONTEM := "OGX010CT( OGX010TC(FwFldGet('NJJ_TIPO')),FwFldGet('NJM_CODENT'),FwFldGet('NJM_LOJENT'),FwFldGet('NJM_CODSAF'),FwFldGet('NJM_CODPRO'))"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_CONTEM := "__cCodigo"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cAlias := "ARM001"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. XB_ALIAS = cAlias
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
		dbSkip()
	EndDo
EndIf
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "RE"
	XB_DESCRI := "Ordens de Colheita"
	XB_CONTEM := ""
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Ordem de Colheita"
	XB_CONTEM := "OGC001A()"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_CONTEM := "__cCodigo"
dbUnLock()
/*==============================================================================*/
cAlias := "DA3NJJ"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. XB_ALIAS = cAlias
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
		dbSkip()
	EndDo
EndIf
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "DB"
	XB_DESCRI := "Veiculos"
	XB_CONTEM := "DA3"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Placa"
dbUnLock()
dbAppend()
	XB_ALIAS  	:= cAlias
	XB_TIPO   	:= "4"
	XB_SEQ		:= "01"
	XB_COLUNA 	:= "01"
	XB_DESCRI	:= "Placa"
	XB_CONTEM	:= "DA3_PLACA"
dbUnLock()
dbAppend()
	XB_ALIAS  	:= cAlias
	XB_TIPO   	:= "4"
	XB_SEQ		:= "01"
	XB_COLUNA 	:= "02"
	XB_DESCRI	:= "Modelo"
	XB_CONTEM	:= "DA3_DESC"
dbUnLock()
dbAppend()
	XB_ALIAS  	:= cAlias
	XB_TIPO   	:= "5"
	XB_SEQ		:= "01"
	XB_CONTEM	:= "DA3->DA3_PLACA"
dbUnLock()
dbAppend()
	XB_ALIAS  	:= cAlias
	XB_TIPO   	:= "6"
	XB_SEQ		:= "01"
	XB_CONTEM	:= "ExistCpo('NJH',DA3->DA3_PLACA+'2',3)"
dbUnLock()
/*==============================================================================*/
cAlias := "NNH1"
dbGoTop()
If dbSeek(cAlias)
      While .Not. Eof() .And. XB_ALIAS = cAlias
            If RLock()
                  dbDelete()
                  dbUnLock()
            EndIf
            dbSkip()
      EndDo
EndIf
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "1"
      XB_SEQ    := "01"
      XB_COLUNA := "RE"
      XB_DESCRI := "Cons. Tipos Desconto"
      XB_CONTEM := "NNH"
dbUnLock()
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "2"
      XB_SEQ    := "01"
      XB_COLUNA := "01"
      XB_DESCRI := ""
      XB_CONTEM := "OGC030A()"
dbUnLock()
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "5"
      XB_SEQ    := "01"
      XB_CONTEM := "OGC030AA()"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cAlias := "NJJSTS"
dbGoTop()
If dbSeek(cAlias)
      While .Not. Eof() .And. XB_ALIAS = cAlias
            If RLock()
                  dbDelete()
                  dbUnLock()
            EndIf
            dbSkip()
      EndDo
EndIf
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "1"
      XB_SEQ    := "01"
      XB_COLUNA := "RE"
      XB_DESCRI := "Cons. Status de Roman"
      XB_CONTEM := "NJJ"
dbUnLock()
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "2"
      XB_SEQ    := "01"
      XB_COLUNA := "01"
      XB_DESCRI := ""
      XB_CONTEM := "OGC030B()"
dbUnLock()

dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "5"
      XB_SEQ    := "01"
      XB_CONTEM := "OGC030BA()"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cAlias := "NJJPQU"
dbGoTop()
If dbSeek(cAlias)
      While .Not. Eof() .And. XB_ALIAS = cAlias
            If RLock()
                  dbDelete()
                  dbUnLock()
            EndIf
            dbSkip()
      EndDo
EndIf

If !AGRIFDICIONA("SXB","AGRBOX",1,.f.)
	AGRCRIASXB("AGRBOX",{{"1","01","RE","Consulta Padrão X3_BOX","","","SX5"},;
									{"2","01","01","","","","AGRF3X3BOX()"},{"5","01","","","","","AGRF3X3BRET()"}})
Endif

If !AGRIFDICIONA("SXB","AGRDBP",1,.f.)
	AGRCRIASXB("AGRDBP",{{"1","01","RE","Cons. Pad. Multi cod","","","SX5"},;
									{"2","01","01","","","","AGRDBMULCO()"},{"5","01","","","","","AGRDBMULCRE()"}})
Endif

If !AGRIFDICIONA("SXB","AGRTRB",1,.f.)
	AGRCRIASXB("AGRTRB",{{"1","01","RE","Cons. Pad. Multi trb","","","SX5"},;
									{"2","01","01","","","","AGRDBMULTRB()"},{"5","01","","","","","AGRDBMUCTRB()"}})
Endif

If !AGRIFDICIONA("SXB","AGRCES",1,.f.)
	AGRCRIASXB("AGRCES",{{"1","01","RE","Consulta Padrão Especifica","Consulta Padrão Especifica","Consulta Padrão Especifica","SX5"},;
									{"2","01","01","","","","AGRCONSPES()"},{"5","01","","","","","AGRCONSRES()"}})
Endif

If !AGRIFDICIONA("SXB","AGRCTR",1,.f.)
	AGRCRIASXB("AGRCTR",{{"1","01","RE","Cons. Padrão Esp. 	Temp.","Cons. Padrão Esp. 	Temp.","Cons. Padrão Esp. 	Temp.","SX5"},;
									{"2","01","01","","","","AGRCONTRPE()"},{"5","01","","","","","AGRCONTRTE()"}})
Endif
/*==============================================================================*/


/*==============================================================================*/
cAlias := "OGGDOT"
dbGoTop()
If dbSeek(cAlias)
      While .Not. Eof() .And. XB_ALIAS = cAlias
            If RLock()
                  dbDelete()
                  dbUnLock()
            EndIf
            dbSkip()
      EndDo
EndIf
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "1"
      XB_SEQ    := "01"
      XB_COLUNA := "RE"
      XB_DESCRI := "Pasta/Arquivo"
      XB_CONTEM := "SX5"	//Workaround Pq preciso preencher
dbUnLock()
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "2"
      XB_SEQ    := "01"
      XB_COLUNA := "01"
      XB_DESCRI := ""
      XB_CONTEM := "OGGETDOT( ReadVar() )"
dbUnLock()

dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "5"
      XB_SEQ    := "01"
      XB_CONTEM := "M->&(ReadVar())"
dbUnLock()
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "5"
      XB_SEQ    := "02"
      XB_CONTEM := "OGA200DOC()"
dbUnLock()
/*==============================================================================*/
/*==============================================================================*/
cAlias := "OGSDIR"
dbGoTop()
If dbSeek(cAlias)
      While .Not. Eof() .And. XB_ALIAS = cAlias
            If RLock()
                  dbDelete()
                  dbUnLock()
            EndIf
            dbSkip()
      EndDo
EndIf
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "1"
      XB_SEQ    := "01"
      XB_COLUNA := "RE"
      XB_DESCRI := "Local Salvar"
      XB_CONTEM := "SX5"			//WorkAround pq necessito preencher
dbUnLock()
dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "2"
      XB_SEQ    := "01"
      XB_COLUNA := "01"
      XB_DESCRI := ""
      XB_CONTEM := "OGSLOCAL( ReadVar() )"
dbUnLock()

dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "5"
      XB_SEQ    := "01"
      XB_CONTEM := "M->&(ReadVar())"
dbUnLock()

dbAppend()
      XB_ALIAS  := cAlias
      XB_TIPO   := "5"
      XB_SEQ    := "02"
      XB_CONTEM := "OGA200DOC()"
dbUnLock()
/*==============================================================================*/


Return( Nil )