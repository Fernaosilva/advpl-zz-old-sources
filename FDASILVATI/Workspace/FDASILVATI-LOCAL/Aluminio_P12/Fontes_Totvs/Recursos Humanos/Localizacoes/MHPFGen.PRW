#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch" 
#DEFINE newLine Chr(10)+Chr(13)                                                                          

/////////////////////////////////////////////////////////////////////////////
//Funciones generales

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSplit  Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Convierte una cadena en array a partir de una cadena y carac³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  

User Function MHPSplit(cCadena,cCarSep)
Local aRet := {}      
Local nI   := 0
Local cTemp:= "" 
Local cCadT:=""    

              
  IF Empty(cCadena)
  	cCadena:= ""
  EndIF
	                

  For nI :=1 to Len(cCadena)
  	cTemp:=SubStr(cCadena,nI,1)
  	IF AllTrim(cTemp) == AllTrim(cCarSep)
   	    aAdd(aRet,cCadT)
   		cCadT:=""
	Else
  		cCadT += cTemp
  	EndIF
  Next
  aAdd(aRet,cCadT)
  
Return aRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPRetIndex Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPRetIndex(cTabla,nNumIdx)
Local cRet := ""
Local cAliasOri := Alias()
Local nOrdOri	:= IndexOrd()
Local nRecOri	:= Recno()

	If Empty(cTabla)
		cTabla := Alias()
	Endif
	
	dbSelectArea("SIX")
	dbSetOrder(1)
	MsSeek(cTabla,.T.)
	While SIX->(!Eof()) .and. cTabla == SIX->INDICE
		IF (Val(SIX->ORDEM) == nNumIdx)
			cRet := SIX->CHAVE
			exit 
		EndIF
		SIX->(dbSkip())
	EndDo
	
	dbSelectArea(cAliasOri)
	dbSetOrder(nOrdOri)
	MsGoTo(nRecOri)
	
Return AllTrim(cRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPValInd Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function MHPValInd(cTabPro,aDatos,cIndice,cIndTmp)
Local cRet := ""          
Local aCam := u_MHPSplit(cIndice,"+")
Local nI   := 0
Local nPos :=0
                                              
	cIndTmp:=""
	
	For nI := 1 to Len(aCam)
		nPos:=aScan(aDatos,{|x| AllTrim(x[1])$AllTrim(aCam[nI]) })		
		IF nPos>0   
			IF valType(aDatos[nPos,2]) == "D"
				cRet += dToS(aDatos[nPos,2])     
				cIndTmp += "+"+dToS(aDatos[nPos,2])
			ElseIF valType(aDatos[nPos,2]) == "N"
				cRet += AllTrim(Str(aDatos[nPos,2]))
				cIndTmp += "+"+AllTrim(Str(aDatos[nPos,2]))
			Else
				cRet += aDatos[nPos,2]
				cIndTmp += "+"+aDatos[nPos,2]
			EndIF
		ElseIF "_FILIAL"$aCam[nI]
			cRet += xFilial(cTabPro)
			cIndTmp += "+"+xFilial(cTabPro)
		EndIF
		
	Next                  
	
return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPHeadTab ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrae la información de los campos                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
    
User Function MHPHeadTab(cAlias,aHead)
Local nUsado                               
	nUsado :=	0
	dbSelectArea("SX3")
	dbSetOrder(1)
	dbseek(cAlias)
	                     
	aHead := {}
	While !Eof() .And. (X3_ARQUIVO == cAlias)
		If (X3Uso(X3_USADO) .And. cNivel >= X3_NIVEL .And. Alltrim(X3_CAMPO) != "YZA_TABHRP" .And. Alltrim(X3_CAMPO) != "YZA_TABPRO" )

			Aadd(aHead, {   ;
				AllTrim(X3Titulo()),;
				SX3->X3_CAMPO,;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_F3,;
				SX3->X3_CONTEXT,;
				SX3->X3_CBOX,;
				SX3->X3_RELACAO,;
				".T."})		
			nUsado++								
		EndIF

		dbSkip()
	End   
Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPTamCamp ³Autor  ³ Román Díaz     ³ Data ³	10-03-07      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrae el tamaño del campo                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
    
User Function MHPTamCamp(cTipDat,nTam,nDec)
Local nTam:=0        
Local aTmp:={}
                         
    
    nDec:=0         
	
	IF subStr(cTipDat,1,1)=="F"
		nTam:= 8
	Else
		cTipDat := Replace(cTipDat,"(",",")
		cTipDat := Replace(cTipDat,")",",")
	    
		aTmp    := u_MHPSplit(cTipDat,",")
		IF subStr(cTipDat,1,1)=="N"
			nTam:=16
			IF Len(aTmp)>=3
				nDec := Val(aTmp[3])
			EndIF
		EndIF      
		IF Len(aTmp)>=2
		    nTam:= Val(aTmp[2])
		EndIF
	
	EndIF                  
Return nTam-nDec


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPMenLog  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Guarda mensajes en un archivo de tipo una bitacora           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
               
User Function MHPMenLog(cMensaje)
	
	IF nHanFile == Nil           
		u_MHPDebug(cMensaje)
		Return .F.
	EndIF                  
	//cMensaje := ""
	                
	//ConOut(cMensaje)                                                                      
	
	u_MHPDebug(cMensaje)
	//AutoGrLog(cMensaje)
	IF lCKGLog

		IF lGenArcLog
			fWrite(nHanFile,  cMensaje+Chr(13)+Chr(10))	
		ELSE
			cTxtLog += cMensaje+Chr(13)+Chr(10)		
		EndIF
	EndIF		
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPMenLog  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Guarda mensajes en un archivo de tipo una bitacora           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
               
User Function MHPMenWarning(cCve,cMensaje)


	
	IF Empty(cMensaje)
		cMensaje:=cCve
	ElseIF !Empty(cCve)

		IF valType(cCve)=="N"
			cCve:=cValToChar(cCve)
		EndIF

		cMensaje:=PADR(cCve+Space(14),14) + "..." +cMensaje
	EndIF
	
	IF lCKGWar 
		IF nHanFWar!= Nil
			fWrite(nHanFWar,  cMensaje+Chr(13)+Chr(10))	
		EndIF
	EndIF		
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPPreSelect  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Genera la sentencia del select a partir de los parametros   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function MHPPreSelect(cTabla,aCamps,cFiltro,nPosCam,nPosTip,cDBMS)
Local cRet    := ""
Local cCampos := ""
Local nI      := 0                
	For nI := 1 to Len(aCamps)                                            
		IF !Empty(aCamps[nI][nPosCam])  //.and. !"DA."$aCamps[nI][nPosCam]
			cCampos+= MHPCampSel(aCamps[nI][nPosCam],aCamps[nI][nPosTip],cDBMS)+","
		EndIF
	Next       
	cCampos := SubStr(cCampos,1,Len(cCampos)-1)
	cRet := " SELECT " + cCampos + " FROM " + cTabla + IF(Empty(cFiltro) ,""," WHERE " + cFiltro  )
	
	
Return cRet                                                     


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCampSel  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Convierte el campo de fecha a un valor valido para select   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static function MHPCampSel(cCampo,TipDato,cDBMS)
Local cRet := cCampo

	//IF "DA."$cCampo
	IF "DA_"$cCampo
		cRet := "'"+AllTrim(cCampo)+"'"
	ELSEIF SubStr(TipDato,1,1)=="F"           
		IF "SQL"$Upper(cDBMS)
			cRet := "Convert(char(8)," + cCampo + ",112) as "  + cCampo
		ElseIF "INF"$Upper(cDBMS) 
			cRet := "substr(@Campo || ' ',7,4) || substr(@Campo || ' ',4,2) || substr(@Campo || ' ',1,2) as "  + cCampo		
		ElseIF "ORA"$Upper(cDBMS)
			
			cRet := "to_char(" + cCampo + ",'yyyyMMdd') as "  + cCampo		
		EndIF
	ElseIF SubStr(TipDato,1,1)=="N"
	ElseIF SubStr(TipDato,1,1)=="C"
	EndIF
	
Return AllTrim(cRet)







/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPQuery  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ejecuta una consulta y la retorna en un array                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPQuery(cStrSql,cNomCon)
Local aCamDef   :={	{"Default"  , "C" , 40,0} }
//Local cTabTmp   := CriaTrab(Nil,.F.)          
Local cTabTmp   := CriaTrab(aCamDef,.T.)
Local cTabNew   
Local cQuery    := ""              
Local nCount    := 0
Local nX        := 0
Default cNomCon := ""            

                   
//cArqTmp := CriaTrab( aCampos , .T.)


	IF cNomCon == "HRP" .And. nCompBD==2
		IF !u_MHPOpenHRP()        
		   	u_MHPDebug(">>>No hay conexión a HRP<<<")
			dbUseArea(.T.,,cTabTmp,cTabTmp,.T.,.F.)			
			Return cTabTmp
		EndIF             
	   	u_MHPDebug("Conexión HRP")
	EndIF

	
	cQuery := cStrSql
	lQuery := .T.
	cTabTmp:= GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTabTmp,.T.,.T.)
                      

	

	IF cNomCon == "HRP" .And. nCompBD==2
	
		aCamDef :=(cTabTmp)->(dbStruct())            
		For nX := 1 to Len(aCamDef)
			IF aCamDef[nX][2]=="N"
				aCamDef[nX][3]:=20
				aCamDef[nX][4]:=6    	
			EndIF
		Next

		cTabNew := CriaTrab( aCamDef, .T. )
		dbUseArea( .T.,, cTabNew, cTabNew, .F., .F. )
		
		While !(cTabTmp)->(Eof())
			dbSelectArea( cTabNew )
			nCount := FCount()
			RecLock( cTabNew , .T. )
			For nX := 1 to nCount
				FieldPut( nX, (cTabTmp)->(FieldGet(nX)) )
			Next nX
			MsUnlock()       
			(cTabTmp)->(DBSKIP())     
		End              
		                                   
		(cTabTmp)->( dbCloseArea() )
		u_MHPEndConHRP()

		
		(cTabNew)->(dbGotop())
		Return cTabNew
	EndIF
  
	
Return cTabTmp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPValCam  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Obtiene el valor de un campo de determinada tabla            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPValCam(cTabla,cCampo,cCamLlave,cValLlave)
Local cTabTmp := CriaTrab(Nil,.F.)          
Local nPos    := ""
Local cCamFil := ""           
Local cRet    := ""


	nPos := aScan(aProp,{|x| SubStr(cTabla,2,2)+"_FILIAL"$AllTrim(x[2])})		
	IF nPos <=0
		Return cRet 
	EndIF    
	cCamFil := aProp[nPos][2]
	
	
	cQuery := " SELECT " + cCampo +" FROM " + RetSqlName(cTabla) 
	cQuery += " WHERE " + cCamLlave  + " = '" + cValLlave + "'"
	cQuery += "   AND " + cCamFil  + " = '"+xFilial(cTabla)+"'  "	
	cQuery += "   AND D_E_L_E_T_  = ' '  "
            
	cTabTmp:= U_MHPQuery(cQuery)

	nCols:= Len( aHeadPar ) + 1 
	Do While !(cTabTmp)->(eof())
		cRet := (cTabTmp)->&(cCampo)
		
		(cTabTmp)->(DBSKIP())    
	EndDo                           

	(cTabTmp)->( dbCloseArea() )
			
	//u_MHPDebug(cQuery)
Return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPDebug ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función para envio de mensajes debug                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPDebug(cMens)
	//VERIFICAR COMO AGREGAR LA VARIABLE SI NO ESTA DECLARADA COMO PRIVADA
	//IF lDebPro== NIL
		IF lDebPro                
			IF !Empty(cMens) .And. ValType(cMens)=="C"
				conOut(Time()+ "..."+ cMens)		
			EndIF
		EndIF
	//EndIF
Return .T.




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSalTab ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Guarda la información de la tabla pasada como parametro     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPSalTab(oGrid,aHeadTmp,cAlias)
Local cStrSql := ""         
Local cNomTab := RetSqlName(cAlias)
Local cFilill := xFilial(cAlias)                                     
Local nII     := 0
Local nJJ     := 0
Local aIdxDel := {}          
Local aTabTMP := {}

	//cStrSql:=u_MHRetPams("EF","01","PAM_FOLFIN")	
	
	cStrSql := "DELETE FROM  " + cNomTab 
	cStrSql += " WHERE " + AllTrim(cAlias) + "_FILIAL = '" + cFilill + "'"


	
	if TCSQLExec( cStrSql ) <> 0
	endif
	ConOut("Actualizando información de parametros")
	
	dbSelectArea(cAlias)
	dbSetOrder(1)
	        
    IF valType(oGrid)=="O"
    	aTabTMP:= oGrid:aCols
    Else
    	aTabTMP:= oGrid
    EndIF
	//For nII := 1 to Len(oGrid:aCols)       
	For nII := 1 to Len(aTabTMP)       
	//	If !oGrid:aCols[nII,Len(aHeadTmp)+1]            
		If !aTabTMP[nII,Len(aHeadTmp)+1]            
			RecLock(cAlias,.T.)
			&(cAlias+"->"+cAlias+"_FILIAL") := cFilill
			For nJJ := 1 to Len(aHeadTmp)      
				If aHeadTmp[nJJ][10] <> "V"                                              
	//				IF !Empty(oGrid:aCols[nII][nJJ])
					IF !Empty(aTabTMP[nII][nJJ])	
	//					&(cAlias)->(FieldPut(FieldPos(aHeadTmp[nJJ][2]),oGrid:aCols[nII][nJJ]))
						&(cAlias)->(FieldPut(FieldPos(aHeadTmp[nJJ][2]),aTabTMP[nII][nJJ]))
					EndIF
				EndIf            
			Next
			MsUnLock(cAlias)      		
		Else
			aAdd(aIdxDel,nII)
		EndIF
	Next                    
	
	
	For nII:= Len(aIdxDel)	 To  1 Step -1
		IF valType(oGrid)=="O"	
			ADEL(oGrid:aCols,aIdxDel[nII])
			ASIZE(oGrid:aCols,Len(oGrid:aCols)-1)
		Else                                     
			ADEL(oGrid,aIdxDel[nII])
			ASIZE(oGrid,Len(oGrid)-1)
		EndIF
	Next

Return .T.     


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSalTab ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Guarda la información de la tabla pasada como parametro     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPExisTC(cTabla,cCampo)
Local nPos := 0
          
	u_MHPDebug("Buscando "+ cTabla+"."+cCampo)
	nPos := aScan(aProp,{|x| AllTrim(x[1]) + AllTrim(x[2])== AllTrim(cTabla) + AllTrim(cCampo)   })		
	IF nPos <=0		
		Return .F.
	EndIF

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPRellC³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rellena de un caracter a la izq o derecha                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/            
User Function MHPRellC(vValor,cChar,nNumChar)
Local cRet := ""	
Local cValor :=""
                      
	IF ValType(vValor)=="N"
		cValor:= allTrim(Str(vValor))
	Else
		cValor:= allTrim(vValor)
	EndIF
	cRet := Right(Replicate(cChar,nNumChar)+ cValor,nNumChar )
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPError³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Procesa los errores sin que salga del sistema               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/            

User Function MHPError(e)
Local cCadErr:=""
Local nPos :=0
Local nPosAnt :=0
Local aErrTMp :=""
Local _nI  :=0
	lMigrado:=.F.
	IF e:gencode > 0
		cCadErr:= e:Description 
		aErrTMp:=u_MHPSplit(e:ERRORSTACK,chr(10))
		IF Len(aErrTMp)>0
			For _nI:=2 to len(aErrTMp)
				If At("line",aErrTMp[_nI])>0 //!Empty(allTrim(aErrTMp))
					cCadErr:= aErrTMp[_nI]
					exit 
				EndIF
			Next
		EndIF
		
		u_MHPMenLog("===>>>>ERROR: "+ cCadErr )
		//Help( " ",1,"ERR_FORM",,e:Description,3,1)
	Endif     
	
//BREAK
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPConstrAutor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Crea el rango en SQL a partir de una cadena de entrada      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/            

User Function MHPConstr(cRangoIni,cNomCamp,lEsString,sDBMS)
Local cRet:= ""                                           
Local cStrTrim:= ""
Local cParIni := ""
Local cParFin := ""     
Local cStrCad := ""          
Local nTipEqu := 1   //'Tipo condocional
Local nTipIN  := 2    //'Tipo IN
Local nTipBen := 3   //'Tipo between
Local nTipLik := 4   //'Tipo Like     
Local nTipCad := 0 

	IF Empty(cRangoIni)
		Return " 1=1 "
	EndIF

	If "INF"$(Upper(sDBMS))
		cStrTrim := ""
		cParIni := ""
		cParFin := ""
	ElseIF "ORA"$(Upper(sDBMS)) .And. lEsString 
		cStrTrim := "rtrim"
		cParIni := "("
		cParFin := ")"
	ElseIf "SQL"$(Upper(sDBMS)) .And. lEsString
		cStrTrim := ""
		cParIni := ""
		cParFin := ""
	End If
	ws_car_sep := "'"
                             
  
	cStrCad := AllTrim(MHPReeCom(cRangoIni))

	If Len(cStrCad) > 0  
	    If (Left(cStrCad, 1) == "=") .Or. (Left(cStrCad, 1) == "<") .Or. (Left(cStrCad, 1) == ">")  
			nTipCad := nTipEqu
		ElseIf ".."$cStrCad
			nTipCad := nTipBen
	    ElseIf ","$cStrCad
	        nTipCad := nTipIN
		Else
			nTipCad := nTipLik
		EndIF

		Do Case
	        ///////////////////////////////////////////////////////////////////		                        		
			Case nTipCad == nTipEqu
				If (SubStr(cStrCad, 2, 1) == "=") .Or. (SubStr(cStrCad, 2, 1) == "<") .Or. (SubStr(cStrCad, 2, 1) == ">")  
					ws_con_dic := SubStr(cStrCad, 1, 2)
					If lEsString  
						ws_ran_dos := AllTrim(ws_car_sep) + Right(cStrCad, Len(cStrCad) - 2) + AllTrim(ws_car_sep)
					Else
						ws_ran_dos := Right(cStrCad, Len(cStrCad) - 2)
						If !u_MHPEsNumero(ws_ran_dos)  
		        			ws_ran_dos := ""
        		        End If
					End If
				Else
					ws_con_dic := SubStr(cStrCad, 1, 1)
					If lEsString  
						ws_ran_dos := AllTrim(ws_car_sep) + Right(cStrCad, Len(cStrCad) - 1) + AllTrim(ws_car_sep)
		            Else
        		        ws_ran_dos := Right(cStrCad, Len(cStrCad) - 1)
                		If !u_MHPEsNumero(ws_ran_dos)  
		                    ws_ran_dos := ""
        		        End If
					End If
				End If                       

				ws_res_ctr := "1=1"
				Do CASE 
            		Case ws_con_dic=="=" .Or. ws_con_dic== "<=" .Or. ws_con_dic== ">=" .Or. ws_con_dic== "<>" .Or. ws_con_dic== "<" .Or. ws_con_dic== ">"
		                If Len(ws_ran_dos) > 0  
        		            cRet := cNomCamp + " " + ws_con_dic + " " + ws_ran_dos
                		Else
		                    cRet := "1=1"
        		        End If
				EndCase  
	        ///////////////////////////////////////////////////////////////////		                        				
			Case nTipCad == nTipIN
    		    cStrCad := MHPCheCadIN(cStrCad, lEsString)
				If Len(cStrCad) > 0  
		            If Right(AllTrim(cStrCad), 1) = ","  
        		        cStrCad := SubStr(cStrCad, 1, Len(cStrCad) - 1)
		            End If
        		    cRet := cStrTrim + cParIni + cNomCamp + cParFin + " IN (" + cStrCad + ")"
		        Else
        		    cRet := "1=1"
		        End If
			///////////////////////////////////////////////////////////////////		        
			Case nTipCad == nTipBen
				wn_pos_aux := aT("..",cStrCad)
				ws_ran_uno := Left(cStrCad, wn_pos_aux - 1)
				ws_ran_dos := Right(cStrCad, Len(cStrCad) - (wn_pos_aux + 1))
				ws_ran_uno := AllTrim(ws_ran_uno)
				ws_ran_dos := AllTrim(ws_ran_dos)
				If (Len(ws_ran_uno) > 0) .And. (Len(ws_ran_dos) > 0)  
		          If lEsString  
        		    cRet := cStrTrim + cParIni + cNomCamp + cParFin + " between '" + ws_ran_uno + "' AND '" + ws_ran_dos + "'"
		          Else
        		    If u_MHPEsNumero(ws_ran_uno) .And. u_MHPEsNumero(ws_ran_dos)  
                		cRet := cStrTrim + cParIni + cNomCamp + cParFin + " between " + ws_ran_uno + " AND "
		                cRet := cRet + ws_ran_dos
        		    Else
	                	cRet := "1=1"
    		        End If
		          End If
        		Else
		          cRet := "1=1"
		        End If  
		        ///////////////////////////////////////////////////////////////////		                        
			Case nTipCad == nTipLik

				If Len(cStrCad) > 0  
		            If lEsString  
        	        	cRet := cStrTrim + cParIni + cNomCamp + cParFin + " LIKE " + AllTrim(ws_car_sep) + cStrCad + AllTrim(ws_car_sep)
		            Else
		              If u_MHPEsNumero(cStrCad)  
	        	          cRet := cNomCamp + " = " + cStrCad
    		          Else
            		      cRet := "1=1"
		              End If
        		    End If
		          Else
        		    cRet := "1=1"
		          End If
			EndCase
	Else
		cRet := "1=1"
	End If


Return cRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPReeComAutor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Reemplaza los comodines para el glconstru                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/            

Static Function MHPReeCom(sCadCam)
Local cCarAux :=""
Local cCadAux :=""
Local _i      :=0
  
  cCadAux := ""
  
  For _i := 1 To Len(sCadCam)
    cCarAux = SubStr(sCadCam, _i, 1)
    If cCarAux == "*"
      cCarAux := "%"
    ElseIf cCarAux == "?" 
      cCarAux := "_"
    End If
    cCadAux := cCadAux + cCarAux
  Next
  

Return cCadAux

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCheCadIN  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Reemplaza los comodines para el glconstru                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/            
Static Function MHPCheCadIN(sCtrCad, lEsString)
Local cRet  := "", _i:= 0
Local aCads := {}
	                                          
	aCads := u_MHPSplit(sCtrCad,",")
	cRet  := ""
	For _i:= 1 to Len(aCads)
	  If lEsString 
	  	cRet += "'"+ AllTrim(aCads[_i]) + "',"
	  Else
	  	cRet += AllTrim(aCads[_i]) + ","
	  EndIF
	Next
	
	IF Len(cRet) > 0
		cRet := SubStr(cRet,1,Len(cRet))
	EndIF
  	    
Return AllTrim(cRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPMuestraLog  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica si la cadena es numerica                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/     

User Function MHPShowLog(cNomArch)
Local oFont1 := TFont():New( "Courier New"    ,,14,,.F.,,,,   ,.F.)
Local oDlg
Local cMemo
Local cFile    :=""
Local cMask    :="Archivo txt (*.TXT) |*.txt|"
Local oFont 
Local cPath := GetSrvProfString("Startpath","")   

	IF Empty(cNomArch)
		Return 
	EndIF               


	DEFINE FONT oFont NAME "Courier New" SIZE 5,0   
	                                                  
	IF lGenArcLog
		cMemo :=MemoRead(cPath+cNomArch)
	ELSE
		cMemo :=cTxtLog
	EndIF
	DEFINE MSDIALOG oDlg TITLE cPath+cNomArch From 3,0 to 440,800 PIXEL
	
	    oArcLog:= tMultiget():New(005,005,{|u|if(Pcount()>0,cMemo:=u,cMemo)},oDlg,392,200,,,,,,.T.)
	    oArcLog:lWordWrap:=.F.
		oArcLog:oFont:=oFont1           
		//oArcLog:lReadOnly := .T.	       
		oArcLog:EnableVScroll(.T.) 
		oArcLog:EnableHScroll(.T.)
	

		DEFINE SBUTTON  FROM 206,340 TYPE 13 ACTION (cFile:=cGetFile(cMask,"Guardar y cerrar"),If(cFile="",.t.,MemoWrite(cFile,cMemo)),oDlg:End()) ENABLE OF oDlg PIXEL 
		DEFINE SBUTTON  FROM 206,370 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL 		
		//DEFINE SBUTTON  FROM 206,115 TYPE 6 ACTION (PrintAErr(cNomArch),oDlg:End()) ENABLE OF oDlg PIXEL 
	
	ACTIVATE MSDIALOG oDlg CENTER
	
	//Ferase(cPath+cNomArch)

	
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCreaPar  ³ Román Díaz             ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Crea parámetros                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/     

User Function MHPCreaPar(cNomPar, cTipo, cDescPar, cValor)

Local cAliasOld := Alias()
Local nOrderOld := IndexOrd()
Local nRecnoOld := Recno()

	dbSelectArea("SX6")
	RecLock("SX6", .T.)

	SX6->X6_VAR     := cNomPar
	SX6->X6_TIPO    := cTipo
	SX6->X6_DESCRIC := Iif(!Empty(cDescPar)    , Subs(cDescPar,  1,50), "")
	SX6->X6_DESC1   := Iif(Len(cDescPar) >=  51, Subs(cDescPar, 51,50), "")
	SX6->X6_DESC2   := Iif(Len(cDescPar) >= 101, Subs(cDescPar,101,50), "")
	SX6->X6_CONTEUD := cValor          
	
	SX6->X6_DSCSPA  := SX6->X6_DESCRIC
	SX6->X6_DSCENG  := SX6->X6_DESCRIC
	SX6->X6_CONTSPA := SX6->X6_CONTEUD
	SX6->X6_CONTENG := SX6->X6_CONTEUD
	
	

	MsUnLock()

	dbSelectArea(cAliasOld)
	dbSetOrder(nOrderOld)
	dbGoto(nRecnoOld)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPEsFecha  ³ Román Díaz             ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica si el valor es una fecha Formatos validos          ³±±
±±³ dd/MM/yyyy ddmmyyyy                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/     

User Function MHPEsFecha(cFecha)
Local aFec
Local nAnio:= 0
Local nMes:= 0
Local nDia:= 0


	IF Empty(cFecha)
		Return .F.
	EndIF
	cFecha:=AllTrim(cFecha)
	IF Len(cFecha)!=8 .And. Len(cFecha)!=10 
		Return .F.
	EndIF

	IF "/"$cFecha
		aFec:=u_MHPSplit(cFecha,"/")
	    IF Len(aFec)<>3
			return .F.
		EndIF
		nDia := Val(aFec[1])
		nMes := Val(aFec[2])
		nAnn := Val(aFec[3])
	Else
		nDia := Val(SubStr(cFecha,1,2))
		nMes := Val(SubStr(cFecha,3,2))
		nAnn := Val(SubStr(cFecha,5))
	EndIF
	IF (nDia<=0 .Or. nDia>31 .Or. nMes<=0 .Or. nMes >12 .Or. (nAnn<=1900 .Or. nAnn>2050))
		Return .F.
	EndIF
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPEsNumero  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica si la cadena es numerica                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/     
User Function MHPEsNumero(cCadena)
Local lRet := .T., _i:= 0
Local cChar:= ""	   

	        
	cCadena := AllTrim(cCadena)
	IF Len(cCadena)<=0
		Return .F.
	EndIF
	For _i :=  1 to Len(cCadena)
		cChar:= SubStr(cCadena,_i,1)
		IF cChar != "." .And. !isDigit(cChar) .And. cChar != "-"
			lRet := .F.
			Exit
		EndIF   
	Next
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPEsConstante  ³ Román Díaz        ³ Data ³	10-03-07      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica si la cadena es una constante "Constante"          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/     
User Function MHPEsConstante(cCadena)
Local cChar:= ""	           
	cCadena := AllTrim(cCadena)
	IF Empty(cCadena)
		return .F.
	EndIF

	IF SubStr(cCadena,1,1)==Chr(34) .And. SubStr(cCadena,Len(cCadena),1)==Chr(34)
		return .T.
	EndIF
Return .F.
