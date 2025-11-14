#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch"                                   
#DEFINE newLine Chr(10)+Chr(13)

/////////////////////////////////////////////////////////////////////////////
//PESTAÑA DE NUEVAS CLAVES ASIGNADAS

User Function LoadTrans(oWzdFld,nPestana)
Local oCbRelMap
Local cCbRelMap
Local aCbRelMap  := {}

Local oCbSelMap
Local cCbSelMap
Local aCbSelMap  := {"**** TODAS LAS CLAVES ****"}
Local cTabla :=""
Local cCampo :=""
Local aTraTmp:= {}         
Local cTabDef:=""
Local cCamBus:=Space(30)


	u_MHPLdTbc(@aCbRelMap,@aCbSelMap)
	IF Len(aCbRelMap)>0
		cTabDef:= aCbRelMap[1]
	EndIF
	
	u_MHPHeadTab("YZD",@aHeadTra)                               	
	u_MHPLdYZD(cTabDef,@aTraTmp)

	@004,002 SAY "Paso 3. Claves transformadas... En esta sección se transforman las claves de HRP a nuevas claves que serán almacenadas en prothues. " SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]			
	@012,002 SAY "Presione el botón de 'Transformar claves' para iniciar el proceso..."   	 SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]			
	

	@ 032, 006 SAY "Ver las claves de ...:"  SIZE  65, 8 PIXEL OF oWzdFld:aDialogs[nPestana]
	@ 030, 060 COMBOBOX oCbRelMap VAR cCbRelMap ITEMS aCbRelMap SIZE 140,10 PIXEL OF oWzdFld:aDialogs[nPestana]   ;
				ON CHANGE  (MHPSepCbTC(cCbRelMap,@cTabla,@cCampo), u_MHPCValTra(cTabla,cCampo) ,cCamBus:=Space(30) )
                                                                                            
	@ 032, 227 SAY "Clave HRP:"  SIZE  65, 8 PIXEL OF oWzdFld:aDialogs[nPestana]
	@ 030, 257 MSGET cCamBus PICTURE "@!"    SIZE 100,09 PIXEL OF oWzdFld:aDialogs[nPestana]

	@ 030, 357 BUTTON "Buscar" SIZE 30,11 PIXEL ACTION {|| MHPBCveHRP(cCamBus)} OF oWzdFld:aDialogs[nPestana]		

	//Carga el Grid 
	oDGTRAN	:= MsNewGetDados():New(	045,006,210,388,GD_UPDATE,;
	           "U_MHPVLTRA()","","AllwaysTrue",,0,NIL,NIL,NIL,NIL,oWzdFld:aDialogs[nPestana],aHeadTra,aTraTmp)	
	           
	@ 220, 100 SAY "Transformar las claves ...:"  SIZE  65, 8 PIXEL OF oWzdFld:aDialogs[nPestana]
	@ 218, 166 COMBOBOX oCbSelMap VAR cCbSelMap ITEMS aCbSelMap SIZE 140,10 PIXEL OF oWzdFld:aDialogs[nPestana]
	


	@ 216, 320 BUTTON "Transformar claves" SIZE 68,14 PIXEL ;
	ACTION {|| MHPSepCbTC(cCbSelMap,@cTabla,@cCampo), MHPLanTrans(cTabla,cCampo),MHPSepCbTC(cCbRelMap,@cTabla,@cCampo),u_MHPLdTraDts(cTabla,cCampo) , cCamBus:=Space(30) }  ;
	OF oWzdFld:aDialogs[nPestana]		
	
	
	//@ 216, 10 BUTTON "Probar func" SIZE 68,14 PIXEL 	ACTION {|| u_MHPerMap(1,1,"2007002")}  	OF oWzdFld:aDialogs[nPestana]		
Return .T.
                    
            

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPTabHRP   Autor  ³ Román Díaz     ³ Data ³	10-03-07      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrae los nombres de las tablas a migrar                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPLdTbc(aCbRelMap,aCbSelMap)
Local nPosTAB := GdFieldpos("YZC_TABHRP",aHeadMAP)      
Local nPosCAM := GdFieldpos("YZC_CAMHRP",aHeadMAP)
Local nI      := 0 	
 
	
	aCbSelMap := {"**** TODAS LAS CLAVES ****"}  
	aCbRelMap := {}
	For nI :=  1 to Len(aMapeo)          
		nPos := aScan(aProp,{|x| AllTrim(x[2])==AllTrim(aMapeo[nI,nPosCAM])})		
		cDesc:= AllTrim(aMapeo[nI,nPosCAM])
        IF nPos>0 
        	cDesc := aProp[nPos,6]
        EndIF    
        cTabCam := aMapeo[nI,nPosTAB]+'+'+aMapeo[nI,nPosCAM]+'......'+cDesc 
        IF aScan(aCbRelMap,cTabCam)<=0
			aAdd(aCbRelMap, cTabCam)		                                    
		EndIF
		IF aScan(aCbSelMap,cTabCam)<=0
			aAdd(aCbSelMap, cTabCam)
		EndIf
	Next

Return .T.                                              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSepCbTC   Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrae del combo la table y campo                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                    
Static Function MHPSepCbTC(cCombo,cTabla,cCampo)
Local aCont := 0

	IF Empty(cCombo)
		Return .T.
	EndIF

	aCont:= u_MHPSplit(cCombo,"+")
	                                    
	cTabla := AllTrim(aCont[1])
	cCampo := ""
	IF Len(aCont)<=1
		Return .T.		
	EndIF
	cCampo := AllTrim(SubStr(aCont[2],1,10))

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPTabHRP   Autor  ³ Román Díaz     ³ Data ³	10-03-07      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrae los nombres de las tablas a migrar                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPLdYZD(cTabDef,aTraTmp)
	IF lFncMotor	                                                                                          
		ConOut("Espere, cargando claves transformadas de hrp a protheus...")
		MHPLoadInf(cTabDef,@aTraTmp)
	Else
		MsgRun("Espere, cargando claves transformadas de hrp a protheus...",,{||MHPLoadInf(cTabDef,@aTraTmp)})
	EndIF
Return .T.                                                                          


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLoadInf ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrae la información de las claves transformadas           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
   
Static Function MHPLoadInf(cTabDef,aTraTmp)
Local cTabTmp := CriaTrab(Nil,.F.)
Local cUsuAct := Substr(cUsuario,7,15)
Local cQuery  := ""
Local nRows   := 0                   
Local nCols   := 0
Local nI      := 0                                                      
Local nPos    := 0
Local cAliTab := "YZD"
Local nPosTab := GdFieldpos("YZD_TABHRP",aHeadTra)
Local nPosCam := GdFieldpos("YZD_CAMHRP",aHeadTra)
Local nPosCve := GdFieldpos("YZD_CVEHRP",aHeadTra)
Local nPosDes := GdFieldpos("YZD_DESCVE",aHeadTra)
Local nPosNew := GdFieldpos("YZD_CVEMAP",aHeadTra)

	//dbSelectArea(cAliTab)
	
	cQuery := " SELECT * FROM " + RetSqlName(cAliTab) 
	cQuery += " WHERE YZD_FILIAL  = '" + xfilial(cAliTab) + "'"
	cQuery += "   AND D_E_L_E_T_  = ' '  "
	cQuery += " ORDER BY YZD_TABHRP,YZD_CAMHRP,YZD_CVEHRP"

	cTabTmp:= U_MHPQuery(cQuery)
                
	aTraTmp := {}
	aTrans  := {}                                
	nCols:= Len( aHeadTra ) + 1 
	Do While !(cTabTmp)->(eof())
		nRows := nRows + 1
		aAdd( 	aTrans, Array( nCols ))
		
		For nI := 1 To Len( aHeadTra )
			If aHeadTra[nI,10] == "V" 		 
				IF aTrans[nRows,nI] == Nil
				   aTrans[nRows,nI] := CriaVar( aHeadTra[nI,2], .T. )
				EndIF
			Else
				aTrans[nRows,nI] := FieldGet( FieldPos( aHeadTra[nI,2] ) )
			Endif
		Next nI
		
		aTrans[ nRows, nCols ] := .F.		
		
		IF SubStr(AllTrim(cTabDef),1,8) == AllTrim(aTrans[nRows][nPosTab])
			aAdd(aTraTmp, aTrans[nRows])
		EndIF
		
		(cTabTmp)->(DBSKIP())     

	EndDo                                 
	(cTabTmp)->( dbCloseArea() )
          


	//u_MHPDebug("Tabla cargada:" + cAliTab)

Return .T.           



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPVLTRA  Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida la información de un renglon en el grid              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                    
User Function MHPVLTRA()
Local nPTab := GdFieldpos("YZD_TABHRP",aHeadTra)
Local nPCam := GdFieldpos("YZD_CAMHRP",aHeadTra)
Local nPCve := GdFieldpos("YZD_CVEMAP",aHeadTra)                                            
Local cTabHRP:= oDGTRAN:aCols[oDGTRAN:nAt][nPTab]
Local cCamHRP:= oDGTRAN:aCols[oDGTRAN:nAt][nPCam]
Local cCveChr:= oDGTRAN:aCols[oDGTRAN:nAt][nPCve]       
Local lEsTbAlf:= ("TT."$cTabHRP) .Or. ("NMLOPERI"$cTabHRP)
Local lRet := .F.	
Local nI   := 1
Local nPos := 1
       
	//MsgInfo("Tabla:"+cTabHRP+" Cam:"+cCamHRP+" Cve:"+cCveChr)
	

                                                                                                                                                    
	IF Empty(cCveChr)
		//MsgInfo("La clave no puede ser vacia!","Validación")
		Return .T.
	EndIF
	
	IF lEsTbAlf
		Return .T.
	EndIF
	For nI :=  1 to 3
		nPos := aScan(oDGTRAN:aCols,{|x| AllTrim(x[nPTab]) + AllTrim(x[nPCam] + AllTrim(x[nPCve]) )== AllTrim(cTabHRP) + AllTrim(cCamHRP) + AllTrim(cCveChr)},nPos)
		IF nPos <> oDGTRAN:nAt	.Or. nPos<=0
			Exit
		EndIF
		nPos := nPos+1
	NExt
	                   
	IF nPos>0
		MsgInfo("La clave '"+Alltrim(cCveChr)+"' ya está asignada, seleccione otra!!","Validación")
	EndIF
Return nPos<=0


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLanTrans  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función encargada transformal las claves                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
       
Static Function MHPLanTrans(cTabla,cCampo) 
Private oProcess                                       


	oProcess := MsNewProcess():New({|lEnd| MHPTranCves(cTabla,cCampo,oProcess)},"Procesando","Leyendo información espere...",.T.)
	oProcess:Activate()
	
	MsgInfo("El proceso de transformación de claves ha concluido " ,"Proceso terminado")	

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPTranCves  Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función que transforma la clave de hrp a protheus           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                            
Static Function MHPTranCves(cTabla,cCampo,oProcess)   
Local nPTab := GdFieldpos("YZD_TABHRP",aHeadTra)
Local nPCam := GdFieldpos("YZD_CAMHRP",aHeadTra)
Local nPos  := 0
Local nPosTAB := GdFieldpos("YZC_TABHRP",aHeadMAP)      
Local nPosCAM := GdFieldpos("YZC_CAMHRP",aHeadMAP)
Local nPosDEH := GdFieldpos("YZC_DESCAH",aHeadMAP)
Local nPosTIH := GdFieldpos("YZC_TIPDAH",aHeadMAP)
Local nPosTIP := GdFieldpos("YZC_TIPDAP",aHeadMAP)
Local nPosTCA := GdFieldpos("YZC_TAMCAP",aHeadMAP)
Local nPosTDC := GdFieldpos("YZC_TAMDEC",aHeadMAP)
Local nPosFUN := GdFieldpos("YZC_FUNUSU",aHeadMAP)
Local nPosCDS := GdFieldpos("YZC_CAMDES",aHeadMAP)
Local cTabHRP := ""
Local cCamHRP := ""
Local cTipDAT := ""
Local cNewTDT := ""                  
Local nTamCam := 0
Local nTamDec := 0
Local cFunUSu := ""
Local cCamDSC := ""
Local nI      := 0
Local nJ      := 0
	
	IF Len(oDGMAPE:aCols)<=0
		MsgAlert("No hay información en claves a mapear","Mapeo de claves")
		Return .T.
	EndIF                       
	                                          
	IF SubStr(cTabla,1,1)=="*"
		oProcess:SetRegua1(Len(oDGMAPE:aCols))         
		aTrans := {}
	Else
		oProcess:SetRegua1(1)		
	EndIF                                                                                       
	

    
	For nI := 1 to Len(oDGMAPE:aCols)    
		If oProcess:lEnd
			Exit
		Endif
		
		cTabHRP := oDGMAPE:aCols[nI,nPosTAB]
	  	cCamHRP := oDGMAPE:aCols[nI,nPosCAM]
	  	cTipDAT := oDGMAPE:aCols[nI,nPosTIH]
	  	cNewTDT := oDGMAPE:aCols[nI,nPosTIP]
	  	nTamCam := oDGMAPE:aCols[nI,nPosTCA]
	  	cFunUSu := "" //oDGMAPE:aCols[nI,nPosFUN]
	  	cCamDSC := oDGMAPE:aCols[nI,nPosCDS]	  	
	  	
	  	IF (AllTrim(cTabla) == AllTrim(cTabHRP) .And. AllTrim(cCampo) == AllTrim(cCamHRP)) .Or. SubStr(cTabla,1,1)=="*"
		  	oProcess:IncRegua1("Procesando " + AllTrim(Str(nI)) + " de " + AllTrim(Str(Len(oDGMAPE:aCols))) + "... " + AllTrim(cTabHRP)+ "."+AllTrim(cCamHRP))
		  	               
		  	u_MHPEliDatTras(cTabHRP,cCamHRP)
		  	MHPCalVal(cTabHRP,cCamHRP,cTipDAT,cNewTDT,nTamCam,nTamDec,cFunUSu,cCamDSC,oProcess)
	  	EndIF
	Next
		

//	oDGTRAN:aCols:= aTrans
//	oDGTRAN:Refresh()	
Return .T.                


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCalVal  Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función que calcula los valores a las claves                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                            
Static Function MHPCalVal(cTabHRP,cCamHRP,cTipDAT,cNewTDT,nTamCam,nTamDec,cFunUSu,cCamDSC,oProcess)
Local cTabTmp    
Local cTab
Local vValor
Local cDesVal := ""
Local cValor  := "" 
Local cNewCve := "" 
Local lNewCve := .F.
Local nI      := 0 
Local nRegTot := 0
Local nRegPro := 0    
Local cCveChar:=""                      
Local lEsPeri := ("NMLOPERI"$cTabHRP) 
Local lEsPues := ("NMCOPUES"$cTabHRP) 
Local lEsDeps := ("NMCODEPS"$cTabHRP)   
Local lEsCCos := ("NMLOCENC"$cTabHRP)   
Local lEsTabNu:= ("NMLOTANU"$cTabHRP)  
Local lEsNomi := ("NMLONOMI"$cTabHRP)  
Local lEsTbAlf:= ("TT."$cTabHRP)
Local lEsMnemo:= ("NMLOMNEM"$cTabHRP)   
Local lEsForm := ("NMLOENFM"$cTabHRP)   
Local nNumCta := 0
Local bSepara := .T.
Local nPTab   := GdFieldpos("YZD_TABHRP",aHeadTra)
Local nPCam   := GdFieldpos("YZD_CAMHRP",aHeadTra)
Local nPCve   := GdFieldpos("YZD_CVEMAP",aHeadTra)
Local lMapAll := .F.        
Local cCveOld := "0"    
Local cTipConv:=cTipDAT
Local cBD     := u_MHPVPar("PAR010")
Local nNumPag := 0
Local cPerAnt := "-"
Local nNumPER := 0
Local cProAnt := -1

	IF lEsMnemo
		bSepara:= AllTrim(u_MHPVPar("PAR020")) == "S"
	EndIF     
	IF lEsPues
		lMapAll:= AllTrim(u_MHPVPar("PAR030")) == "S"  
		cTipConv:= Replace(cTipDAT,"Char","Num")
	EndIF 
	IF lEsDeps
		lMapAll:= AllTrim(u_MHPVPar("PAR031")) == "S"
		cTipConv:= Replace(cTipDAT,"Char","Num")
	EndIF 	
	IF lEsCCos
		lMapAll:= AllTrim(u_MHPVPar("PAR032")) == "S"
	EndIF 	
	IF lEsNomi
		lMapAll:= AllTrim(u_MHPVPar("PAR033")) == "S"
	EndIF 	
	IF lEsForm
		lMapAll:= AllTrim(u_MHPVPar("PAR034")) == "S"
	EndIF 	
	
	IF lEsTbAlf
		cTabTmp:= U_MHPQuery("SELECT Count(" + cCamHRP +") as CUANTOS FROM glcopams Where pam_keypar = '" + Alltrim(SubStr(cTabHRP,4,6)) + "'","HRP")
	Else
		IF !u_MHPExisTC(cTabHRP,cCamHRP)
			MsgAlert("No existe la tabla " + cTabHRP + " o el campo " + cCamHRP ,"Transformación de claves")
			Return .F.
		EndIF
	
		IF !u_MHPExisTC(cTabHRP,cCamDSC)
			MsgAlert("No existe la tabla " + cTabHRP + " o el campo " + cCamDSC ,"Transformación de claves")
			Return .F.
		EndIF
		
		cTabTmp:= U_MHPQuery("SELECT Count(" + cCamHRP +") as CUANTOS FROM " + cTabHRP,"HRP")
	EndIF       

	IF (cTabTmp)->(eof())      
		oProcess:SetRegua2(nRegTot)
		(cTabTmp)->( dbCloseArea() )
		Return .T.
	EndIF
	
	nRegTot := (cTabTmp)->CUANTOS
	(cTabTmp)->( dbCloseArea() )
	
	oProcess:SetRegua2(nRegTot)
	
	IF nRegTot<=0
		 Return .T.
	EndIF

	u_MHPDebug("Mapeando " + cTabHRP + "."+cCamHRP )
	IF lEsTbAlf
		cTabTmp:= U_MHPQuery("SELECT " + cCamHRP +","+ cCamDSC + ",PAM_FOLINI FROM glcopams Where pam_keypar = '" + SubStr(cTabHRP,4,6) + "' ORDER BY " + cCamHRP,"HRP")
	ElseIF lEsPeri                                
		cCamHRP := "PER_KEYPER"
		cCamDSC := "PER_DESPER"		
		IF "ORA"$Upper(cBD)
			cTabTmp:= U_MHPQuery("SELECT TO_CHAR(per_keypro) ||  '-'  ||  TO_CHAR(per_keynom)   ||  '-'  ||  per_keyper,'P:' || TO_CHAR(per_keypro) ||  ' N:'  ||  TO_CHAR(per_keynom)  ||  ' ' || per_keyper  ||  '...'   || TO_CHAR(per_fecini,'dd/MM/yy')  ||  ' al '  ||  TO_CHAR(per_fecfin,'dd/MM/yy'),SubString(PER_KEYPER,1,4) PER_ANIOPE,PER_NUMMES  FROM nmloperi  ORDER BY per_keypro,per_keynom,SubString(PER_KEYPER,1,4),PER_NUMMES ,per_keyper","HRP")			
		ElseIF "INF"$Upper(cBD)                                                                                                                                                             
			cTabTmp:= U_MHPQuery("SELECT per_keypro ||  '-'  ||  per_keynom   ||  '-'  ||  as "+ cCamHRP+",'P:' || per_keypro || ' N:' || per_keynom ||  ' ' || per_keyper  ||  '...'   || substr(per_fecini || ' ',4,2) || '/' || substr(per_fecini || ' ',1,2) || '/' ||  substr(per_fecini || ' ',9,2) || ' al '  ||  substr(per_fecfin || ' ',4,2) || substr(per_fecfin || ' ',1,2) || '/' ||  substr(per_fecfin || ' ',9,2) as "+cCamDSC+",SubString(PER_KEYPER,1,4) PER_ANIOPE,PER_NUMMES  FROM nmloperi  ORDER BY per_keypro,per_keynom,SubString(PER_KEYPER,1,4),PER_NUMMES ,per_keyper","HRP")					
		Else
			cTabTmp:= U_MHPQuery("SELECT convert(varchar(5),per_keypro)+ '-' + convert(varchar(5),per_keynom)  + '-' + per_keyper as  " + cCamHRP +",'P:'+ convert(varchar(5),per_keypro) + ' N:' + convert(varchar(5),per_keynom) + '...'+per_keyper + ' '  + convert(char(10),per_fecini,103) + ' al ' + convert(char(10),per_fecfin,103) as "+cCamDSC+ ",convert(char(8),PER_FECINI,112) as PER_FECINI,SubString(PER_KEYPER,1,4) PER_ANIOPE,PER_NUMMES  FROM nmloperi  ORDER BY per_keypro,per_keynom,SubString(PER_KEYPER,1,4),PER_NUMMES ,per_keyper","HRP")			
		EndIF
	Else
	

		cTabTmp:= U_MHPQuery("SELECT " + cCamHRP +","+ cCamDSC + " as _DESC FROM " + cTabHRP + " ORDER BY " + cCamHRP,"HRP")
		cCamDSC := "_DESC"


	EndIF
        

	
	
	cNewCve:= "0"               
	Do While !(cTabTmp)->(eof())
	    If oProcess:lEnd
	        Exit
    	Endif  
		++nRegPro
		oProcess:IncRegua2("Procesando ... "+ AllTrim(Str(nRegPro)) +" de " + AllTrim(Str(nRegTot)))			
    	

		vValor := (cTabTmp)->&(cCamHRP)
		vDesVal:= (cTabTmp)->&(cCamDSC)

		IF ValType(vValor)=="N"
			cValor := AllTrim(Str(vValor))
		Else
			//cValor := upper(AllTrim(vValor))
			cValor := AllTrim(vValor)
		EndIF  
		IF ValType(vDesVal)=="N"
			cDesVal := AllTrim(Str(vDesVal))
		Else
			cDesVal := AllTrim(vDesVal)
		EndIF  		
		    
		
		
		IF lEsTbAlf
			MHPAddTrans(cTabHRP,cCamHRP,cValor,cDesVal,(cTabTmp)->&("PAM_FOLINI")) //Space(nTamCam))
		ElseIF lEsPeri
			nNumPER := (cTabTmp)->PER_NUMMES
			nNumPER := iif(nNumPER<=0,1,iif(nNumPER>=12,12,nNumPER))
			nNumPER := strzero(nNumPER,2)
			
			IF cPerAnt <> AllTrim((cTabTmp)->PER_ANIOPE) + nNumPER  .OR. cProAnt <> (cTabTmp)->PER_KEYPRO
				cPerAnt := AllTrim((cTabTmp)->PER_ANIOPE) + nNumPER      
				cProAnt := (cTabTmp)->PER_KEYPRO
				nNumPag := 1
			EndIF
			cNewCve := AllTrim((cTabTmp)->PER_ANIOPE) + nNumPER+'-'+StrZero(nNumPag,2)
			nNumPag := nNumPag + 1
			MHPAddTrans(cTabHRP,cCamHRP,cValor,cDesVal,cNewCve)			
		ElseIF lEsTabNu
			//FUNCIONALIDAD CUANDO ES TABLAS NUMERICAS
			cNewCve := cValor	  				
			cNewCve := "U"+Right("000"+cNewCve,3)
			FOR nI  := 90 To 65 Step -1
				
				IF 	aScan(aTrans,{|x| AllTrim(x[nPTab]) + AllTrim(x[nPCam] + AllTrim(x[nPCve]) )== AllTrim(cTabHRP) + AllTrim(cCamHRP) + AllTrim(cNewCve)})<=0
					Exit 
				EndIF
				
				cNewCve := "U"+Chr(nI) + SubStr(Right("000"+cValor,3),2)
			Next
			MHPAddTrans(cTabHRP,cCamHRP,cValor,cDesVal,cNewCve)
		ElseIF lEsMnemo                          
			//FUNCIONALIDAD CUANDO ES MNEMONICOS
			lNewCve := .F.			    
			cNewCve := cValor

			IF "-"$cValor
				lNewCve := .T.            
				cNewCve := Replace(cValor,"-","_")
			ElseIF Len(cValor)>nTamCam  
				lNewCve := .T.            			
			EndIF      
			IF lNewCve
				cNewCve := MHPSigMnem(cNewCve,nTamCam,bSepara)								
				FOR nI  := 1 To 100  
					IF 	aScan(aTrans,{|x| AllTrim(x[nPTab]) + AllTrim(x[nPCam] + AllTrim(x[nPCve]) )== AllTrim(cTabHRP) + AllTrim(cCamHRP) + AllTrim(cNewCve)})<=0
						cTab     := U_MHPQuery("SELECT Count("+cCamHRP+") as CUENTA FROM " + cTabHRP + " WHERE " + cCamHRP + " = '" + cNewCve + "'","HRP")
						IF (cTabTmp)->(eof())     
							(cTab)->( dbCloseArea() ) 	
							Exit 
						EndIF    						
						nNumCta  := (cTab)->CUENTA
						(cTab)->( dbCloseArea() ) 
						IF nNumCta <=0  
							Exit 
						EndIF    
					EndIF
					cNewCve := SubStr(cNewCve,1,Len(cNewCve)-Len(AllTrim(Str(nI)))) + AllTrim(Str(nI))
				Next                              
				MHPAddTrans(cTabHRP,cCamHRP,cValor,cDesVal,cNewCve)
			EndIF	

		ElseIF Len(cValor)>nTamCam  .Or. lMapAll			 
			//FUNCIONALIDAD CUANDO TRANSFORMACIÓN ESTANDAR

	    	IF lMapAll .And. Len(cValor)<=nTamCam
   			    cCveOld  := cNewCve
   			EndIF
			
			if upper(AllTrim(cValor))=="REF"
				cValor:=cValor + " "
			EndIF
			
			lNewCve := .F.
			For nI := 1 To Val(SubStr("99999999999999999999999999",1,nTamCam))
			    If oProcess:lEnd
			        Exit
		    	Endif  
		    	IF lMapAll .And. Len(cValor)<=nTamCam .And. nI==1
		    		cNewCve  := cValor
		    	Else	
			    	cNewCve  := MHPSigCve(cNewCve,cTipConv)
   	   			    cCveOld  := cNewCve
		    	EndIF
				cCveChar := upper(u_MHPRellC(cNewCve,"0",nTamCam))
  			    cNewCve := cCveOld
  			    

				IF 	(aScan(aTrans,{|x| AllTrim(x[nPTab]) + AllTrim(x[nPCam] + AllTrim(x[nPCve]) )== AllTrim(cTabHRP) + AllTrim(cCamHRP) + AllTrim(cCveChar)})<=0)
					

				
					if SubStr(cTipDAT,1,1)=="N"
						cTab     := U_MHPQuery("SELECT Count("+cCamHRP+") as CUENTA FROM " + cTabHRP + " WHERE " + cCamHRP + " = " + cCveChar,"HRP")
					Else                                                                                                                                                                                 
						cTab     := U_MHPQuery("SELECT Count("+cCamHRP+") as CUENTA FROM " + cTabHRP + " WHERE Upper(" + cCamHRP + ") = '"+cCveChar+"'","HRP")
					EndIF
					IF (cTabTmp)->(eof())
						(cTab)->( dbCloseArea() )				
						lNewCve := .T.
						Exit 
					EndIF
					nNumCta  := (cTab)->CUENTA
					(cTab)->( dbCloseArea() )	  
					IF lMapAll
						IF nNumCta <= 1
							lNewCve := .T.
							Exit 
						EndIF 
					Else			
						IF nNumCta <= 0  
							lNewCve := .T.
							Exit 
						EndIF 
					EndIF
				EndIF
			Next                  
			u_MHPDebug("Clave a mapear " + cValor + " nuevo tamaño " + AllTrim(Str(nTamCam))+ " Nueva clave:"+cCveChar+" Act:"+ cNewCve +"Ant:"+cCveOld)
			IF lNewCve
				MHPAddTrans(cTabHRP,cCamHRP,cValor,cDesVal,cCveChar)
			EndIF                  


		EndIF

            
		
		(cTabTmp)->(DBSKIP())     
	End                 
	(cTabTmp)->( dbCloseArea() )


	oProcess:IncRegua2("Procesando ... "+ AllTrim(Str(nRegTot)) +" de " + AllTrim(Str(nRegTot)))			
	


Return .T.                      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSigMnem  Autor  ³ Román Díaz           ³ Data ³10-03-07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Genera el siguiente mnemonico disponible                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/            
Static Function MHPSigMnem(cNemIni,nTamano,bSepara)
Local nPos  :=0
Local aLetras := {}
Local nPosAnt :=0
Local nNumEle :=0
Local nTotLet :=0
Local nI      :=0
Local cNemTmp := ""
    
                         
    IF !bSepara
	   	cNemTmp:= AllTrim(Replace(cNemIni,"_",""))
	   	IF Len(cNemTmp)<=nTamano
			Return cNemTmp
	   	EndIF
	EndIF
                       
	IF Len(cNemIni)<=nTamano
	    IF !bSepara
	    	cNemIni:= Replace(cNemIni,"_","")
    	EndIF
		Return cNemIni
	EndIF            
	
	
    
    If "_"$cNemIni
        nPos := At("_",cNemIni)
        While nPos > 0
			aAdd(aLetras,SubStr(cNemIni, nPosAnt + 1, nPos - 1))
            cNemIni := SubStr(cNemIni, nPos + 1,Len(cNemIni))
            nPos := At("_",cNemIni)
        End                                                                                   
        
    End If

    aAdd(aLetras,cNemIni)
    nNumEle :=Len(aLetras)
    
    nTotLet := Int(((nTamano - nNumEle) / nNumEle) + 1)

    nTotLet := If (!bSepara,nTotLet + 1,nTotLet)
    
    
    cNemIni := ""
    For nI = 1 To nNumEle
        cNemIni := cNemIni + SubStr(aLetras[nI], 1, nTotLet)
        If (nNumEle > 1 .And. bSepara)
            cNemIni := cNemIni + "_"
        End If                        
        If (nI== 1 .And. !bSepara )
        	nNumEle := nNumEle - 1
        End IF
    Next
    
    If nNumEle > 1 
        cNemIni := SubStr(cNemIni, 1, Len(cNemIni) - 1)
    End If
    cNemIni := SubStr(cNemIni, 1, nTamano)
	
Return AllTrim(cNemIni)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPEliDatTras  Autor  ³ Román Díaz        ³ Data ³10-03-07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función que elimina valores del aTRans                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/            
User Function MHPEliDatTras(cTabla,cCampo)
Local nPos  := 0                                                               
Local aTab  := {}                                
Local nPTab := GdFieldpos("YZD_TABHRP",aHeadTra)
Local nPCam := GdFieldpos("YZD_CAMHRP",aHeadTra)
                                  
	IF Empty(cTabla)
		Return .T.
	EndIF
	IF SubStr(cTabla,1,1)=="*"
		aTrans := {}       
		Return .T.
	EndIF

	                    
	IF len(aTrans)<=0
		aTrans := {}  
		//oDGTRAN:aCols := {}		
		Return .T.
	EndIF         
	
	nPos := aScan(aTrans,{|x| AllTrim(x[nPTab]) + AllTrim(x[nPCam])== AllTrim(cTabla) + AllTrim(cCampo)   })		
	              
	IF nPos>0                                                                                                      
		nJ := nPos 
		While AllTrim(cTabla) == AllTrim(aTrans[nJ,nPTab]) .And. AllTrim(cCampo) == AllTrim(aTrans[nJ,nPCam])
			aDel(aTrans,nJ)                 
			aSize(aTrans,Len(aTrans)-1)
			IF Len(aTrans)<=0 .Or.  Len(aTrans)<nJ
				exit 
			EndIF                      
			
		End
	EndIF
	
	IF Len(aTrans)<=0
		aTrans := {}             	
		//oDGTRAN:aCols := {}		
	EndIF

Return .T.
                
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCopiGDTra  Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función que copia el contenido del grid al array base       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/      
                       
USer Function MHPCopiGDTra()          
Local nPTab := GdFieldpos("YZD_TABHRP",aHeadTra)
Local nPCam := GdFieldpos("YZD_CAMHRP",aHeadTra)
Local cTabAnt:=""
Local cCamAnt:=""            
Local nI := 0
              
	IF Len(oDGTRAN:aCols)>0
		cTabAnt :=oDGTRAN:aCols[1,nPTab]
		cCamAnt :=oDGTRAN:aCols[1,nPCam]
		u_MHPEliDatTras(cTabAnt,cCamAnt)   

		For nI :=  1 to Len(oDGTRAN:aCols) 
			IF !Empty(oDGTRAN:aCols[1,nPTab])
				aAdd(aTrans,oDGTRAN:aCols[nI])
			EndIF
		Next           
	EndIF
Return 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCValTra  Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función que cambia los valores en el grid                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/             
User Function MHPCValTra(cTabla,cCampo)          
            
	IF Len(oDGTRAN:aCols)<=0
		u_MHPLdTraDts(cTabla,cCampo)
		Return .T.
	EndIF         
	u_MHPCopiGDTra()

	u_MHPLdTraDts(cTabla,cCampo)
                            
	       
	
	
	
return                               
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLdTraDts  Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función que calcula los valores a las claves                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                            
User Function MHPLdTraDts(cTabla,cCampo)
Local nPos  := 0, nJ := 0
Local aTab  := {}                                
Local nPTab := GdFieldpos("YZD_TABHRP",aHeadTra)
Local nPCam := GdFieldpos("YZD_CAMHRP",aHeadTra)
                             
	IF Empty(cTabla) .or. Empty(cCampo)
		Return .T.
	EndIF                                
	IF SubStr(cTabla,1,1)=="*"
		oDGTRAN:aCols:= aTrans
		oDGTRAN:Refresh()	
		oDGTRAN:OBROWSE:Refresh()		
		oDGTRAN:OBROWSE:SetFocus()
		Return .T.
	EndIF
                          

	              
	IF Len(aTrans)>0
		nPos := aScan(aTrans,{|x| AllTrim(x[nPTab]) + AllTrim(x[nPCam])== AllTrim(cTabla) + AllTrim(cCampo)   })		
		
		IF nPos>0
			For nJ := nPos To Len(aTrans)
				IF AllTrim(cTabla) == AllTrim(aTrans[nJ,nPTab]) .And. AllTrim(cCampo) == AllTrim(aTrans[nJ,nPCam])
					aAdd(aTab,aTrans[nJ])
				Else
					Exit
				EndIF
			Next	                   
		EndIF
	EndIF	
	                
	IF Len(aTab)<=0 
		oDGTRAN:aCols := {}
	Else
		oDGTRAN:aCols := aTab
		oDGTRAN:nAt := 1
		oDGTRAN:OBROWSE:NAT := 1		
	EndIF
	oDGTRAN:Refresh() 
	oDGTRAN:OBROWSE:Refresh()			
	oDGTRAN:OBROWSE:SetFocus()	
	
	
return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPAddTrans  Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función genera la siguiente clav                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                              
Static Function MHPAddTrans(cTabHRP,cCamHRP,cValor,cDesVal,cCveChar)
Local nCols   := Len( aHeadTra ) + 1 
Local nRows   := 0, nI := 0

	aAdd( aTrans, Array( nCols ))
	nRows := Len(aTrans)
	For nI := 1 To Len( aHeadTra )
		If aHeadTra[nI,10] == "V" 		    
			aTrans[nRows,nI] := CriaVar( aHeadTra[nI,2], .T. )
		ElseIF aHeadTra[nI,2] == "YZD_TABHRP"
			aTrans[nRows,nI] := cTabHRP
		ElseIF aHeadTra[nI,2] == "YZD_CAMHRP"
			aTrans[nRows,nI] := cCamHRP
		ElseIF aHeadTra[nI,2] == "YZD_CVEHRP"
			aTrans[nRows,nI] := cValor
		ElseIF aHeadTra[nI,2] == "YZD_DESCVE"
			aTrans[nRows,nI] := SubStr(cDesVal+SPACE(45),1,45)
		ElseIF aHeadTra[nI,2] == "YZD_CVEMAP"
			aTrans[nRows,nI] := left(cCveChar+Space(60),60)
		EndIF
	Next
	aTrans[ nRows, nCols ] := .F.		

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSigCve  Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función genera la siguiente clav                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                              
Static Function MHPSigCve(cCve,cTipDAT)
Local sRet := "0"                     
Local nI   := 0
	IF SubStr(cTipDAT,1,1) == "N"
		return AllTrim(Str(val(cCve) + 1))
	EndIF

    If Right(cCve, 1) == "9" 
        sRet = SubStr(cCve, 1, Len(cCve) - 1) + "A"
    ElseIf Right(cCve, 1) == "Z" 
            If Len(cCve) <= 1 
                sRet = "10"
            Else
                sRet = MHPSigCve(SubStr(cCve, 1, Len(cCve) - 1),cTipDAT) + "0"
            EndIF
    Else
        sRet = SubStr(cCve, 1, Len(cCve) - 1) + Chr(Asc(Right(cCve, 1)) + 1)
    EndIF
Return sRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPBCveHRP  Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función que busca una clave en el grid de claves transformad³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                              
Static Function MHPBCveHRP(cCveBus)
Local nPCam := GdFieldpos("YZD_CVEHRP",aHeadTra)
Local nTamCve:=0	         
	
                               
	cCveBus := AllTrim(cCveBus)                         
	nTamCve := Len(cCveBus)                         
	nPos    := aScan(oDGTRAN:aCols,{|x| AllTrim(x[nPCam])==AllTrim(cCveBus)})			
	IF nPos<=0                                                                   
		nPos   := aScan(oDGTRAN:aCols,{|x| SubStr(AllTrim(x[nPCam]),1,nTamCve)==SubStr(cCveBus,1,nTamCve)})			
		IF nPos<=0
    		MsgAlert("La clave '"+ cCveBus +"' no fue encontrada","Buscar clave hrp")
			Return .F.
		EndIF
	EndIF
	oDGTRAN:nAt := nPos
	oDGTRAN:OBROWSE:NAT := nPos
	oDGTRAN:OBROWSE:Refresh()
	oDGTRAN:OBROWSE:SetFocus()
Return .T.