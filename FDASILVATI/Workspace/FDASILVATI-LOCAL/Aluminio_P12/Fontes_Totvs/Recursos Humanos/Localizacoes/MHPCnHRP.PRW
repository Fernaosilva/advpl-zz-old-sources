#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch" 
#DEFINE newLine Chr(10)+Chr(13)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ LoadCnHRP ³Autor  ³ Román Díaz          ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pestaña que sirve para configurar los datos de conexion     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function LoadCnHRP(oWzdFld,nPestana)     
Local cNomBD 
Local cNomSrv
Local oCbDBMS
Local cCbDBMS
Local aCbDBMS := {}
Local aArea	  := GetArea()                                
Local aRadio  := {"Los sistemas HRP y Protheus comparten la misma base de datos","Las información de los sistemas están separadas en bases de datos diferentes"} 

                    
   //Agrega algunos labels para instrucciones                                                        
	@004,002 SAY "Paso 1. Indique los datos de conexión de la base de datos de HRP. "	SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]
                                          
	aAdd(aCbDBMS,"MSSQL")
	aAdd(aCbDBMS,"ORACLE")
	aAdd(aCbDBMS,"INFORMIX")                                                                                  
	                        
	u_MHPVerParm(@cNomSrv,@cCbDBMS,@cNomBD)
	


	@056,030 RADIO oRadio VAR nCompBD ITEMS aRadio[1],aRadio[2] SIZE 260,12 PIXEL OF oWzdFld:aDialogs[nPestana]
	
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	@080, 040 TO 150,360 LABEL "Datos de conexión de la base de datos de HRP" OF oWzdFld:aDialogs[nPestana] PIXEL

	@102, 100 SAY   "Nombre de servidor o su IP" FONT oBold  SIZE 85,8 PIXEL OF oWzdFld:aDialogs[nPestana]
	@100, 200 MSGET cNomSrv PICTURE "@!"  SIZE 100,09 PIXEL OF oWzdFld:aDialogs[nPestana]

	@117, 100 SAY   "Nombre del DBMS"  FONT oBold SIZE 85,8 PIXEL OF oWzdFld:aDialogs[nPestana]
	@115, 200 COMBOBOX oCbDBMS VAR cCbDBMS ITEMS aCbDBMS SIZE 100,09 PIXEL OF oWzdFld:aDialogs[nPestana]
	
	@132, 100 SAY  "Nombre de la base de datos (odbc)"   FONT oBold SIZE 85,8 PIXEL OF oWzdFld:aDialogs[nPestana]
	@130, 200 MSGET cNomBD PICTURE "@!"   SIZE 100,09 PIXEL OF oWzdFld:aDialogs[nPestana]
    
    
   	@170,300 BUTTON "Refrescar conexión"     OF oWzdFld:aDialogs[nPestana]	  SIZE 60,14 PIXEL ACTION (u_MHPOpenHRP(.T.,cNomSrv,cCbDBMS,cNomBD),u_MHPLdTCHP(),u_LoadConfi(oWzdFld,5) )
	   	
   	
   	
   	RestArea( aArea )
Return .T.                                                                                                          


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPVerParm ³Autor  ³ Román Díaz      ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función que prueba la conexión a la base de datos           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPVerParm(cNomSrv,cDBMS,cNomBD)
Local cCompBD := "S"
	dbSelectArea("SX6")
	dbSetOrder(1)
	IF !dbSeek("  MV_MIGHP01")	
		u_MHPCreaPar("MV_MIGHP01", "C", "Servidor donde esta la base de datos de HRP", cNomSrv)
	EndIF                       
	IF !dbSeek("  MV_MIGHP02")	
		u_MHPCreaPar("MV_MIGHP02", "C", "Nombre del DBMS donde esta el HRP", cDBMS)	
	EndIF
	IF !dbSeek("  MV_MIGHP03")	
		u_MHPCreaPar("MV_MIGHP03", "C", "Nombre de la base de datos (odbc)", cNomBD)
	EndIF		
	IF !dbSeek("  MV_MIGHP04")	
		u_MHPCreaPar("MV_MIGHP04", "C", "HRP y Protheus comparten la misma BD?", cCompBD)
	EndIF			
	cNomSrv:= GetMv("MV_MIGHP01")        
	cDBMS  := GetMv("MV_MIGHP02")    
	cNomBD := GetMv("MV_MIGHP03")  	 
	cCompBD:= GetMv("MV_MIGHP04")  	 
	cNomSrv+= Space(40)
	cDBMS  += Space(20)                              
	cNomBD += Space(20)   
	nCompBD:= IIF(allTrim(cCompBD)=="S" .OR. Empty(cCompBD) ,1,2)
	
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPOpenHRP ³Autor  ³ Román Díaz      ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función que abre la conexion a la base HRP                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MHPOpenHRP(lMenError,cNomSrv,cCbDBMS,cNomBD)                
Local cDescMen := ""
Local cMens    := ""
Default lMenError := .F. 
Default cNomSrv := "..."
Default cCbDBMS := "..."
Default cNomBD  := "..."
                         
	cMens := ">>>Conectando a la base de HRP>>>"
	u_MHPDebug(cMens)		                                     
	IF Empty(cNomSrv)
		cMens :=">>>Debe indicar el nombre del servidor o bien su IP  " 
		u_MHPDebug(cMens)
		IF lMenError == .T.
			MsgStop(cMens)
		EndIF
		Return .F.
	EndIF

	IF Empty(cCbDBMS)
		cMens := ">>>Debe indicar el nombre del DBMS "
		u_MHPDebug(cMens)
		IF lMenError == .T.	                                             
			MsgStop(cMens)
		EndIF
		Return .F.
	EndIF
	
	IF Empty(cNomBD)           
		cMens := ">>>Debe indicar el nombre de la base de datos "
		u_MHPDebug(cMens)
		IF lMenError == .T.	                           
			MsgStop(cMens)			
		EndIF
		Return .F.
	EndIF	

	IF cNomSrv=="..." .And. cCbDBMS == "..." .And. cNomBD == "..."
		u_MHPVerParm(@cNomSrv,@cCbDBMS,@cNomBD)
	EndIF	
 	
 	IF !Empty(nConHRP)
 		IF nConHRP>0
			cMens := ">>>Cerrando conexión anterior " + AllTrim(Str(nConHRP))
			u_MHPDebug(cMens) 			
	 		TCUNLINK(nConHRP)
	 	EndIF
 	EndIF
	
	
	PutMv("MV_MIGHP01",cNomSrv)        
	PutMv("MV_MIGHP02",cCbDBMS)    
	PutMv("MV_MIGHP03",cNomBD)  	  
	PutMv("MV_MIGHP04",IIF(nCompBD==1,"S","N"))
	     
	                       
	IF nCompBD==1
		cMens := ">>>Conexión realizada... es la misma instancia "
		u_MHPDebug(cMens)	                  
		//IF lMenError == .T.		
	    //	MsgStop(cMens) 
		//EndIF		
		Return .T.
	Else	
		nConHRP := TCLINK(AllTrim(cCbDBMS)+ ;     //Nombre del administrador de base de datos
		               "/"+; 
		               AllTrim(cNomBD),;         //Nombre del odbc o base datos
		               AllTrim(cNomSrv))        //Nombre del servidor
		
		//Verifica que la coneccion sea exitosa
		if nConHRP < 0                                                    
			cDescMen := ""      
	
			IF nConHRP == -34 
				cDescMen := "Too many users"
			ElseIF nConHRP == -35
				cDescMen := "No existe el nombre de base de datos especificada"
			EndIF
			cMens := ">>>Error en la conexión a la base de HRP: "+AllTrim(Str(nConHRP)) +" " + cDescMen
			u_MHPDebug(cMens)
			IF lMenError == .T.	
				MsgStop(cMens)					
			EndIF
			Return .F.
		EndIF
	
	
		IF TCSetConn(nConHRP) //Abre la base de la coneccion 1, esta funcion devuelve un .t. si logra accesar a la base 
			cMens := ">>>Conexión realizada ("+AllTrim(Str(nConHRP))+")"
			u_MHPDebug(cMens)	
			//IF lMenError == .T.		
		    //	MsgStop(cMens) 
			//EndIF
			Return .T.
		Else
			cMens := ">>>No se logró conectar a la base de datos ("+AllTrim(Str(nConHRP))+")"
			u_MHPDebug(cMens)	
			IF lMenError == .T.		
		    	MsgStop(cMens) 
			EndIF
		EndIF                                                   
	EndIF		        

Return .F.


	
	/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCierraHRP ³Autor  ³ Román Díaz      ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Función que cierra la conexion a la base HRP                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MHPEndConHRP()
 	IF !Empty(nConHRP)
		IF nConHRP>0
	 		TCUNLINK(nConHRP)
		EndIF
	EndIF         
	nConHRP := 0
Return .F.