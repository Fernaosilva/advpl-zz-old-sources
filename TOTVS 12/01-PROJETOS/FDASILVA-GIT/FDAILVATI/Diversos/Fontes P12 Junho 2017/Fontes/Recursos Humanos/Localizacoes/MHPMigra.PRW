#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch" 
#include "Fileio.ch"
#DEFINE newLine Chr(10)+Chr(13)



/////////////////////////////////////////////////////////////////////////////
//PESTAÑA DE MIGRACIÓN
User Function LoadMigra(oWzdFld,nPestana)
Local lCheck 
Local oBold                               
Local nAncChe := 100

                  


 
	@004,002 SAY "Paso 5. Seleccione las tablas que desea migrar y a continuación presione el botón 'iniciar'. *RECOMENDADO MIGRAR TABLA POR TABLA POR RENDIMIENTO"	SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]



	DEFINE FONT oBold NAME "Arial" SIZE 0, -10
	
	
	
    //Ren,Col    Ren,Col    
   	@ 066,224 TO 134,394 LABEL "Filtro SQL de una tabla (Sin la palabra WHERE) " OF oWzdFld:aDialogs[nPestana] PIXEL	
	//	@ (06 * 10) +18 ,227 MSGET _cRanGen PICTURE "@!"  SIZE  166,50 PIXEL OF oWzdFld:aDialogs[nPestana]		
	oFil01:= tMultiget():New((06 * 10) +18 ,227,{|u|if(Pcount()>0,_cRanGen:=u,_cRanGen)}, oWzdFld:aDialogs[nPestana],166,50,,,,,,.T.,,,	/*{||  nContCk<=1 }*/)

	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	//	For nI:= 1 to Len(aTablas) //23//Len(aTablas)             
	//		@ (nI * 9) +20,012 CHECKBOX aTablas[nI,4] VAR &("lCk"+SubStr(aTablas[nI,1],5,4)) PROMPT "Migrar..."+  aTablas[nI,3] SIZE 100,100 PIXEL OF oWzdFld:aDialogs[4]  
	//	Next        
	//  No toma bien la referencia
	//	@ 015,005 CHECKBOX oCKMARCAR VAR lCheck PROMPT "MARCAR TODOS "          SIZE 100,100 PIXEL OF oWzdFld:aDialogs[4]  ;
	//  ON CLICK( AEval( aTablas, { |x|&("lCk"+SubStr(aTablas[nI,1],5,4)):=lCheck,x[4]:Refresh() } ) ) 
	////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////                         

	@ (01 * 10) +16,006 CHECKBOX aTablas[ 1,4]  VAR &("lCk"+ aTablas[ 1,8]) PROMPT "Migrar..."+  aTablas[ 1,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana] ON CLICK( u_MPHCk1()) 
	@ (02 * 10) +16,006 CHECKBOX aTablas[ 2,4]  VAR &("lCk"+ aTablas[ 2,8]) PROMPT "Migrar..."+  aTablas[ 2,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana] ON CLICK( u_MPHCk1()) 
	@ (03 * 10) +16,006 CHECKBOX aTablas[ 3,4]  VAR &("lCk"+ aTablas[ 3,8]) PROMPT "Migrar..."+  aTablas[ 3,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana] ON CLICK( u_MPHCk1()) 
	@ (04 * 10) +16,006 CHECKBOX aTablas[ 4,4]  VAR &("lCk"+ aTablas[ 4,8]) PROMPT "Migrar..."+  aTablas[ 4,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana] ON CLICK( u_MPHCk1()) 
	@ (05 * 10) +16,006 CHECKBOX aTablas[ 5,4]  VAR &("lCk"+ aTablas[ 5,8]) PROMPT "Migrar..."+  aTablas[ 5,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana] ON CLICK( u_MPHCk1()) 
	@ (06 * 10) +16,006 CHECKBOX aTablas[ 6,4]  VAR &("lCk"+ aTablas[ 6,8]) PROMPT "Migrar..."+  aTablas[ 6,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana] ON CLICK( u_MPHCk1()) 
	@ (07 * 10) +16,006 CHECKBOX aTablas[ 7,4]  VAR &("lCk"+ aTablas[ 7,8]) PROMPT "Migrar..."+  aTablas[ 7,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (08 * 10) +16,006 CHECKBOX aTablas[ 8,4]  VAR &("lCk"+ aTablas[ 8,8]) PROMPT "Migrar..."+  aTablas[ 8,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (09 * 10) +16,006 CHECKBOX aTablas[ 9,4]  VAR &("lCk"+ aTablas[ 9,8]) PROMPT "Migrar..."+  aTablas[ 9,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (10 * 10) +16,006 CHECKBOX aTablas[10,4]  VAR &("lCk"+ aTablas[10,8]) PROMPT "Migrar..."+  aTablas[10,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana] ON CLICK( u_MPHCk1())  
	@ (11 * 10) +16,006 CHECKBOX aTablas[11,4]  VAR &("lCk"+ aTablas[11,8]) PROMPT "Migrar..."+  aTablas[11,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (12 * 10) +16,006 CHECKBOX aTablas[12,4]  VAR &("lCk"+ aTablas[12,8]) PROMPT "Migrar..."+  aTablas[12,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (13 * 10) +16,006 CHECKBOX aTablas[13,4]  VAR &("lCk"+ aTablas[13,8]) PROMPT "Migrar..."+  aTablas[13,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (14 * 10) +16,006 CHECKBOX aTablas[14,4]  VAR &("lCk"+ aTablas[14,8]) PROMPT "Migrar..."+  aTablas[14,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (15 * 10) +16,006 CHECKBOX aTablas[15,4]  VAR &("lCk"+ aTablas[15,8]) PROMPT "Migrar..."+  aTablas[15,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (16 * 10) +16,006 CHECKBOX aTablas[16,4]  VAR &("lCk"+ aTablas[16,8]) PROMPT "Migrar..."+  aTablas[16,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (17 * 10) +16,006 CHECKBOX aTablas[17,4]  VAR &("lCk"+ aTablas[17,8]) PROMPT "Migrar..."+  aTablas[17,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (18 * 10) +16,006 CHECKBOX aTablas[18,4]  VAR &("lCk"+ aTablas[18,8]) PROMPT "Migrar..."+  aTablas[18,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (19 * 10) +16,006 CHECKBOX aTablas[19,4]  VAR &("lCk"+ aTablas[19,8]) PROMPT "Migrar..."+  aTablas[19,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (20 * 10) +16,006 CHECKBOX aTablas[20,4]  VAR &("lCk"+ aTablas[20,8]) PROMPT "Migrar..."+  aTablas[20,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 	
	
                                                                                                                    //Ancho,alto
	@ (01 * 10) +16,120 CHECKBOX aTablas[21,4]  VAR &("lCk"+ aTablas[21,8]) PROMPT "Migrar..."+  aTablas[21,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 	
	@ (02 * 10) +16,120 CHECKBOX aTablas[22,4]  VAR &("lCk"+ aTablas[22,8]) PROMPT "Migrar..."+  aTablas[22,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (03 * 10) +16,120 CHECKBOX aTablas[23,4]  VAR &("lCk"+ aTablas[23,8]) PROMPT "Migrar..."+  aTablas[23,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 	
	@ (04 * 10) +16,120 CHECKBOX aTablas[24,4]  VAR &("lCk"+ aTablas[24,8]) PROMPT "Migrar..."+  aTablas[24,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (05 * 10) +16,120 CHECKBOX aTablas[25,4]  VAR &("lCk"+ aTablas[25,8]) PROMPT "Migrar..."+  aTablas[25,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 	
	@ (06 * 10) +16,120 CHECKBOX aTablas[26,4]  VAR &("lCk"+ aTablas[26,8]) PROMPT "Migrar..."+  aTablas[26,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (07 * 10) +16,120 CHECKBOX aTablas[27,4]  VAR &("lCk"+ aTablas[27,8]) PROMPT "Migrar..."+  aTablas[27,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (08 * 10) +16,120 CHECKBOX aTablas[28,4]  VAR &("lCk"+ aTablas[28,8]) PROMPT "Migrar..."+  aTablas[28,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
		@ (09 * 10) +16,126 CHECKBOX oCKDFij  VAR lCKDFij PROMPT "Incluir datos fijos como incidencias"   SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 	
	
	@ (10 * 10) +16,120 CHECKBOX aTablas[29,4]  VAR &("lCk"+ aTablas[29,8]) PROMPT "Migrar..."+  aTablas[29,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (11 * 10) +16,120 CHECKBOX aTablas[30,4]  VAR &("lCk"+ aTablas[30,8]) PROMPT "Migrar..."+  aTablas[30,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (12 * 10) +16,120 CHECKBOX aTablas[31,4]  VAR &("lCk"+ aTablas[31,8]) PROMPT "Migrar..."+  aTablas[31,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 
	@ (13 * 10) +16,120 CHECKBOX aTablas[32,4]  VAR &("lCk"+ aTablas[32,8]) PROMPT "Migrar..."+  aTablas[32,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 	
	@ (14 * 10) +16,120 CHECKBOX aTablas[33,4]  VAR &("lCk"+ aTablas[33,8]) PROMPT "Migrar..."+  aTablas[33,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 	
	@ (15 * 10) +16,120 CHECKBOX aTablas[34,4]  VAR &("lCk"+ aTablas[34,8]) PROMPT "Migrar..."+  aTablas[34,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 	
	@ (16 * 10) +16,120 CHECKBOX aTablas[35,4]  VAR &("lCk"+ aTablas[35,8]) PROMPT "Migrar..."+  aTablas[35,3] SIZE nAncChe,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 	
	@ (17 * 10) +16,120 CHECKBOX aTablas[36,4]  VAR &("lCk"+ aTablas[36,8]) PROMPT "Migrar..."+  aTablas[36,3] SIZE nAncChe+10,10 PIXEL OF oWzdFld:aDialogs[nPestana]	ON CLICK( u_MPHCk1()) 		
	    

    //Ren,Col    Ren,Col                                                                                            
	@ 016,223 TO 064,394 LABEL "Filtro especificos" OF oWzdFld:aDialogs[nPestana] PIXEL	
   			
	@ (01 * 10) +18,258 SAY   "Rango de procesos..:"  FONT oBold  SIZE 85,8 PIXEL OF oWzdFld:aDialogs[nPestana]
	@ (01 * 10) +18,308 MSGET _cRanPro PICTURE "@!"  SIZE  85,08 PIXEL OF oWzdFld:aDialogs[nPestana]		
	@ (02 * 10) +18,226 SAY   "Empl. (con ceros a la izq, Tam:6)..:"  FONT oBold  SIZE 120,8 PIXEL OF oWzdFld:aDialogs[nPestana]
	@ (02 * 10) +18,308 MSGET _cRanEmp PICTURE "@!"  SIZE  85,08 PIXEL OF oWzdFld:aDialogs[nPestana]				
	@ (03 * 10) +18,280 SAY   "Formulas...:"  FONT oBold  SIZE 85,8 PIXEL OF oWzdFld:aDialogs[nPestana]
	@ (03 * 10) +18,308 MSGET _cRanFor PICTURE "@!"  SIZE  85,08 PIXEL OF oWzdFld:aDialogs[nPestana]				                                                                                                                    

//	@ (02 * 10) +22,242 SAY   "Nómina ...:"  FONT oBold  SIZE 85,8 PIXEL OF oWzdFld:aDialogs[nPestana]
//	@ (02 * 10) +22,300 MSGET _cRanNom PICTURE "@!"  SIZE  85,08 PIXEL OF oWzdFld:aDialogs[nPestana]		
//	@ (03 * 10) +22,242 SAY   "Periodos ..:"  FONT oBold  SIZE 85,8 PIXEL OF oWzdFld:aDialogs[nPestana]
//	@ (03 * 10) +22,300 MSGET _cRanPer PICTURE "@!"  SIZE  85,08 PIXEL OF oWzdFld:aDialogs[nPestana]			
//	@ (04 * 10) +22,242 SAY   "Empleado...:"  FONT oBold  SIZE 85,8 PIXEL OF oWzdFld:aDialogs[nPestana]
//	@ (04 * 10) +22,300 MSGET _cRanEmp PICTURE "@!"  SIZE  85,08 PIXEL OF oWzdFld:aDialogs[nPestana]				
	//_cRanFor:="0011,0016,1153"
	//@ (03 * 10) +22,242 SAY   "Formula....:"  FONT oBold  SIZE 85,8 PIXEL OF oWzdFld:aDialogs[nPestana]
	//@ (03 * 10) +22,300 MSGET _cRanFor PICTURE "@!"  SIZE  85,08 PIXEL OF oWzdFld:aDialogs[nPestana]				
	


	       
	@ 016,003 CHECKBOX oCKMARCAR VAR lCheck PROMPT "MARCAR TODOS "          SIZE 60,10 PIXEL OF oWzdFld:aDialogs[nPestana]  ;
	ON CLICK( MPHMarcCKs(lCheck)) 

	nAncChe := 0 //6
    //Ren,Col    Ren,Col                                                    
    @ 150,224 TO 230,394 LABEL "MIGRACIÓN >> " OF oWzdFld:aDialogs[nPestana] PIXEL	
	//@ 189,180 TO 237,394 LABEL " " OF oWzdFld:aDialogs[nPestana] PIXEL	
	//@ 066,224 TO 134,394 LABEL "Filtro SQL de una tabla (Sin la palabra WHERE) " OF oWzdFld:aDialogs[nPestana] PIXEL		                                                                                                    
                                   
	_cFilDes := xFilial("SRA")     
	lCKGLog:=.T.                              
  	@ 160,236 BUTTON "&Iniciar la migración "  OF oWzdFld:aDialogs[nPestana]	  SIZE 120,12 PIXEL ACTION u_MHPLanzaSinc()
	@ 175,228 SAY "Filial a donde se migrarán los datos SI la tabla es exclusiva " SIZE 150,8 PIXEL OF oWzdFld:aDialogs[nPestana]
	@ 173,372 MSGET _cFilDes PICTURE "99"  SIZE 20,08 PIXEL OF oWzdFld:aDialogs[nPestana]				  	
	@ 184,240 CHECKBOX oCKElim VAR lCKElim PROMPT "Limpiar información antes de migrar" SIZE 120,08 PIXEL OF oWzdFld:aDialogs[nPestana]  
	@ 194,240 CHECKBOX oCKGLog VAR lCKGLog PROMPT "Crear archivo log"             SIZE 80,08 PIXEL OF oWzdFld:aDialogs[nPestana]  
	@ 204,240 CHECKBOX oCKGWar VAR lCKGWar PROMPT "Warnings de formulas"          SIZE 80,08 PIXEL OF oWzdFld:aDialogs[nPestana]  

	


  	
  	
//	oGpoFld:aDialogs[5]:NCLRPANE::=536870912
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLanzaSinc  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función encargada de sincronizar la información            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
       
User Function MHPLanzaSinc
Local  cArGen    :=""
Local  aArGen    :={}      
Local  aArWar    :={}      
Local  cPatLoc := AllTrim(GetTempPath())                   	
Local  cPatSrv := AllTrim(GetSrvProfString("Startpath",""))
Local  lExiDir := .F.           
Local nI:=0

Private nCountTab :=0
Private oProcess

	lExiDir := ExistDir('c:\Temp\')
	IF lExiDir              
		cPatLoc := "C:\Temp\"
	EndIF
	


	_TabLog := {}
	cTxtLog  := ""
	

	IF Len(aProp)<=0
		MsgAlert("No hay conexión con la base de datos HRP o no existen las tablas de HRP..., favor de verificar...","Migración")
		Return .T.
	EndIF                          

	For nI := 1 to Len(aTablas)			 
		IF !Empty(aTablas[nI,8])
			IF &("lCk"+aTablas[nI,8])
				++nCountTab
			EndIF
		EndIF
	Next      
	IF nCountTab<=0
		MsgAlert("Debe seleccionar que tablas se van a migrar","Tablas a migrar")
		Return .F.
	EndIF

	oProcess := MsNewProcess():New({|lEnd| MHPSincroniza(@aArGen,@aArWar,cPatLoc,oProcess)},"Procesando","Leyendo información espere...",.T.)
	oProcess:Activate()
                                  
	IF Len(aArGen)>0                                                                                
		cArGen+= newLine +"Logs generados en la migración....:"+newLine
		For nI := 1 to Len(aArGen)
			cArGen+= IIF( Empty(aArGen[nI][1]),"","  "  + aArGen[nI][1]+chr(13)) 
		Next
	EndIF

	IF Len(aArWar)>0                                                                                	
		cArGen+= newLine +"Warnings generados en la migración:"+newLine
		For nI := 1 to Len(aArWar)                                        
			cArGen+= IIF( Empty(aArWar[nI][1]),"","  " + aArWar[nI][1]+chr(13)) 
		Next	
	EndIF                                                   
	
	IF Len(aArGen)>0  .Or. Len(aArWar)>0  
		IF MsgYesNo("El proceso de migración ha concluido ......" + cArGen + newLine + "¿Deseas abrirlos ahora?","Proceso terminado")	                 
			//Se copian archivos que no se pudieron copiar durante el proceso
			for nI:= Len(aArWar) to 1 Step -1                  
				IF aArWar[nI][2]==.F.
					conOut("Copiando (de):"+ cPatSrv+aArWar[nI][1]+ " (a):"+cPatLoc+aArWar[nI][1])
					CPYS2T ( cPatSrv+aArWar[nI][1], cPatLoc , .F. )	
				EndIF
			Next
			for nI:= Len(aArGen) to 1 Step -1                                           
				IF aArGen[nI][2]==.F.
					conOut("Copiando (de):"+ cPatSrv+aArGen[nI][1]+ " (a):"+cPatLoc+aArGen[nI][1])
					CPYS2T ( cPatSrv+aArGen[nI][1], cPatLoc , .F. )	
				EndIF
			Next
			//Se abren los archivos.
			for nI:= Len(aArWar) to 1 Step -1
				WinExec("notepad.exe "+cPatLoc+aArWar[nI][1])
			Next	
			for nI:= Len(aArGen) to 1 Step -1
				WinExec("notepad.exe "+cPatLoc+aArGen[nI][1])
			Next
		EndIF
		//Se borran los archivos del server

		for nI:= Len(aArWar) to 1 Step -1
			FErase(cPatSrv+aArWar[nI][1])
		Next	
		for nI:= Len(aArGen) to 1 Step -1
			FErase(cPatSrv+aArGen[nI][1])
		Next	   			     
	Else
		msgInfo("Proceso concluido","Migración")
	EndIF

                               
	u_MHPSetCifras(oWzdFld,7)

	           
	u_MHPbtnSigPre(oWzdFld,.T.)
Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSincroniza  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función encargada de sincronizar la información            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPSincroniza(aArGen,aArWar,cPatLoc,oPrcss)                  
Local bBlAnt :=ErrorBlock()
Local bBlock:= ErrorBlock( { |e| u_MHPError(e) } )    
Local nRegPro := 0
Local cRanHrp := ""
Local cRanPro := ""
Local aCamLog  :={	{"Sec"  , "N" , 10,0}, ;
					{"Tabla"  , "C" , 16,0}, ;
					{"TotReg"  , "N" , 10,0}, ;
					{"RegMig"  , "N" , 10,0}, ;
					{"Mensaje"  , "C" , 128,0} }

Local   cFileLog:= ""
Local   cFileWar:= ""
Local   cMsgAux := ""
Local   cPatSrv := AllTrim(GetSrvProfString("Startpath",""))
Local   cTbHRP  := ""
Local   cTbPRO  := "" 
Local nI:=0

Private aGenMne:={}
Private aMneEsp:={}
Private aAuxOcu:={}
Private cTitWa1:= ""
Private cTitWa2:= ""
Private cTitWa3:= ""
Private cTitWa4:= ""
Private aInfProc    := {}
Private aFrmDeAcum  := {}
Private aDescConc   := {}
Private aConLicen   := {}
Private aDatAdic:= {}            
Private aDatRCA := {}
Private aEFNasc := {}
Private pNDocPre:= 0
Private aMenCkF := {}
Private pValInf := 0
Private pTipInf := ""
Private pSecInc := 0
Private pVacDisf:= 0
Private pSqForm := 0
Private pPAR005 := u_MHPVPar("PAR005")
Private pPAR008 := u_MHPVPar("PAR008")
Private pODG    := {}
Private pForAnt :=".."
Private pSecMov :="1"
Private pNMov   :=49
Private aPerPro := {}
Private _SecLog := 0   



	u_MHPCopiGDTra()
	oPrcss:SetRegua1(nCountTab)

//	nHanFile := 1 
	



	aGlcopams := {}
	MHPInsRpt("Tabla HRP"+Space(65)+"Tabla GPE"+Space(12)+"Total Reg."+Space(12)+"Reg.Migrados"+Space(12)+"No Migrados")
	                             
	IF ExistBlock("MHPPE01")
   		ExecBlock("MHPPE01",.f.,.f.)
   	EndIF
	Begin Sequence
		For nI := 1 to Len(aTablas)		 
			 
			If oPrcss:lEnd
				Exit
			Endif
	                                          
	        IF !Empty(aTablas[nI,8])
				IF &("lCk"+aTablas[nI,8])                                                                                                                  
					//====================INICIA ARCHIVOS LOGS====================================
					cTbHRP:=aTablas[nI,1]
					cTbPRO:=aTablas[nI,2]					
					IF Alltrim(cTbHRP)=="*" //Es tabla especial
						u_MHPExNTabs(cRTabAnt,@cTbHRP,@cTbPRO,.F.)
						IF empty(cTbHRP)
							msgInfo("Para migrar una tabla especial debe seleccionarla en la Pestaña 5. Configuración y pestaña 5. Tablas especiales","Migrar tabla especial")
							Exit
						EndIF
					EndIF
					IF lGenArcLog                  

						cFileLog := "Log_" +cTbHRP+"_"+cTbPRO+"_"+ dToS(dDatabase)+"_"+ Replace(Time(),":","") + ".Txt"

						nHanFile := FCREATE(cFileLog,0)	
					EndIF
					IF lCKGWar .And. cTbHRP=="NMLOFORM"
						cFileWar := "War_" +cTbHRP+"_"+cTbPRO+"_"+ dToS(dDatabase)+"_"+ Replace(Time(),":","") + ".Txt"
						nHanFWar:= FCREATE(cFileWar,0)	
					EndIF
					//====================INICIA ARCHIVOS LOGS====================================
				
					u_MHPMenLog("============================INICIA EL PROCESO DE MIGRACIÓN "+ dToC(Date()) + " " +Time() +"===============================" )
					u_MHPMenLog("===========================================================================================================")
					u_MHPMenLog("Migrando la información de " + aTablas[nI,3] + ;
					            " (" + cTbHRP+" de HRP a " + cTbPRO + ;
					            " ) de GPE de Protheus ValidGPE: "+IF(u_MHPVPar(aTablas[nI,6])=="S","Si","No" ))
					u_MHPMenLog("===========================================================================================================")	
				
					IniWarnings(cTbHRP,aTablas[nI,3])


					++nRegPro
					oPrcss:IncRegua1("Migrando tabla "+ AllTrim(Str(nRegPro))+ " de " + AllTrim(Str(nCountTab)) + "..."+ aTablas[nI,3]+ " " + cTbHRP +"->" +cTbPRO  )				
                   
					MHPGenRan(cTbHRP,cTbPRO,@cRanHrp,@cRanPro)
  
					IF lCKElim      
						u_MHPMenLog("Eliminando la información de " + cTbPRO + " antes de la migración ")
						u_MHPEliAntMig(cTbPRO,cRanPro)
						u_MHPMenLog("-----------------------------------------------------------------------------------------------------------")
					EndIF					
					Begin Transaction
						pODG:=aClone(&("oDG" + aTablas[nI,8]):aCols)
						MHPSinTAB(aTablas[nI,1],aTablas[nI,2],aTablas[nI,3],cRanHrp,u_MHPVPar(aTablas[nI,6])=="S",oPrcss)
					End Transaction	   




					//====================TERMINA ARCHIVOS LOGS====================================
					IF lCKGLog
						IF lGenArcLog
							If !FCLOSE(nHanFile)
								conout( "No se pudo cerrar el archivo " + cFileLog + " ferror: ", FERROR() )
							Else
								//conout( "Archivo cerrado...." + cFileLog)
								if !oPrcss:lEnd
									conOut("Copiando (de):"+ cPatSrv+cPatLoc+ " (a):"+cPatLoc+cFileLog)
									CPYS2T ( cPatSrv+cFileLog , cPatLoc , .F. )
								EndIF
								aAdd(@aArGen,{cFileLog,!oPrcss:lEnd})
							EndIf	                                
						EndIF
					EndIF
					IF lCKGWar .And. cTbHRP=="NMLOFORM"
						If !FCLOSE(nHanFWar)
							conout( "No se pudo cerrar el archivo " + cFileWar + " ferror: ", FERROR() )
						Else
							//conout( "Archivo cerrado...." + cFileWar )
							if !oPrcss:lEnd
								conOut("Copiando (de):"+ cPatSrv+cPatLoc+ " (a):"+cPatLoc+cFileWar)
								CPYS2T ( cPatSrv+cFileWar , cPatLoc , .F. )
							EndIF
							aAdd(@aArWar,{cFileWar,!oPrcss:lEnd})
						EndIF
					EndIF           
					nHanFile := Nil                             
					nHanFWar:=Nil
					//====================TERMINA ARCHIVOS LOGS====================================
				
					
				EndIF
			EndIF
		Next
	End Sequence
		
	//ErrorBlock( bBlock )   
	ErrorBlock(bBlAnt)    
	
	
	bBlock := nil
		
	
	u_MHPMenLog("==========================TERMINA EL PROCESO DE MIGRACIÓN "+ dToC(Date()) + " " +Time() +"================================" )

	
	MHPInsRpt(" ")
	MHPInsRpt(" ")	
	MHPInsRpt("Número de tablas a migrar.....: " +Str(nCountTab) )
	MHPInsRpt("Número de tablas tratadas.....: " +Str(nRegPro))
	              

Return .T.            


Static Function MHPSinTAB(cTabHrp,cTabPRO,cDesTab,cRanHrp,lConValid,oPrcss)
Local cStrSql  := ""
Local cNomTab  := ""
Local cNomCam  := ""
Local cTipDat  := ""
Local aDados   := {}                  
Local aValDat  := {}
Local nI       := 0
Local cTabTmp  //:= CriaTrab(Nil,.F.)          
Local nPTab := GdFieldpos("YZD_TABHRP",aHeadTra)
Local nPCam := GdFieldpos("YZD_CAMHRP",aHeadTra)
Local nPosCaP  := GdFieldpos("YZA_CAMPRO",aHeader)
Local nPosCaH  := GdFieldpos("YZA_CAMHRP",aHeader)
Local nPosTiH  := GdFieldpos("YZA_TIPDAH",aHeader)
Local nPosTiP  := GdFieldpos("YZA_TIPDAP",aHeader)
Local nPosDef  := GdFieldpos("YZA_VALDEF",aHeader)
Local nPosFun  := GdFieldpos("YZA_FUNUSU",aHeader)
Local nPosDAP  := GdFieldpos("YZA_DESCAP",aHeader)
Local cCamPro  := ""
Local cTipDaP  := ""         
Local cFunUsu  := ""
Local cCamHRP  := ""     
Local cTipDaH  := ""
Local cValStr  := ""
Local nValNum  := 0
Local dValFec  := cTod("  /  /  ")
Local cValFun  := ""
Local nValFun  := 0
Local dValFun  := cTod("  /  /  ")    
Local cIdxTab  := u_MHPRetIndex(cTabPRO,1)
Local cValDADIC:= ""
Local cBSCPAR  := ""
Local aInfMne  := {}
Local cCamMn1  := ""
Local cTabMn1  := ""
Local cCamMn2  := ""
Local cTabMn2  := ""
Local nPos     := 0       
Local nRegAct  := 0       
Local nRegErr  := 0
Local nRegPro  := 0
Local nRegTot  := 0         
Local aTCMape  := {}              
Local lEsMuni  := .F.
Local vValor         
Local vValTmp        
Local lValCero := .F.
Local cDesCPRO := ""
Local lEsMape  := .F.
Local lHayFun  := .F.
Local lHayCon  := .F.
Local vValOri
Local nEmpAnt  :=0
Local cKeyFmu  :="..."
Local cConAnt  :="..."
Local nSalAnt  := 0
Local cProAnt  := 0
Local cNumPer  := "..."
Local cPerAnt  := "..."
Local nNomAnt  := 0
Local cDepAnt  := "..."
Local cPueAnt  := "..."
Local cSemPer  := "..."
Local cSemAnt  := "..."
Local lInsert  := .T.        
Local lVisSql  := .F.                               
Local lMaFmu   := .F.

Local cMsnGua  := ""
Local cTipOp1  :=""
Local cTipOp2  :=""
Local nIncFMU  := 0  
Local cVarAux  :=""
Local cKeyFor  :=""
Local cSecFor  :=""
Local cOpe001  :=""
Local cOperan  :=""
Local cOpe002  :=""
Local cResult  :=""
Local cRGenTmp :=""
Local lPar025  := u_MHPVPar("PAR025") == "S"
Local vValHRP 
Local nPosSRD  := {}

PRIVATE lMsErroAuto := .F.
PRIVATE lAutoErrNoFile := .T.

//	u_MHPMenLog("===========================================================================================================")
//	u_MHPMenLog("Migrando la información de la tabla de " + cTabHrp+ " de HRP a " + cTabPRO + " de GPE de Protheus ValidGPE:"+IF(lConValid,"Si","No" ))
//	u_MHPMenLog("===========================================================================================================")	

	MHPRanSELC(@lEsMuni,@cTabHrp,@cRanHrp,@cTabPro)
	
	IF cTabHrp=="NMLOFORM"
		IF Len(aDatRCA)<=1
			
			u_MHPMenLog("Es requerido que primero se migre Mnemónicos")
			oPrcss:SetRegua2(0)  
			Return .T.
		ENDIF	
	EndIF
	
	lVisSql:=.F. 
	cRGenTmp:=AllTrim(_cRanGen)
	IF nContCk==1 .And. !Empty(cRGenTmp)                                          
		IF Right(cRGenTmp,1)=="+"
		  	lVisSql:=.T. 
		  	cRGenTmp := left(cRGenTmp,len(cRGenTmp)-1)
		EndIF
		IF Empty(cRanHrp) 
			cRanHrp :=  cRGenTmp
		Else                    
			cRanHrp +=  " AND " + cRGenTmp
		EndIF           

	EndIF
	
	cStrSql := MHPSelCount(cTabHrp,cTabPro,cRanHrp) 
    cTabTmp := U_MHPQuery(cStrSql,"HRP")
	              
	IF (cTabTmp)->(eof())      
		oPrcss:SetRegua2(0)   
		(cTabTmp)->( dbCloseArea() )
		Return .T.
	EndIF
	
	nRegTot:=0
	Do While !(cTabTmp)->(eof())
		nRegTot+=(cTabTmp)->CUENTA	
		(cTabTmp)->(DBSKIP())     
	EndDo            
	
	(cTabTmp)->( dbCloseArea() )

	oPrcss:SetRegua2(nRegTot)

	IF nRegTot<=0             
		
		IF lVisSql
			u_MHPMenLog(cStrSql)	
		EndIF

		Return .T.
	EndIF       
 
	IF cTabHrp=="NMCOINCI"
		cStrSql := u_MHPSeInc(cTabHrp,pODG,cRanHrp,nPosCaH,nPosTiH,u_MHPVPar("PAR010"))
		
	Else
		cStrSql := u_MHPPreSelect(cTabHrp,pODG,cRanHrp,nPosCaH,nPosTiH,u_MHPVPar("PAR010"))
	EndIF                                
	
	cStrSql	:= MHPExcepSelect(cTabHRP,cTabPro,cStrSql)

	cStrSql += MHPOrdSelect(cTabHRP,cTabPro)
        
	IF lVisSql
		u_MHPMenLog(cStrSql)	
	EndIF
	        
	cTabTmp := U_MHPQuery(cStrSql,"HRP")

	IF (cTabTmp)->(eof())    
		(cTabTmp)->( dbCloseArea() )
		return .F.
	EndIF                              
	    
	nPos := 0
	For nI := 1 to Len(pODG)     
		cCamHRP := pODG[nI,nPosCaH]
		//IF aScan(aTrans,{|x| SubStr(AllTrim(x[nPCam]),4,7) == SubStr(AllTrim(cCamHRP),4,7) })>0

		//	aAdd(aTCMape,{cCamHRP})

		//EndIF
		IF aScan(aMapeo,{|x| SubStr(AllTrim(x[nPCam]),4,7) == SubStr(AllTrim(cCamHRP),4,7) })>0
			aAdd(aTCMape,{cCamHRP})
		EndIF		
	Next         
             
	dbSelectArea(cTabPRO)                                        
	dbSetOrder(1)                     	                                   
	
 	nRegPro:=0
	//Inicia el cursos principal
	Do While !(cTabTmp)->(eof())
	    If oPrcss:lEnd
	        Exit
    	Endif  
    	
		aDados  := {}
		aValDat := {}
		//Si es la tabla de empleados por empleado carga sus datos adicionales
		IF AllTrim(cTabHRP) == "NMCOEMPL" .And.  AllTrim(cTabPro)=="SRA"
			MHPLoadDA((cTabTmp)->EMP_KEYEMP)
		EndIF                               
		
		//Crea variables en memoria M
		For nI := 1 to Len(pODG)          
			cCamHRP := pODG[nI,nPosCaH]
			 IF !"DA_"$cCamHRP
				M->(&cCamHRP) := (cTabTmp)->(&cCamHRP)
			Else
				M->(&cCamHRP) := u_MHPVADIC(AllTrim(SubStr(cCamHRP,4,10)))
			EndIF
		Next
		
		IF AllTrim(cTabHRP) == "NMCOEMPL" .And.  AllTrim(cTabPro)=="SRA"
			//Carga información de datos dijos de empleados
			u_MHPLeeDFInf((cTabTmp)->EMP_KEYEMP,(cTabTmp)->EMP_KEYPRO)//,(cTabTmp)->EMP_REGINF,&('DA_'+u_MHPVPar('PAR005')) )

		ELSEIF AllTrim(cTabHRP) == "MOLODIAD"
			//Lee los días de vacaciones disfrutados del empleado
			IF nEmpAnt<>(cTabTmp)->DIA_KEYEMP .Or. cConAnt<>(cTabTmp)->DIA_KEYCON
				pVacDisf:=u_MHPDiaDisf((cTabTmp)->DIA_KEYEMP,(cTabTmp)->DIA_KEYCON)
				nEmpAnt :=(cTabTmp)->DIA_KEYEMP 
				cConAnt :=(cTabTmp)->DIA_KEYCON
			EndIF

		ElseIF allTrim(cTabHRP)=="NMCOINCI"	                             
			//cNumPer:=(cTabTmp)->(u_MHPerMap(INC_KEYPRO,1,INC_KEYPER))
			//cSemPer:=(cTabTmp)->(u_MHNumPagoMap(INC_KEYPRO,1,INC_KEYPER))
			IF nEmpAnt<>(cTabTmp)->INC_KEYEMP .Or. cConAnt<>(cTabTmp)->INC_KEYCON .Or. cProAnt<>(cTabTmp)->INC_KEYPRO .Or. cPerAnt<>(cTabTmp)->INC_KEYPER  //.Or. cSemPer<>cSemAnt
				nEmpAnt :=(cTabTmp)->INC_KEYEMP 
				cConAnt :=(cTabTmp)->INC_KEYCON
				cProAnt :=(cTabTmp)->INC_KEYPRO 
				//cPerAnt :=cNumPer 
				cDepAnt :=(cTabTmp)->INC_KEYDEP 
				cPueAnt :=(cTabTmp)->INC_KEYPUE
				//cSemAnt := cSemPer
				pSecInc :=0
			EndIF
			pSecInc +=1

		ElseIF allTrim(cTabHRP)=="NMLOTRAY"	 .And. (AllTrim(cTabPro) == "SR3" .Or. AllTrim(cTabPro) == "SR7")
			lInsert:=.F.
			IF nEmpAnt<>(cTabTmp)->TRA_KEYEMP .Or. cConAnt<>(cTabTmp)->TRA_TIPMOV .Or. nSalAnt<>(cTabTmp)->TRA_SALDIA
				nEmpAnt :=(cTabTmp)->TRA_KEYEMP
				cConAnt :=(cTabTmp)->TRA_TIPMOV
				nSalAnt :=(cTabTmp)->TRA_SALDIA
				lInsert:=.T.
			EndIF
		ElseIF allTrim(cTabHRP)=="NMLOPRES"	 .And. (AllTrim(cTabPro) == "SRK" )
			IF nEmpAnt<>(cTabTmp)->PRE_KEYEMP 
				pNDocPre:=0
				nEmpAnt :=(cTabTmp)->PRE_KEYEMP 
			EndIF                                            
			
		ElseIF allTrim(cTabHRP)=="NMWKMOVT"	 .And. (AllTrim(cTabPro) == "SRC" )
			IF nEmpAnt<>(cTabTmp)->MOV_KEYEMP .oR. cDepAnt<>(cTabTmp)->MOV_CA1AUX  .OR. cConAnt<>(cTabTmp)->MOV_KEYCON .OR. nNomAnt<>(cTabTmp)->MOV_KEYNOM .OR. cPerAnt<>(cTabTmp)->MOV_FECMOV
				pSecMov:="1"
				pNMov := 48
				nEmpAnt :=(cTabTmp)->MOV_KEYEMP 
				cDepAnt :=(cTabTmp)->MOV_CA1AUX
				cConAnt :=(cTabTmp)->MOV_KEYCON
				nNomAnt :=(cTabTmp)->MOV_KEYNOM
				cPerAnt :=(cTabTmp)->MOV_FECMOV
			EndIF  	
			pNMov+=1

		ElseIF allTrim(cTabHRP)=="NMLOHISM"	 .And. (AllTrim(cTabPro) == "SRD" )
			IF nEmpAnt<>(cTabTmp)->HIS_KEYEMP .oR. cDepAnt<>(cTabTmp)->HIS_CA1AUX  .OR. cConAnt<>(cTabTmp)->HIS_KEYCON .OR. nNomAnt<>(cTabTmp)->HIS_KEYNOM .OR. cPerAnt<>(cTabTmp)->HIS_FECMOV
				pSecMov:="1"
				pNMov := 48
				nEmpAnt :=(cTabTmp)->HIS_KEYEMP 
				cDepAnt :=(cTabTmp)->HIS_CA1AUX
				cConAnt :=(cTabTmp)->HIS_KEYCON
				nNomAnt :=(cTabTmp)->HIS_KEYNOM
				cPerAnt :=(cTabTmp)->HIS_FECMOV
			EndIF  	
			pNMov+=1                      
			
		ElseIF allTrim(cTabHRP)=="NMLOFORM"
			IF cKeyFmu<>(cTabTmp)->FOR_KEYFOR
				cKeyFmu:=(cTabTmp)->FOR_KEYFOR
				cKeyFor:=(cTabTmp)->FOR_KEYFOR
				
				IF lMaFmu
					cKeyFor:= u_MHCveMape("",cKeyFor     ,"_KEYFOR",cKeyFor)     					
				EndIF				
				
				pSqForm:=0
				cBSCPAR:=""
				cTitWa1:="-----------------------------------------------------------------------------------------------------------" 
				cTitWa2:="Formula....: "+ (cTabTmp)->FOR_KEYFOR
				cTitWa3:="Form.   Sec.    Operando 1                      Operador          Operando 2        Resultado" 
				cTitWa4:="-----------------------------------------------------------------------------------------------------------" 

				u_MHPMenLog(cTitWa1)				
				u_MHPMenLog(cTitWa2)
				u_MHPMenLog(cTitWa3)
				u_MHPMenLog(cTitWa4)				
				
				MHPGMneEsp(cKeyFor,@aValDat)
			EndIF

			pSqForm+=1

			IF SubSTr(M->FOR_OPERA1,1,1)!="#"
				IF AllTrim(M->FOR_OPERAD) == "BUSCA-PARAMETRO" .Or. (AllTrim(M->FOR_OPERA1) == "VALOR-PARAMETRO" .Or. AllTrim(M->FOR_OPERA2) == "VALOR-PARAMETRO")
					//u_MHPMenWarning("Formula:" + (cTabTmp)->FOR_KEYFOR + " Linea:"+ cValToChar(pSqForm)+" ... ")
					
					IF AllTrim(M->FOR_OPERAD) == "BUSCA-PARAMETRO"
						M->FOR_OPERA1:="#(MHP020)..:"+M->FOR_OPERA1
						MHPFmuAdd(@aValDat,(cTabTmp)->FOR_KEYFOR,StrZero(pSqForm,6),M->FOR_OPERA1,M->FOR_OPERAD,M->FOR_OPERA2,M->FOR_RESULT,.F.)
					Else
						MHPFmuAdd(@aValDat,(cTabTmp)->FOR_KEYFOR,StrZero(pSqForm,6),"#(MHP021)..:"+M->FOR_OPERA1,M->FOR_OPERAD,M->FOR_OPERA2,M->FOR_RESULT,.T.)
						pSqForm+=1
					EndIF
					
					IF AllTrim(M->FOR_OPERAD) == "BUSCA-PARAMETRO"
						cBSCPAR := MHPCamMnem("NMCOEMPL", "DA_"+Replace(M->FOR_OPERA2,char(34),"") )
					ElseIF AllTrim(M->FOR_OPERA1) == "VALOR-PARAMETRO"
						M->FOR_OPERA1:= Replace(M->FOR_OPERA1,"VALOR-PARAMETRO",cBSCPAR)
					ElseIF AllTrim(M->FOR_OPERA2) == "VALOR-PARAMETRO"
						M->FOR_OPERA2:= Replace(M->FOR_OPERA2,"VALOR-PARAMETRO",cBSCPAR)
					EndIF
				EndIF
			EndIF
		EndIF

		For nI := 1 to Len(pODG)          
			If oPrcss:lEnd
		        Exit
	    	Endif                  

			//Carga valores de configuración de campos				
			cCamHRP := pODG[nI,nPosCaH]
			cTipDaP := pODG[nI,nPosTiP]
			cValDef := pODG[nI,nPosDef]             
			cTipDaH := pODG[nI,nPosTiH]    
			cCamPro := pODG[nI,nPosCaP]         
			cFunUsu := pODG[nI,nPosFun]   
			cDesCPRO:= pODG[nI,nPosDAP]   
			cValFun := ""
			nValFun := 0
			dValFun := cTod("  /  /  ")            
			lEsMape:=.F.
			nIncFMU:=0
			vValOri := (cTabTmp)->(&cCamHRP)

			//u_MHPMenLog("CampoHRP:"+cCamHRP+" CampoPRO:"+cCamPro+ " FuncUsu:"+ cFunUsu)
			//ConOut("Procesando -->> " + cCamHRP)
	
			IF !Empty(cCamPro) .And. !Empty(cTipDaP)    
				IF !lEsMuni
					//Busca claves mapeadas
					IF (aScan(aTCMape,{|x| SubStr(AllTrim(x[1]),4,7) == SubStr(AllTrim(cCamHRP),4,7)  })>0) 
						
						IF !Empty(cCamHRP)
							vValor := (cTabTmp)->(&cCamHRP)
	     					/*                  
							IF valType(vValTmp) == "C"
								vValor:=upper(vValor)      
								(cTabTmp)->(&cCamHRP):=upper((cTabTmp)->(&cCamHRP))
							EndIF       
							*/
							IF !Empty(vValor)               
								lEsMape:= .T.
								IF valType(vValor) == "N" .Or. valType(vValor) == "C"
									IF valType(vValor) == "N"   
										vValTmp:= u_MHCveMape("",Str(vValor),SubStr(AllTrim(cCamHRP),4,7),AllTrim(Str(vValor)))
										//vValor := Val(u_MHCveMape("",Str(vValor),SubStr(AllTrim(cCamHRP),4,7),AllTrim(Str(vValor))))
									ElseIF valType(vValor) == "C"
										vValTmp:= u_MHCveMape("",vValor     ,SubStr(AllTrim(cCamHRP),4,7),vValor)     
										//vValor := u_MHCveMape("",vValor     ,SubStr(AllTrim(cCamHRP),4,7),vValor)     
									EndIF 
									                                                  
								EndIF                        
								IF valType(vValor) == "N"  .AND. valType(vValTmp) == "C"
									M->(&cCamHRP) := AllTrim(Str(vValor))
								EndIF
								vValor:= vValTmp
								IF vValor!=M->(&cCamHRP)
									M->(&cCamHRP) := vValor
								EndIF
							EndIF
						EndIF				
					EndIF
				EndIF
				//Excepción de Mnemonicos.
				IF cTabHRP=="NMLOMNEM"                       
					IF cCamHRP=="MNE_KEYTAB"
						M->(&cCamHRP) := MHPTabMnem(M->(&cCamHRP))
					ElseIF cCamHRP=="MNE_KEYCAM"					
						M->(&cCamHRP) := MHPCamMnem((cTabTmp)->MNE_KEYTAB,M->(&cCamHRP))
					EndIF              
				//Excepción de formulas.					

				ElseIF cTabHRP=="NMLOFORM" .And. !Empty(cCamHRP) 
					
					IF SubStr(M->(FOR_OPERA1),1,1)!="#"  
						IF !(cCamHRP=="FOR_KEYFOR" .Or. cCamHRP=="FOR_NUMINS" .Or. cCamHRP=="FOR_OPERAD") .And. !Empty(M->(&cCamHRP)) 

							vValor :=MHPMnemMap(M->(&cCamHRP))
							
							IF (!u_MHPEsNumero(vValor) .And. !u_MHPEsFecha(vValor) .And. !u_MHPEsConstante(vValor)) .Or. Empty(vValor) //SI el valor es un mnemonico
								//Cambia el mnemonico especial de DIA,ANIO,MES si es necesario 
								vValor:=MHPVGenMne(vValor,(cTabTmp)->FOR_OPERAD, @nIncFMU)
								IF AllTrim(cCamHRP)=="FOR_OPERA1"  //Para checar si se puede haber duplicidad en datos fijos e incidencias
									IF nIncFMU>0
										MHPNewFmu(@aDados,@aValDat,(cTabTmp)->FOR_KEYFOR,nIncFMU,(cTabTmp)->FOR_OPERA1,(cTabTmp)->FOR_OPERAD,(cTabTmp)->FOR_OPERA2,(cTabTmp)->FOR_RESULT)
									EndIF
									nIncFMU:=0

									//Verifica mnemonicos repetidos de incidencias y datos fijos
									cTipOp1:=MHPTDMnem(vValor,@cTabMn1,@cCamMn1)
									cTipOp2:=MHPTDMnem(MHPMnemMap(M->FOR_OPERA2),@cTabMn2,@cCamMn2)
									MHPExeMnem( cTabMn2,cCamMn2,M->(&cCamHRP),@nIncFMU,cTabMn1,cCamMn1)
								ElseIF AllTrim(cCamHRP)=="FOR_OPERA2"
									IF nIncFMU>0 .And. Empty(M->FOR_OPERA1)
										MHPNewFmu(@aDados,@aValDat,(cTabTmp)->FOR_KEYFOR,nIncFMU,(cTabTmp)->FOR_OPERA1,(cTabTmp)->FOR_OPERAD,(cTabTmp)->FOR_OPERA2,(cTabTmp)->FOR_RESULT)
									EndIF
									nIncFMU:=0
								Else
									nIncFMU:=0
								EndIF
							
								M->(&cCamHRP):=vValor
							Else
								IF AllTrim(cCamHRP)=="FOR_OPERA1"  //Si el OPERANDO1 es un numero,constante o fecha verifica el tipo de dato
									cTipOp1:=MHPTDMnem(vValor,@cTabMn1,@cCamMn1)
									cTipOp2:=MHPTDMnem(MHPMnemMap(M->FOR_OPERA2),@cTabMn2,@cCamMn2)
									M->(&cCamHRP):= MHPExeMnem( cTabMn2,cCamMn2,M->(&cCamHRP),@nIncFMU,cTabMn1,cCamMn1)
									IF cTipOp2=="C" //si es de tipo char el mnemonico y el valor constante agrega las comillas
										M->(&cCamHRP) = chr(34)+ AllTrim(M->(&cCamHRP))+chr(34)
									EndIF
								ElseIF AllTrim(cCamHRP)=="FOR_OPERA2"  //Si el OPERANDO1 es un numero,constante o fecha verifica el tipo de dato
									
									cTipOp1:=MHPTDMnem(M->FOR_OPERA1,@cTabMn1,@cCamMn1) //ya viene el operador transformado
									cTipOp2:=MHPTDMnem(vValor)
									
									M->(&cCamHRP):= MHPExeMnem( cTabMn1,cCamMn1,M->(&cCamHRP),@nIncFMU)
									IF cTipOp1=="C" //si es de tipo char el mnemonico y el valor constante agrega las comillas
										M->(&cCamHRP) = chr(34)+ AllTrim(M->(&cCamHRP))+chr(34)
									EndIF
								EndIF
							EndIF
						ElseIF (cCamHRP=="FOR_OPERAD")
							IF lPar025
								IF AllTrim((cTabTmp)->(&cCamHRP))=="IMPORTE-EMPRESA"
									nIncFMU:=5
									M->(&cCamHRP):="SUMA-IMPORTES"
								ElseIF AllTrim((cTabTmp)->(&cCamHRP))=="UNIDADES-EMPRESA"
									nIncFMU:=5
									M->(&cCamHRP):="SUMA-UNIDADES"
								EndIF
							EndIF
							/* las tablas numericas se deben de mapear en mnemonicos
							IF AllTrim((cTabTmp)->(&cCamHRP))=="BUSCA"
								M->FOR_OPERA2 := MHPMapBUSCA(M->FOR_OPERA2)
							EndIF
							*/

							M->(&cCamHRP):=REPLACE(M->(&cCamHRP),"-","_")

						EndIF           // IF !(cCamHRP=="FOR_KEYFOR" .Or. cCamHRP=="FOR_NUMINS") .And. !Empty(M->(&cCamHRP)) 
	
						IF nIncFMU>0 //SI hay un warning lo coloca
							//Si se debe incluir la linea de la formula en los warnings
							MHPNewFmu(@aDados,@aValDat,(cTabTmp)->FOR_KEYFOR,nIncFMU,(cTabTmp)->FOR_OPERA1,(cTabTmp)->FOR_OPERAD,(cTabTmp)->FOR_OPERA2,(cTabTmp)->FOR_RESULT)
						EndIF

					EndIF //IF SubStr(M->(FOR_OPERA1),1,1)!="#"  

				ElseIF (cTabHRP=="NMLOTANU" .Or. cTabHRP=="NMLOTABN")
					IF (cCamHRP=="TAN_KEYTAB" .Or. cCamHRP=="TAB_KEYTAB")     
						vValor := (cTabTmp)->(&cCamHRP)
						M->(&cCamHRP) := u_MHCveMape("",vValor ,"_KEYTAB",vValor)
					EndIF

				EndIF			    
				
				lHayFun  := !Empty(cFunUsu)
				lHayCon  := !Empty(cValDef)

				IF lHayFun
					cValFun := (cTabTmp)->(&cFunUsu)
				EndIF

				IF Empty(cCamHRP)					
					cValStr := u_MHPRetVal("","",cTipDaP,cValDef,cValFun,cTabPro,cCamPro,lHayFun,lHayCon)
				Else                     
					cValStr := u_MHPRetVal(M->(&cCamHRP),cTipDaH,cTipDaP,cValDef,cValFun,cTabPro,cCamPro,lHayFun,lHayCon)
				EndIF   

				lValCero:=.F.                

				IF (ValType(cValStr)=="N")
					IF cValStr  == 0	
						lValCero := .T.
					EndIF
				EndIF

				IF !Empty(cValStr) .Or.  lValCero
					aAdd(aDados,{cCamPro, cValStr,})
					IF valType(cValStr)=="N"
						cValStr := AllTrim(Str(cValStr))
					ElseIF valType(cValStr)=="D"
						cValStr := AllTrim(dToC(cValStr))
					EndIF
					IF ValType(vValOri)=="N"
						vValHRP:= AllTrim(Str(vValOri))
					ElseIF valType(vValOri)=="D"
						vValHRP := AllTrim(dToC(vValOri))
					Else
						vValHRP := AllTrim(vValOri)
					EndIF
					
					IF(cTabHRP!="NMLOFORM")
						u_MHPMenLog(Left(cDesCPRO+Space(10),10) + "  ("+Left(cCamPro+Space(10),10) + " " + Right(Space(10)+cTipDaP,10) + ") := "+ Left(AllTrim(cValStr)+Space(35),30)  +IIF(Empty(cCamHRP),"","  ("+Left(cCamHRP+Space(10),10)+" "+Right(Space(8)+cTipDaH,8)+"):=" + Left(vValHRP+Space(30),30))  )
					EndIF
				EndIF                                                    
			EndIF
			//IF lEsMape .And. !"DA."$cCamHRP
			IF lEsMape .And. !"DA_"$cCamHRP
				(cTabTmp)->(&cCamHRP):= vValOri
			EndIF
		Next

		(cTabTmp)->(DBSKIP())

		IF !(lInsert)
			aDados := {}
			aValDat:={}
			u_MHPMenLog("Registro repetido para historial salarial (no se transfiere)")
			++nRegAct
		EndIF
		
		IF Len(aDados)>0                       

			&(cTabPRO)->(dbSelectArea(cTabPRO))
			&(cTabPRO)->(dbSetOrder(1))

			IF(cTabHRP=="NMLOFORM")
				
				IF Len(aValDat)>0
					For nI:= 1 to Len(aValDat)
						cKeyFor := MHPvalFMU(aValDat[nI],"RC3_CODIGO")
						cSecFor := MHPvalFMU(aValDat[nI],"RC3_SEQFOR")
						cOpe001 := MHPvalFMU(aValDat[nI],"RC3_FORM01")
						cOperan := MHPvalFMU(aValDat[nI],"RC3_OPERA1")
						cOpe002 := MHPvalFMU(aValDat[nI],"RC3_FORM02")
						cResult := MHPvalFMU(aValDat[nI],"RC3_RESULT")

						cVarAux:="  (***Info guardada!)"					    
						IF !MHPGuarReg(cTabHrp,cTabPRO,.F.,aValDat[nI],cIdxTab,@cMsnGua)             
							cVarAux:="  (***Error al guardar!)"
						EndIF
						u_MHPMenLog(Left(cKeyFor,6) + "  " + Left(cSecFor,6) + "  " + Left(cOpe001,30)+ "  " + Left(cOperan,16)+ "  " + Left(cOpe002,16) + "  " + Left(cResult,16) + cVarAux)

						IF lCKGWar
							cMsgAux:=MHPCkFMU(cKeyFor,cSecFor,cOpe001,cOperan,cOpe002,cResult)
							IF !empty(cMsgAux) 
								u_MHPMenLog(cMsgAux)
							EndIF
						EndIF
					Next
				EndIF

			EndIF

			If AllTrim(cTabHRP)=="NMLOHISM"	.And. AllTrim(cTabPro) == "SRD"
				// Verificar que no se dupliquen los registros por cambio de proceso
				// RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC
				nPosSRD := Array(7)
				nPosSRD[1] := aScan(aDados,{|x| AllTrim(x[1])== "RD_FILIAL" })
				nPosSRD[2] := aScan(aDados,{|x| AllTrim(x[1])== "RD_MAT" })
				nPosSRD[3] := aScan(aDados,{|x| AllTrim(x[1])== "RD_DATARQ" })
				nPosSRD[4] := aScan(aDados,{|x| AllTrim(x[1])== "RD_PD" })
				nPosSRD[5] := aScan(aDados,{|x| AllTrim(x[1])== "RD_SEMANA" })
				nPosSRD[6] := aScan(aDados,{|x| AllTrim(x[1])== "RD_SEQ" })
				nPosSRD[7] := aScan(aDados,{|x| AllTrim(x[1])== "RD_CC" })
				cKeyFor := aDados[nPosSRD[1],2]
				cKeyFor += aDados[nPosSRD[2],2]
				cKeyFor += aDados[nPosSRD[3],2]
				cKeyFor += aDados[nPosSRD[4],2]
				cKeyFor += If( nPosSRD[5]>0, aDados[nPosSRD[5],2], Space( TamSx3( "RD_SEMANA" )[1] ) )
				cKeyFor += aDados[nPosSRD[6],2]
				cKeyFor += If( nPosSRD[7]>0, aDados[nPosSRD[7],2], Space( TamSx3( "RD_CC" )[1] ) )
				Do While SRD->( dbSeek(cKeyFor) )
					aDados[nPosSRD[6],2] := If( Empty(aDados[nPosSRD[6],2]) , "0" , Soma1( aDados[nPosSRD[6],2] ) )
					cKeyFor := aDados[nPosSRD[1],2]
					cKeyFor += aDados[nPosSRD[2],2]
					cKeyFor += aDados[nPosSRD[3],2]
					cKeyFor += aDados[nPosSRD[4],2]
					cKeyFor += If( nPosSRD[5]>0, aDados[nPosSRD[5],2], Space( TamSx3("RD_SEMANA")[1] ) )
					cKeyFor += aDados[nPosSRD[6],2]
					cKeyFor += If( nPosSRD[7]>0, aDados[nPosSRD[7],2], Space( TamSx3("RD_CC")[1] ) )
				Enddo
			Endif
			
			IF (MHPGuarReg(cTabHrp,cTabPRO,lConValid,aDados,cIdxTab,@cMsnGua))
				cVarAux:="  (***Info guardada!)"				    
				++nRegAct
			Else
				cVarAux:="  (***Error al guardar!)"
				++nRegErr
			EndIF

			IF cTabHRP=="NMLOFORM"
				cKeyFor := MHPvalFMU(aDados,"RC3_CODIGO")
				cSecFor := MHPvalFMU(aDados,"RC3_SEQFOR")
				cOpe001 := MHPvalFMU(aDados,"RC3_FORM01")
				cOperan := MHPvalFMU(aDados,"RC3_OPERA1")
				cOpe002 := MHPvalFMU(aDados,"RC3_FORM02")
				cResult := MHPvalFMU(aDados,"RC3_RESULT")
				u_MHPMenLog(Left(cKeyFor,6) + "  " + Left(cSecFor,6) + "  " + Left(cOpe001,30)+ "  " + Left(cOperan,16)+ "  " + Left(cOpe002,16) + "  " + Left(cResult,16) + cVarAux)

				IF lCKGWar
					cMsgAux:=MHPCkFMU(cKeyFor,cSecFor,cOpe001,cOperan,cOpe002,cResult)                
					IF !empty(cMsgAux) 
						u_MHPMenLog(cMsgAux)
					EndIF
				EndIF
			Else
				u_MHPMenLog(cMsnGua)
				u_MHPMenLog("-----------------------------------------------------------------------------------------------------------")				
			EndIF
			
		EndIF

		++nRegPro
		oPrcss:IncRegua2("Procesando ... "+ AllTrim(Str(nRegPro)) +" de " + AllTrim(Str(nRegTot)))	

	End //WHILE

	If cTabHRP=="NMLOFORM"
		u_MHPMenLog("-----------------------------------------------------------------------------------------------------------")				
	EndIF
	
	(cTabTmp)->( dbCloseArea() )	                   
	
	MHPImCkFMU()
	
	If !oPrcss:lEnd
		u_MHPMenLog("Termina la migración para la tabla " +cTabHRP+" "+ cDesTab +", registros migrados:" + AllTrim(Str(nRegAct)) + " no migrados: " + AllTrim(Str(nRegErr)))
	Else
		u_MHPMenLog("El proceso fue cancelado tablas: " +cTabHRP+" -> "+ cDesTab +", registros migrados:" + AllTrim(Str(nRegAct)) + " no migrados: " + AllTrim(Str(nRegErr)))
	EndIF
	
	cDesTab:= cDesTab+Space(30)
	MHPInsRpt(cTabHRP +"." +SubStr(cDesTab,1,30)+Space(5)+ ;
	          cTabPRO + Space(8) +                         ;
	          Right(Str(nRegTot),10) + Space(8) +          ;
	          Right(Str(nRegAct),10) + Space(8) +          ;
	          Right(Str(nRegTot-nRegAct),10) )

Return .T.   


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPImCkFMU   ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Analiza la formulación entre tipos de datos                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/      
Static Function MHPImCkFMU()
local nI:=0
	IF Len(aMenCkF)>1
		u_MHPMenWarning(" ")
		u_MHPMenWarning("Análisis semántico de la formula...: "+ aMenCkF[1])
		u_MHPMenWarning("-----------------------------------------------------------------------------------------------------------")
		For nI:= 2 to Len(aMenCkF)
			If !Empty(aMenCkF[nI])
				u_MHPMenWarning(aMenCkF[nI])
			endIF
		Next
	EndIF  
	aMenCkF:={}
Return 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCkFMU   ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Analiza la formulación entre tipos de datos                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/      
Static Function MHPCkFMU(cKeyFor,cSecFor,cOpe001,cOperan,cOpe002,cResult)

Local cTabMn1:=""
Local cCamMn1:=""
Local cTabMn2:=""
Local cCamMn2:=""
Local cTip1 := MHPTDMnem(cOpe001,@cTabMn1,@cCamMn1)
Local cTip2 := MHPTDMnem(cOpe002,@cTabMn2,@cCamMn2)
Local cTipR := MHPTDMnem(cResult,@cTabMn2,@cCamMn2)
Local cMen00:=""
Local cMen01:=""
	
	
	IF left(AllTrim(cOpe001),1)=="#"
		Return ""
	EndIF

	cOperan:=upper(AllTrim(cOperan))

/*	IF cOperan=="MUEVE"
		cTip2 := MHPTDMnem(cOpe002,@cTabMn2,@cCamMn2)
		cTipR := MHPTDMnem(cResult,@cTabMn2,@cCamMn2)
	EndIF
*/
	Do Case
		Case cOperan ==  "SUMA"	
			IF (cTip1=="N" .AND. cTip2=="N" .AND. cTipR=="N" ) .Or. ;
			   (cTip1=="F" .AND. cTip2=="N" .AND. cTipR=="N" ) .Or. ;
			   (cTip1=="N" .AND. cTip2=="F" .AND. cTipR=="N") 
				Return ""
			ElseIF cTip1=="C" .Or. cTip2=="C" .Or. cTipR=="C" .Or. cTipR=="F" 
				cMen00:=">>>Warning:Posible error por tipos de datos" 
				
			EndIF
		Case cOperan==  "RESTA"
			IF (cTip1=="N" .AND. cTip2=="N" .AND. cTipR=="N" ) .Or. ;
			   (cTip1=="F" .AND. cTip2=="N" .AND. cTipR=="N" ) .Or. ;
			   (cTip1=="N" .AND. cTip2=="F" .AND. cTipR=="N") 
				Return ""
			ElseIF cTip1=="C" .Or. cTip2=="C" .Or. cTipR=="C" .Or. cTipR=="F" 
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "MULTIPLICA"
			IF (cTip1=="N" .AND. cTip2=="N" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "DIVIDE"
			IF (cTip1=="N" .AND. cTip2=="N" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "TRUNCA"
			IF (cTip1=="N" .Or. cTip1=="") .AND. (cTip2=="N" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "RESIDUO"
			IF (cTip1=="N" .AND. cTip2=="N" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "REDONDEA"
			IF (cTip1=="N" .Or. cTip1=="") .AND. (cTip2=="N" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "EXPONENTE"
			IF (cTip1=="N" .AND. cTip2=="N" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "ETIQUETA"
			IF !Empty(cOpe001) .and. Empty(cOpe002) .And. Empty(cResult)
				Return ""
			Else
				cMen00:=">>>Warning:Favor de verificar la sintaxis ETIQUETA: OPERANDO1:<NombreEtiqueta>  Operador:ETIQUETA" 
			EndIF
		Case cOperan==  "SI_IGUAL"
			IF (!Empty(cTip1) .And. cTip1==cTip2 .And. !Empty(cResult))
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "SI_MAYOR"
			IF (cTip1 == "N" .And. cTip2=="N" .And. !Empty(cResult))
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "SI_MENOR"
			IF (cTip1 == "N" .And. cTip2=="N" .And. !Empty(cResult))
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "SI_DIFERENTE"
			IF (!Empty(cTip1) .And. cTip1==cTip2 .And. !Empty(cResult))
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "SALTA"
			IF Empty(cOpe001) .and. Empty(cOpe002) .And. !Empty(cResult)
				Return ""
			Else
				cMen00:=">>>Warning:Favor de verificar la sintaxis de SALTA...:  RESULTADO:<NombreEtiqueta>  "
			EndIF
		Case cOperan==  "MUEVE"
			IF Empty(cOpe001) .and. !Empty(cTip2) .And. cTip2==cTipR
				Return ""
			Else
				cMen00:=">>>Warning. El OPERANDO2 y el RESULTADO deben ser del mismo tipo (verifique tipo de dato de los operandos/mnemónicos)"
			EndIF
		Case cOperan==  "CONVIERTE_FECHA"
			IF Empty(cOpe001) .and. (cTip2=="N"  .Or. cTip2=="C" ).And. cTipR=="F"
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "SUMA_DIAS"
			IF ((cTip1=="N" .and. cTip2=="F") .Or. (cTip1=="F" .and. cTip2=="D") ) .And. (cTipR!="C")
				Return ""
			Else
				cMen00:=">>>Warning:Posible error por tipos de datos " 
			EndIF
		Case cOperan==  "BUSCA_PROCESO"
			IF Empty(cOpe001) .and. !Empty(cOpe002) .And. Empty(cResult) .And. cTip2=="C"
				Return ""
			Else
				cMen00:=">>>Warning.Favor de verificar la sintaxis de BUSCA_PROCESO...:  OPERANDO1:  Operador:BUSCA_PROCESO OPERANDO2:'valorCadena'" 
			EndIF
		Case cOperan==  "SUMA_IMPORTES"
			IF (cTip1=="C" .And. cTip2=="C" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Verificar la sintaxis de " +cOperan + ": OPERANDO1:Cadena1 " + cOperan + " OPERANDO2:Cadena2  RESULTADO: Numero" 
			EndIF
		Case cOperan==  "SUMA_UNIDADES"
			IF (cTip1=="C" .And. cTip2=="C" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Verificar la sintaxis de " +cOperan + ": OPERANDO1:Cadena1 " + cOperan + " OPERANDO2:Cadena2  RESULTADO: Numero"
			EndIF
		Case cOperan==  "UNIDADES_EMPRESA"
			IF (cTip1=="C" .And. cTip2=="C" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Verificar la sintaxis de " +cOperan + ": OPERANDO1:Cadena1 " + cOperan + " OPERANDO2:Cadena2  RESULTADO: Numero" 
			EndIF
		Case cOperan==  "IMPORTE_EMPRESA"
			IF (cTip1=="C" .And. cTip2=="C" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Verificar la sintaxis de " +cOperan + ": OPERANDO1:Cadena1 " + cOperan + " OPERANDO2:Cadena2  RESULTADO: Numero" 
			EndIF
		Case cOperan==  "UNIDADES_TOTAL"
			IF (cTip1=="C" .And. cTip2=="C" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Verificar la sintaxis de " +cOperan + ": OPERANDO1:Cadena1 " + cOperan + " OPERANDO2:Cadena2  RESULTADO: Numero"
			EndI
		Case cOperan==  "IMPORTE_TOTAL"
			IF (cTip1=="C" .And. cTip2=="C" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Verificar la sintaxis de " +cOperan + ": OPERANDO1:Cadena1 " + cOperan + " OPERANDO2:Cadena2  RESULTADO: Numero" 
			EndIF
		Case cOperan==  "SUMA_IMPHIS"
			IF (cTip1=="C" .And. cTip2=="C" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Verificar la sintaxis de " +cOperan + ": OPERANDO1:Cadena1 " + cOperan + " OPERANDO2:Cadena2  RESULTADO: Numero" 
			EndIF
		Case cOperan==  "SUMA_UNIHIS"
			IF (cTip1=="C" .And. cTip2=="C" .AND. cTipR=="N" )
				Return ""
			Else
				cMen00:=">>>Warning:Verificar la sintaxis de " +cOperan + ": OPERANDO1:Cadena1 " + cOperan + " OPERANDO2:Cadena2  RESULTADO: Numero" 
			EndIF
		Case cOperan==  "BUSCA"
			IF Empty(cOpe001) .and. !Empty(cTip2) .And. Empty(cResult)
				Return ""
			Else
				cMen00:=">>>Warningv:Verificar la sintaxis de " +cOperan + ": " + cOperan + " OPERANDO2:TablaX"
			EndIF
		Case cOperan==  "HASTA_IGUAL"
			IF cOpe001$"ELEMENTO" .and. (cTip2=="D" .or. cTip2=="N"  .Or. cTip2=="C") .And. Empty(cResult)
				Return ""
			Else
				cMen00:=">>>Warning.Verificar la sintaxis de " +cOperan + ": OPERANDO1:ELEMENTO_X   " +cOperan 
			EndIF
		Case cOperan==  "HASTA_MAYOR"
			IF cOpe001$"ELEMENTO" .and. (cTip2=="D" .or. cTip2=="N"  .Or. cTip2=="C") .And. Empty(cResult)
				Return ""
			Else
				cMen00:=">>>Warning.Verificar la sintaxis de " +cOperan + ": OPERANDO1:ELEMENTO_X   " +cOperan 
			EndIF
		Case cOperan==  "HASTA_MENOR"
			IF cOpe001$"ELEMENTO" .and. (cTip2=="D" .or. cTip2=="N"  .Or. cTip2=="C") .And. Empty(cResult)
				Return ""
			Else
				cMen00:=">>>Warning.Verificar la sintaxis de " +cOperan + ": OPERANDO1:ELEMENTO_X   " +cOperan 
			EndIF
	EndCase                        

	
	cMen01:=">>>Formula: "+ Left(cKeyFor,6)+ " Sec:"+ Left(cSecFor,6)+":"+  Left(cOpe001,16) + " " + Left(cOperan,16) + " " + Left(cOpe002,16)  + " = " + cResult

	IF len(aMenCkF)<=0
		aAdd(aMenCkF,AllTrim(cKeyFor))
	EndIF
	IF !Empty(cMen00)
		aAdd(aMenCkF,AllTrim(cMen00))
		aAdd(aMenCkF,cMen01)
		
	EndIF
	

					
Return cMen00 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPvalFMU   ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función que busca los valores de la formulacion            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/      
Static Function MHPvalFMU(aDats, cCamp)
Local cRet := ""
Local nPos := 0
	
	nPos  :=aScan(aDats,{|x| AllTrim(x[1])==AllTrim(cCamp)})
	If nPos>0
		cRet :=aDats[nPos][2]
	EndIF

	
	cRet+=Space(40)
	

					
Return cRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPTabMnem  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función que hace la relacióni de tablas de mnemonicos      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                             
Static Function MHPTabMnem(cMneTab)
Local cRetTab := " "
	
	IF Empty(cMneTab) 
		Return cRetTab
	EndIF    
	cMneTab:=lower(AllTrim(cMneTab))
	Do Case
		Case cMneTab ==  "nmcoempl"
			cRetTab := "SRA"
		Case cMneTab ==  "nmloproc"
			cRetTab := "RCJ"
		Case cMneTab ==  "nmloperi"
			cRetTab := "RCH"
		Case cMneTab ==  "nmcoinci"
			cRetTab := "RGB"
		Case cMneTab ==  "nmlopres"
			cRetTab := "SRK"
		Case cMneTab ==  "nmlotray"
			cRetTab := "RCP"
		Case cMneTab ==  "nmcodeps"
			cRetTab := "SQB"
		Case cMneTab ==  "nmloconc"
			cRetTab := "SRV"
		Case cMneTab ==  "molotrpr"
			cRetTab := "SR8"
		Case cMneTab ==  "nmloimss"
			cRetTab := "RCO"
		Case cMneTab ==  "nmlodfij"
			cRetTab := "RGB"
		Case cMneTab ==  "molodiad"
			cRetTab := "SRF"
	EndCase                          

Return cRetTab             

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPGInfMnem  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Extrae información de un mnemonico                          ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                               
Static Function MHPGInfMnem(cMne)
Local aRet := {}
Local nPos :=1

	nPos :=aScan(aDatRCA,{|x| AllTrim(Upper(x[1]))==AllTrim(Upper(cMne)) })
    IF nPos>0
		return aDatRCA[nPos]
	EndIF

	
		
Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPMnemMap  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Extrae el menmonico mapeado                                 ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                               
Static Function MHPMnemMap(cMne)
Local cRet := cMne

		IF SubStr(cMne,1,9)=="AUXILIAR-"
			cRet:= REPLACE(cMne,"AUXILIAR-","NAUX_") //'AUX_'+ SubStr(cMne,10,2)
		Else
			IF SubStr(cMne,1,9)=="ELEMENTO-" .And. AllTrim(SubStr(cMne,10,2))$"1234"
				cRet := "ELEMENTO_"+StrZero(Val(SubStr(cMne,10,2)),2)
			Else
				
				IF  !u_MHPEsNumero(cMne)
					IF  !u_MHPEsFecha(cMne)
						IF  !u_MHPEsConstante(cMne)
							cMne := u_MHCveMape("",cMne ,"_KEYNEM",cMne)
							cRet := Replace(cMne,"-","_")
						EndIF
				    EndIF
				EndIF
			EndIF
		EndIF
		
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPNewFmu  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Agrega un warning indicando su identificador                ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                   
Static Function MHPNewFmu(aDados,aValDat,cKeyFor,nIncFMU,cOpe01,cOpera,cOpe02,cResul)
Local nPos := 0

	nPos:=aScan(aDados,{|x| AllTrim(x[1])=="RC3_SEQFOR"})
	
	MHPFmuAdd(@aValDat,cKeyFor,StrZero(pSqForm,6),"#(MHP" + strzero(nIncFMU,3)+")..:"+cOpe01,cOpera,cOpe02,cResul,.T.)
	pSqForm:=pSqForm+1
	IF nPos>0
		aDados[nPos][2]:=StrZero(pSqForm,6)
	EndIF

Return 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPMnemMap  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Extrae el menmonico mapeado                                 ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                   
Static Function MHPExeMnem( cTabMne,cCamMne,vValDef ,nIncFMU,cTabTmp,cCamTmp)
Local cRet:= vValDef
Default cTabTmp :=""
Default cCamTmp :=""

	nIncFMU:=0
	IF cTabMne == "SRA" .And. cCamMne=="RA_SITFOLH"
		IF AllTrim(vValDef)=="1" 
			cRet:=Space(1)
		ElseIF AllTrim(vValDef)=="2" 
			cRet:="D"
		EndIF
		nIncFMU:=1

	ElseIF cTabMne == "SRA" .And. cCamMne=="RA_CVEZON"
		IF AllTrim(vValDef)=="1" 
			cRet:="A"
		ElseIF AllTrim(vValDef)=="2" 
			cRet:="B"
		ELSE
			cRet:="C"
		EndIF
		nIncFMU:=1
	ElseIF cTabMne=="RGB" .And. (cCamMne=="RGB_VALOR" .Or. cCamMne=="RGB_HORAS").And. cTabMne==cTabTmp .And. cCamMne==cCamTmp
		nIncFMU:=2
	EndIF
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPTDMnem  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Extrae el tipo de dato del mnemonico mapeado a partir de hrp±±
±±³ cMne ya viene mapeado                                                  ±±
±±³ cTab es un valor de salida y se coloca el nombre de tabla si el tipo=F ±±
±±³ cCam es un valor de salida y se coloca el nombre de campo si el tipo=F ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                               
Static Function MHPTDMnem(cMne,cTabMne,cCamMne)
Local cRet := ""
Local aInMne:= {}
Local nPosCaP := GdFieldpos("YZA_CAMPRO",aHeader)         
Local nPosTDP := GdFieldpos("YZA_TIPDAP",aHeader)
Local cDGEMPL := ""                           
Local aaaCols := {}

Default cTabMne := ""
Default cCamMne := ""

	cTabMne:= ""
	cCamMne:= ""
	IF Empty(cMne)
		return ""
	EndIF

	

	cMne:=AllTrim(cMne)
	If u_MHPEsFecha(cMne)
		return "F" //fecha
	EndIF
	If u_MHPEsNumero(cMne)
		return "N" //numero
	EndIF
	If u_MHPEsNumero(cMne)
		return "C" //cadena
	EndIF

	
	IF AllTrim(cMne) == "UNIDADES" .Or. AllTrim(cMne) == "IMPORTE" .Or. AllTrim(cMne) == "DATO_BASE" .Or. ;
	   AllTrim(cMne) == "ELEMENTO_01" .Or. AllTrim(cMne) == "ELEMENTO_02" .Or. AllTrim(cMne) == "ELEMENTO_02" .Or. AllTrim(cMne) == "ELEMENTO_04" 
		return "N"
	EndIF
	
	

	IF SubStr(cMne,1,5) == "NAUX_"
		return "N"
	EndIF
	IF SubStr(cMne,1,5) == "CAUX_"
		return "C"
	EndIF
	IF SubStr(cMne,1,5) == "DAUX_"
		return "F"
	EndIF
	IF SubStr(cMne,1,9) == "ELEMENTO_"
		return "N"
	EndIF
	
	aInMne:=MHPGInfMnem(cMne)
	
	IF Empty(aInMne)
		Return ""
	EndIF

	IF AllTrim(aInMne[4])=="F"
		IF aInMne[2] == "RCJ" 
			cDGEMPL:="oDGPROC"
		ElseIF aInMne[2] == "RCO" 
			cDGEMPL:="oDGIMSS"
        ElseIF aInMne[2] == "RCP"
			cDGEMPL:="oDGTRAY"
		ElseIF aInMne[2] == "RGB" 
			cDGEMPL:="oDGINCI"
		ElseIF aInMne[2] == "SQB" 
			cDGEMPL:="oDGDEPS"
		ElseIF aInMne[2] == "SR8" 
			cDGEMPL:="oDGFALT"
		ElseIF aInMne[2] == "SRA" 
			cDGEMPL:="oDGEMPL"
		ElseIF aInMne[2] == "SRK" 
			cDGEMPL:="oDGPRES"
		ElseIF aInMne[2] == "SRV" 
			cDGEMPL:="oDGCONC"
		ElseIF aInMne[2] == "SRF" 
			cDGEMPL:="oDGDIAD"
		EndIF
		
		cTabMne:=aInMne[2]
		cCamMne:=aInMne[3]
		IF !Empty(cDGEMPL)              
			aaaCols :=aClone(&(cDGEMPL):aCols)
			nPos:=aScan(aaaCols,{|x|  AllTrim(x[nPosCaP]) == AllTrim(upper(aInMne[3])) })
			cRet:=""
			IF nPos>0
				cRet:=SubStr(aaaCols[nPos][nPosTDP],1,1)
			EndIF
		EndIF
	Else
		cRet:=IIF(AllTrim(aInMne[4])=="D","F",aInMne[4])
				 
	EndIF
	
Return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLdMneEsp  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carga los mnemonicos especiales                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                               
Static Function MHPLdMneEsp(cKeyFor)
Local cStrSql:=""
Local cTabTmp


	aMneEsp:={}
	
	cStrSql := "SELECT DISTINCT for_keyfor,mne_keytab,mne_keynem,mne_condic FROM nmloform ,nmlomnem"
	cStrSql += " WHERE (for_opera1 = mne_keynem or for_opera2 = mne_keynem)"
	cStrSql += "   AND mne_condic IN ('ANIO','MES','DIA','DIA-SEMANA')"
	cStrSql += " ORDER BY for_keyfor "
	
	
	cTabTmp := U_MHPQuery(cStrSql,"HRP")
			 
	Do While !(cTabTmp)->(eof())
		aAdd(aMneEsp,{AllTrim((cTabTmp)->for_keyfor),AllTrim((cTabTmp)->mne_keytab),AllTrim((cTabTmp)->mne_keynem),AllTrim((cTabTmp)->mne_condic) })
		(cTabTmp)->(DBSKIP())     
	EndDo            
	(cTabTmp)->( dbCloseArea() )

	aAuxOcu:={}
	cStrSql := "SELECT DISTINCT for_keyfor,for_result FROM nmloform "
	cStrSql += " WHERE for_result LIKE 'AUXILIAR-%' "
	cStrSql += " ORDER BY for_keyfor"
	
	
	cTabTmp := U_MHPQuery(cStrSql,"HRP")
			 
	Do While !(cTabTmp)->(eof())
		aAdd(aAuxOcu,{AllTrim((cTabTmp)->for_keyfor),AllTrim((cTabTmp)->for_result) })
		(cTabTmp)->(DBSKIP())     
	EndDo            
	(cTabTmp)->( dbCloseArea() )
Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPVGenMne ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna el auxiliar correspondiente al mnemonico especial  ³±±
±±³            de día , mes o año                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                               
Static Function MHPVGenMne(cMnemo,cOperador,nIncFMU)
Local cRet := cMnemo
Local nPos :=0
Default nIncFMU:=0

	IF Empty(cMnemo)
		Return cMnemo
	EndIF

	cMnemo:=AllTrim(cMnemo)
	nPos :=aScan(aGenMne,{|x| AllTrim(x[5])==cMnemo })
    If nPos>0
		cRet:=aGenMne[nPos][6]
		nIncFMU :=11


	    IF "AUX_"$cRet
			cOperador:=AllTrim(cOperador)
			IF cOperador=="SUMA" .Or. cOperador=="MULTIPLICA"  .Or. cOperador=="DIVIDE"  .Or. cOperador=="MUEVE" .Or.;
			   cOperador=="MUEVE" .Or. cOperador=="RESIDUO"  .Or. cOperador=="REDONDEA"  .Or. cOperador=="EXPONENTE" .Or.;
			   cOperador=="SI-MAYOR" .Or. cOperador=="SI-MENOR"  .Or. cOperador=="HASTA-IGUAL"  .Or. cOperador=="HASTA-MAYOR" .Or.;
			   cOperador=="HASTA-MENOR"
					cRet:=Replace(cRet,"CAUX_","NAUX_")
			EndIF
		EndIF
	EndIF


	
REturn cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPGMneEsp ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Genera la formulación especial para ANIO,MES DIA           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                               
Static Function MHPGMneEsp(cKeyFor,aDatos)
Local nPos := 0
Local nPAux:= 0
Local nII  := 1

Local aAuxLib :={}
Local cNemMap:=""
Local cAux:=""
Local nAux:=""
Local nJJ:=0                   

	aGenMne:={}

	cKeyFor:=AllTrim(cKeyFor)
	nPos :=	aScan(aMneEsp,{|x| x[1]==cKeyFor})
    IF nPos<=0
		Return 
	EndIF

	nPAux:= aScan(aAuxOcu,{|x| x[1]==cKeyFor})
	IF nPAux>0
		Do While aAuxOcu[nPAux][1]==cKeyFor
			aAdd(aAuxLib,aAuxOcu[nPAux][2])
			nPAux:=nPAux+1
		    IF nPAux>Len(aAuxOcu)
				Exit 
			EndIF
		EndDO
	EndIF
	


	Do While aMneEsp[nPos][1]==cKeyFor
		For nJJ:= 1 to 99
			cAux="AUXILIAR-"+strZero(nJJ,2)
			nPAux:=aScan(aAuxLib,cAux)
		    IF nPAux<=0
				aAdd(aAuxLib,cAux)
				cAux:="CAUX_"+strZero(nJJ,2)
				nAux:="NAUX_"+strZero(nJJ,2)
				Exit
			EndIF
		Next
		IF SubSTR(cAux,1,8)=="AUXILIAR"
			exit //No hay auxiliares libres
		EndIF
		IF !Empty(aMneEsp[nPos][2])
			cNemMap:= MHPMnemMap(aMneEsp[nPos][3])
			aAdd(aGenMne,{aMneEsp[nPos][1],aMneEsp[nPos][2],aMneEsp[nPos][3],aMneEsp[nPos][4],cNemMap,cAux,nAux})
		EndIF
		nII +=1	
		nPos+=1
		IF nPos>Len(aMneEsp)
			Exit 
		EndIF
	EndDo            


	IF Len(aGenMne)<=0
		Return 
	EndIF
	pSqForm+=1
	MHPFmuAdd(@aDatos,cKeyFor,StrZero(pSqForm,6),"#(MHP010)..:Ajuste de formula op:DIA,MES y ANIO","","","",.T.)
	
	FOR nII:= 1 to Len(aGenMne)
		cOper  :=aGenMne[nII][4]
		cNemMap:=aGenMne[nII][5]
		cAux   :=aGenMne[nII][6]
		nAux   :=aGenMne[nII][7]
		
		
		pSqForm+=1
		MHPFmuAdd(@aDatos,cKeyFor,StrZero(pSqForm,6),"",cOper,cNemMap,nAux,.T.)
		pSqForm+=1
		MHPFmuAdd(@aDatos,cKeyFor,StrZero(pSqForm,6),nAux,"VALTOSTR","0",cAux,.T.)
	Next
	pSqForm+=1
	MHPFmuAdd(@aDatos,cKeyFor,StrZero(pSqForm,6),"#(MHP010)..:Termina ajuste de formula op:DIA,MES y ANIO","","","",.T.)
	
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCamMnem  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función que hace la relación de campos  de mnemonicos      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                               
Static Function MHPCamMnem(cMneTab,cMneCam,cTipDat)
Local cRetCam := " "
Local nPosCaP := GdFieldpos("YZA_CAMPRO",aHeader)
Local nPosTDP := GdFieldpos("YZA_TIPDAP",aHeader)
Local nPosCaH := GdFieldpos("YZA_CAMHRP",aHeader)                       
Local nPos    := 0
Default cTipDat:= "N"

	
	
	
	IF Empty(cMneTab) .Or. Empty(cMneCam)
		Return cRetCam
	EndIF
	
	cMneTab:=AllTrim(Upper(cMneTab))
	cMneCam:=AllTrim(Upper(cMneCam))
	
	
	IF cMneTab ==  "NMCOEMPL" .Or. cMneTab ==  "NMCODEPS" .Or. cMneTab ==  "NMLOCENC" .Or. ;
	   cMneTab ==  "NMCOPUES" .Or. cMneTab ==  "NMLOCONC" .Or. cMneTab ==  "NMLOCATE" .Or. ;
	   cMneTab ==  "NMLOLOCP" .Or. cMneTab ==  "NMLOTRAY" .Or. cMneTab ==  "NMLOPROC" .Or. ;	   
	   cMneTab ==  "NMLOPERI" .Or. cMneTab ==  "NMCOINCI" .Or. cMneTab ==  "NMLOPRES" .Or. ;
	   cMneTab ==  "NMLOIMSS" .Or. cMneTab ==  "NMLOACUM" .Or. cMneTab ==  "MOLOTRPR" .Or. ;	   
	   cMneTab ==  "MOLODIAD" 
                      
		IF Len(&("oDG" + SubStr(cMneTab,5,4)):aCols)>0
			nPos := aScan(&("oDG" + SubStr(cMneTab,5,4)):aCols,{|x|  AllTrim(x[nPosCaH]) == AllTrim(upper(cMneCam)) })
			IF nPos>0
				cRetCam := &("oDG" + SubStr(cMneTab,5,4)):aCols[nPos][nPosCaP]                   
				cTipDat := &("oDG" + SubStr(cMneTab,5,4)):aCols[nPos][nPosTDP]
			EndIF
		EndIF

	Else
		Do Case    
			Case lower(cMneCam) == "cia_ca1aux" 
				cRetCam :=  " "
			Case lower(cMneCam) == "cia_ca2aux" 
				cRetCam :=  " "
			Case lower(cMneCam) == "beb_impfij" 
				cRetCam :=  " "     
			Case lower(cMneCam) == "beb_tipben" 
				cRetCam :=  " "     
			Case lower(cMneCam) == "beb_porpar" 
				cRetCam :=  " "     
			Case lower(cMneCam) == "tab_suemin" 
				cRetCam :=  " "     
			Case lower(cMneCam) == "dfi_ca1aux" 
				cRetCam :=  " "      	
			Case lower(cMneCam) == "dfi_ca2aux" 
				cRetCam :=  " "      	
			Case lower(cMneCam) == "dfi_cantid" 
				cRetCam :=  "RGB_HORAS"
			Case lower(cMneCam) == "dfi_import" 
				cRetCam :=  "RGB_VALOR"
		EndCase    	                           
	EndIF
	
	cTipDat := SubStr(cTipDat,1,1)
Return cRetCam               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPEliAntMig  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función encargada de eliminar la información antes de migra³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function MHPEliAntMig(cAlias,cRango)         
Local _cGetDB := TcGetDb()
Local cStrSql := "DELETE FROM " + RetSqlName(cAlias) + IIF(Empty(cRango),""," WHERE " + cRango)
                           
	_cGetDB:= Upper(_cGetDB)
	If "ORA"$_cGetDB .Or. "SQL"$_cGetDB .And. Empty(cRango)
		cStrSql := "TRUNCATE TABLE  " + RetSqlName(cAlias)
	EndIF

	u_MHPDebug(cStrSql)           	  
	IF TCSQLExec( cStrSql ) <> 0
		UserException("Falla Protheus " + cStrSql )
	EndIF
	
	conOut(cStrSql)

Return .T.

user Function MHPRetVal(Valor,cTipDaH,cTipDaP,cValDef,ValFun,cTabPro,cCamPro,lHayFun,lHayCon)
Local nTam :=0
Local nDec :=0
Local nTamCaP := u_MHPTamCamp(cTipDaP,@nTam,@nDec)

	IF SubStr(cTipDaP,1,1)=="C"            //CAMPO CARACTER EN PROTHEUS
		IF lHayFun
			IF !Empty(ValFun)
				IF ValType(ValFun)=="D"
					Return dToS(ValFun)
				ElseIF ValType(ValFun)=="N"
					Return SubStr(AllTrim(Str(ValFun))+space(100),1,nTamCaP)
				ElseIF ValType(ValFun)=="L"
					Return SubStr(IIF(ValFun,"T","F")+space(100),1,nTamCaP)				
				Else
					Return SubStr(ValFun,1,nTamCaP)
				EndIF
			EndIF	
		EndIF

		IF Empty(Valor) .Or. lHayFun
			IF lHayCon
				IF valType(cValDef)=="C"
					Return SubStr(cValDef,1,nTamCaP)
				ElseIF valType(cValDef)=="N"
					Return SubStr(AllTrim(Str(cValDef)),1,nTamCaP)
				ElseIF valType(cValDef)=="D"
					Return SubStr(dToS(cValDef),1,nTamCaP)
				EndIF
			EndIF
			Return SubStr(Space(100),1,nTamCaP)
		EndIF                       

		IF SubStr(cTipDaH,1,1)=="N"        
			IF valType(Valor)=="C"                                     
				Return SubStr(AllTrim(Valor)+space(100),1,nTamCaP)
			Else
				Return SubStr(AllTrim(Str(Valor))+space(100),1,nTamCaP)
			EndIF
		ElseIF SubStr(cTipDaH,1,1)=="F"   
			Return SubStr(Valor,1,nTamCaP)//el valor fecha ya viene como string
		EndiF
		                 
		IF "_FILIAL"$cCamPro
			IF Empty(xFilial(cTabPro)) .And. Empty(_cFilDes)
				Return xFilial(cTabPro)
			Else
				Return _cFilDes				
			EndIF
		EndIF
		
		Return SubStr(Valor,1,nTamCaP)    
		
	ElseIF SubStr(cTipDaP,1,1)=="N"         //CAMPO NUMERICO DE PROTHEUS
		//Prioridad Función de usuario 
		IF lHayFun
			IF !Empty(ValFun) 
				IF ValType(ValFun)=="D"
					Return Val(dTos(ValFun))
				ElseIF ValType(ValFun)=="C"
					Return Val(ValFun)     
				ElseIF ValType(ValFun)=="L"
					Return IIF(ValFun,1,0)
				Else
					Return ValFun
				EndIF
			EndIF	
		EndIF
		
		//Si el valor del campo es nulo o bien se ejecuto una funcion de usuario que retorno vacio se regresa 0    
		IF Empty(Valor)  .Or. lHayFun
			IF lHayCon
				IF valType(cValDef)=="C"
					Return Val(cValDef)
				Else
					Return 0
				EndIF
			Else
				Return 0
			EndIF
		EndIF           
		
		
		IF SubStr(cTipDaH,1,1)=="C"   
			Return Val(Valor)
		ElseIF SubStr(cTipDaH,1,1)=="F"   
			Return val(Valor)//el valor fecha ya viene como string
		EndiF		
		          
		IF valType(Valor)=="N"
			IF Valor == 0                     //////////////ERRROR
				Return Val(cValDef)
			EndIF	                  
			IF Val(SubStr("999999999999999999999999999999",1,if(nTamCaP<=1 .or. nDec<=0 ,nTamCaP,nTamCaP-1)))>=Valor
				Return Valor
			Else                                       
				u_MHPMenLog(cCamPro + " " +cTipDaP + " := " + AllTrim(Str(Valor))  + "  <------ Valor demasiado grande para ")
				Return 0
			EndIF
		EndIF		
				        
		Return 0     
		
	ElseIF SubStr(cTipDaP,1,1)=="F"            //CAMPO FECHA EN PROTHEUS
		//Prioridad Función de usuario 
		IF lHayFun
			IF !Empty(ValFun)
				IF ValType(ValFun)=="N"
					Return sToD(AllTrim(Str(ValFun)))
				ElseIF ValType(ValFun)=="C"
					Return sToD(AllTrim(ValFun))
				ElseIF ValType(ValFun)=="L"
					Return cTod("  /  /  ")
				Else
					Return ValFun
				EndIF
			EndIF	
		EndIF
			
		IF Empty(Valor) .Or. lHayFun
			IF lHayCon
				IF valType(cValDef)=="C"
					Return sToD(cValDef)
				ElseIF valType(cValDef)=="N"
					Return sToD(AllTrim(Str(ValFun)))
				ElseIF valType(cValDef)=="D"
					Return ValFun
				Else
					Return cTod('  /  /  ')
				EndIF
			Else
				Return cTod('  /  /  ')
			EndIF
		EndIF  		         
		
		IF SubStr(cTipDaH,1,1)=="C"   
		    IF Len(Valor) != 8 .Or. Len(Valor) != 8
				Return sToD(Valor)
			EndIF
		ElseIF SubStr(cTipDaH,1,1)=="N"   
			Return sToD(Valor)//el valor fecha ya viene como string
		EndiF		

		Return sToD(Valor)
	EndIF
	
Return Valor                                              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLoadDA  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función encargada de cargar los datos adicionales del empl.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MHPLoadDA(nKeyEmp)
Local cTabTmp //:= CriaTrab(Nil,.F.)          
Local cQuery  := ""

	
	cQuery := " SELECT * FROM NMLODATA"
	cQuery += " WHERE DAT_KEYEMP  = " + Str(nKeyEmp)
	cQuery += " ORDER BY DAT_KEYPAR "

	cTabTmp := U_MHPQuery(cQuery,"HRP")

	aDatAdic := {}
	Do While !(cTabTmp)->(eof())     
		aAdd(aDatAdic , {(cTabTmp)->DAT_KEYEMP,(cTabTmp)->DAT_KEYPAR,(cTabTmp)->DAT_VALPAR})
		(cTabTmp)->(DBSKIP())     
	EndDo            
	(cTabTmp)->( dbCloseArea() )	
Return .T.              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLdPPer    ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Función encargada de cargar los datos adicionales del empl.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MHPLdPPer()
Local cTabTmp //:= CriaTrab(Nil,.F.)          
Local cQuery  := ""      

	
	cQuery := " SELECT distinct PER_KEYPRO,PER_KEYPER,PER_KEYNOM FROM NMLOPERI"
	cQuery += " ORDER BY PER_KEYPRO,PER_KEYPER"

	cTabTmp := U_MHPQuery(cQuery,"HRP")

	aPerPro := {}
	Do While !(cTabTmp)->(eof())     
		aAdd(aPerPro , {(cTabTmp)->PER_KEYPRO,(cTabTmp)->PER_KEYPER,(cTabTmp)->PER_KEYNOM})
		(cTabTmp)->(DBSKIP())     
	EndDo            
	(cTabTmp)->( dbCloseArea() )	

Return .T.              



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPVADIC  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca un dato adicional del empleado y lo regresa          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPVADIC(cKeyPar)
Local nPos := 0
Local cRet := ""

	nPos := aScan(aDatAdic,{|x| AllTrim(upper(x[2]))==AllTrim(upper(cKeyPar)) })
	IF (nPos<=0)
		Return cRet
	EndIF
	
	cRet := aDatAdic[nPos][3]
Return cRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHCveMape ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna la clave mapeada                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user Function MHCveMape(cTabHRP,cCveHRP,cCamHRP,vValDef)
Local cRet := " "        
Local nPos := 0    
Local cTabTmp //:= CriaTrab(Nil,.F.)              
                                                           

Local nPTab  := GdFieldpos("YZD_TABHRP",aHeadTra)
Local nPCam  := GdFieldpos("YZD_CAMHRP",aHeadTra)
Local nPCve  := GdFieldpos("YZD_CVEHRP",aHeadTra)                              
Local nPMap  := GdFieldpos("YZD_CVEMAP",aHeadTra)                              

Default cCamHRP:= "PAM_CVESEC"
Default vValDef:= " "


	IF !Empty(cTabHRP)
		cTabHRP:=allTrim(cTabHRP)
		IF len(cTabHRP)<=4
			cTabHRP:="TT."+cTabHRP
		EndIF
		
	EndIF

                

	IF !Empty(cTabHRP)
		nPos := aScan(aTrans,{|x| AllTrim(x[nPTab]) + AllTrim(x[nPCam] + AllTrim(x[nPCve]) )== AllTrim(cTabHRP) + AllTrim(cCamHRP) + AllTrim(cCveHRP)})
	Else
		nPos := aScan(aTrans,{|x| SubStr(AllTrim(x[nPCam]),4,7) + AllTrim(x[nPCve]) == AllTrim(cCamHRP) + AllTrim(cCveHRP)})
	EndIF
	IF (nPos<=0)
		Return vValDef
	EndIF             
	         
	cRet:= aTrans[nPos][nPMap]	

Return cRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCgDescConc ³Autor  ³ Román Díaz       ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPLdPrcs()


	cStrSql := "SELECT PRO_KEYPRO,PRO_TIPSAL FROM NMLOPROC "
	
	cTabTmp := U_MHPQuery(cStrSql,"HRP")
	aInfProc := {}
	Do While !(cTabTmp)->(eof())
		aAdd(aInfProc,{cValToChar((cTabTmp)->PRO_KEYPROC),(cTabTmp)->PRO_TIPSAL })
		(cTabTmp)->(DBSKIP())     
	EndDo            
	(cTabTmp)->( dbCloseArea() )

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCgDescConc ³Autor  ³ Román Díaz       ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPLdEFNasc()

  aEFNasc := {}
  aAdd(aEFNasc,{"AS","AGS"}) 
  aAdd(aEFNasc,{"BC","BC"}) 
  aAdd(aEFNasc,{"BS","BCS"}) 
  aAdd(aEFNasc,{"CC","CAMP"}) 
  aAdd(aEFNasc,{"CS","CHIS"}) 
  aAdd(aEFNasc,{"CH","COAH"}) 
  aAdd(aEFNasc,{"CL","COAH"}) 
  aAdd(aEFNasc,{"CM","COL"}) 
  aAdd(aEFNasc,{"DF","DF"}) 
  aAdd(aEFNasc,{"DG","DUR"}) 
  aAdd(aEFNasc,{"GT","GTO"}) 
  aAdd(aEFNasc,{"GR","GRO"}) 
  aAdd(aEFNasc,{"HG","HGO"}) 
  aAdd(aEFNasc,{"JC","JAL"}) 
  aAdd(aEFNasc,{"MC","MEX"}) 
  aAdd(aEFNasc,{"MN","MICH"}) 
  aAdd(aEFNasc,{"MS","MOR"}) 
  aAdd(aEFNasc,{"NT","NAY"}) 
  aAdd(aEFNasc,{"NL","NL"}) 
  aAdd(aEFNasc,{"OC","OAX"}) 
  aAdd(aEFNasc,{"PL","PUE"}) 
  aAdd(aEFNasc,{"QT","QRO"}) 
  aAdd(aEFNasc,{"QR","QR"}) 
  aAdd(aEFNasc,{"SP","SLP"}) 
  aAdd(aEFNasc,{"SL","SIN"}) 
  aAdd(aEFNasc,{"SR","SON"}) 
  aAdd(aEFNasc,{"TC","TAB"}) 
  aAdd(aEFNasc,{"TS","TAMP"}) 
  aAdd(aEFNasc,{"TL","TLAX"}) 
  aAdd(aEFNasc,{"VZ","VER"}) 
  aAdd(aEFNasc,{"YN","YUC"}) 
  aAdd(aEFNasc,{"ZS","ZAC"}) 
  aAdd(aEFNasc,{"NE","EX"}) 
REturn  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPCgDescConc ³Autor  ³ Román Díaz       ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPLdDescConc()
Local cStrSql:=""
Local cTabTmp


	aDescConc:={}
	cStrSql := "SELECT con_keycon,con_descon FROM nmloconc "
	cStrSql += " ORDER BY con_keycon"

	cTabTmp := U_MHPQuery(cStrSql,"HRP")
	Do While !(cTabTmp)->(eof())
		aAdd(aDescConc,{(cTabTmp)->CON_KEYCON,SubStr((cTabTmp)->CON_DESCON,1,40)})
		(cTabTmp)->(DBSKIP())     
	EndDo            
	(cTabTmp)->( dbCloseArea() )


Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLdaConLicen ³Autor  ³ Román Díaz     ³ Data ³ 10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Lee las claves de licencia                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPLdaConLicen()
Local cStrSql:=""
Local cTabTmp


	aConLicen:={}
	cStrSql := "SELECT con_keycon,con_eqinom FROM moloconc "
	cStrSql += " ORDER BY con_keycon"

	cTabTmp := U_MHPQuery(cStrSql,"HRP")
	Do While !(cTabTmp)->(eof())
		aAdd(aConLicen,{(cTabTmp)->CON_KEYCON,IIF(empty((cTabTmp)->CON_EQINOM),'000',(cTabTmp)->CON_EQINOM) })
		(cTabTmp)->(DBSKIP())     
	EndDo            
	(cTabTmp)->( dbCloseArea() )


Return .T.             


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLdRCA     ³Autor  ³ Román Díaz       ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPLdRCA()
Local cStrSql:=""
Local cTabTmp
Local cNomTab := RetSqlName("RCA")


	aDatRCA:={}
	cStrSql := "SELECT RCA_MNEMON,RCA_ALIAS,RCA_CAMPO,RCA_TIPO FROM "+ cNomTab +" RCA "
	cStrSql += " WHERE D_E_L_E_T_ = ' '"
	cStrSql += " ORDER BY RCA_MNEMON"

	
	cTabTmp := U_MHPQuery(cStrSql)
	Do While !(cTabTmp)->(eof())
		aAdd(aDatRCA,{AllTrim((cTabTmp)->RCA_MNEMON),AllTrim((cTabTmp)->RCA_ALIAS),AllTrim((cTabTmp)->RCA_CAMPO),AllTrim((cTabTmp)->RCA_TIPO)})
		(cTabTmp)->(DBSKIP())     
	EndDo            
	(cTabTmp)->( dbCloseArea() )


Return .T.




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLdFmuDEAcum ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPLdFmuDEAcum()
Local cStrSql:=""
Local cTabTmp //:= CriaTrab(Nil,.F.)          

	aFrmDeAcum:={}
	cStrSql := "SELECT for_keyfor FROM nmloform  "
	cStrSql += " WHERE for_operad IN ('IMPORTE-EMPRESA','UNIDADES-EMPRESA','SUMA-UNIDADES','SUMA-IMPORTES')"
	cStrSql += " GROUP BY for_keyfor"

	cTabTmp := U_MHPQuery(cStrSql,"HRP")
	Do While !(cTabTmp)->(eof())
		aAdd(aFrmDeAcum,(cTabTmp)->FOR_KEYFOR)
		(cTabTmp)->(DBSKIP())     
	EndDo            
	(cTabTmp)->( dbCloseArea() )


Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHRetPams() ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
Static Function MHPMapBUSCA(vValAux)
Local cRet := vValAux
Local cTMp := ""

	If Empty(vValAux)
		REturn vValAux
	EndIF

	IF "TABLA_"$vValAux .Or. "TABLA-"$vValAux
		cTmp:=SubStr(vValAux,7)
	    IF !Empty(cTmp)
			cTmp:= u_MHCveMape("",cTmp ,"_KEYTAB",cTmp)
		    If !empty(cTmp)
				cRet := cTmp
			EndIF
		EndIF
	EndIF
	
	
	

Return cRet          
*/



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHRetPams() ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna un valor de la glcopams de acuerdo a la cvesec      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user Function MHRetPams(cCveTab,cValBus,cCamRet)
Local cRet := ""        
Local nPos := 0    
Local cTabTmp //:= CriaTrab(Nil,.F.)          
	nPos := aScan(aGlcopams,{|x| AllTrim(upper(x[1]))==AllTrim(upper(cCveTab)) })
	IF nPos <= 0
		cQuery := " SELECT * FROM glcopams"
		cQuery += " WHERE pam_keypar  = '" + cCveTab + "'"
		cQuery += " ORDER BY pam_keypar,pam_cvesec "
		cTabTmp := U_MHPQuery(cQuery,"HRP")
	                                
		Do While !(cTabTmp)->(eof())
			aAdd(aGlcopams,{(cTabTmp)->PAM_KEYPAR,(cTabTmp)->PAM_CVESEC,(cTabTmp)->PAM_NOMPAR,(cTabTmp)->PAM_FOLINI,(cTabTmp)->PAM_FOLFIN})
			(cTabTmp)->(DBSKIP())     
		EndDo            
		(cTabTmp)->( dbCloseArea() )
	EndIF
	
	nPos := aScan(aGlcopams,{|x| AllTrim(upper(x[1]))==AllTrim(upper(cCveTab)) })
	IF (nPos<=0)
		Return cRet
	EndIF
	               
	nPos := aScan(aGlcopams,{|x| AllTrim(upper(x[1]))+AllTrim(upper(x[2]))==AllTrim(upper(cCveTab)) + AllTrim(upper(cValBus))  })
	IF (nPos<=0)
		Return cRet
	EndIF             
	
	IF AllTrim(upper(cCamRet))="PAM_CVESEC"     
		cRet:= aGlcopams[nPos][2]
	ELSEIF AllTrim(upper(cCamRet))="PAM_NOMPAR" 
		cRet:= aGlcopams[nPos][3]
	ELSEIF AllTrim(upper(cCamRet))="PAM_FOLINI" 		
		cRet:= aGlcopams[nPos][4]	
	ELSEIF AllTrim(upper(cCamRet))="PAM_FOLFIN" 			
		cRet:= aGlcopams[nPos][5]	
	EndIF
Return cRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MPHMarcCKs ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Marca que tablas se han de migrar                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MPHMarcCKs(lCheck)     
Local nI := 0
	For nI := 1 to Len(aTablas)     
		IF !Empty(aTablas[nI,8]) .and. allTrim(aTablas[nI,1])!="*"
			&("lCk"+aTablas[nI,8]):=lCheck
			aTablas[nI,4]:Refresh()
		EndIF
	Next         
	           
	nContCk:=0	                
	IF lCheck
		nContCk:=3
	EndIF
	oFil01:lReadOnly := lCheck
         
	lCKDFij := lCheck            
	oCKDFij:Refresh()
Return                

user Function MPHCk1()
Local nI:=0     

                       
	nContCk:=0
	For nI := 1 to Len(aTablas)     
		IF !Empty(aTablas[nI,8])
			IF &("lCk"+aTablas[nI,8])
				nContCk+=1
			EndIF
		EndIF 
		IF nContCk>1
			exit 
		EndIF
	Next         


	
	conout(nContCk)

	
	oFil01:lReadOnly :=nContCk>1;


	
Return nContCk<=1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPGenRan ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Genera rangos para la tabla y campo especificado            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MHPGenRan(cTabRan,cTabPro,cRanHRP,cRanPRo)
Local cDBMS:=GetMv("MV_MIGHP02")    
                                                          
	IF Empty(cDBMS)
		cDBMS:="SQL"
	EndIF
	
	cTabRan:= AllTrim(cTabRan)                                    
	cTabPro:= AllTrim(cTabPro)
	cRanHRP:= ""                       
	cRanPRo:= ""
        
	IF u_MHPEsNumero(_cRanEmp)
		_cRanEmp:=strZero(Val(_cRanEmp),6)
	EndIF
	
	IF cTabRan =="NMLOPROC"            
		cRanHRP := u_MHPConstr(_cRanPro,"pro_keypro",.F.,cDBMS)
		cRanPRo := u_MHPConstr(_cRanPro,"RCJ_CODIGO",.T.,cDBMS)		
	EndIF

	IF cTabRan =="NMLOPERI"            
		cRanHRP := u_MHPConstr(_cRanPro,"per_keypro",.F.,cDBMS)
		cRanHRP += " AND " + u_MHPConstr(_cRanNom,"per_keynom",.F.,cDBMS)
		cRanHRP += " AND " + u_MHPConstr(_cRanPer,"per_keyper",.T.,cDBMS)				
		
		cRanPRo := u_MHPConstr(_cRanPro,"RCH_PROCES",.T.,cDBMS)
		cRanPRo += " AND " + u_MHPConstr(_cRanNom,"RCH_ROTEIR",.F.,cDBMS)
		//cRanPRo += " AND " + u_MHPConstr(_cRanPer,"per_keyper",.T.,cDBMS)						
	EndIF        

	IF cTabRan =="NMLOCXPR"            
		cRanHRP := u_MHPConstr(_cRanPro,"cxp_keypro",.F.,cDBMS)
		cRanPRo := u_MHPConstr(_cRanPro,cTabPro + "PROCES",.F.,cDBMS) 
	EndIF

	IF cTabRan =="NMCOEMPL" 
		cRanHRP := u_MHPConstr(_cRanPro,"emp_keypro",.F.,cDBMS)
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"emp_keyemp",.F.,cDBMS)		

		IF cTabPro=="SRA"
			cRanPRo := u_MHPConstr(_cRanPro,"RA_PROCES",.T.,cDBMS)				
			cRanPRo += " AND " + u_MHPConstr(_cRanEmp,"RA_MAT",.T.,cDBMS)
		EndIF
		IF cTabPro=="SPF"
			cRanPRo += " " + u_MHPConstr(_cRanEmp,"PF_MAT",.T.,cDBMS)
		EndIF
	EndIF	
	IF cTabRan =="NMLOTRAY"
		cRanHRP := u_MHPConstr(_cRanPro,"emp_keypro",.F.,cDBMS)
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"emp_keyemp",.F.,cDBMS)		

		
		IF cTabPro == "RCP"
			cRanPRo := u_MHPConstr(_cRanEmp,"RCP_MAT",.T.,cDBMS)
		ELSEIF cTabPro == "SR3"
			cRanPRo := u_MHPConstr(_cRanEmp,"R3_MAT",.T.,cDBMS)
		ELSEIF cTabPro == "SR3"
			cRanPRo := u_MHPConstr(_cRanEmp,"R7_MAT",.T.,cDBMS)
		ENDIF
	EndIF	
	IF cTabRan =="NMLOBENE"
		cRanHRP := u_MHPConstr(_cRanPro,"emp_keypro",.F.,cDBMS)
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"emp_keyemp",.F.,cDBMS)		
		
		IF cTabPro == "SRB"
			cRanPRo := u_MHPConstr(_cRanEmp,"RB_MAT",.T.,cDBMS)
		ENDIF
	EndIF	

	IF cTabRan =="NMCOFALT"
		cRanHRP := u_MHPConstr(_cRanPro,"emp_keypro",.F.,cDBMS)
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"emp_keyemp",.F.,cDBMS)	
		
		cRanPRo := u_MHPConstr(_cRanEmp,"R8_MAT",.T.,cDBMS)
	EndIF			             
	IF cTabRan =="MOLOTRPR"
		cRanHRP := u_MHPConstr(_cRanPro,"emp_keypro",.F.,cDBMS)
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"emp_keyemp",.F.,cDBMS)	

		cRanPRo := u_MHPConstr(_cRanEmp,"R8_MAT",.T.,cDBMS)
	EndIF			             
	IF cTabRan =="NMCOINCI"
		cRanHRP := u_MHPConstr(_cRanPro,"inc_keypro",.F.,cDBMS)
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"inc_keyemp",.F.,cDBMS)		
		
		cRanPRo := u_MHPConstr(_cRanPro,"RGB_PROCES",.T.,cDBMS)
		cRanPRo += " AND " + u_MHPConstr(_cRanEmp,"RGB_MAT",.T.,cDBMS)		
	EndIF		
	IF cTabRan =="MOLODIAD"
		cRanHRP := u_MHPConstr(_cRanPro,"emp_keypro",.F.,cDBMS)
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"emp_keyemp",.F.,cDBMS)	
		
		cRanPRo := u_MHPConstr(_cRanEmp,"RF_MAT",.T.,cDBMS)		
	EndIF		

	IF cTabRan =="NMLOPRES"
		cRanHRP := u_MHPConstr(_cRanPro,"emp_keypro",.F.,cDBMS)
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"emp_keyemp",.F.,cDBMS)	
		
		cRanPRo := u_MHPConstr(_cRanEmp,"SRK_MAT",.T.,cDBMS)					
	EndIF		
	IF cTabRan =="NMLOAMOR"
		cRanHRP := u_MHPConstr(_cRanPro,"emp_keypro",.F.,cDBMS)
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"emp_keyemp",.F.,cDBMS)	    
		
		cRanPRo := u_MHPConstr(_cRanEmp,"RCK_MAT",.T.,cDBMS)							
	EndIF		

	IF cTabRan =="NMWKMOVT"     
		cRanHRP := u_MHPConstr(_cRanPro,"mov_keypro",.F.,cDBMS)		   
		cRanHRP += " AND " + u_MHPConstr(_cRanPer,"mov_keyper",.T.,cDBMS)				
		cRanHRP += " AND " + u_MHPConstr(_cRanNom,"mov_keynom",.F.,cDBMS)						
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"mov_keyemp",.F.,cDBMS)						


		cRanPro := u_MHPConstr(_cRanPro,"RC_PROCES",.T.,cDBMS)		   
		//cRanHRP += " AND " + u_MHPConstr(_cRanPer,"mov_keyper",.T.,cDBMS)				
		cRanPro += " AND " + u_MHPConstr(_cRanNom,"RC_ROTEIR",.T.,cDBMS)						
		cRanPro += " AND " + u_MHPConstr(_cRanEmp,"RC_MAT",.T.,cDBMS)						
	EndIF		

	IF cTabRan =="NMLOACUM"     
		cRanHRP := u_MHPConstr(_cRanPro,"emp_keypro",.F.,cDBMS)		   
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"emp_keyemp",.F.,cDBMS)						

		cRanPro := u_MHPConstr(_cRanPro,"RG7_PROCES",.T.,cDBMS)		   
		cRanPro += " AND " + u_MHPConstr(_cRanEmp,"RG7_MAT",.T.,cDBMS)						
		
	EndIF		
	
	
	IF cTabRan =="NMLOHISM"     
		cRanHRP := u_MHPConstr(_cRanPro,"his_keypro",.F.,cDBMS)		   
		cRanHRP += " AND " + u_MHPConstr(_cRanPer,"his_keyper",.T.,cDBMS)				
		cRanHRP += " AND " + u_MHPConstr(_cRanNom,"his_keynom",.F.,cDBMS)						
		cRanHRP += " AND " + u_MHPConstr(_cRanEmp,"his_keyemp",.F.,cDBMS)						           

		cRanPro := u_MHPConstr(_cRanPro,"RD_PROCES",.T.,cDBMS)		   
		//cRanHRP += " AND " + u_MHPConstr(_cRanPer,"mov_keyper",.T.,cDBMS)				
		cRanPro += " AND " + u_MHPConstr(_cRanNom,"RD_ROTEIR",.T.,cDBMS)						
		cRanPro += " AND " + u_MHPConstr(_cRanEmp,"RD_MAT",.T.,cDBMS)								
	EndIF		

	IF cTabRan =="NMLOFORM"     
		cRanHRP := u_MHPConstr(_cRanFor,"for_keyfor",.T.,cDBMS)		   
		cRanPro :=  u_MHPConstr(_cRanFor,"RC3_CODIGO",.T.,cDBMS)	
	EndIF
	IF cTabRan =="NMLOENFM"     
		cRanHRP := u_MHPConstr(_cRanFor,"enf_keyfor",.T.,cDBMS)		   
		cRanPro :=  u_MHPConstr(_cRanFor,"RC2_CODIGO",.T.,cDBMS)	
	EndIF


Return cRanHrp


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPInsRpt ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inserta un mensaje al arreglo de cifras de control          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPInsRpt(cMensaje)

	_SecLog := _SecLog + 1      
 //	aAdd(_TabLog,{_SecLog,cTabla,nTotReg,nRegMig,cMen})
 	aAdd(_TabLog,cMensaje)

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSelCount ³Autor  ³ Román Díaz      ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Realiza el select count personalizado                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPSelCount(cTabHRP,cTabPRo,cRanHrp)
Local cRet:=""
Local cBD := u_MHPVPar("PAR010")
Local cStrSql:= "SELECT Count(*) as CUENTA FROM " 

	IF (allTrim(cTabHRP) == "NMLOCXPR" .AND. allTrim(cTabPro)=="RGA")
		IF "ORA"$Upper(cBD)	
			cStrSql := "SELECT Count( DISTINCT to_Char(cxp_keypro) || ' ' || to_Char(cxp_keynom)) as CUENTA FROM "
		ElseIF "INF"$Upper(cBD)	
			cStrSql := "SELECT Count(DISTINCT cxp_keypro) ||' '||cxp_keynom) as CUENTA FROM "
		Else
			cStrSql := "SELECT count( distinct convert(varchar(5),cxp_keypro)+ ' '+ convert(varchar(5),cxp_keynom) ) as CUENTA FROM "
		EndIF
	ELSEIF AllTrim(cTabHrp)=="NMLOTANU"                         
		cStrSql := "SELECT count(*)*4 as CUENTA FROM "
	ELSEIF AllTrim(cTabHrp)=="NMLOTRAY" //.And. allTrim(cTabPRo)=="RCP"
		
		IF allTrim(cTabPRo)=="SR7" .OR. allTrim(cTabPRo)=="SR3"
			cStrSql := "SELECT count(*) as CUENTA FROM NMCOEMPL,NMCOPUES,"
		ELSE
			cStrSql := "SELECT count(*) as CUENTA FROM NMCOEMPL,"
		ENDIF
	ELSEIF AllTrim(cTabHrp)=="NMLOPRES"  .Or. AllTrim(cTabHrp)=="MOLODIAD" .Or. AllTrim(cTabHrp)=="NMLOAMOR"  .Or. AllTrim(cTabHrp)=="MOLOTRPR" .Or. AllTrim(cTabHrp)=="NMLOBENE" .Or. AllTrim(cTabHrp)=="NMLOACUM" 
		cStrSql := "SELECT count(*) as CUENTA FROM NMCOEMPL,"
	ELSEIF AllTrim(cTabHrp)=="NMCOFALT" 
		cStrSql := "SELECT count(*) as CUENTA FROM NMCOEMPL,MOLOTRPR,"
	ElseIF AllTrim(cTabHrp)=="NMCOINCI" 
		cStrSql := "SELECT 1 as CUENTA FROM NMCOEMPL,"
	EndIF


	cRet:= cStrSql + cTabHrp + IF(Empty(cRanHrp) ,""," WHERE " + cRanHrp  )

	IF AllTrim(cTabHrp)=="NMCOINCI"                         

		cRet += " group by inc_keypro,inc_keyemp,inc_keyper,inc_keydep,inc_keypue, inc_keycon"
		cRet:=	Upper(cRet)
		cRet := cRet+ " UNION ALL " +Replace(Replace(REPLACE(cRet,"NMCOINCI","NMLODFIJ"),"INC_","DFI_"),"DFI_KEYPER","DFI_PERINI")
		
	EndIF
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPExcSelect ³Autor  ³ Román Díaz      ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Realiza algunas excepciones al select                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MHPExcepSelect(cTabHRP,cTabPro,cStrSql)
Local cRet:=cStrSql
//Local nPos:=0
Local cAux:=""

	IF (allTrim(cTabHRP) == "NMLOCXPR" .AND. allTrim(cTabPro)=="RGA")
 		cRet := "SELECT DISTINCT " + SubStr(cStrSql,9)
    ELSEIF AllTrim(cTabHrp)=="NMLOTANU"
	     cAux:= Replace(cStrSql,"FROM",",'ELEMENTO1' as TAN_NOMELE,'01' as TAN_ORDENN FROM ")
		 cStrSql:= cAux
		 cStrSql+= " UNION ALL " + Replace(cAux,"'ELEMENTO1' as TAN_NOMELE,'01'","'ELEMENTO2' as TAN_NOMELE,'02'")
		 cStrSql+= " UNION ALL " + Replace(cAux,"'ELEMENTO1' as TAN_NOMELE,'01'","'ELEMENTO3' as TAN_NOMELE,'03'") 
		 cStrSql+= " UNION ALL " + Replace(cAux,"'ELEMENTO1' as TAN_NOMELE,'01'","'ELEMENTO4' as TAN_NOMELE,'04'") 
		 cRet :=cStrSql
	ELSEIF AllTrim(cTabHrp)=="NMLOTRAY" //.And. AllTrim(cTabPro)=="RCP"
		
		IF allTrim(cTabPRo)=="SR7" .OR. allTrim(cTabPRo)=="SR3"
			cRet:=Replace(cStrSql,"NMLOTRAY","NMLOTRAY,NMCOEMPL,NMCOPUES")
		else
			cRet:=Replace(cStrSql,"NMLOTRAY","NMLOTRAY,NMCOEMPL")
		ENDIF
	ELSEIF AllTrim(cTabHrp)=="NMLOPRES" 
		cRet:=Replace(cStrSql,"NMLOPRES","NMLOPRES,NMCOEMPL")
	ELSEIF AllTrim(cTabHrp)=="NMLOAMOR" 
		cRet:=Replace(cStrSql,"NMLOAMOR","NMLOAMOR,NMCOEMPL")
	ELSEIF AllTrim(cTabHrp)=="MOLODIAD" 
		cRet:=Replace(cStrSql,"MOLODIAD","MOLODIAD,NMCOEMPL")
	ELSEIF AllTrim(cTabHrp)=="NMCOFALT" 
		cRet:=Replace(cStrSql,"NMCOFALT","NMCOFALT,NMCOEMPL,MOLOTRPR")
	ELSEIF AllTrim(cTabHrp)=="MOLOTRPR" 
		cRet:=Replace(cStrSql,"MOLOTRPR","MOLOTRPR,NMCOEMPL")
	ELSEIF AllTrim(cTabHrp)=="NMLOBENE" 
		cRet:=Replace(cStrSql,"NMLOBENE","NMLOBENE,NMCOEMPL")
	ELSEIF AllTrim(cTabHrp)=="NMLOACUM" 
		cRet:=Replace(cStrSql,"NMLOACUM","NMLOACUM,NMCOEMPL")
	EndIF

Return cRet
           
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPOrdSelect ³Autor  ³ Román Díaz      ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Crea un order personalizado                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPOrdSelect(cTabHRP,cTabPRo)
Local cRet := ""
	
	IF allTrim(cTabHRP) == "NMLOCXPR" 
		IF allTrim(cTabPro)=="SRM"
			cRet:= " ORDER BY CXP_KEYPRO,CXP_KEYNOM,CXP_NUMSEC "
		Else
			cRet:= " ORDER BY CXP_KEYPRO,CXP_KEYNOM "
		EndIF
	ELSEIF AllTrim(cTabHrp)=="NMLOTANU"
		cRet:= " ORDER BY 1,4"
	ELSEIF AllTrim(cTabHrp)=="NMLOTRAY" 
		IF cTabPRo=="SR3" .OR. cTabPRo=="SR7"
			cRet:= " ORDER BY TRA_KEYEMP,TRA_FECMOV,TRA_TIPMOV"
		EndIf
    ELSEIF AllTrim(cTabHrp)=="MOLODIAD"
		cRet:= " ORDER BY DIA_KEYEMP,DIA_KEYCON,DIA_FECINI"
	ElseIF alltrim(cTabHrp)=="NMCOINCI"
		//cRet:=" group by inc_keyemp, inc_keycon, inc_keypro, inc_keyper, inc_keydep, inc_keypue"
		cRet:= " ORDER BY 1,2,3,4,5,6"//inc_keyemp, inc_keycon, inc_keypro, inc_keyper, inc_keydep, inc_keypue"
	ElseIF alltrim(cTabHrp)=="NMLOFORM"
		cRet:= " ORDER BY FOR_KEYFOR,FOR_NUMINS"
	ElseIF alltrim(cTabHrp)=="NMLOPRES"
		cRet:= " ORDER BY PRE_KEYEMP,PRE_FECREG"
	ElseIF alltrim(cTabHrp)=="NMWKMOVT"
		cRet:= " ORDER BY MOV_KEYEMP,MOV_CA1AUX,MOV_KEYNOM,MOV_FECMOV,MOV_KEYCON"
	ElseIF alltrim(cTabHrp)=="NMLOHISM"
		cRet:= " ORDER BY HIS_KEYEMP,HIS_CA1AUX,HIS_KEYNOM,HIS_FECMOV,HIS_KEYCON"
	
	EndIF
Return cRet

static Function IniWarnings(TablaHRP,NomTab)
	TablaHRP:=AllTrim(TablaHRP)

	u_MHPMenWarning("===========================================================================================================")
	u_MHPMenWarning("RESUMEN DE WARNINGS ENCONTRADOS EN LA FORMULACIÓN "+dToC(Date()) + " " +Time()  )
	u_MHPMenWarning("===========================================================================================================")
	IF (TablaHRP=="NMCOEMPL")
		u_MHPMenWarning("Empleado      >> Warnings")
	ELSEIF (TablaHRP=="NMLOFORM")
		u_MHPMenWarning(" ")
		u_MHPMenWarning("REFERENCIAS INSERTADAS EN LA FORMULACIÓN 'POR EL MIGRADOR'")
		u_MHPMenWarning("----------------------------------------------------------")
		u_MHPMenWarning("MHP001: Cambio de valor en formula Ejem: EstatusEmpleado = 2 (inactivo en HRP)  por 'D' (baja en Protheus)")
		u_MHPMenWarning("MHP002: Posible duplicidad en resultado por campos que apuntan a una misma tabla/campo Ejem: datosFijos e Incidencias ")
		u_MHPMenWarning("MHP005: Se ha cambiado el operador (SUMA-UNIDADES/IMPORTE x UNIDADES/IMPORTE-EMPRESA) de acuerdo con el PAR025 ")
		u_MHPMenWarning("MHP010: Se han agregado lineas para poder usar los mnemónicos que tienen una condición de DIA,MES,AÑO          ")
		u_MHPMenWarning("MHP011: Se ha reemplazado el mnemonico del operando 1 o 2 de acuerdo con el tipo de condición DIA,MES,AÑO      ")
		u_MHPMenWarning("MHP020: Operador obsoleto Ejem: BUSCA-PARAMETRO")
		u_MHPMenWarning("MHP021: Operando obsoleto Ejem: VALOR-PARAMETRO")
		u_MHPMenWarning(" ")
	EndIF
	u_MHPMenWarning("===========================================================================================================")
Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPRanSELC ³Autor  ³ Román Díaz      ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Personaliza rango por tabla para el filtro de migra princ   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPRanSELC(lEsMuni,cTabHrp,cRanHrp,cTabPro)
Local cTabTab:=""
	IF AllTrim(cTabHrp)=="TT..MUNI"                         
		lEsMuni := .T.
		cTabTab := u_MHPVPar("PAR004")                                                    
		IF Empty(cTabTab)
			Return .F.
		EndIF                                                        
		cTabHrp := "GLCOPAMS"
		cRanHrp := "pam_keypar = '"+cTabTab+"' "
	EndIF
	IF (allTrim(cTabHRP) == "NMLOCXPR" .AND. allTrim(cTabPro)=="SRM")
		IF Len(aFrmDeAcum)<=1 
			MHPLdFmuDEAcum()
		EndIF
		IF Len(aDescConc)<=1
			MHPLdDescConc()
		EndIF
	EndIF
	IF allTrim(cTabHRP) == "NMCOEMPL" .And. AllTrim(cTabPro)=="SRA"
		IF Len(aEFNasc)<=0
			MHPLdEFNasc()
		EndIF
		IF Len(aInfProc)<=0
			MHPLdPrcs()
		EndIF
	EndIF
	IF allTrim(cTabHRP) == "NMLOTRAY" //.And. AllTrim(cTabPro)== "RCP"
		IF !empty(cRanHrp)
			cRanHrp+= " AND " 
		EndIF
		cRanHrp+=" TRA_KEYEMP = EMP_KEYEMP 
		IF AllTrim(cTabPro)== "RCP"
			cRanHrp+=" AND TRA_TIPMOV IN ('1','2','3','4','5','6','20') "
		ELSE //IF AllTrim(cTabPro)== "SR3" .Or. AllTrim(cTabPro)== "SR7"
			cRanHrp+=" AND TRA_KEYPUE = PUE_KEYPUE AND TRA_TIPMOV IN ('1','5') "
		EndIF
	EndIF
	IF allTrim(cTabHRP) == "NMCOFALT"
		IF !empty(cRanHrp)
			cRanHrp+= " AND " 
		EndIF
		cRanHrp+=" FAL_KEYEMP = EMP_KEYEMP AND FAL_KEYEMP = TRP_KEYEMP AND FAL_KEYTRP = TRP_KEYTRP"
	EndIF
	IF allTrim(cTabHRP) == "NMLOPRES"
		IF !empty(cRanHrp)
			cRanHrp+= " AND " 
		EndIF
		cRanHrp+=" PRE_KEYEMP = EMP_KEYEMP "
	EndIF
	IF allTrim(cTabHRP) == "MOLOTRPR"
		IF !empty(cRanHrp)
			cRanHrp+= " AND " 
		EndIF
		cRanHrp+=" TRP_KEYEMP = EMP_KEYEMP AND  TRP_KEYTRP  NOT IN (SELECT FAL_KEYTRP FROM NMCOFALT )"
	EndIF
	IF allTrim(cTabHRP) == "NMLOAMOR"
		IF !empty(cRanHrp)
			cRanHrp+= " AND " 
		EndIF
		cRanHrp+=" AMO_KEYEMP = EMP_KEYEMP "
		IF Len(aDescConc)<=1
			MHPLdDescConc()
		EndIF
	EndIF
	IF allTrim(cTabHRP) == "MOLODIAD"
		IF !empty(cRanHrp)
			cRanHrp+= " AND " 
		EndIF
		cRanHrp+=" DIA_KEYEMP = EMP_KEYEMP "
	EndIF	
	IF allTrim(cTabHRP) == "NMLOBENE"
		IF !empty(cRanHrp)
			cRanHrp+= " AND " 
		EndIF
		cRanHrp+=" BEN_KEYEMP = EMP_KEYEMP "
	EndIF	

	IF allTrim(cTabHRP) == "NMCOINCI" 
		IF !empty(cRanHrp)
			cRanHrp+= " AND " 
		EndIF
		cRanHrp+=" INC_KEYEMP = EMP_KEYEMP "
	EndIF		

	IF allTrim(cTabHRP) == "NMLOACUM" 
		IF !empty(cRanHrp)
			cRanHrp+= " AND " 
		EndIF
		cRanHrp+=" ACU_KEYEMP = EMP_KEYEMP "
		IF Len(aDescConc)<=1
			MHPLdDescConc()
		EndIF
	EndIF		
	IF allTrim(cTabHRP)=="NMLOFORM"
		IF Len(aDatRCA)<=1
			MHPLdRCA()
		EndIF
		
		IF Len(aMneEsp)<=1
			MHPLdMneEsp()
		EndIF
	EndIF                
	
	
		
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSeInc ³Autor  ³ Román Díaz         ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Hace el select especial para incidencias/datos fijos        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPSeInc(cTabla,aCamps,cFiltro,nPosCam,nPosTip,cDBMS)
Local cStrSql :=""	

	cStrSql:="SELECT inc_keyemp, inc_keycon, inc_keypro, inc_keyper, inc_keydep, inc_keypue,"
	cStrSql+=" sum(inc_cantid) inc_cantid, sum(inc_import) inc_import, sum(inc_diauno) inc_diauno, sum(inc_diados) inc_diados, "
	cStrSql+=" sum(inc_diatre) inc_diatre, sum(inc_diacua) inc_diacua, sum(inc_diacin) inc_diacin, sum(inc_diasei) inc_diasei, sum(inc_diasie) inc_diasie, "
	IF "SQL"$Upper(cDBMS)
		cStrSql+=" (SELECT Min(convert(char(8),INC_FECMOV,112)) FROM nmcoinci inc WHERE inc.inc_keyinc=inc_keyinc) as inc_fecmov "
	ElseIF "INF"$Upper(cDBMS) 
		cStrSql+=" (SELECT Min(substr(inc_fecmov || ' ',7,4) || substr(inc_fecmov || ' ',4,2) || substr(inc_fecmov || ' ',1,2)) FROM nmcoinci inc WHERE inc.inc_keyinc=inc_keyinc) as inc_fecmov "
	ElseIF "ORA"$Upper(cDBMS)
		cStrSql+=" (SELECT Min(to_char(inc_fecmov,'yyyyMMdd')) FROM nmcoinci inc WHERE inc.inc_keyinc=inc_keyinc) as inc_fecmov "	
	EndIF
	cStrSql+=" FROM nmcoinci,nmcoempl " + IF(Empty(cFiltro) ,""," WHERE " + cFiltro  )
	cStrSql+= " group by inc_keyemp, inc_keycon, inc_keypro, inc_keyper, inc_keydep, inc_keypue"
	cStrSql+= " UNION ALL "
	cStrSql+=" SELECT dfi_keyemp,dfi_keycon,dfi_keypro,dfi_perini,dfi_keydep,dfi_keypue,"
	cStrSql+=" Sum(dfi_cantid) ,SUM(dfi_import),0,0,0,0,0,0,0, "

	IF "SQL"$Upper(cDBMS)
		cStrSql+=" convert(char(8),dfi_fecmov,112) inc_fecmov "
	ElseIF "INF"$Upper(cDBMS) 
		cStrSql+=" ((substr(dfi_fecmov || ' ',7,4) || substr(dfi_fecmov || ' ',4,2) || substr(dfi_fecmov || ' ',1,2))  inc_fecmov "
	ElseIF "ORA"$Upper(cDBMS)
		cStrSql+=" to_char(dfi_fecmov,'yyyyMMdd') inc_fecmov "	
	EndIF
	cStrSql+=" FROM nmlodfij, nmcoempl" + IF(Empty(cFiltro) ,""," WHERE " + Replace(upper(cFiltro),"INC_","DFI_")  )
	cStrSql+=" GROUP BY dfi_keyemp,dfi_keycon,dfi_keypro,dfi_perini,dfi_keydep,dfi_keypue,dfi_fecmov"




	

		
Return cStrSql

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSeInc ³Autor  ³ Román Díaz         ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Hace el select especial para incidencias/datos fijos        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPFmuAdd(aDatos, cKeyFor,nNumSec,cOper1,cOperad,cOper2,cResult,lAddRen)
Local aDat:={}
Local nI :=0
Local cValStr:=""

Default lAddRen:= .T.
	
	IF pForAnt!=cKeyFor
		
		 MHPImCkFMU()
		u_MHPMenWarning(" ")
		u_MHPMenWarning("Formula modificada......:" + cKeyFor)
		u_MHPMenWarning("Form  Sec.       Warning     Operando 1           Operador                 Operando 2       Resultado")
		u_MHPMenWarning("-----------------------------------------------------------------------------------------------------------")
		
	EndIF
	pForAnt:=cKeyFor
	aAdd(aDat,{"RC3_CODIGO",cKeyFor,})	
	aAdd(aDat,{"RC3_SEQFOR",nNumSec,})
	aAdd(aDat,{"RC3_FORM01",cOper1,})	
	aAdd(aDat,{"RC3_OPERA1",SubStr(cOperad,1,16),})	
	aAdd(aDat,{"RC3_FORM02",cOper2,})	
	aAdd(aDat,{"RC3_RESULT",cResult,})	

	For nI:= 1 to Len(aDat)
		IF valType(aDat[nI][2])=="N"
			cValStr:=cValToCHar(aDat[nI][2])
		Else
			cValStr:=aDat[nI][2]
		EndIF

			
		//u_MHPMenLog(Left("**"+Space(10),10) + "  ("+Left(aDat[nI][1]+Space(10),10) + " " + Right(Space(10)+"",10) + ") := "+ Left(AllTrim(cValStr)+Space(47),47) )
		
	Next
	u_MHPMenWarning(cKeyFor + "  "+ nNumSec+" ... " + PADR(cOper1+Space(32),32) +" "+PADR(cOperad+Space(16),16)+" "+PADR(cOper2+Space(16),16)+" "+PADR(cResult+Space(16),16 ))
	//u_MHPMenLog("-----------------------------------------------------------------------------------------------------------")
	
	IF lAddRen
		aAdd(aDatos,aDat)	
	EndIF
Return 


Static Function MHPGuarReg(cTabHrp,cTabPRO,lConValid,aDados,cIdxTab,cMsnGua)
Local cLlave   := ""    
Local cIdxTmp  := ""
Local aRotAuto := {}
Local aRotina  := {}     
Local aButtons := {}
Local nOpcAuto := 3
Local nPos     := 0
Local nPosTiP  := GdFieldpos("YZA_TIPDAP",aHeader)
Local nPosCaP  := GdFieldpos("YZA_CAMPRO",aHeader)
Local lRet     := .F.
Local nI       := 0
Local cTipDaP  := ""
Local cMacro   := ""      
Local nX:=0
			

	//Begin Transaction
	
		lMigrado := .F.
		
		cLlave  := u_MHPValInd(cTabPro,aDados,cIdxTab,@cIdxTmp)
		nOpcAuto:= 3                                                           
		IF AllTrim(cTabHrp)=="NMCOFALT"  .And. AllTrim(cTabHrp)=="MOLOTRPR" 
		 //IF AllTrim(cTabHrp)!="NMCOFALT"  .And. AllTrim(cTabHrp)!="MOLOTRPR" 
			&(cTabPRO)->(dbGotop())
			IF &(cTabPRO)->(dbSeek(cLlave))
				nOpcAuto:= 4
			EndIF
		 EndIF
		/*IF AllTrim(cTabHrp)!="NMLOTANU"  .And. AllTrim(cTabHrp)!="NMLOPRES" 
			IF &(cTabPRO)->(dbSeek(cLlave))
				nOpcAuto:= 4
			EndIF
		EndIF
		*/
		//nOpcAuto:= If(MsSeek(cLlave),4,3)
		
		IF lConValid
			   
			lMsErroAuto:=.F.
			aRotAuto := WsAutoOpc(aDados)
			u_MHPMenLog(">>>Inicia validaciones internas de la tabla: "+cTabPro+" >>>>>>")
			AxCadastro(cTabPro,"Sincro HRP->PROTHEUS",/*cDel*/,/*cOk*/,aRotina,/*bPre*/,/*bVld*/,/*bTTS*/,/*bNoTTS*/,aRotAuto,nOpcAuto,aButtons,)		
	
			If lMsErroAuto
				aErro := GetAutoGRLog()
				cErro := Chr(13)+Chr(10)
				For nX := 1 To Len(aErro)
					cErro += aErro[nX] + Chr(13)+Chr(10)
				Next nX	    
				cMsnGua:=">>>Información no actualizada por error: [" + cIdxTab + "]=["+cIdxTmp +"] Error interno AxCadastro:" +allTrim(cErro)
				lMigrado:=.F.
	
			Else
				cMsnGua:=">>>Información actualizada con éxito: " + cIdxTab + ":"+cLlave
				lMigrado:=.T.
			EndIf		
		Else
			lMigrado:=.T.	           
			cMsnGua:="Información actualizada: " + cIdxTab + ":"+cIdxTmp
			If nOpcAuto==4
				&(cTabPRO)->(RecLock(cTabPRo,.F.))
			Else                                                  
				&(cTabPRO)->(RecLock(cTabPRo,.T.))
			EndIF
			FOR nI:= 1 to Len(aDados)        
				//No copia los datos de tipo memo
				nPos:=aScan(pODG,{|x| AllTrim(x[nPosCaP])==AllTrim(aDados[nI][1]) })
				IF (nPos>0)
					cTipDaP := pODG[nPos,nPosTiP]
					If subStr(cTipDaP,1,1)  <> "M"
						If Empty(aDados[nI][2]) == .F. .Or. subStr(cTipDaP,1,1) == "C"
							If subStr(cTipDaP,1,1) == 'C' 
								cMacro := cTabPro + "->"+aDados[nI][1]+ " := '" +  Replace(aDados[nI][2],"'"," ") + "'"
							ElseIF subStr(cTipDaP,1,1) == 'F'
								cMacro := cTabPro + "->"+aDados[nI][1]+ " := sToD('" +  dToS(aDados[nI][2]) +"')"
							Else
								cMacro := cTabPro + "->"+aDados[nI][1]+ " := " +  Str(aDados[nI][2])
							EndIF
							&(cMacro)
						EndIF                                                      
					EndIF
				EndIF
			Next     
			
			&(cTabPRO)->(MsUnlock())
			IF !lMigrado
				cMsnGua:="Warning posible error al actualizar : " + cIdxTab + ":"+cIdxTmp + " :Accion:"+Alltrim(str(nOpcAuto))
			EndIF
			
		EndIF				
	//End Transaction
Return lMigrado


