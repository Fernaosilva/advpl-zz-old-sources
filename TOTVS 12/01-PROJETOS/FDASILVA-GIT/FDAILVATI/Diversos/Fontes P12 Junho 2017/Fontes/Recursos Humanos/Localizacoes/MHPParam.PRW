#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch" 
#DEFINE newLine Chr(10)+Chr(13)

/////////////////////////////////////////////////////////////////////////////
//PESTAÑA DE PARAMETROS                          


User Function LoadParam(oWzdFld,nPestana)
                                                                       


	u_MHPHeadTab("YZB",@aHeadPar)
	u_MPHParams()	

	@004,002 SAY "Paso 1. Definición de parámetros. Del parámetro 100 al 200 es para la definición de claves de tabla de tablas en el caso de que se tenga que definir una "	SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]                               
	@012,002 SAY "relación de claves, las tablas serán incluidas para mapeo de claves ... A partir del parámetro 500 es en donde se define si la migración se debe hacer con "	SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]                               
	@020,002 SAY "validaciones propias de la tabla de GPE o bien si es migrar de campo a campo omitiéndolas"	SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]                               	
	//Carga el Grid de parámetros   
	oDGPARM	:= MsNewGetDados():New(	036,002,230,392,; 
			   GD_INSERT+GD_UPDATE+GD_DELETE,"AllwaysTrue", "", "AllwaysTrue" ,,0,NIL,"u_MHPEditParam(oDGPARM)",NIL,"u_MHPDelParam( oDGPARM:aCols[oDGPARM:nAt])",oWzdFld:aDialogs[nPestana],aHeadPar,aPARM)

	//oDGPARM:BBEFOREEDIT :=	"u_MHPEditParam(oDGPARM)"
Return .T.
                                                                                                  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPDelParam  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función valida la eliminación de un parameto valido        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPEditParam(aRen)              
Local nPosCaH := GdFieldpos("YZB_CVEPAR",aHeadPar)


//	IF !(AllTrim(aRen[nPosCaH])>= "PAR100" .And. AllTrim(aRen[nPosCaH])<= "PAR200")
//		MsgInfo("No puede cambiar la clave del parámetro","Eliminar")	
//		Return .F.
//	EndiF		

return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPDelParam  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función valida la eliminación de un parameto valido        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MHPDelParam(aRen)
//Local nRow    := oGrid:nAt  
Local nPosCaH := GdFieldpos("YZB_CVEPAR",aHeadPar)

                             
	IF len(aRen)<=0
		Return .T.
	Endif             
	

	IF !(AllTrim(aRen[nPosCaH])>= "PAR100" .And. AllTrim(aRen[nPosCaH])<= "PAR200")
		MsgInfo("Solo puede eliminar parámetros del 100 al 200","Eliminar")	
		Return .F.
	EndiF
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MPHParams  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función encargada de crear las preguntas default           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MPHParams(cNomPerg)
Local cQuery  := ""
Local cAliTab := "YZB"            
Local cTabTmp //:= CriaTrab(Nil,.F.)          
Local nCols   := 0      
Local aHeaTMP := {}             
Local nRows   := 0
Local nI      := 0        
Local aParDef := {}    
Local nPos    := 0
Local nPosPar := GdFieldpos("YZB_CVEPAR",aHeadPar)         
Local nPosDes := GdFieldpos("YZB_DESPAR",aHeadPar)         
Local nPosVal := GdFieldpos("YZB_VALPAR",aHeadPar)         
	//MHPTeste()                                         
	
	
	//dbSelectArea(cAliTab)
	
	cQuery := " SELECT * FROM " + RetSqlName(cAliTab) 
	cQuery += " WHERE YZB_FILIAL  = '" + xfilial(cAliTab) + "'"
	cQuery += "   AND D_E_L_E_T_  = ' '  "    
	cQuery += " ORDER BY YZB_CVEPAR "    	


	cTabTmp:= U_MHPQuery(cQuery)

                                
	aPARM:={}
	nCols:= Len( aHeadPar ) + 1 

	Do While !(cTabTmp)->(eof())
		nRows := nRows + 1
		aAdd( aPARM, Array( nCols ))
		
		For nI := 1 To Len( aHeadPar )
			If aHeadPar[nI,10] == "V" 		 
			    aPARM[nRows,nI] := CriaVar( aHeadPar[nI,2], .T. )
			Else
				aPARM[nRows,nI] := FieldGet( FieldPos( aHeadPar[nI,2] ) )
			Endif
		Next nI
		aPARM[ nRows, nCols ] := .F.		
		(cTabTmp)->(DBSKIP())     
	EndDo
	                 
	(cTabTmp)->( dbCloseArea() )             
	
	IF (Len(aPARM)<=0)                                                                                   
	

		
		aAdd(aParDef,{"PAR003","Clave de tabla alfanumerica de datos adicionales"    ,"DA" + Space(38)} )
		aAdd(aParDef,{"PAR004","Clave de tabla alfanumérica de municipios       "    ,"MU" + Space(38)} )   		

		aAdd(aParDef,{"PAR005","Clave de dato adic. de número de crédito infonavit"       ,"05" + Space(38)} )   		
		aAdd(aParDef,{"PAR006","Clave de concepto de créd. infonav por porcen(%)  "       ,"308" + Space(37)} )   		
		aAdd(aParDef,{"PAR007","Clave de concepto de créd. infonav por couta fija "       ,"564" + Space(37)} )   		
		aAdd(aParDef,{"PAR008","Clave de dato adic de fecha de inicio de créd. infonavit" ,"06" + Space(39)} )   		
		

		
		aAdd(aParDef,{"PAR010","Nombre de DBMS (SQLSERVER,INFORMIX,ORACLE)          ","SQLSERVER" + Space(31)} )
		aAdd(aParDef,{"PAR020","Conservar guiones en mnemónicos (S/N)?              ","S" + Space(39)} )		
		aAdd(aParDef,{"PAR025","Cambiar operador SUMA-UNIDADES/IMPORTE x UNIDADES/IMPORTE-EMPRESA?","N" + Space(39)} )		
		aAdd(aParDef,{"PAR030","Redefinir TODAS las claves de puestos (S/N)?        ","N" + Space(39)} )
		aAdd(aParDef,{"PAR031","Redefinir TODAS las claves de departamentos (S/N)?  ","N" + Space(39)} )
		aAdd(aParDef,{"PAR032","Redefinir TODAS las claves de centros de costo(S/N)?","N" + Space(39)} )						
		aAdd(aParDef,{"PAR033","Redefinir TODAS las claves de nóminas (S/N)?","S" + Space(39)} )						
		aAdd(aParDef,{"PAR034","Redefinir TODAS las claves de formulas (S/N)?","N" + Space(39)} )								
				
		aAdd(aParDef,{"PAR100","Clave de tabla alfanumérica de ent. federativas    "                ,"EF" + Space(38)} )   
		aAdd(aParDef,{"PAR101","Clave de tabla alfanumérica de tipos de ausentismos"                ,"IE" + Space(38)} )   		
		aAdd(aParDef,{"PAR102","Clave de tabla alfanumérica de tipos de baja       "                ,"BA" + Space(38)} )   				
		aAdd(aParDef,{"PAR103","Clave de tabla alfanumérica de tipos de empleado   "                ,"TE" + Space(38)} )   						
		aAdd(aParDef,{"PAR104","Clave de tabla alfanumérica de tipos de salarios   "                ,"TS" + Space(38)} )
	//	aAdd(aParDef,{"PAR105","Clave de tabla alfanumérica de tipos de faltas/incap (IE)"          ,"IE" + Space(38)} )
		aAdd(aParDef,{"PAR106","Clave de tabla alfanumérica de tipos de parentesco       "          ,"TA" + Space(38)} )

				
		For nI := 1 to Len(aTablas)                                                                                    
			IF !Empty(aTablas[nI,6])
				aAdd(aParDef,{aTablas[nI,6],"Migrar "+ aTablas[nI,3]+ " con validaciones de GPE S/N?",AllTrim(aTablas[nI,7])+ Space(39)} )
			EndIF
		Next		

		aAdd(aParDef,{"PAR800","Relación de tablas para migración especial. Formato: Tabla_HRP-Tabla_GPE","NMWKTEMP-SRW" + Space(28)} )
		
		nCols:= Len( aHeadPar ) + 1 
		For nRows := 1 to Len(aParDef)
			aAdd( aPARM, Array( nCols ))
			For nI := 1 To Len( aHeadPar )
				If aHeadPar[nI,10] == "V" 		    
				    aPARM[nRows,nI] := CriaVar( aHeadPar[nI,2], .T. )
				ElseIF aHeadPar[nI,2] == "YZB_CVEPAR"
					aPARM[nRows,nI] := aParDef[nRows,1]
				ElseIF aHeadPar[nI,2] == "YZB_DESPAR"
					aPARM[nRows,nI] := aParDef[nRows,2]
				ElseIF aHeadPar[nI,2] == "YZB_VALPAR"
					aPARM[nRows,nI] := aParDef[nRows,3]					
				Endif
			Next nI                                
			aPARM[ nRows, nCols ] := .F.					
		Next

	else
		nPos := aScan(aPARM,{|x| x[nPosPar]=="PAR800"})
		iF (nPos<=0)        
			aAdd( aPARM, Array( nCols ))                    
			nRows:=Len(aPARM)
			aPARM[ nRows, nPosPar ] := "PAR800"	
			aPARM[ nRows, nCols ] := .F.					
		EndIF                                 
		nPos := aScan(aPARM,{|x| x[nPosPar]=="PAR800"})
		IF (nPos>0)
			aPARM[nPos][nPosDes] := "Relación de tablas para migración especial. Formato: Tabla_HRP-Tabla_GPE"
			aPARM[nPos][nPosVal] := "NMWKTEMP-SRW" + Space(28)	
		EndIF
			
	EndIF                                                             

	IF !lFncMotor	
		u_MHPTabEsp(@aTabsEsp,aPARM)
	EndIF
	
	
	
		
		

Return






/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPVPar  ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPVPar(cParam)
Local cRet:=""
Local nPos:=0                  
Local nPosCve  := GdFieldpos("YZB_CVEPAR",aHeadPar)
Local nPosVal  := GdFieldpos("YZB_VALPAR",aHeadPar)
             
	
	nPos := aScan(oDGPARM:aCols,{|x| AllTrim(upper(x[nPosCve]))==AllTrim(upper(cParam)) })
	IF (nPos<=0)
		Return cRet
	EndIF
	
	cRet := AllTrim(oDGPARM:aCols[nPos][nPosVal])
	


Return cRet

