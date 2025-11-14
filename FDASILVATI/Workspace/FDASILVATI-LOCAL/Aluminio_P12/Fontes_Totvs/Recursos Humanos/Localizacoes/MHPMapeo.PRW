#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch"                                   
#DEFINE newLine Chr(10)+Chr(13)

/////////////////////////////////////////////////////////////////////////////
//PESTAÑA CONFIGURA RELACIONES DE NUEVAS LLAVES


User Function LoadMapeo(oWzdFld,nPestana)
Local oMapFLD


	u_MHPHeadTab("YZC",@aHeadMAP)                               
	u_MHPLdYZC()
	                                            
	@004,002 SAY "Paso 2. Configuración de mapeo de claves. En esta sección es en donde se define los campos que son clave y que es necesario reemplazarla por " SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]		
	@012,002 SAY "una nueva por varios casos, por ejemplo (El tamaño de una clave de HRP es mayor en longitud del campo donde se guardará. Presione el botón "    SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]		
	@020,002 SAY "refresh si ha incluido en los parámetros claves de tablas que necesitan ser mapeadas"    SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]			
	
//	@020,002 FOLDER oMapFLD OF  oWzdFld:aDialogs[nPestana] PROMPT "&Mapeo de claves" PIXEL SIZE 390,230     


	
	//Carga el Grid para la relación de mapeos de claves                                                        

	oDGMAPE	:= MsNewGetDados():New(	036,002,216,392,GD_INSERT+GD_UPDATE+GD_DELETE,;
	           "U_MHPVLMAP()","","AllwaysTrue",,0,NIL,NIL,NIL,NIL,oWzdFld:aDialogs[nPestana],aHeadMAP,aMapeo)	
	



	@ 220,350 BUTTON "Refrescar" SIZE 38,14 PIXEL ACTION MHPMapRfrsh(.F.) OF oWzdFld:aDialogs[nPestana]		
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
User Function MHPLdYZC
Local aMapTmp:= {}
	aAdd(aMapTmp,{"NMLOIMSS","IMS_KEYIMS","C",  4,0,"","","IMS_RAZSOC"})
	aAdd(aMapTmp,{"NMLOCENC","CEN_KEYCEN","C",  9,0,"","","CEN_DESCEN"})	
	aAdd(aMapTmp,{"NMCOPUES","PUE_KEYPUE","C",  5,0,"","","PUE_DESPUE"})
	aAdd(aMapTmp,{"NMCODEPS","DEP_KEYDEP","C",  9,0,"","","DEP_DESDEP"})
	aAdd(aMapTmp,{"NMLONOMI","NOM_KEYNOM","C",  3,0,"","","NOM_DESTIP"})
	aAdd(aMapTmp,{"NMLOMNEM","MNE_KEYNEM","C", 10,0,"","","MNE_KEYNEM"})
	aAdd(aMapTmp,{"NMCOEMPL","EMP_KEYEMP","C",  6,0,"","","EMP_NOMEMP"})
	aAdd(aMapTmp,{"NMLOPERI","PER_KEYPER","C", 10,0,"","","PER_FECINI"})	
	aAdd(aMapTmp,{"NMLOTANU","TAN_KEYTAB","C",  4,0,"","","TAN_DE1TAB"})
		

	IF lFncMotor	
		ConOut("Espere, cargando mapeo de claves de hrp a protheus...")
		MHPLoadInf(aMapTmp)
	Else
		MsgRun("Espere, cargando mapeo de claves de hrp a protheus...",,{||MHPLoadInf(aMapTmp)})
	EndIF
Return .T.                                                             
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLoadInf ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrae la información de los campos clave a mapear          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
   
Static Function MHPLoadInf(aMapTmp)
Local lQuery 
Local cTabTmp := CriaTrab(Nil,.F.)
Local cQuery  := ""
Local cUsuAct := Substr(cUsuario,7,15)
Local cCamHRP := ""
Local cCamPro := ""
Local cValDef := ""
Local cFunUsu := ""   

Local nRows   := 0                   
Local nCols   := 0
Local nI      := 0                                                      
Local nPos    := 0
Local cAliTab := "YZC"
Local nPosDEH := GdFieldpos("YZC_DESCAH",aHeadMAP)
Local nPosTIH := GdFieldpos("YZC_TIPDAH",aHeadMAP)

                                   

	//dbSelectArea(cAliTab)
	
	cQuery := " SELECT * FROM " + RetSqlName(cAliTab) 
	cQuery += " WHERE YZC_FILIAL  = '" + xfilial(cAliTab) + "'"
	cQuery += "   AND D_E_L_E_T_  = ' '  " 

	              
	cTabTmp:= U_MHPQuery(cQuery)


	aMapeo:= {}                                
	nCols:= Len( aHeadMAP ) + 1 
	Do While !(cTabTmp)->(eof())
		nRows := nRows + 1
		aAdd( 	aMapeo, Array( nCols ))
		
		For nI := 1 To Len( aHeadMAP )
			If aHeadMAP[nI,10] == "V" 		 
				IF aMapeo[nRows,nI] == Nil
				   aMapeo[nRows,nI] := CriaVar( aHeadMAP[nI,2], .T. )
				EndIF
			Else
				aMapeo[nRows,nI] := FieldGet( FieldPos( aHeadMAP[nI,2] ) )
				IF aHeadMAP[nI,2] == "YZC_CAMHRP"                      
					MHPSetProCam(@aMapeo,nRows,FieldGet(FieldPos("YZC_CAMHRP")) ,nPosDEH,nPosTIH)         					
				EndIF
			Endif
		Next nI
		
		aMapeo[ nRows, nCols ] := .F.		
		(cTabTmp)->(DBSKIP())     

	EndDo                                 
	(cTabTmp)->( dbCloseArea() )
	IF (Len(aMapeo)<=1)
		aMapeo:= {}    
		MHPFillMapTab(aMapTmp,nCols)      
		MHPMapRfrsh(.T.)
	EndIF                  
	                       

//	u_MHPDebug("Tabla cargada:" + cAliTab)

Return .T.           

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPFillMapTab   ³Autor  ³ Román Díaz    ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Indica las propiedades de los campos de hrp y protehus      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPFillMapTab(aMapTmp,nCols)
Local nRows := 0
Local nPos  := 0                           
Local nI    := 0             
Local nPosTAB := GdFieldpos("YZC_TABHRP",aHeadMAP)
Local nPosCAM := GdFieldpos("YZC_CAMHRP",aHeadMAP)
Local nPosDEH := GdFieldpos("YZC_DESCAH",aHeadMAP)
Local nPosTIH := GdFieldpos("YZC_TIPDAH",aHeadMAP)
Local nRowsTmp:=0

                          
		nRows:= Len(aMapeo)+1
		For nRowsTmp := 1 to  len(aMapTmp)  
			nPos:=0
			IF len(aMapeo)>0
				nPos := aScan(aMapeo,{|x| AllTrim(x[nPosTAB])+ AllTrim(x[nPosCAM]) ==AllTrim(aMapTmp[nRowsTmp,1])+AllTrim(aMapTmp[nRowsTmp,2]) })		
			EndIF
			IF nPos<= 0
				aAdd( aMapeo, Array( nCols ))
				
				For nI := 1 To Len( aHeadMAP )
					If aHeadMAP[nI,10] == "V" 		    
						IF aMapeo[nRows,nI] == Nil
						   aMapeo[nRows,nI] := CriaVar( aHeadMAP[nI,2], .T. )
						EndIF					
					ElseIF aHeadMAP[nI,2] == "YZC_TABHRP"
						aMapeo[nRows,nI] := aMapTmp[nRowsTmp,1]
					ElseIF aHeadMAP[nI,2] == "YZC_CAMHRP"
						aMapeo[nRows,nI] := If(Empty(aMapTmp[nRowsTmp,2]),Space(10),aMapTmp[nRowsTmp,2])
						MHPSetProCam(@aMapeo,nRows,aMapTmp[nRowsTmp,2],nPosDEH,nPosTIH)
					ElseIF aHeadMAP[nI,2] == "YZC_TIPDAP"
						aMapeo[nRows,nI] := aMapTmp[nRowsTmp,3]
					ElseIF aHeadMAP[nI,2] == "YZC_TAMCAP"
						aMapeo[nRows,nI] := If(Empty(aMapTmp[nRowsTmp,4]),Space(3),aMapTmp[nRowsTmp,4])
					ElseIF aHeadMAP[nI,2] == "YZC_DECTAP"
						aMapeo[nRows,nI] := If(Empty(aMapTmp[nRowsTmp,5]),0,aMapTmp[nRowsTmp,5])
					//ElseIF aHeadMAP[nI,2] == "YZC_FMTCAP"
					//	aMapeo[nRows,nI] := If(Empty(aMapTmp[nRowsTmp,6]),Space(40),aMapTmp[nRowsTmp,6])
					//ElseIF aHeadMAP[nI,2] == "YZC_FUNUSU"
					//	aMapeo[nRows,nI] := If(Empty(aMapTmp[nRowsTmp,7]),Space(60),aMapTmp[nRowsTmp,7])					
					ElseIF aHeadMAP[nI,2] == "YZC_CAMDES"
						aMapeo[nRows,nI] := If(Empty(aMapTmp[nRowsTmp,8]),Space(10),aMapTmp[nRowsTmp,8])										
					Endif                                          
				Next nI                                
				aMapeo[ nRows, nCols ] := .F.		
				
				nRows:=nRows+1
			EndIF
		Next
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSetProCam   ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Indica las propiedades de los campos de hrp y protehus      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Static Function MHPSetProCam(aInf,nRows,cNomCaH,nPosDEH,nPosTIH)
Local nPos := 0

	nPos := aScan(aProp,{|x| AllTrim(x[2])==AllTrim(cNomCaH)})		
	IF (nPos >0 .And. nPosTIH>0 .And. nPosDEH>0)
		aInf[nRows,nPosDEH] := aProp[nPos,3]						
		aInf[nRows,nPosTIH] := aProp[nPos,4]
	Else
		aInf[nRows,nPosDEH] := ""
		aInf[nRows,nPosTIH] := ""
	EndIF                           
 
Return .T.




User Function MHPVLMAP()
	
	
	
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPMapRfrsh ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Refresca la tabla para mapeos de claves de tablas alfanum   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPMapRfrsh(lInicio)                        
Local nI    :=0
Local nCols :=0                                  
Local aMapTmp:= {}                   

	//aAdd(aMapTmp,{"TT.","PAM_CVESEC","C", 6,0,"","","PAM_NOMPAR"})
	For nI := 1 to Len(oDGPARM:aCols)
		IF Val(SubStr(oDGPARM:aCols[nI,1],4,3))>=100 .And.  Val(SubStr(oDGPARM:aCols[nI,1],4,3))<=200
			aAdd(aMapTmp,{"TT."+AllTrim(oDGPARM:aCols[nI,3]),"PAM_CVESEC","C", 6,0,"","","PAM_NOMPAR"})
		EndIF
	Next  

    IF len(aMapTmp)>0
    	nCols:= Len( aHeadMAP ) + 1  
		MHPFillMapTab(aMapTmp,nCols)
                            
		IF !lInicio
			oDGMAPE:aCols:= aClone(aMapeo)
			oDGMAPE:Refresh()
		EndIF
	EndIF
	                       

	//oDGPARM:Refresh()
	
Return 