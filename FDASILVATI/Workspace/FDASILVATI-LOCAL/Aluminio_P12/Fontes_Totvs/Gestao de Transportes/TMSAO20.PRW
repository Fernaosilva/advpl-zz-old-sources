#INCLUDE 'PROTHEUS.CH'   
#INCLUDE 'TMSAO20.CH'


//-------------------------------------------------------------------
/*TMSAO20

Limpeza da tabela DAV - Posicionamento

@author  Caio Murakami
@since   08/11/2012
@version 1.0      
*/
//-------------------------------------------------------------------

Function TMSAO20() 
Local bProcesso	:= {|oSelf| AO20Proces( oSelf ) }
Local oTProcess	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                     Parametros - TMSAO20                     ³
//³                                                              ³
//³MV_PAR01: Data até?                                           ³
//³MV_PAR02: Diretório                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ       
AjustaSX1()

oTProces := tNewProcess():New( "TMSAO20" , STR0001 , bProcesso , STR0002 + STR0003 , "TMSAO20",,,,,.T.,.T.) 
oTProces:SaveLog(OemToAnsi(STR0004))

Return  


//-------------------------------------------------------------------
/*AO20Proces

Processamento da limpeza 

@author  Caio Murakami
@since   08/11/2012
@version 1.0      
*/
//-------------------------------------------------------------------

Static Function AO20Proces( oSelf ) 
Local aArea 	:= GetArea()

TcInternal(5,"*OFF")   
RptStatus({|| AO20DelDAV()}, STR0004,STR0005 )
TcInternal(5,"*ON")
RestArea(aArea)  

Return .T.
  

//-------------------------------------------------------------------
/*AO20DelDAV

Rotina realiza a limpeza da DAV 

@author  Caio Murakami
@since   08/11/2012
@version 1.0      
*/
//-------------------------------------------------------------------

Static Function AO20DelDAV()
Local aStru			:= DAV->( dbStruct() )  
Local	cNome			:= "DAV"+SubStr(Dtos(dDataBase),3)+".AMT" 
Local cCampo		:= ""
Local cAliasQry	:= ""  
Local cArqMorto	:= ""
Local cQuery		:= ""  
Local cKey			:= "" 
Local nRecnoDAV	:= 0  
Local nX				:= 0 
Local nY				:= 0 
Local nPos			:= 0
Local dLimite 		:= mv_par01 
Local	cDiretorio 	:= AllTrim(mv_par02)
    
   
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retira da estrutura campos do tipo MEMO                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	nPos := Ascan( aStru, {|x| x[1] == "DAV_DETMSG" } )	
	If nPos>0
		aDel( aStru , nPos )
		//-- Redefine tamanho
 		aSize( aStru, Len(aStru) - 1 )
	EndIf
	   
	nPos := Ascan( aStru, {|x| x[1] == "DAV_DETPOS" } ) 	
	If nPos>0
		aDel( aStru , nPos )
		//-- Redefine tamanho
 		aSize( aStru, Len(aStru) - 1 )
	EndIf
	
	nPos := Ascan( aStru, {|x| x[1] == "DAV_DETLOG" } ) 	
	If nPos>0
		aDel( aStru , nPos )
		//-- Redefine tamanho
 		aSize( aStru, Len(aStru) - 1 )
	EndIf
 	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criando arquivo morto 											        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqMorto := CriaTrab(aStru,.T.)
	dbUseArea(.T.,__LocalDrive,cArqMorto,cArqMorto,.F.)

   cAliasQry := "AO20Proces"
	cQuery := " SELECT DAV_FILORI, DAV_VIAGEM , DAV_CODVEI , R_E_C_N_O_ NRECNO , DAV_IDMPOS "
	cQuery += " 	FROM " + RetSQLName("DAV") + " DAV "
	cQuery += " 	WHERE  DAV_FILIAL = '"+ xFilial("DAV")  + "' "
	cQuery += " 		AND DAV_DATPOS <= " + dToS(dLimite)  + " "
	cQuery += "	  		AND D_E_L_E_T_ = ' ' "
	cQuery += "	  	ORDER BY DAV_FILORI, DAV_VIAGEM , DAV_CODVEI, DAV_IDMPOS ASC "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),(cAliasQry),.F.,.T.) 

	For nX := 1 To Len(aStru)
		If ( aStru[nX][2]!="C" )
			TcSetField(cAliasQry,aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
		EndIf
	Next nX
	SetRegua( 100 )  
	
	While !(cAliasQry)->( Eof() )
	   IncRegua( STR0006 + ( cKey := (cAliasQry)->DAV_FILORI + (cAliasQry)->DAV_VIAGEM + (cAliasQry)->DAV_CODVEI  ) )      	   
	   		cKey := (cAliasQry)->DAV_FILORI + (cAliasQry)->DAV_VIAGEM + (cAliasQry)->DAV_CODVEI 
	     	nRecnoDAV 	:= (cAliasQry)->NRECNO 
		   	(cAliasQry)->( dbSkip() )       
	   	
	   	If nY < nRecnoDAV
	   		nY := nRecnoDAV
	   	EndIf	
	   	
	   	//-- Verifica se o proximo registro se é igual ao anterior
	   	If (cAliasQry)->DAV_FILORI + (cAliasQry)->DAV_VIAGEM + (cAliasQry)->DAV_CODVEI == cKey   	
		   	DAV->( dbGoTo( nRecnoDAV ) )	   		
		     
		   	RecLock(cArqMorto,.T.)
				For nX := 1 To FCount()
					cCampo := FieldName(nX) 
					FieldPut(nX,DAV->(FieldGet(FieldPos(cCampo))))
				Next nX
				MsUnLock()
					   	
		   	RecLock("DAV",.F.)
		   	dbDelete()  	
		   	dbCommit()
		   	MsUnlock()	   	 	
	   	EndIf 
	EndDo   
	
 	(cAliasQry)->( dbCloseArea() )
 	dbSelectArea(cArqMorto)
  	dbCloseArea()   	

	cQuery := "DELETE FROM " + RetSQLName("DAV") + " "
	cQuery += " WHERE DAV_FILIAL = '" + xFilial("DAV") + "' " 
	cQuery += "   AND DAV_DATPOS <= '" + dToS(dLimite)  + "' "
	cQuery += "   AND	D_E_L_E_T_ = '*' AND "
	 
	nX := 0 	
	While( nX <= nY )
	 	TcSqlExec(cQuery+"R_E_C_N_O_>="+Str(nX,10,0)+" AND R_E_C_N_O_<="+Str(nX+1023,10,0)+"")
		nX += 1024
	EndDo 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Encerra a rotina renomeando o arquivo morto.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	__CopyFile(cArqMorto+GetDBExtension(),cDiretorio+"\"+cNome)
	FErase(cArqMorto+GetDBExtension())

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Caio Murakami       ³ Data ³ 08/11/2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSAO20                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjustaSX1()
Local aArea := GetArea() 
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpEsp	:= {}

SX1->( dbSetOrder(1) )

If !SX1->(dbSeek("TMSAO20"))
	
	// -- Data até
	AAdd(aHelpPor,"Informe a data limite para efetuar a ")
	Aadd(aHelpPor,"limpeza.")
	AAdd(aHelpEsp,"Dile a la fecha límite para limpiar.")
	AAdd(aHelpEng,"Tell the deadline to clean up.")               
	
	PutSx1("TMSAO20", "01", "Data Ate?", "A fecha?", "Date to?", ;
			"mv_ch1", "D", 08, 0, 0, "G", "", "", "", "", ;
			"mv_par01", "", "", "", "", "", "", "", "", ;
			"", "", "", "", "", "", "", "", ;
			aHelpPor, aHelpEng, aHelpEsp )     
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpEsp	:= {}		
	
	// -- Data até
	AAdd(aHelpPor,"Informe o diretório de gravação do")
	AAdd(aHelpPor," arquivo morto. Caso fique em branco")
	AAdd(aHelpPor," será gravado na raiz")
	
	AAdd(aHelpEsp,"Introduzca el directorio del archivo")
	AAdd(aHelpEsp," de registro. Si se deja en blanco")
	AAdd(aHelpEsp," se guardan en la raíz")  
	
	AAdd(aHelpEng,"Enter the directory of the recording,")
	AAdd(aHelpEng," archive. If it is left blank will")
	AAdd(aHelpEng," be saved in the root")

	PutSx1("TMSAO20", "02", "Diretório?", "Directorio?", "Directory?", ;
			"mv_ch2", "C", 30, 0, 0, "G", "", "", "", "", ;
			"mv_par02", "", "", "", "", "", "", "", "", ;
			"", "", "", "", "", "", "", "", ;
			aHelpPor, aHelpEng, aHelpEsp )
		
EndIf

RestArea( aArea ) 
Return



