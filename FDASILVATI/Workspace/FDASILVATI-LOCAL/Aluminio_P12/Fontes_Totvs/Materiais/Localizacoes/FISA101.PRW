#Include "Protheus.ch"
#Include "FISA101.ch"
#Include 'topconn.ch'

#DEFINE _SEPARADOR "  "

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ FISA101  ³ Autor ³ Laura Medina        ³ Fecha ³ 27/04/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³ Rutina para Padron de Tucumán (IIBB y de Contribuyentes)  ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ FISA101                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ³        ³                                                ³±±
±±³             ³        ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FISA101()
	Local	oFld   	:= Nil, oPadron := Nil, oTipo := Nil                                                          			
	Local   aPadron := {}
	Local   aTipo   := {}
	Private cPerVig	:= Space(6) 	
	Private oGet	:= Nil
	Private oDlg   	:= Nil
	Private lAct	:= .F.
	Private cMes    := StrZero(Month(dDataBase),2)
	Private cAno    := StrZero(Year(dDataBase),4)
	Private lRet    := .T.
	Private cPadron := "", cTipo := STR0004
	Private aLinea  := {}    
	Private dFchIni := ctod("//")
	Private dFchFin := ctod("//")   
	Private cCoefSM0:= ""
	Private cExenSM0:= ""
	Private cConvSM0 := ""
	Private cMesFin := ""
	Private cMesIni := ""
	Public aQry     := {}       
	
	                                       
	aAdd( aPadron, STR0028 ) //"1 - Padrón IIBB"
	aAdd( aPadron, STR0029 ) //"2 - Padrón de Contribuyentes"
	
	aAdd( aTipo, STR0002 ) //"1- Fornecedor"
	aAdd( aTipo, STR0003 ) //"2- Cliente"
	aAdd( aTipo, STR0004 ) //"3- Ambos"	   

	DEFINE MSDIALOG oDlg TITLE STR0005 FROM 0,0 TO 250,450 OF oDlg PIXEL //"Padrón Tucumán"

	@ 006,006 TO 040,170 LABEL STR0006 OF oDlg PIXEL //"Parámetros"
	@ 015,010 SAY STR0027 SIZE 065,008 PIXEL OF oFld //"¿Padrón a Importar?"
	@ 025,010 COMBOBOX oPadron VAR cPadron ITEMS aPadron SIZE 65,8 PIXEL OF oFld 
	
	//+----------------------
	//| Campos Check-Up
	//+----------------------    
	//@ 025,100 COMBOBOX oTipo VAR cTipo ITEMS aTipo SIZE 65,8 WHEN Iif(Subs(cPadron,1,1)=="1",.F.,.T.) PIXEL OF oFld //"1- Proveedor", "2- Cliente", "3- Cliente" 
	@ 025,100 COMBOBOX oTipo VAR cTipo ITEMS aTipo SIZE 65,8 PIXEL OF oFld //"1- Proveedor", "2- Cliente", "3- Cliente" 
	@ 050,006 FOLDER oFld OF oDlg PROMPT STR0008 PIXEL SIZE 165,060 
	
	//+----------------
	//| Campos Folder 2
	//+----------------
	@ 003,005 SAY STR0009 SIZE 150,008 PIXEL OF oFld:aDialogs[1] //"Esta rutina tiene como objetivo importar el Padrón DGR 83-14: Padrón Coeficientes "
	@ 013,005 SAY STR0010 SIZE 150,008 PIXEL OF oFld:aDialogs[1] //"o el Padrón DGR 83-14: Padrón de Contribuyentes. "
	@ 023,005 SAY STR0011 SIZE 150,008 PIXEL OF oFld:aDialogs[1] //"Contribuyentes."
	@ 037,005 SAY STR0030 SIZE 150,008 PIXEL OF oFld:aDialogs[1] //"¿Periodo de Vigencia?"
	@ 035,070 MSGET cAno PICTURE "@E 9999" VALID !Empty(cMes) SIZE 020,008 PIXEL OF oFld:aDialogs[1]	                                          
	@ 035,095 SAY "/" SIZE  150, 8 PIXEL OF oFld:aDialogs[1]
	@ 035,100 MSGET cMes PICTURE "@E 99" VALID !Empty(cMes) SIZE  015,008 PIXEL OF oFld:aDialogs[1]
	
	//+-------------------
	//| Boton de MSDialog
	//+-------------------
	@ 055,178 BUTTON STR0013 SIZE 036,016 PIXEL ACTION ImpArq() //"&Importar"
	@ 075,178 BUTTON STR0014 SIZE 036,016 PIXEL ACTION oDlg:End() //"&Sair"
	
	ACTIVATE MSDIALOG oDlg CENTER
		
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ImpArq   ³ Autor ³ Laura Medina        ³ Data ³ 27/04/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Procesa archivo.                                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Provincia de Tucuman			                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ImpArq()

	Local nPos     	 := 0
	Local cLine    	 := ""
	Local cFile    	 := ""
	Local cTmp		 := "TMP"
	Local cArq 		 := ""
	Local aStru		 := {}
	Local lImp		 := .F. 
	
	Private _cCont	 := 0
	Private dDataIni := ""
	Private dDataFim := ""
	Private lExistEmp:= .F.
	Private nPerEmp  := 0
	
	cPadron := Subs(cPadron,1,1)  	//1 - IIBB 2 - Contribuyentes
	cTipo   := Subs(cTipo,1,1)  	//1 - Proveedor, 2 - Cliente y  3 - Ambos
	
	// Seleciona o arquivo
	cFile := FGetFile()
		
	IF File(cFile) .And. !Empty(cFile)     
				
		If cPadron == "1" //Tabla temporal para IIBB
			//creamos la tabla temporal	
			AADD(aStru,{ "TMP_CUIT"    , "C",  14, 0})
			AADD(aStru,{ "TMP_EXENTO"  , "C",  1,  0})
			AADD(aStru,{ "TMP_COEF"    , "C",  6,  0})
	
			cArq := CriaTrab(aStru,.T.)
			dbUseArea(.T.,__LocalDriver,cArq,"TMP",.T.)
			
			//Indice de la tabla temporal TMP
			IndRegua( "TMP",cArq,"TMP_CUIT")
			
			// Se procesa archivo de texto				
			Processa( {|| lImp:= ObtFile(cFile,"TMP")},STR0015,Alltrim(cFile), .T. )    
			
		Elseif cPadron == "2" //Tabla temporal para Contribuyentes
			AADD(aStru,{ "TMP_CUIT"    , "C",  14, 0})
			AADD(aStru,{ "TMP_EXENTO"  , "C",  1,  0})
			AADD(aStru,{ "TMP_CONV"    , "C",  1,  0})
	
			cArq := CriaTrab(aStru,.T.)
			dbUseArea(.T.,__LocalDriver,cArq,"TMP",.T.)
			
			//Indice de la tabla temporal TMP
			IndRegua( "TMP",cArq,"TMP_CUIT")
			
			// Se procesa archivo de texto				
			Processa( {|| lImp:= ObtFile(cFile,"TMP")},STR0015,Alltrim(cFile), .T. ) 
			
		Endif
		
		If cPadron == "1" //Tabla temporal para IIBB
			If  lImp // Si el archivo fue procesado    
				Processa( {|| lExistEmp := ProcEmp()} , STR0015,STR0019, .T. )	//Proveedores Percepciones
				If  cTipo == "1" .Or. cTipo == "3"      //Procesa Proveedores
					//Processa( {|| Iif(lExistEmp,ProcRegs(.F.),.T.)}, STR0015,STR0021, .T. )	//Proveedores Percepciones (solo si el CUIT de SM0 existe en el padron)
					Processa( {|| ProcRegs(.F.)}, STR0015,STR0021, .T. )
				EndIf
				If  cTipo == "2" .Or. cTipo == "3"      //Procesa Clientes
					Processa( {|| ProcRegs(.T.)} , STR0015,STR0019, .T. )	//Proveedores Percepciones						
				EndIf		
			End IF
			TMP->(dbCloseArea())  
		Elseif cPadron == "2"
			If  lImp // Si el archivo fue procesado    
				//Processa( {|| lExistEmp := ProcEmp()} , STR0015,STR0019, .T. )	//Proveedores Percepciones
				If  cTipo == "1" .Or. cTipo == "3"      //Procesa Proveedores
					Processa( {|| ProcRegs(.F.)}, STR0015,STR0021, .T. )	//Proveedores Percepciones (solo si el CUIT de SM0 existe en el padron)
				EndIf
				If  cTipo == "2" .Or. cTipo == "3"      //Procesa Clientes
					Processa( {|| ProcRegs(.T.)} , STR0015,STR0019, .T. )	//Proveedores Percepciones						
				EndIf
			End IF
			TMP->(dbCloseArea())
		Endif
		
		If cPadron == "1" //Tabla temporal para IIBB
			If lAct
				MsgAlert(STR0023)
			Else
				MsgAlert(STR0024)
			End If      
		Else  
			If lAct
				MsgAlert(STR0023)
			Else
				MsgAlert(STR0024)
			End If 
		Endif   	
		
		oDlg:End()	  

	Endif
	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FGetFile ³ Autor ³ Ivan Haponczuk      ³ Data ³ 09.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela de seleção do arquivo txt a ser importado.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cRet - Diretori e arquivo selecionado.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FGetFile()

	Local cRet := Space(50)
	
	oDlg01 := MSDialog():New(000,000,100,500,STR0018,,,,,,,,,.T.)//"Selecionar arquivo"
	
		oGet01 := TGet():New(010,010,{|u| If(PCount()>0,cRet:=u,cRet)},oDlg01,215,10,,{||ValExtFile(cRet)},,,,,,.T.,,,,,,,,,,"cRet")
		oBtn01 := TBtnBmp2():New(017,458,025,028,"folder6","folder6",,,{|| FGetDir(oGet01)},oDlg01,STR0018,,.T.)//"Selecionar arquivo"
		
		oBtn02 := SButton():New(035,185,1,{|| oDlg01:End() }         ,oDlg01,.T.,,)
		oBtn03 := SButton():New(035,215,2,{|| cRet:="",oDlg01:End() },oDlg01,.T.,,)
	
	oDlg01:Activate(,,,.T.,,,)

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FGetDir  ³ Autor ³ Ivan Haponczuk      ³ Data ³ 09.06.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela para procurar e selecionar o arquivo nos diretorios   ³±±
±±³          ³ locais/servidor/unidades mapeadas.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oPar1 - Objeto TGet que ira receber o local e o arquivo    ³±±
±±³          ³         selecionado.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Buenos Aires Argentina - MSSQL                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FGetDir(oTGet)

	Local cDir := ""
	
	cDir := cGetFile(,STR0019,,,.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD+GETF_NETWORKDRIVE)//"Selecionar arquivo"
	If !Empty(cDir)
		oTGet:cText := cDir
		oTGet:Refresh()
	Endif
	oTGet:SetFocus()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ObtFile  ³ Autor ³ Laura Medina        ³ Data ³ 27/04/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Lee archivo (.txt) y coloca su contenido en tabla temporal ³±±
±±³          ³ TMP.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Provincia de Tucuman			                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ObtFile(cFile,cAlias)
Local nFor		:= 0
Local nHandle	:= 0
Local nX		:= 0
Local lRet 		:= .F.
Local lBandera  := .T.
Local dFechaAux := ctod("//") 
	
dbSelectArea(cAlias)
(cAlias)->(dbGoTop())	

nHandle := FT_FUse(cFile)

// Se hay error al abrir el archivo
	If  nHandle != -1  
		// Se posiciona en la primera línea
		FT_FGoTop()
		
		nFor := FT_FLastRec()
		
		ProcRegua(nFor)
		
		While !FT_FEOF()   
			nX++		
			nRecno 	:= FT_FRecno()   
			aLinea  := {}
			
			IncProc(STR0019 + str(nX))  //"Procesando registros..."   
			
			aLinea := Separa(FT_FREADLN(),_SEPARADOR)   
			
			If  Empty(aLinea) //Es una linea vacia
				FT_FSKIP() 
				Loop
			Endif 
			
			If !(Substr(aLinea[1],1,1) $ '0123456789') //NO es un registro valido
				FT_FSKIP() 
				Loop
			Endif 
			
	        If  lBandera //Solo valida una vez
				If (cAno+cMes) != (SubStr(aLinea[4],1,4) + SubStr(aLinea[4],5,2))
					MsgAlert(STR0025)
					Exit
				EndIf 
				dFchIni := CTOD("01/"+SubStr(aLinea[4],5,2)+"/"+SubStr(aLinea[4],1,4) )
				If cPadron == "1"
					dFchFin := CTOD(STR(F_UltDia(CTOD("01/"+SubStr(aLinea[4],5,2)+"/"+SubStr(aLinea[4],1,4) )))+"/"+SubStr(aLinea[4],5,2)+"/"+SubStr(aLinea[4],1,4))
				Elseif cPadron == "2"
					cMesIni = SubStr(aLinea[4],5,2)
					cMesFin := SubStr(aLinea[5],5,2)
					cMesFin := IIF(Len(cMesFin)=1,"0" + cMesFin, cMesFin)
					dFechaAux := CTOD(STR(F_UltDia(CTOD("01/"+cMesFin+"/"+SubStr(aLinea[4],1,4) )))+"/"+cMesFin+"/"+SubStr(aLinea[4],1,4))
					dFchFin := CTOD(STR(F_UltDia(CTOD("01/"+SubStr(aLinea[5],5,2)+"/"+SubStr(aLinea[5],1,4) )))+"/"+SubStr(aLinea[5],5,2)+"/"+SubStr(aLinea[5],1,4))
					/*If dFechaAux != dFchFin
						MsgAlert(STR0025)
						Exit
					EndIf*/ 
				EndIf
				lBandera := .F.
			Endif			
			If  !Empty(aLinea) 
				Reclock(cAlias,.T.)
				(cAlias)->TMP_CUIT		:= aLinea[1]
				(cAlias)->TMP_EXENTO   	:= Iif(Alltrim(aLinea[2])=="E","S","N")
				If cPadron == "1"
					(cAlias)->TMP_COEF		:= Alltrim(aLinea[3])
				Elseif cPadron == "2"
					(cAlias)->TMP_CONV		:= Iif(Alltrim(aLinea[3])=="CM","V","I")
				EndIf 	
				(cAlias)->(MsUnlock())			
				lRet := .T.							
			Endif
		      		 
			FT_FSKIP() // Salta a siguiente línea
		EndDo
		
		//Cerrar archivo
		FT_FUSE()
    Else
		MsgAlert(STR0016 + cFile + STR0017)	// El archivo XXX no puede abrirse.		
	EndIf
				
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ProcRegs ³ Autor ³ Laura Medina        ³ Data ³ 28/04/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela para procurar e selecionar o arquivo nos diretorios   ³±±
±±³          ³ locais/servidor/unidades mapeadas.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lCli = .T. si selecciono cliente                           ³±±
±±³          ³        .F. si es Proveedor                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Provincia de tucuman                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcRegs(lCli)

Local aArea		:= getArea()
Local cQuery	:= ""	
Local cSA		:= Iif(lCli,InitSqlName("SA1"),InitSqlName("SA2"))	 
Local cMsg		:= Iif(lCli,STR0020,STR0022)       
Local cPref		:= Iif(lCli,"A1","A2")
Local cTmp 	    := Criatrab(nil,.F.)                               
Local aTmp		:= {}
Local nReg		:= 0
Local nI		:= 0
Local cClave	:= ""
Local nCont     := 0 
	
// Seleccionar clientes que no esten bloqueados y cuyo CUIT no este vacio y sean registros que no 
// esten eliminados y para todas las filiales
		
cQuery := " SELECT " + cPref + "_COD ," 
cQuery +=		cPref + "_LOJA,"
cQuery +=		cPref + "_CGC,  "
cQuery +=		cPref + "_NOME, "
cQuery +=		cPref + "_FILIAL "
cQuery += " FROM "
cQuery +=		cSA + " S"+ cPref + " " 
cQuery += 	"WHERE "
cQuery += 		cPref + "_CGC <> ' ' AND "
cQuery += " D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY " + cPref + "_CGC "
	                                                                   
cQuery := ChangeQuery(cQuery)                    
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmp,.T.,.T.) 
            	
Count to nCont
(cTmp)->(dbGoTop())
        
ProcRegua(nCont) 

If cPadron == "1"
	While (cTmp)->(!eof())      //Clientes/Proveedores
		nI++
	   	IncProc(cMsg + str(nI))
	    
	   	cClave := (cTmp)->&(cPref+"_CGC")
	    	
	   	dbSelectArea("TMP")
	   	dbSetOrder(1)
	    	
	   	//  Se realiza la busqueda por CUIT en la tabla Temporal 
	   	/*If  (TMP->(dbSeek(cClave)) .And. lCli)  .Or. !lCli          //Para clients debe existir en el padrón, para proveedores no es necesario
	   		BuscaSFH(cTmp,lCli,"C")  
	   	Endif*/
	    If (TMP->(dbSeek(cClave)))
			BuscaSFH(cTmp,lCli,IiF(lCli,"C","P"))  
		EndIf
		
		If lExistEmp .and. !lCli  
			BuscaSFH(cTmp,lCli,"E")
		EndIf
		
	    (cTmp)->(dbSkip())	    
 	EndDo
Elseif cPadron == "2"
	lExistEmp := ProcEmp()
	While (cTmp)->(!eof())      //Clientes/Proveedores
		nI++
	   	IncProc(cMsg + str(nI))
	    
	   	cClave := (cTmp)->&(cPref+"_CGC")
	    	
	   	dbSelectArea("TMP")
	   	dbSetOrder(1)
	    	
	   	//  Se realiza la busqueda por CUIT en la tabla Temporal 
	   	If  (TMP->(dbSeek(cClave)))
	   		UPDSFH(cTmp,IiF(lCli,"C","P"),.T.)
				/*IF !lCli
					UPDSFH(cTmp,IiF(lCli,"C","P"),.T.)
				EndIF*/
		Else
			UPDSFH(cTmp,IiF(lCli,"C","P"),.F.)
			/*IF !lCli
				UPDSFH(cTmp,"E",.T.)
			EndIF*/
	   	Endif
	    
		IF !lCli
				UPDSFH(cTmp,"E",lExistEmp)
		EndIF
		
	    (cTmp)->(dbSkip())	    
 	EndDo
EndIf

(cTmp)->(dbCloseArea()) 
      
RestArea(aArea)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ BuscaSFH ³ Autor ³ Laura Medina        ³ Data ³ 28/04/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Busca y actualiza registros en SFH 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Tabla temp con los registros obtenidos de SA1/SA2 ³±±
±±³          ³ lCli   - Si .T. está procesando Clientes					  ³±±
±±³          ³ 			Si .F. está procesandoProveedores				  ³±±
±±³          ³ lExiste- Si .T. se encuentra CUIT de Cliente/Prov en 	  ³±±
±±³          ³ 			archivo ASCII 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Argentina 			                  			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BuscaSFH(cAlias,lCli,cOrigen)

Local aArea		:= getArea()
Local cQuery	:= ""	
Local cSFH		:= InitSqlName("SFH")
Local cTmp		:= criatrab(nil,.F.)                                
Local cPref		:= IIF(lCli,"A1","A2")
Local aTmp		:= {}
Local nReg		:= 0
Local j	   		:= 0
Local cPerAux	:= ""
Local aSFH      := {} 
	
//Seleccionar cliente o proveedor de SFH  
cQuery := "SELECT * "
cQuery += "FROM "
cQuery +=		cSFH + " SFH " 
cQuery += 	"WHERE " 
cQuery += 	"FH_FILIAL ='" + xFilial("SFH") + "' AND "//"FH_FILIAL ='" + (cAlias)->&(cPref+"_FILIAL") + "' AND " 	
If  lCli	
	cQuery +=  	"FH_CLIENTE='" + (cAlias)->A1_COD	  	+ "' AND "
	cQuery += 	"FH_LOJA   ='" + (cAlias)->A1_LOJA   	+ "' AND "
Else      
	cQuery +=  	"FH_FORNECE='" + (cAlias)->A2_COD		+ "' AND "
	cQuery += 	"FH_LOJA   ='" + (cAlias)->A2_LOJA   	+ "' AND "
EndIF
If cOrigen == "P"
	cQuery +=	"FH_IMPOSTO = 'IBR' AND "
Else
	cQuery +=	"FH_IMPOSTO = 'IB4' AND "
EndIf
cQuery += 	"FH_ZONFIS  = 'TU'  AND " 
cQuery += 	"FH_INIVIGE ='"+DTOS(dFchIni)+"' AND " 
		
cQuery +=	"D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY FH_FIMVIGE DESC"  
	
cQuery := ChangeQuery(cQuery)                    
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmp,.T.,.T.) 
 	 
Count to nCont
(cTmp)->(dbGoTop())
    
If  nCont > 0   //Actualizar registro
	While (cTmp)->(!EOF())  
		nReg := (cTmp)->R_E_C_N_O_ 
		SFH->(DBGOTO(nReg))
		If  SFH->(!EOF())
			Reclock("SFH",.F.)
			SFH->FH_TIPO 	:= "V"
			SFH->FH_PERCENT	:= Iif(Iif(cOrigen == "E",cExenSM0,TMP->TMP_EXENTO)=="S",100.00,SFH->FH_PERCENT)
			SFH->FH_ALIQ 		:= Round(VAL(Iif(cOrigen == "E",cCoefSM0,TMP->TMP_COEF))*100,2)
			SFH->FH_FIMVIGE 		:= dFchFin
			SFH->(MsUnlock())
			lAct := .T.
		EndIf 
		(cTmp)->(dbSkip())	  
	Enddo
ElseIf nCont == 0    //Insertar registro (No existe)
	Reclock("SFH",.T.)
	SFH->FH_FILIAL		:= xFilial("SFH")//(cAlias)->&(cPref+"_FILIAL")
	SFH->FH_AGENTE      := "N"
	If  lCli
		SFH->FH_CLIENTE	:= (cAlias)->A1_COD
	Else  //Es proveedor y el CUIT de la empresa (SM0_CGC) esta incluido en el padrón 
		SFH->FH_FORNECE	:= (cAlias)->A2_COD
	EndIf
	SFH->FH_LOJA	    := (cAlias)->&(cPref+"_LOJA")
	SFH->FH_NOME	    := (cAlias)->&(cPref+"_NOME")
	SFH->FH_TIPO		:= "V"
	SFH->FH_ZONFIS		:= "TU"
	If cOrigen == "P"
		SFH->FH_IMPOSTO		:= "IBR"
		SFH->FH_PERCIBI		:= "N"
		SFH->FH_APERIB		:= "N"
	Else 
		SFH->FH_IMPOSTO		:= "IB4"
		SFH->FH_PERCIBI		:= "S"
		SFH->FH_APERIB		:= "S"
	EndIf
	SFH->FH_ALIQ		:= Round(VAL(Iif(cOrigen == "E",cCoefSM0,TMP->TMP_COEF))*100,2)
	SFH->FH_PERCENT		:= Iif(Iif(cOrigen == "E",cExenSM0,TMP->TMP_EXENTO)=="S",100.00,0.00)
	SFH->FH_INIVIGE		:= dFchIni
	SFH->FH_FIMVIGE		:= dFchFin
	SFH->FH_ISENTO		:= "N"
	SFH->(MsUnlock())		  
	
	lAct := .T. 
Endif 
	
(cTmp)->(dbCloseArea())
	RestArea(aArea)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ProcEmp  ³ Autor ³ Laura Medina        ³ Data ³ 28/04/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Procesa para empresa.                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Provincia de Tucuman			                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcEmp()
	
Local lRet    := .F.
Local aArea	  := getArea()     

dbSelectArea("SM0")
dbSetOrder(1)
SM0->(dbgotop())
	
While SM0->(!EOF()) .and. !lRet //Se recorre SM0
	dbSelectArea("TMP")
	dbSetOrder(1)
	TMP->(dbSeek(AllTrim(SM0->M0_CGC)))//TMP->(dbSeek(Alltrim(SM0->M0_CGC))) //Se busca registro en tab temporal(TMP) por CIUT)
		
	If  Found() .and. !Empty(SM0->M0_CGC)//Si es encontrado el CUIT 			
		lRet     := 	.T.
		cExenSM0 := TMP->TMP_EXENTO //(S = Si, si el campo EXENTO = "E", si no N = No) 
		If cPadron == "1"
			cCoefSM0 := TMP->TMP_COEF
		Elseif cPadron == "2"
			cConvSM0 := TMP->TMP_CONV
		EndIf

	EndIF						
	SM0->(DbSkip())
EndDo
	
If  lRet
	dbSelectArea("CCO")
	CCO->(dbSetOrder(1))	
	If  CCO->(dbseek(XFILIAL("CCO")+"TU")) 
		If  cExenSM0 == "S"
			RecLock("CCO",.F.)
			CCO->CCO_TIPO:= "X"
			CCO->(MsUnlock())
		Else		
			RecLock("CCO",.F.)
			If cPadron == "1"
				CCO->CCO_TIPO:= "V"
			Elseif cPadron == "2"
				CCO->CCO_TIPO := cConvSM0
			EndIF
			CCO->(MsUnlock())		
		Endif   
		lAct := .T.
	EndIF
Else
	If cPadron == "2"
		dbSelectArea("CCO")
		CCO->(dbSetOrder(1))	
		If  CCO->(dbseek(XFILIAL("CCO")+"TU"))
				RecLock("CCO",.F.)
				CCO->CCO_TIPO:= "N"
				CCO->(MsUnlock())
		EndIf
	EndIf
Endif 
		
RestArea(aArea)

Return lRet




Static Function ValExtFile(cNomeFile)
	Local lRet := .T.
	Local cExt	:= Substr(cNomeFile,len(cNomeFile)-2)//Substr(cNomeFile,at(".",cNomeFile)+1)
	
	If Empty(UPPER(cNomeFile)) .or. !(cExt $"txt|TXT")
		MsgAlert(STR0026)
		lRet := .F.
	End If

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDSFH   ³ Autor ³ Raul Ortiz          ³ Data ³ 28/04/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Busca y actualiza registros en SFH 					 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Tabla temp con los registros obtenidos de SA1/SA2 ³±±
±±³          ³ cOrigen   - Si es C está procesando Clientes				 ³±±
±±³          ³ 			Si es P está procesandoProveedores			 ³±±
±±³          ³ 			Si es E está procesandoProveedores/Empresa     ³±±
±±³          ³ lExiste- Si .T. se encuentra CUIT de Cliente/Prov en 	  	 ³±±
±±³          ³ 			archivo ASCII 							 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Fiscal - Argentina 			                  		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
Static Function UPDSFH(cAlias, cOrigen, lExist)
Local aArea		:= getArea()
Local cQuery	    := ""	
Local cSA		:= Iif(cOrigen == "C",InitSqlName("SA1"),InitSqlName("SA2"))	 
Local cMsg		:= Iif(cOrigen == "C",STR0020,STR0022)       
Local cPref		:= Iif(cOrigen == "C","A1","A2")
Local cSFH		:= InitSqlName("SFH")
Local cTmp 	    := Criatrab(nil,.F.)                               
Local nI		:= 0
Local cClave	:= ""
Local nCont     := 0
Local nFin := 0
Local dFecAux := ctod("//") 

	nFin := IIF(!lExist, Val(cMesIni), Val(cMesFin))
	cQuery := "SELECT * "
	cQuery += "FROM "
	cQuery +=		cSFH + " SFH " 
	cQuery += 	"WHERE " 
	cQuery += 	"FH_FILIAL ='" + xFilial("SFH") + "' AND "//"FH_FILIAL ='" + (cAlias)->&(cPref+"_FILIAL") + "' AND " 	
	If  cOrigen == "C"	
		cQuery +=  	"FH_CLIENTE='" + (cAlias)->A1_COD	  	+ "' AND "
		cQuery += 	"FH_LOJA   ='" + (cAlias)->A1_LOJA   	+ "' AND "
	Else      
		cQuery +=  	"FH_FORNECE='" + (cAlias)->A2_COD		+ "' AND "
		cQuery += 	"FH_LOJA   ='" + (cAlias)->A2_LOJA   	+ "' AND "
	EndIF
	If cOrigen == "E" .or. cOrigen == "C"
		cQuery +=	"FH_IMPOSTO = 'IB4' AND "
	Else 
		cQuery +=	"FH_IMPOSTO = 'IBR' AND "
	EndIf
	cQuery += 	"FH_ZONFIS  = 'TU'  AND " 
	//cQuery += 	"FH_INIVIGE ='"+DTOS(dFchIni)+"' AND " 
			
	cQuery +=	"D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY FH_FIMVIGE DESC"  
		
	cQuery := ChangeQuery(cQuery)                    
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmp,.T.,.T.) 
		 
	Count to nCont
	(cTmp)->(dbGoTop())
		
	If  nCont > 0   //Actualizar registro
		If AllTrim((cTmp)->FH_FIMVIGE) == "" .or. dFchIni > STOD((cTmp)->FH_FIMVIGE )
			For nI := Val(cMesIni) To nFin
				dFecAux := CTOD("01"+"/"+IIF(Len(Alltrim(str(nI)))=1,"0" + Alltrim(str(nI)), Alltrim(str(nI)))+"/"+STR(YEAR(dFchIni)))
				Reclock("SFH",.T.)
					SFH->FH_FILIAL		:= xFilial("SFH")//(cAlias)->&(cPref+"_FILIAL")
					SFH->FH_AGENTE 		:= (cTmp)->FH_AGENTE
					If  cOrigen == "C"
						SFH->FH_CLIENTE	:= (cAlias)->A1_COD
					Else  
						SFH->FH_FORNECE	:= (cAlias)->A2_COD
					EndIf
					SFH->FH_LOJA	    	:= (cAlias)->&(cPref+"_LOJA")
					SFH->FH_NOME	    	:= (cAlias)->&(cPref+"_NOME")
					SFH->FH_TIPO			:= IIF(lExist,IIF(cOrigen == "E", cConvSM0, TMP->TMP_CONV),"N")
					SFH->FH_PERCIBI		:= Iif(lExist,"S","N")
					SFH->FH_ZONFIS		:= "TU"
					SFH->FH_IMPOSTO		:= IIF(cOrigen == "P","IBR","IB4")
					SFH->FH_ALIQ			:= IIF(AllTrim((cTmp)->FH_FIMVIGE)=="",(cTmp)->FH_ALIQ,0.00)//Round(VAL(Iif(lCli,TMP->TMP_COEF,cCoefSM0))*100,2)
					SFH->FH_PERCENT		:= IIf(lExist,IIf(IIf(cOrigen == "E",cExenSM0,TMP->TMP_EXENTO)=="S",100.00,0.00),0.00)
					SFH->FH_INIVIGE		:= IIF(!lExist,dFchIni,dFecAux)//dFchIni
					SFH->FH_FIMVIGE		:= IIF(!lExist,CTOD("//"),CTOD(STR(F_UltDia(dFecAux))+"/"+IIF(Len(Alltrim(str(nI)))=1,"0" + Alltrim(str(nI)), Alltrim(str(nI)))+"/"+STR(YEAR(dFchFin))))
					SFH->FH_ISENTO		:= "N"
					SFH->FH_APERIB		:= "S"
				SFH->(MsUnlock())
			Next			  
			lAct := .T. 
		EndIf
		If cOrigen == "C"  .and. lExist
			While (cTmp)->(!eof())
				If STOD((cTmp)->FH_FIMVIGE ) == dFchIni .and. TMP->TMP_EXENTO == "S"
					SFH->(DBGOTO((cTmp)->R_E_C_N_O_))
					Reclock("SFH",.F.)
						FH_PERCENT := 100
					SFH->(MsUnlock())
					lAct := .T. 
				EndIf
				(cTmp)->(dbSkip())
			EndDo
		EndIf
	ElseIf nCont == 0    //Insertar registro (No existe)
		If lExist
			For nI := Val(cMesIni) To nFin
				dFecAux := CTOD("01"+"/"+IIF(Len(Alltrim(str(nI)))=1,"0" + Alltrim(str(nI)), Alltrim(str(nI)))+"/"+STR(YEAR(dFchIni)))
				Reclock("SFH",.T.)
					SFH->FH_FILIAL		:= xFilial("SFH")//(cAlias)->&(cPref+"_FILIAL")
					SFH->FH_AGENTE := "N"
					If  cOrigen == "C"
						SFH->FH_CLIENTE	:= (cAlias)->A1_COD
					Else  //Es proveedor y el CUIT de la empresa (SM0_CGC) esta incluido en el padrón 
						SFH->FH_FORNECE	:= (cAlias)->A2_COD
					EndIf
					SFH->FH_LOJA	    	:= (cAlias)->&(cPref+"_LOJA")
					SFH->FH_NOME	    	:= (cAlias)->&(cPref+"_NOME")
					SFH->FH_TIPO			:= IIF(cOrigen == "E", cConvSM0, TMP->TMP_CONV)
					SFH->FH_PERCIBI		:= "S"
					SFH->FH_ZONFIS		:= "TU"
					SFH->FH_IMPOSTO		:= IIF(cOrigen == "P","IBR","IB4")
					SFH->FH_ALIQ			:= 0
					SFH->FH_PERCENT		:= IIf(IIf(cOrigen == "E",cExenSM0,TMP->TMP_EXENTO)=="S",100.00,0.00)
					SFH->FH_INIVIGE		:= dFecAux
					SFH->FH_FIMVIGE		:= CTOD(STR(F_UltDia(dFecAux))+"/"+IIF(Len(Alltrim(str(nI)))=1,"0" + Alltrim(str(nI)), Alltrim(str(nI)))+"/"+STR(YEAR(dFchFin)))
					SFH->FH_ISENTO		:= "N"
					SFH->FH_APERIB		:= "S"
				SFH->(MsUnlock())	
			Next		  
			lAct := .T. 
		EndIf
	Endif 
		
	(cTmp)->(dbCloseArea())
	RestArea(aArea)

Return