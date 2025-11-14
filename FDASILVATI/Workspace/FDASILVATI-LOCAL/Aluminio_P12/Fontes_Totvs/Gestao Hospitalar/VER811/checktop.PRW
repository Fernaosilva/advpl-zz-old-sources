#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CHECKTOP_AP5ºAutor  ³Microsiga           º Data ³  07/05/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function checktop()
Private _lEnd := .F.
Processa({|_lEnd| checkproc()},"Acertando a Top_Field no Banco de Dados")
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CHECKTOP_AP5ºAutor  ³Microsiga           º Data ³  07/05/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function checkproc()
Local CQUERY
Local cEmpAnt
Local cBanco := Alltrim(Upper(TCGetDb()))
Local aCamposCHK := {}
Private aCamposSX3 := {},cUsertable:="" 
Private cmsgstopa := "N"

msgalert("Esta rotina tem o objetivo de ajustar a TOP_FIELD se baseando na tabela SX3.Esta rotina gera uma tabela de resultado CHECKTOP no banco de dados para conferencia.Esta rotina funciona somente para banco de dados.")

If MsgYesNo("Avisa sobre correcao S/N",OemToAnsi('ATENCAO'))
	cmsgstopa:="S"
EndIf

If !MsgYesNo("Inicia a execução S/N ? ",OemToAnsi('ATENCAO'))
	Return
EndIf

dbSelectArea("SM0")
ProcRegua(SM0->(LastRec()))
dbGotop()
cEmpAnt := "@@"
While !Eof()
	IncProc()
	If SM0->M0_CODIGO == cEmpAnt
		dbSkip()
		LOOP
	EndIf
	cEmpAnt := SM0->M0_CODIGO
    cQuery := " SELECT FIELD_TABLE "
    cQuery += " FROM TOP_FIELD "
    cQuery += " WHERE FIELD_TABLE LIKE '%CHECKTOP%'  "
    dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery), '__TOP', .F., .T.)
    cUserTable := substr(alltrim(FIELD_TABLE),1,AT(".",alltrim(FIELD_TABLE)))
    __TOP->( dbCloseArea() )
	If empty(cUserTable)
	   TCDelfile("CHECKTOP")
	EndIf
    
	// Cria arquivo CHECKTOP DE LOG DE INFORMACOES ALTERADAS NA TABELA TOP_FIELD
	If TCCanOpen("CHECKTOP")
		If AllTrim(UPPER(cBanco)) <> "DB2"
			TCSQLEXEC("TRUNCATE TABLE CHECKTOP")
		Else	// EH NECESSARIO DROPPAR TABELA POIS NAO EXISTE TRUNCATE EM DB2
			TCSQLEXEC("DELETE * FROM "+cUserTable+".CHECKTOP")
		EndIf
	EndIf

	// Caso nao exista a tabela, cria para geracao dos LOG's	
	If !( TCCanOpen("CHECKTOP") )
       AADD(aCamposCHK,{'CHK_TABLE','C',64,0})
       AADD(aCamposCHK,{'CHK_NAME' ,'C',32,0})
       AADD(aCamposCHK,{'CHK_TYPE' ,'C',2 ,0})
       AADD(aCamposCHK,{'CHK_PREC' ,'C',4 ,0})
       AADD(aCamposCHK,{'CHK_DEC'  ,'C',4 ,0})
       AADD(aCamposCHK,{'CHK_NUM'  ,'N',2 ,0})
       AADD(aCamposCHK,{'CHK_DAT'  ,'D',8 ,0})
       AADD(aCamposCHK,{'CHK_LOG'  ,'L',1 ,0})
       dbCreate("CHECKTOP",aCamposCHK,"TOPCONN")
    EndIf   

	// Obtem Usuario para criar as tabelas
	cQuery := " SELECT FIELD_TABLE "
	cQuery += " FROM TOP_FIELD "
	cQuery += " WHERE FIELD_TABLE LIKE '%CHECKTOP%'  "
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), '__TOP', .F., .T.)
	cUserTable := substr(alltrim(FIELD_TABLE),1,AT(".",alltrim(FIELD_TABLE)))
	__TOP->( dbCloseArea() )	
	If empty(cUserTable)
	   msgstop('Para dar continuidade neste processo; voce precisa reiniciar o servico do TOPCONNECT,; logo apos carregue este programa novamente.')
	   Return
	EndIf

    Dbselectarea("SX3")
    dbSetOrder(1)
    
	dbSelectArea("SX2")
	dbClearFilter()
	IndRegua("SX2","SX2TRB","X2_CHAVE",,,"REINDEXANDO SX2010 ...")

	dbGotop()
	While !Eof()
		u_CheckTabela(RetSqlName(SX2->X2_ARQUIVO),cBanco)
		dbSelectArea("SX2")
		dbSkip()
	End
	dbSelectArea("SM0")
	dbSkip()
End
msgstop("Processo concluido. ; Reinicialize o Servico do TopConnect; As modIficacoes foram registradas na tabela CHECKTOP.")
Return(.T.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VerIfica a existencia e a possiblidade de abertura da tabela no banco ³
//³Caso a tabela exista no banco, serao criados os registros na TOP_FIELD³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function CheckTabela(cArquivo,cBanco)
Local aStru,ni,cQuery, cAlias, npos, npos1,npos2,npos3, lErro, lCria, ncount 
cArquivo := Upper(Alltrim(cArquivo))
If "."$cArquivo
	cArquivo := Subs(cArquivo,1,AT(".",cArquivo)-1)
EndIf
If !TCCanOpen(cArquivo)
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega Estrutura do dicionario de dados da tabela corrente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias := AllTrim(SX2->X2_CHAVE)
aCamposSX3 := {}
DbSelectArea("SX3")
DbSeek(cAlias)

While !Eof() .And. X3_ARQUIVO == cAlias
   If X3_CONTEXT != "V" .and. X3_TIPO $ "N|D|L"
	  AADD(aCamposSX3,{X3_CAMPO,X3_TIPO,X3_TAMANHO,X3_DECIMAL})
   EndIf
   DbSelectArea("SX3")
   DbSkip()
EndDo

// Carrega Estrutura do dicionario de dados da tabela corrente em funcao da TOP_FIELD
// Este array tera somente os campos do Tipo Data, Numerico e Logico.
lErro := .F. // Determina se a Estrutura esta com problemas
lCria := .T. // Não existe nenhum registro da tabela corrente na top_field
nCount:= 0   // Contador para checar se a quantidade de registro esta dIferente
cQuery := " SELECT FIELD_TABLE, FIELD_NAME, FIELD_TYPE, FIELD_PREC, FIELD_DEC "
cQuery += " FROM TOP_FIELD "
cQuery += " WHERE FIELD_TABLE LIKE '%"+cArquivo+"%' AND FIELD_TYPE <> 'X' "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), '__TOP', .F., .T.)
dbSelectArea("__TOP")

While !eof()
      lCria := .F.
      npos := AScan(acamposSX3,{|x| alltrim(x[1]) == alltrim(FIELD_NAME)} )
	  If npos = 0
	     lErro := .T.
	     exit
	  EndIf
      cType := iIf(alltrim(FIELD_TYPE)=='P','N',alltrim(FIELD_TYPE))
	  If !(aCamposSX3[npos][2] == cType .and. alltrim(str(aCamposSX3[npos][3])) == alltrim(FIELD_PREC) .and. ;
	       alltrim(str(aCamposSX3[npos][4])) == alltrim(FIELD_DEC) ) 
	      lErro := .T. 
      EndIf   
      nCount++
      dbskip()
end
__TOP->( dbCloseArea() )

If lCria   // VerIfica se existe campos necessarios a serem criados na TOP_FIELD
   npos1 := AScan(acamposSX3,{|x| alltrim(x[2]) == 'N' })
   npos2 := AScan(acamposSX3,{|x| alltrim(x[2]) == 'D' })
   npos3 := AScan(acamposSX3,{|x| alltrim(x[2]) == 'L' })
   If (npos1=0 .and. npos2=0 .and. npos3=0)
      lErro := .T.
   EndIf
EndIf		           
   
If lErro .or. (nCount <> len(aCamposSX3)) // Se Verdadeiro deve recriar sua estrutura na top_field
    If cmsgstopa == "S"
       msgstop("Tabela "+carquivo+" sera ajustada.Tecle enter para continuar")
    EndIf

    // Elimina estrutura da tabela original 
    cQuery := " DELETE TOP_FIELD "
	cQuery += " WHERE FIELD_TABLE LIKE '%"+cArquivo+"%' "
	cQuery := Parse(cQuery)
    TCSQLEXEC(cQuery)
    If substr(cBanco,1,6) == "ORACLE"
 	   TCSQLEXEC("COMMIT")
    EndIf

    // Cria registros necessarios na TABELA TOP_FIELD
	For ni := 1 to len(aCamposSX3)
        cType := iIf(aCamposSX3[ni][2]=='N','P',aCamposSX3[ni][2])

		// Atualiza TOP_FIELD
	    cQuery := " INSERT INTO TOP_FIELD (FIELD_TABLE, FIELD_NAME, FIELD_TYPE, FIELD_PREC, FIELD_DEC)  "
    	cQuery += " VALUES ('"+cUserTable+cArquivo+"','"+aCamposSX3[ni][1]+"','"+cType+"','"+alltrim(str(aCamposSX3[ni][3]))+"','"+alltrim(str(aCamposSX3[ni][4]))+"')"
    	TCSQLEXEC(cQuery)
	    If substr(cBanco,1,6) == "ORACLE"
 		   TCSQLEXEC("COMMIT")
	    EndIf

		// Atualiza tabela CHECKTOP 
		cQuery := " SELECT MAX(R_E_C_N_O_) RECNO "
  	 	cQuery += " FROM CHECKTOP "
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), '__TOP', .F., .T.)
	    cQuery := " INSERT INTO CHECKTOP  (CHK_TABLE, CHK_NAME, CHK_TYPE, CHK_PREC, CHK_DEC, R_E_C_N_O_)  "
    	cQuery += " VALUES ('"+cUserTable+cArquivo+"','"+Alltrim(aCamposSX3[ni][1])+"','"+Alltrim(cType)+"','"+Alltrim(str(aCamposSX3[ni][3]))+"','"+Alltrim(str(aCamposSX3[ni][4], 0))+"',"+Alltrim(str(RECNO + 1, 0))+")"
    	__TOP->( dbCloseArea() )
    	TCSQLEXEC(cQuery)
	    If substr(cBanco,1,6) == "ORACLE"
 		   TCSQLEXEC("COMMIT")
	    EndIf
	next ni

	// Atualiza TOP_FIELD
    cQuery := " INSERT INTO TOP_FIELD (FIELD_TABLE, FIELD_NAME, FIELD_TYPE, FIELD_PREC, FIELD_DEC)  "
   	cQuery += " VALUES ('"+cUserTable+cArquivo+"','@@HAS_DFT_VAL@@','X','0','0') "
   	TCSQLEXEC(cQuery)
    If substr(cBanco,1,6) == "ORACLE"
 	   TCSQLEXEC("COMMIT")
    EndIf

	// Atualiza tabela CHECKTOP 
	cQuery := " SELECT MAX(R_E_C_N_O_) RECNO "
 	cQuery += " FROM CHECKTOP "
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), '__TOP', .F., .T.)
    cQuery := " INSERT INTO CHECKTOP  (CHK_TABLE, CHK_NAME, CHK_TYPE, CHK_PREC, CHK_DEC, R_E_C_N_O_)  "
  	cQuery += " VALUES ('"+Alltrim(cUserTable+cArquivo)+"','@@HAS_DFT_VAL@@','X','0','0',"+str(RECNO + 1)+") "
  	__TOP->( dbCloseArea() )
  	TCSQLEXEC(cQuery)

    If substr(cBanco,1,6) == "ORACLE"
 	   TCSQLEXEC("COMMIT")
    EndIf
EndIf

Return