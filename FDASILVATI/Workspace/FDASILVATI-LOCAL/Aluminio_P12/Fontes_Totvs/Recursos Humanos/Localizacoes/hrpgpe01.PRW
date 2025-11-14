#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch" 
#DEFINE newLine Chr(10)+Chr(13)
#DEFINE VERSIONMIG "1.0.18"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ HRPGPE01 ³Autor  ³ Román Díaz            ³ Data ³10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configurador de tablas para sincronización                  ³±±
±±³          ³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Configuraciómn de tablas/campos							  ³±±
±±³			 ³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ARodriguez  ³16/06/11³-v 1.0.17 browse's configuracion tablas/campos   ³±±
±±³ARodriguez  ³04/07/11³-v 1.0.18 Evitar duplicidad en tabla SRD		  ³±±
±±³			   ³		³												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function HRPGPE01(_lFunMotor_)
Local oDlg      //Forma principal
Local nI       := 0                 

Default _lFunMotor_:=.F.
                    

private lFncMotor:=_lFunMotor_

Private _aCamEx := {}
Private _TabHRP := "" 
Private _TabPRO := ""
Private lConHrp := .F.
Private lDebPro := .T.                              
Private nConHRP := Nil                  
Private _F3YZA  := ""          
Private nContCk:=0     
Private _ldbFDate:= 1

Private oWzdFld   //Forders o Pestañas wizard
Private oDGIMSS,oDGCENC,oDGDEPS,oDGPUES,oDGLOCP,oDGNOMI,oDGPROC
Private oDGPERI,oDGMNEM,oDGENFM,oDGFORM,oDGCONC,oDGCXPR,oDGECXP
Private oDGMOVT,oDGHISM,oDGEMPL,oDGTRAY,oDGFALT,oDGINCI,oDGDIAD
Private oDGTRPR,oDGPRES,oDGAMOR,oDGPARM,oDGMAPE,oDGTRAN,ODGACUM
Private oDGTANU,oDGTABN,oDGMUNI,oDGPUE2,oDGCEN2,oDGCON2,oDGTurn
Private oDGBENE,oDGTSR3,oDGTSR7,oDGESPE
                                                                                
Private oGpoFld   //Forders o Pestañas
Private oInfFld   //Forders o Pestañas Infraestructura
Private oCNmFld   //Forders o Pestañas de catalogos de nomina
Private oEmpFld   //Forders o Pestañas Empleado
Private oNomFld   //Forders o Pestañas Nómina  



Private cCifCtl := ""
Private _TabLog := {}                                                      

Private lCKImss,lCKCenc,lCKPues,lCKDeps,lCKLocp,lCKNomi,lCKProc
Private lCKPeri,lCKMnem,lCKEnFM,lCKForm,lCKConc,lCKCxpr,lCKMovt
Private lCKHism,lCKEmpl,lCKFalt,lCKInci,lCKDiad,lCKTrpr,lCKPres
Private lCKAmor,lCKTray,LCKPams,lCKAcum,lCKTanu,lCKTabn,lCKMuni
Private lCKPue2,lCKEcxp,lCKCen2,lCKCon2,lCKTurn,lCKBene,lCKTSR3
Private lCKTSR7,lCkESPE,lCKDFij,oCKDFij
Private lCKElim := .F.
Private lCKGLog := .T.
Private lCKGWar := .T.

Private _cRanGen :=""	
Private _cRanNom := Space(40)
Private _cRanPro := Space(40)
Private _cRanPer := Space(100)
Private _cRanEmp := Space(100)
Private _cRanFor := Space(30)
Private _cFilDes := Space(2)
Private oFil01                              

Private nCompBD := 1
Private aGlcopams:= {}
Private aTablas := {}
Private nHanFile := Nil                                    
Private nHanFWar := Nil
Private cTxtLog  := ""
Private lGenArcLog:= .T.
Private oCbTab


Private aHeadMAP:= {}
Private aHeadPar:= {}
Private aHeadTra:= {}
Private aHeader := {}             
Private lMigrado:=.F.                                    

Private aTrans  := {}               
Private aMapeo  := {}               
Private aPARM   := {}       
Private aIMSS   := {}                              
Private aCENC   := {}
Private aCEN2   := {}
Private aDEPS   := {}
Private aPUE2	:= {}                     
Private aPUES	:= {}                     
Private aLOCP   := {}   
Private aNOMI   := {}     
Private aPROC   := {}     
Private aPERI   := {}
Private aMNEM   := {}
Private aENFM   := {}
Private aFORM   := {}                  
Private aCONC   := {}                  
Private aCON2   := {}                  
Private aCXPR   := {}
Private aECXP   := {}
Private aMOVT   := {}                     
Private aHISM   := {}  
Private aEMPL   := {}
Private aBENE   := {}
Private aTurn   := {}
Private aTRAY   := {}
Private aTSR3   := {}
Private aTSR7   := {}
Private aFALT   := {}
Private aINCI   := {}
Private aDIAD   := {}
Private aTRPR   := {}
Private aPRES   := {}
Private aAMOR   := {}
Private aACUM   := {}                                       
Private aTANU   := {}   
Private aTABN   := {}   
Private aMUNI   := {}                          
Private aESPE   := {}
Private aDAES   := {}
Private aCfgESPE   := {}
Private aCamObl := {} //Campo obligatorio      
Private aProp   := {}        
Private aTabsEsp:= {}                 
Private cRTabAnt :=""                         

Private _aTm001 := {}
Private _aTm002 := {}
Private _aTm003 := {}
Private _aTm004 := {}
Private _aTm005 := {}



                


	u_MHPDebug("Inicia migrador")                                                                    
	dbSelectArea("YZA")
	dbSelectArea("YZB")
	dbSelectArea("YZC")
	dbSelectArea("YZD")	

	if lFncMotor                        
		u_MHPDebug(">>> Ejecutando en modo: Transformación de datos")                                                                    
		lConHrp := .T.
	Else
		u_MHPDebug(">>>")                                                                    
		lConHrp := u_MHPOpenHRP(.F.)     
	EndIF

	
	
    //                                                                             alto,ancho                                                                                   
    
	DEFINE MSDIALOG oDlg TITLE "Asistente de migración del módulo nómina de HRP al módulo GPE de Protheus. Versión " + VERSIONMIG FROM 0,0 TO  560,800 OF oMainWnd PIXEL 
    
    //Crea las pestañas del asistente
    //Lin,Col
	@013,002 FOLDER oWzdFld OF oDlg PROMPT ;
	"&Paso 1. Conexión a HRP", "&Paso 2. Parámetros", "&Paso 3. Mapeo", "&Paso 4. Nuevas claves", "&Paso 5. Configuración", "&Paso 6. Migración", "&Paso 7. Cifras de control" PIXEL SIZE 396,250
     
	u_MHPLdDatPrin(oWzdFld)




   	IF lFncMotor
   		u_MHPDebug("El motor del migrador ha sido cargado")
   		

   	Else
	   //Crea los botones de siguiente y anterior
		DEFINE SBUTTON FROM 267,340 TYPE 22 ACTION u_MHPbtnSigPre(oWzdFld,.F.) ENABLE OF oDlg
		DEFINE SBUTTON FROM 267,370 TYPE 21 ACTION u_MHPbtnSigPre(oWzdFld,.T.) ENABLE OF oDlg	

		u_MHPDebug("El panel del migrador ha sido cargado")                               
		ACTIVATE MSDIALOG oDlg CENTER VALID u_MHPClose() ON INIT MHP_EncBar(oDlg)
	EndiF
	

Return .T.

                                 
    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLdDatPrin ³Autor  ³ Román Díaz       ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carga los datos de toda la configuración.                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/       
User Function MHPLdDatPrin(oWzdFld)


	u_MHPLdTCHP() //Carga las propiedades de tablas de hrp y protheus

	u_LoadCnHRP(oWzdFld,1)
	u_LoadParam(oWzdFld,2)
	u_LoadMapeo(oWzdFld,3)
	u_LoadTrans(oWzdFld,4)
	u_LoadConfi(oWzdFld,5)          
	
	u_LoadMigra(oWzdFld,6)     
	u_LoadCifCrtl(oWzdFld,7)     
	

Return .T.
        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHP_EncBar ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configura la barra de herramientas                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHP_EncBar(oObj,bObj)
Local oBar,oBtnSave,oBtnOk,oBtnHlp,oBtnCancel
Local lOk,lVolta,lLoop


	DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oObj
	oBar:bRClicked:={||AllwaysTrue()}
	
	DEFINE BUTTON oBtnHlp    RESOURCE "S4WB016N"  OF oBar ACTION MsgInfo("Ayuda","Ayuda del configurador") TOOLTIP "Help"                            
	DEFINE BUTTON oBtnSave   RESOURCE "SALVAR"    OF oBar ACTION u_MHPActInf()                             TOOLTIP "Guardar la información actual..."	
	DEFINE BUTTON oBtnReset  RESOURCE "PMSRRFSH"  OF oBar ACTION u_MHPResCFG()  TOOLTIP "Reinicia la configuración de default"
	DEFINE BUTTON oBtnCancel RESOURCE "FINAL"     OF oBar ACTION oObj:End()    							   TOOLTIP "Salir del configurador"
    
                                               
	

Return .T.                                                       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPbtnSigPre ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Guarda la información actual en el configurador             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPbtnSigPre(oWzdFld,bSiguie)                   
    IF bSiguie
		IF ((oWzdFld:NOPTION+1)<=Len(oWzdFld:aDialogs))
		    oWzdFld:NOPTION := oWzdFld:NOPTION + 1
		EndIF
	Else
		IF ((oWzdFld:NOPTION-1)>0)
		    oWzdFld:NOPTION := oWzdFld:NOPTION - 1
		EndIF
	EndIF
Return .T.






/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPActInf ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Guarda la información actual en el configurador             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPActInf()        
Local cTabla:=""
Local cCampo:=""      
Local nPTab := GdFieldpos("YZD_TABHRP",aHeadTra)
Local nPCam := GdFieldpos("YZD_CAMHRP",aHeadTra)                         
Local nI    := 1
Local nNumEle := Len(aTablas)+3
Local cTabHRP := ""
Local cTabPro := ""
Local cNomDGL := ""
                  
	IF Len(oDGTRAN:aCols)>0
		cTabla := oDGTRAN:aCols[1][nPTab]
		cCampo := oDGTRAN:aCols[1][nPCam]
	EndIF


	Begin Transaction	
		if lFncMotor                        
			conOut("Guardando configuración de parámetros " +AllTrim(Str(nI))+" de " + AllTrim(Str(nNumEle )))
			u_MHPSalTab(oDGPARM,aHeadPar,"YZB")			
		Else
			MsgRun("Guardando configuración de parámetros " +AllTrim(Str(nI))+" de " + AllTrim(Str(nNumEle )),,;
			{|| u_MHPSalTab(oDGPARM,aHeadPar,"YZB")})		
		EndIF
	End Transaction  
	nI += 1
	Begin Transaction	
		if lFncMotor
			conOut("Guardando configuración de mapeo de tablas " +AllTrim(Str(nI))+" de " + AllTrim(Str(nNumEle )))
			u_MHPSalTab(oDGMAPE,aHeadMap,"YZC")
		Else
			MsgRun("Guardando configuración de mapeo de tablas " +AllTrim(Str(nI))+" de " + AllTrim(Str(nNumEle )),,;
			{|| u_MHPSalTab(oDGMAPE,aHeadMap,"YZC")})	
		EndIF
	End Transaction     
	nI += 1	
	Begin Transaction	                                                  
		if lFncMotor	
			ConOut("Guardando configuración de claves mapeadas " +AllTrim(Str(nI))+" de " + AllTrim(Str(nNumEle )))
			u_MHPCopiGDTra()
			u_MHPSalTab(aTrans,aHeadTra,"YZD")
		Else
			MsgRun("Guardando configuración de claves mapeadas " +AllTrim(Str(nI))+" de " + AllTrim(Str(nNumEle )),,;
			{|| u_MHPCopiGDTra(),u_MHPSalTab(aTrans,aHeadTra,"YZD")})	
		EndIF
	End Transaction
		                                       
		                                               
	For nI := 1 to Len(aTablas)		 
		IF !Empty(aTablas[nI,8])
			cNomDGL := &("oDG"+aTablas[nI,8])
			cTabHRP := aTablas[nI,1]
			cTabPro := aTablas[nI,2]

			IF Alltrim(cTabHRP)=="*" //Es tabla especial
				u_MHPExNTabs(cRTabAnt,@cTabHRP,@cTabPro,.F.)
				
			EndIF
			
			/*IF cTabHRP=="NMLOCXPR" .And. cTabPro == "RGA"
				cNomDGL:="ECXP"                          
			ElseIF cTabHRP=="NMCOPUES" .And. cTabPro == "SQ3"
				cNomDGL:="PUE2"                          
			EndIF
			*/
			
			Begin Transaction                       
				IF !Empty(cTabHRP) 
					if lFncMotor					
						ConOut("Guardando configuración de " + SubStr(aTablas[nI,3],1,20) +".. " +AllTrim(Str(nI+3))+" de " + AllTrim(Str(nNumEle )))
						u_MHPSalCfg(cTabHRP,cTabPro,cNomDGL)						
					Else
						MsgRun("Guardando configuración de " + SubStr(aTablas[nI,3],1,20) +".. " +AllTrim(Str(nI+3))+" de " + AllTrim(Str(nNumEle )),,;
						{|| u_MHPSalCfg(cTabHRP,cTabPro,cNomDGL)})                                                                                     
					EndIF
				EndIF
			End Transaction                                                                                            
		EndIF
	Next


		
Return .T.                          



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPActInf ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Guarda la información actual en el configurador             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPClose
	If ( MsgYesNo("Deseas guardar los cambios de la configuración antes de salir?","Configurador"))
		u_MHPActInf()
	EndIF             
	IF !Empty(nConHRP)
 		IF nConHRP>0
			cMens := "Cerrando conexión  " + AllTrim(Str(nConHRP))
			u_MHPDebug(cMens) 			
	 		TCUNLINK(nConHRP)
	 	EndIF
 	EndIF
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPResCFG ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Reinicia la configuración a la de default                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MHPResCFG(lParam,lTabMap,lNewCve,lTabInf,lTabCat,lTabEmp,lTabNom)
Local oDlg
Local oBtnAce
Local oBtnCan
Local nList := 0        
Local oCheck1
Local oCheck2
Local oCheck3
Local oCheck4
Local oCheck5
Local oCheck6
Local oCheck7
Local oCheAll         
Local lCheAll := .F.      
Local nButton := 0

	lParam := .F.
	lTabMap:= .F.
	lNewCve:= .F.
	lTabInf:= .F.
	lTabCat:= .F.
	lTabEmp:= .F.
	lTabNom:= .F.



	DEFINE MSDIALOG oDlg TITLE "Secciones a reiniciar ..."  FROM 0,0 TO 300,320 OF oDlg PIXEL
	@ 05, 05 SAY   "Seleccione las secciones que desea reiniciar a la " SIZE 160,8 PIXEL OF oDlg
	@ 13, 05 SAY   "configuración de default" SIZE 160,8 PIXEL OF oDlg
	                                                                        
	         
	oCheck1 := TCheckBox():New(30,10,'Reiniciar parámetros...',,oDlg,100,20,,,,,,,,.T.,,,)
	oCheck2 := TCheckBox():New(40,10,'Tablas de mapeo de claves...',,oDlg,100,20,,,,,,,,.T.,,,)
	oCheck3 := TCheckBox():New(50,10,'Nuevas claves mapeadas...',,oDlg,100,20,,,,,,,,.T.,,,)
	oCheck4 := TCheckBox():New(60,10,'Configuración de tablas (Infraestructura)',,oDlg,200,20,,,,,,,,.T.,,,)			
	oCheck5 := TCheckBox():New(70,10,'Configuración de tablas (Catalogos de nómina)',,oDlg,200,20,,,,,,,,.T.,,,)			
	oCheck6 := TCheckBox():New(80,10,'Configuración de tablas (Empleado)',,oDlg,200,20,,,,,,,,.T.,,,)			
	oCheck7 := TCheckBox():New(90,10,'Configuración de tablas (Nómina)',,oDlg,200,20,,,,,,,,.T.,,,)			
					

	oCheAll := TCheckBox():New(120,10,'Selecciona todas',,oDlg,200,20,,,,,,,,.T.,,,)			
	oCheAll:bLClicked := {|| lCheAll:=!lCheAll, ;
							 lParam :=lCheAll,  ;
							 lTabMap:=lCheAll,  ;
							 lNewCve:=lCheAll,  ;
							 lTabInf:=lCheAll,  ;
							 lTabCat:=lCheAll,  ;
							 lTabEmp:=lCheAll,  ;
							 lTabNom:=lCheAll}
                                                 
	oCheck1:bLClicked := {|| lParam:=!lParam}
	oCheck2:bLClicked := {|| lTabMap:=!lTabMap}
	oCheck3:bLClicked := {|| lNewCve:=!lNewCve}
	oCheck4:bLClicked := {|| lTabInf:=!lTabInf}
	oCheck5:bLClicked := {|| lTabCat:=!lTabCat}
	oCheck6:bLClicked := {|| lTabEmp:=!lTabEmp}
	oCheck7:bLClicked := {|| lTabNom:=!lTabNom}
							
	

	oCheck1:bSetGet := {|| lParam }
	oCheck2:bSetGet := {|| lTabMap }
	oCheck3:bSetGet := {|| lNewCve }
	oCheck4:bSetGet := {|| lTabInf }
	oCheck5:bSetGet := {|| lTabCat }
	oCheck6:bSetGet := {|| lTabEmp }
	oCheck7:bSetGet := {|| lTabNom }
	         
	oBtnAce:= SButton():New(06,132,1,{|| nButton := 1, oDlg:End()},oDlg,.T.,,)
	oBtnCan:= SButton():New(20,132,2,{|| nButton := 0, oDlg:End()},oDlg,.T.,,)

	ACTIVATE MSDIALOG oDlg CENTER	
	   
	IF nButton==0
		Return 
	EndIF
	              
	#IFDEF WINDOWS	                   
	CursorWait()                      
	#ENDIF		
	IF lParam 
		u_MHPEliAntMig("YZB","")     
		u_MPHParams()
		oDGPARM:aCols := aPARM
		oDGPARM:Refresh()
	EndIF
	IF lTabMap
		u_MHPEliAntMig("YZC","")
		u_MHPLdYZC()     
		oDGMAPE:aCols := aMapeo
		oDGMAPE:Refresh()		       
	EndIF
	IF lNewCve
		u_MHPEliAntMig("YZD","")
		aTrans  := {}                                
		oDGTRAN:aCols := aTrans
		oDGTRAN:Refresh()	
	EndIF
	
//	IF lTabInf .Or. lTabCat .Or. lTabEmp .Or. lTabNom
//		u_LoadConfi(oWzdFld,5)
//	EndIF
	IF lTabInf
		u_MHPEliAntMig("YZA","YZA_TABHRP IN ('NMLOIMSS','NMLOCENC','NMCOPUES','NMCODEPS','NMLOCATE','NMLOLOCP','NMLOTABN','NMLOTANU','MOLOCONC','TT..MUNI')")
	EndIF
	IF lTabCat
		u_MHPEliAntMig("YZA","YZA_TABHRP IN ('NMLONOMI','NMLOPROC','NMLOPERI','NMLOMNEM','NMLOFORM','NMLOENFM','NMLOCONC','NMLOCXPR')")
	EndIF
	IF lTabEmp
		u_MHPEliAntMig("YZA","YZA_TABHRP IN ('NMCOEMPL','NMLOTRAY','NMCOFALT','NMCOINCI','MOLODIAD','MOLOTRPR','NMLOPRES','NMLOAMOR','NMLOBENE')")
	EndIF
	IF lTabNom
		u_MHPEliAntMig("YZA","YZA_TABHRP IN ('NMWKMOVT','NMLOHISM','NMLOACUM')")
	EndIF					                  
	IF lTabInf .Or. lTabCat .Or. lTabEmp .Or. lTabNom
		u_LoadConfi(oWzdFld,5)
	EndIF	
	#IFDEF WINDOWS
	CursorArrow() 
	#ENDIF	
	MsgInfo("Se ha reiniciado la información de default seleccionada..." ,"Valores predeterminados")	
Return .T.
