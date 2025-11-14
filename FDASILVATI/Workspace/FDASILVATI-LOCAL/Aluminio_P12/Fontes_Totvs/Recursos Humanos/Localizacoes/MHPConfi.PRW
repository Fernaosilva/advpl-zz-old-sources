#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch"
#DEFINE newLine Chr(10)+Chr(13)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MHPConfi ³ Autor ³ RDD					³ Data ³		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Migrador de HRP a Protheus								  ³±±
±±³          ³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Configuraciómn de tablas/campos							  ³±±
±±³			 ³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ARodriguez  ³16/06/11³-Inicializar todas las columnas de los browse's  ³±±
±±³			   ³		³												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/  

/////////////////////////////////////////////////////////////////////////////
//PESTAÑA CONFIGURACION CAMPOS


User Function LoadConfi(oWzdFld,nPestana)
Local oScroll
Local cCbTab
Local aCbTab:={"= = SELECCIONE = ="}
Local nI :=0
Local cTabHRP := ""
Local cTabPRO := ""

//Local oBtnTmp



	u_MHPHeadTab("YZA",@aHeader)
	u_MHPLdYZA()

	IF oDGIMSS != Nil
		oDGMUNI:aCols := aMuni
		oDGIMSS:aCols := aIMSS
		oDGCENC:aCols := aCENC
		oDGCEN2:aCols := aCEN2
		oDGDEPS:aCols := aDEPS
		oDGPUE2:aCols := aPUE2
		oDGPUES:aCols := aPUES
		oDGLOCP:aCols := aLOCP
		oDGNOMI:aCols := aNOMI
		oDGPROC:aCols := aPROC
		oDGPERI:aCols := aPERI
		oDGMNEM:aCols := aMNEM
		oDGENFM:aCols := aENFM
		oDGFORM:aCols := aFORM
		oDGCONC:aCols := aCONC
		oDGCON2:aCols := aCON2
		oDGCXPR:aCols := aCXPR
		oDGECXP:aCols := aECXP
		oDGMOVT:aCols := aMOVT
		oDGHISM:aCols := aHISM
		oDGEMPL:aCols := aEMPL
		oDGBENE:aCols := aBENE
		oDGTURN:aCols := aTurn
		oDGTRAY:aCols := aTRAY
		oDGTSR3:aCols := aTSR3
		oDGTSR7:aCols := aTSR7
		oDGFALT:aCols := aFALT
		oDGINCI:aCols := aINCI
		oDGDIAD:aCols := aDIAD
		oDGTRPR:aCols := aTRPR
		oDGPRES:aCols := aPRES
		oDGAMOR:aCols := aAMOR
		oDGPARM:aCols := aPARM
		ODGACUM:aCols := aACUM
		oDGTANU:aCols := aTANU
		oDGTABN:aCols := aTABN

		oDGMUNI:Refresh()
		oDGIMSS:Refresh()
		oDGCENC:Refresh()
		oDGCEN2:Refresh()
		oDGDEPS:Refresh()
		oDGPUE2:Refresh()
		oDGPUES:Refresh()
		oDGLOCP:Refresh()
		oDGNOMI:Refresh()
		oDGPROC:Refresh()
		oDGPERI:Refresh()
		oDGMNEM:Refresh()
		oDGENFM:Refresh()
		oDGFORM:Refresh()
		oDGCONC:Refresh()
		oDGCON2:Refresh()
		oDGCXPR:Refresh()
		oDGECXP:Refresh()
		oDGMOVT:Refresh()
		oDGHISM:Refresh()
		oDGEMPL:Refresh()
		oDGBENE:Refresh()
		oDGTurn:Refresh()
		oDGTRAY:Refresh()
		oDGTSR3:Refresh()
		oDGTSR7:Refresh()
		oDGFALT:Refresh()
		oDGINCI:Refresh()
		oDGDIAD:Refresh()
		oDGTRPR:Refresh()
		oDGPRES:Refresh()
		oDGAMOR:Refresh()
		oDGPARM:Refresh()
		ODGACUM:Refresh()
		oDGTANU:Refresh()
		oDGTABN:Refresh()
	Else

		//oBtnTmp :=   SButton():New( 05,05,2,{||u_ExecReport()},oWzdFld:aDialogs[nPestana],.T.,,)



		@004,002 SAY "Paso 4. Configuración de tablas/campos de HRP vs GPE. En esta sección debe hacer la relación de campo a campo de ambos sistemas. Puede colocar " SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]
		@012,002 SAY "constantes o bien una función de usuario. La prioridad es: Si se tiene que aplicar una función de usuario se aplica, después, si no hay función de " SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]
		@020,002 SAY "o ésta retorna un valor vacio se aplicará el valor constante. Si no se especifica valor constante se aplicará el valor del campo de HRP al campo de GPE" SIZE  400, 8 PIXEL OF oWzdFld:aDialogs[nPestana]

		@ 028,-1 SCROLLBOX oScroll HORIZONTAL VERTICAL SIZE 238,400 OF  oWzdFld:aDialogs[nPestana]  BORDER
		
	   //Crea las pestañas de infraestructura dentro de la pestaña 2
		//@032,002 FOLDER oGpoFld OF  oWzdFld:aDialogs[nPestana] PROMPT;
		@002,002 FOLDER oGpoFld OF  oScroll PROMPT;
		"&Infra - estructura", "&Catalogos nómina","&Empleado", "&Nómina", "&Tablas especiales"  PIXEL SIZE 390,204
		oGpoFld:aDialogs[1]:cCaption := "1. Infra - estructura"
		oGpoFld:aDialogs[2]:cCaption := "2. Catalogos nómina"
		oGpoFld:aDialogs[3]:cCaption := "3. Empleado"
		oGpoFld:aDialogs[4]:cCaption := "4. Movimientos de nómina"
		oGpoFld:aDialogs[5]:cCaption := "5. Tablas especiales"		


	   //Crea las pestañas de tablas dentro de infraestructura
		@004,002 FOLDER oInfFld OF oGpoFld:aDialogs[1] PROMPT ;
		"&Municipios","&Reg.patronal","&C.de Costo CTT","&C.de Costo SI3","&Deptos", "&Puestos(Cargos)","&Puestos(Func.)","&Loc.de pago","&Tab.Num.(Enc)","&Tab.Num.(Det)";
		PIXEL SIZE 385,186


		@004,002 FOLDER oCNmFld OF oGpoFld:aDialogs[2] PROMPT ;
		"&Nóminas","&Procesos","&Periodos","&Mnemónicos","&Formulas","&Det. de formulas","&Conceptos","&Tip.Ausencias","&Conc.X.Proc.","&Det.Conc.X.Proc.";
		PIXEL SIZE 385,186


		@004,002 FOLDER oEmpFld OF oGpoFld:aDialogs[3] PROMPT ;
		"&Empleados","&Turnos.SPF","&Trayectoria","&His.Sal.(enc)","&His.Sal.(det)","&Dependientes","&Faltas e incapa", "&Incidencias","&Dias derecho","&Ausentismo","&Prestamos","Amortizaciones";
		PIXEL SIZE 385,186


		@004,002 FOLDER oNomFld OF oGpoFld:aDialogs[4] PROMPT ;
	    "&Movimientos","&Acumulados","&Hist.Movtos." ;
		PIXEL SIZE 385,186
                                                      
      	oGpoFld:nOption := 3
		oGpoFld:nOption := 1
                         
		IF Empty(aTabsEsp)
			aAdd(aCbTab, "No hay ninguna tabla especial a migrar de HRP a GPE")			
		Else
			for nI:= 1 to Len(aTabsEsp)                               
				aAdd(aCbTab, aTabsEsp[nI][1] + "~" +aTabsEsp[nI][2]+"~......."+ aTabsEsp[nI][3])                                
			Next
		EndIF		

		@012,005 SAY "Seleccione la relación de tablas de acuerdo con la configuración del parámetro 801 al 899... "   	 SIZE  400, 8 PIXEL OF oGpoFld:aDialogs[5]
		@026,015 SAY "Relación de tablas:"   	 SIZE  400, 8 PIXEL OF oGpoFld:aDialogs[5]
		@024,066 COMBOBOX oCbTab VAR cCbTab ITEMS aCbTab SIZE 200,10 PIXEL OF oGpoFld:aDialogs[5];
				 ON CHANGE  (u_MHPExNTabs(cCbTab,@cTabHRP,@cTabPRO,.T.), u_MHPCCfgEsp(cCbTab,cTabHRP,cTabPRO), MHPUpdDGLEsp(cTabHRP,cTabPRO) , cRTabAnt:=cCbTab)
		                                                                                         
		@024,270 BUTTON "Refrescar" SIZE 30,11 PIXEL ACTION {|| oCbTab:AITEMS:=u_MHPTabEsp(@aTabsEsp,oDGPARM:aCols),oCbTab:Refresh()} OF oGpoFld:aDialogs[5]

		@024,304 BUTTON "Guardar configuración" SIZE 82,11 PIXEL ACTION {|| u_MHPExNTabs(cCbTab,@cTabHRP,@cTabPRO,.F.), u_MHPSalEsp(cTabHRP,cTabPRO), cRTabAnt:="" } OF oGpoFld:aDialogs[5]

	




				
				

		//Carga EL grid de municipios
		oDGMUNI	:= MsNewGetDados():New(	005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGMUNI:aCols[oDGMUNI:nAt] )",oInfFld:aDialogs[1],aHeader,aMUNI)

		//Carga el Grid de registros patronales
		oDGIMSS	:= MsNewGetDados():New(	005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGIMSS:aCols[oDGIMSS:nAt] )",oInfFld:aDialogs[2],aHeader,aIMSS)
		//Carga el Grid de centros de costo
		oDGCENC	:= MsNewGetDados():New(	005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGCENC:aCols[oDGCENC:nAt] )",oInfFld:aDialogs[3],aHeader,aCENC)

		//Carga el Grid de centros de costo
		oDGCEN2	:= MsNewGetDados():New(	005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGCEN2:aCols[oDGCEN2:nAt] )",oInfFld:aDialogs[4],aHeader,aCEN2)

		//Carga el Grid de Departamentos
		oDGDEPS := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGDEPS:aCols[oDGDEPS:nAt] )",oInfFld:aDialogs[5],aHeader,aDEPS)

		///Carga el Grid de cargos
		oDGPUE2	:= MsNewGetDados():New(	005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGPUE2:aCols[oDGPUE2:nAt] )",oInfFld:aDialogs[6],aHeader,aPUE2)

		///Carga el Grid de Puestos
		oDGPUES	:= MsNewGetDados():New(	005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGPUES:aCols[oDGPUES:nAt] )",oInfFld:aDialogs[7],aHeader,aPUES)

		//Carga el Grid de Departamentos
		oDGLOCP := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGLOCP:aCols[oDGLOCP:nAt] )",oInfFld:aDialogs[8],aHeader,aLOCP)
		//Carga el Grid de Departamentos
		oDGTANU := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGTANU:aCols[oDGTANU:nAt] )",oInfFld:aDialogs[9],aHeader,aTANU)
		//Carga el Grid de Departamentos
		oDGTABN := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGTABN:aCols[oDGTABN:nAt] )",oInfFld:aDialogs[10],aHeader,aTABN)

		//Carga el Grid de Departamentos
		oDGNOMI := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGNOMI:aCols[oDGNOMI:nAt] )",oCNmFld:aDialogs[1],aHeader,aNOMI)
		//Carga el Grid de Departamentos
		oDGPROC := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGPROC:aCols[oDGPROC:nAt] )",oCNmFld:aDialogs[2],aHeader,aPROC)
		//Carga el Grid de periodos
		oDGPERI := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
	               "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGPERI:aCols[oDGPERI:nAt] )",oCNmFld:aDialogs[3],aHeader,aPERI)
		//Carga el Grid de periodos
		oDGMNEM := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGMNEM:aCols[oDGMNEM:nAt] )",oCNmFld:aDialogs[4],aHeader,aMNEM)
		//Carga el Grid de encabezado de formulas
		oDGENFM := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGENFM:aCols[oDGENFM:nAt] )",oCNmFld:aDialogs[5],aHeader,aENFM)
		//Carga el Grid de detalle de formulas
		oDGFORM := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGFORM:aCols[oDGFORM:nAt] )",oCNmFld:aDialogs[6],aHeader,aFORM)
		//Carga el Grid de detalle de formulas
		oDGCONC := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGCONC:aCols[oDGCONC:nAt] )",oCNmFld:aDialogs[7],aHeader,aCONC)
		//Carga el Grid de detalle de formulas
		oDGCON2 := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGCON2:aCols[oDGCON2:nAt] )",oCNmFld:aDialogs[8],aHeader,aCON2)

		//Carga el Grid de detalle de formulas
		oDGECXP := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGECXP:aCols[oDGECXP:nAt] )",oCNmFld:aDialogs[9],aHeader,aECXP)
		//Carga el Grid de detalle de formulas
		oDGCXPR := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGCXPR:aCols[oDGCXPR:nAt] )",oCNmFld:aDialogs[10],aHeader,aCXPR)
		//Empleados
		oDGEMPL := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGEMPL:aCols[oDGEMPL:nAt] )",oEmpFld:aDialogs[1],aHeader,aEMPL)

					   //Empleados
		oDGTurn := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGTurn:aCols[oDGTurn:nAt] )",oEmpFld:aDialogs[2],aHeader,aTurn)

		//Empleados
		oDGTRAY := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGTRAY:aCols[oDGTRAY:nAt] )",oEmpFld:aDialogs[3],aHeader,aTRAY)

		//Empleados
		oDGTSR3 := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGTSR3:aCols[oDGTSR3:nAt] )",oEmpFld:aDialogs[4],aHeader,aTSR3)

		//Empleados
		oDGTSR7 := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGTSR7:aCols[oDGTSR7:nAt] )",oEmpFld:aDialogs[5],aHeader,aTSR7)

		//Empleados
		oDGBENE := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGBENE:aCols[oDGBENE:nAt] )",oEmpFld:aDialogs[6],aHeader,aBENE)

		//Faltas
		oDGFALT := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGFALT:aCols[oDGFALT:nAt] )",oEmpFld:aDialogs[7],aHeader,aFALT)
		//INCIDENCIAS
		oDGINCI := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGINCI:aCols[oDGINCI:nAt] )",oEmpFld:aDialogs[8],aHeader,aINCI)
		//DIAS DERECHO
		oDGDIAD := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGDIAD:aCols[oDGDIAD:nAt] )",oEmpFld:aDialogs[9],aHeader,aDIAD)
		//AUSENTISMOC
		oDGTRPR := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGTRPR:aCols[oDGTRPR:nAt] )",oEmpFld:aDialogs[10],aHeader,aTRPR)
		//PRESTAMOS
		oDGPRES := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGPRES:aCols[oDGPRES:nAt] )",oEmpFld:aDialogs[11],aHeader,aPRES)
		//PRESTAMOS
		oDGAMOR := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGAMOR:aCols[oDGAMOR:nAt] )",oEmpFld:aDialogs[12],aHeader,aAMOR)
		//Movimientos de nomina
		oDGMOVT := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGMOVT:aCols[oDGMOVT:nAt] )",oNomFld:aDialogs[1],aHeader,aMOVT)
		//Historico de movimientos
		oDGHISM := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGHISM:aCols[oDGHISM:nAt] )",oNomFld:aDialogs[3],aHeader,aHISM)
		//Historico de acumulados
		oDGACUM := MsNewGetDados():New(005,002,170,382,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDELGrid( oDGACUM:aCols[oDGACUM:nAt] )",oNomFld:aDialogs[2],aHeader,aACUM)


		//Tabla Especial
		oDGESPE := MsNewGetDados():New(040,002,186,386,GD_INSERT+GD_UPDATE+GD_DELETE,;
		           "U_MHPVLimss()","","AllwaysTrue",,0,NIL,NIL,NIL,"u_MHPDLEsp( oDGESPE:aCols[oDGESPE:nAt] )",oGpoFld:aDialogs[5],aHeader,aESPE)



		oDGMUNI:oBrowse:bGotFocus     := {|| MHPGotFocus("GLCOPAMS","VAM"),}
		oDGIMSS:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOIMSS","RCO"),}
		oDGCENC:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOCENC","CTT"),}
		oDGCEN2:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOCENC","SI3"),}
		oDGDEPS:oBrowse:bGotFocus     := {|| MHPGotFocus("NMCODEPS","SQB"),}
		oDGPUE2:oBrowse:bGotFocus     := {|| MHPGotFocus("NMCOPUES","SQ3"),}
		oDGPUES:oBrowse:bGotFocus     := {|| MHPGotFocus("NMCOPUES","SRJ"),}
		oDGLOCP:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOLOCP","RGC") }
		oDGNOMI:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLONOMI","SRY") }
		oDGPROC:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOPROC","RCJ") }
		oDGPERI:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOPERI","RCH") }
		oDGMNEM:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOMNEM","RCA") }
		oDGENFM:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOENFM","RC2") }
		oDGFORM:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOFORM","RC3") }
		oDGCONC:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOCONC","SRV") }
		oDGCON2:oBrowse:bGotFocus     := {|| MHPGotFocus("MOLOCONC","RCM") }
		oDGCXPR:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOCXPR","SRM") }
		oDGECXP:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOCXPR","RGA") }
		oDGMOVT:oBrowse:bGotFocus     := {|| MHPGotFocus("NMWKMOVT","SRC") }
		oDGHISM:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOHISM","SRD") }
		oDGEMPL:oBrowse:bGotFocus     := {|| MHPGotFocus("NMCOEMPL","SRA") }
		oDGTURN:oBrowse:bGotFocus     := {|| MHPGotFocus("NMCOEMPL","SPF") }
		oDGTRAY:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOTRAY","RCP") }
		oDGTSR3:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOTRAY","SR3") }
		oDGTSR7:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOTRAY","SR7") }				   
		oDGBENE:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOBENE","SRB") }
		oDGFALT:oBrowse:bGotFocus     := {|| MHPGotFocus("NMCOFALT","SR8") }
		oDGINCI:oBrowse:bGotFocus     := {|| MHPGotFocus("NMCOINCI","RGB") }
		oDGDIAD:oBrowse:bGotFocus     := {|| MHPGotFocus("MOLODIAD","SRF") }
		oDGTRPR:oBrowse:bGotFocus     := {|| MHPGotFocus("MOLOTRPR","SR8") }
		oDGPRES:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOPRES","SRK") }
		oDGAMOR:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOAMOR","RCK") }
		ODGACUM:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOACUM","RG7") }
		oDGTANU:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOTANU","RCB") }
		oDGTABN:oBrowse:bGotFocus     := {|| MHPGotFocus("NMLOTABN","RCC") }
                                
	    
		//oDGMOVT:bChange              := {|| u_MHPSetProp("cambio") }
		//oDGMOVT:oBrowse:bEditCol     := {|| u_MHPSetProp("editat") }
		//oDGMOVT:oBrowse:bLostFocus   := {|| u_MHPSetProp("lostfocus") }
		//oDGMOVT:oBrowse:bWhen        := {|| u_MHPSetProp("cuand") }

	EndIF
Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ u_MHPSalCfg ³Autor  ³ Román Díaz        ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Guarda la información de config. en la base de datos        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPSalCfg(sTabHRP,sTabPro,oGrid)
Local cStrSql := ""
Local cAlias  := "YZA"
Local cNomTab := RetSqlName(cAlias)
Local cFilill := xFilial(cAlias)
Local nII     := 0
Local nJJ     := 0
Local aIdxDel := {}


	cStrSql := "DELETE FROM  " + cNomTab
	cStrSql += " WHERE YZA_FILIAL = '" + cFilill + "'"
	cStrSql += "   AND YZA_TABHRP = '" + sTabHRP + "'"
	cStrSql += "   AND YZA_TABPRO = '" + sTabPro + "'"

	if TCSQLExec( cStrSql ) <> 0
	endif
	ConOut("Actualizando información de la tabla HRP:" + sTabHRP + ", Protheus:" + sTabPro)

	dbSelectArea(cAlias)
	dbSetOrder(1)
	if (sTabHRP=="NMLOCXPR")
		sTabHRP:="NMLOCXPR"
	EndIF


	For nII := 1 to Len(oGrid:aCols)
		If !oGrid:aCols[nII,Len(aHeader)+1]
			RecLock(cAlias,.T.)
			YZA->YZA_FILIAL := cFilill
			YZA->YZA_TABHRP := sTabHRP
			YZA->YZA_TABPRO := sTabPro
			For nJJ := 1 to Len(aHeader)
				If aHeader[nJJ][10] <> "V"
					YZA->(FieldPut(FieldPos(aHeader[nJJ][2]),oGrid:aCols[nII][nJJ]))
				EndIf
			Next
			MsUnLock(cAlias)
		Else
			aAdd(aIdxDel,nII)
		EndIF
	Next

	For nII:= Len(aIdxDel)	 To  1 Step -1
		ADEL(oGrid:aCols,aIdxDel[nII])
		ASIZE(oGrid:aCols,Len(oGrid:aCols)-1)
	Next


Return .T.



User Function MHPVLimss
Return .T.

User Function MHPDELGrid(aRen)
//Local nRow    := oGrid:nAt
Local nPosCaH := aScan(aHeader,{|x| AllTrim(x[2])=="YZA_CAMHRP" })
Local nPosObP := aScan(aHeader,{|x| AllTrim(x[2])=="YZA_OBLIGA" })


	IF len(aRen)<=0
		Return .T.


	Endif





	IF upper(AllTrim(aRen[nPosObP]))=="SI"
		MsgInfo("No puede eliminar un renglón que contiene un campo que es requerido en protheus","Eliminar")
		Return .F.
	EndiF

	//IF "DA."$aRen[nPosCaH]
	IF "DA_"$aRen[nPosCaH]
		Return .T.
	EndIF

	IF !Empty(AllTrim(aRen[nPosCaH]))
		MsgInfo("No puede eliminar un renglón que contiene un campo de hrp","Eliminar")
		Return .F.
	EndiF
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLdTCHP   Autor  ³ Román Díaz     ³ Data ³	10-03-07      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrae los nombres de las tablas a migrar y sus propiedades ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPLdTCHP(aTabEP)
Local bBlAnt :=ErrorBlock()
Local bBlock:= ErrorBlock( { |e| u_MHPError(e) } )

	IF empty(aTabEP) .Or. Empty(aTablas)
		aTablas:= {}
	
		aAdd(aTablas,{"TT..MUNI","VAM","Municipios",Nil,.F.,"PAR500","S","Muni",""})
		aAdd(aTablas,{"NMLOIMSS","RCO","Registros patronales",Nil,.F.,"PAR501","S","Imss"})
		aAdd(aTablas,{"NMLOCENC","CTT","Centros de costo CTT",Nil,.F.,"PAR502","S","Cenc"})
		aAdd(aTablas,{"NMLOCENC","SI3","Centros de costo SI3",Nil,.F.,"PAR503","S","Cen2"})
		aAdd(aTablas,{"NMCODEPS","SQB","Departamentos"       ,Nil,.F.,"PAR504","S","Deps"})
		aAdd(aTablas,{"NMCOPUES","SQ3","Puestos(cargos)",Nil,.F.,"PAR505","S","pue2"})
		aAdd(aTablas,{"NMCOPUES","SRJ","Puestos(funciones)",Nil,.F.,"PAR506","S","pues"})
		aAdd(aTablas,{"NMLOLOCP","RGC","Localidades de pago",Nil,.F.,"PAR507","N","Locp"})
		aAdd(aTablas,{"NMLOTANU","RCB","Tablas numéricas (encabezado)",Nil,.F.,"PAR508","N","Tanu"})
		aAdd(aTablas,{"NMLOTABN","RCC","Tablas numéricas (detalle)",Nil,.F.,"PAR509","N","Tabn"})
		aAdd(aTablas,{"NMLONOMI","SRY","Tipos de nómina",Nil,.F.,"PAR510","N","Nomi"})
		aAdd(aTablas,{"NMLOPROC","RCJ","Procesos",Nil,.F.,"PAR511","N","Proc"})
		aAdd(aTablas,{"NMLOPERI","RCH","Periodos",Nil,.F.,"PAR512","N","Peri"})
		aAdd(aTablas,{"NMLOMNEM","RCA","Mnemónicos",Nil,.F.,"PAR513","N","Mnem"})
		aAdd(aTablas,{"NMLOENFM","RC2","Encabezado de formulas",Nil,.F.,"PAR514","S","Enfm"})
		aAdd(aTablas,{"NMLOFORM","RC3","Detalle de formulas",Nil,.F.,"PAR515","N","Form"})
		aAdd(aTablas,{"NMLOCONC","SRV","Conceptos de nómina",Nil,.F.,"PAR516","N","Conc"})
		aAdd(aTablas,{"MOLOCONC","RCM","Tipos de ausencias ",Nil,.F.,"PAR517","S","Con2"})
		aAdd(aTablas,{"NMLOCXPR","RGA","Conceptos por proceso(enc)",Nil,.F.,"PAR518","S","Ecxp"})
		aAdd(aTablas,{"NMLOCXPR","SRM","Conceptos por proceso(det)",Nil,.F.,"PAR519","N","Cxpr"})
		aAdd(aTablas,{"NMCOEMPL","SRA","Maestro de empleados",Nil,.F.    ,"PAR520","N","Empl"})
		aAdd(aTablas,{"NMCOEMPL","SPF","Cambio de turno"     ,Nil,.F.    ,"PAR521","N","Turn"})
		aAdd(aTablas,{"NMLOTRAY","RCP","Trayectoria laboral",Nil,.F.     ,"PAR522","N","Tray"})
		aAdd(aTablas,{"NMLOTRAY","SR3","Hist.salarial (enc) ",Nil,.F.     ,"PAR523","N","TSR3"})
		aAdd(aTablas,{"NMLOTRAY","SR7","Hist.salarial (det) ",Nil,.F.     ,"PAR524","N","TSR7"})
		aAdd(aTablas,{"NMLOBENE","SRB","Dependientes "         ,Nil,.F.     ,"PAR525","N","Bene"})
		aAdd(aTablas,{"NMCOFALT","SR8","Faltas e incapacidades",Nil,.F.  ,"PAR526","N","Falt"})
		aAdd(aTablas,{"NMCOINCI","RGB","Incidencias de nómina",Nil,.F.   ,"PAR527","N","Inci"})
		aAdd(aTablas,{"MOLODIAD","SRF","Días derecho",Nil,.F.            ,"PAR528","N","Diad"})
		aAdd(aTablas,{"MOLOTRPR","SR8","Ausentismos",Nil,.F.             ,"PAR529","N","Trpr"})
		aAdd(aTablas,{"NMLOPRES","SRK","Prestamos",Nil,.F.               ,"PAR530","N","Pres"})
		aAdd(aTablas,{"NMLOAMOR","RCK","Amortizaciones",Nil,.F.          ,"PAR531","N","Amor"})
		aAdd(aTablas,{"NMWKMOVT","SRC","Movimientos de nómina",Nil,.F.   ,"PAR532","N","Movt"})
		aAdd(aTablas,{"NMLOHISM","SRD","Histórico de movimientos",Nil,.F.,"PAR533","N","Hism"})
		aAdd(aTablas,{"NMLOACUM","RG7","Histórico de acumulados",Nil,.F. ,"PAR534","N","Acum"})
		aAdd(aTablas,{"*","*","Tabla especial (seleccionada)",Nil,.F. ,"","N","ESPE"})	
		
		aAdd(aTablas,{"GLCOPAMS","","",Nil,,"","",""})                                              
	EndIF
	
	/*MHPTabEsp(@aTabsEsp)
	for nI:= 1 to Len(aTabsEsp)                                                                         
		aAdd(aTablas,{aTabsEsp[nI][1],aTabsEsp[nI][2],"",Nil,,"","",""})                                              
	Next
	*/

	Begin Sequence
		IF lFncMotor                                                                                              
			conOut("Espere, cargando propiedades de tablas de Hrp y Protheus...")
			u_MHPPropTC(aTablas,aTabEP)
		Else
			MsgRun("Espere, cargando propiedades de tablas de Hrp y Protheus...",,{||u_MHPPropTC(aTablas,aTabEP)})
		EndIF
	End Sequence  
	
	ErrorBlock(bBlAnt)    
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLdYZA ³Autor  ³ Román Díaz     ³ Data ³	10-03-07      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrae la información de los campos                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPLdYZA
Local aRelTC  := {}
Local aRTC    := {}
Local oCk
Local lCk
Local aTabs
Local nI  :=0                   
Local cNomTab := ""
Local cNomCam := ""
Local cTipDat := ""
Local cDesCam := ""





	//Centros de costo///////////////////////////////////////////
	//Tabla,Campo Hrp,Tabla,CampoP,Valor default,Función


	//Registros patronales///////////////////////////////////////////
	aAdd(aRTC,{"NMLOIMSS","IMS_KEYIMS","RCO","RCO_CODIGO",Space(40),Space(60)})
	aAdd(aRTC,{"NMLOIMSS","IMS_RFCIMS","RCO","RCO_NREPAT","",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_RAZSOC","RCO","RCO_NOME"  ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_DIRLOC","RCO","RCO_END"   ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_NUMEXT","RCO","RCO_NUMEXT","",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_NUMINT","RCO","RCO_NUMINT","",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_COLLOC","RCO","RCO_BAIRRO","",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_CODPOS","RCO","RCO_CEP"   ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_MUNLOC","RCO","RCO_MUNIC" ,"",""})//Municipios
	aAdd(aRTC,{"NMLOIMSS","IMS_ENTLOC","RCO","RCO_UF"    ,"","u_MHCveMape(u_MHPVPar('PAR100'),M->IMS_ENTLOC)"})//Entidades federativas
	aAdd(aRTC,{"NMLOIMSS","IMS_NUMBAN","RCO",""          ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_PRIRIE","RCO","RCO_FATRSC","",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_TIPRIE","RCO","RCO_TPRSC" ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_LUGGUI","RCO","RCO_NUMGAV","",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_ACTLOC","RCO","RCO_ATIVID","",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_KEYBAN","RCO",""          ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_NUMCOT","RCO",""          ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_BASCAL","RCO",""          ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_TOTPAG","RCO",""          ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_KEYCIA","RCO",""          ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_CVEEDI","RCO","RCO_CHVEDI","",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_CA1AUX","RCO",""          ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_CA2AUX","RCO",""          ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_CA3AUX","RCO",""          ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_CA4AUX","RCO",""          ,"",""})
	aAdd(aRTC,{"NMLOIMSS","IMS_FRANUM","RCO","RCO_FRACAO","",""})
	aAdd(aRTC,{"NMLOIMSS",""          ,"RCO","RCO_FILIAL","","u_MHPxFilial('RCO')"})

	IF lFncMotor
		conOut("Espere, cargando estructura de Registros patronales (NMLOIMSS)...")
		MHPLoadTab("NMLOIMSS","RCO",@aIMSS,aRTC)
	Else
		MsgRun("Espere, cargando estructura de Registros patronales (NMLOIMSS)...",,{||MHPLoadTab("NMLOIMSS","RCO",@aIMSS,aRTC)})
	EndIF




	//Centros de costo///////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOCENC","CEN_KEYCEN","CTT","CTT_CUSTO" ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_DESCEN","CTT","CTT_DESC01","",""})
	aAdd(aRTC,{"NMLOCENC","CEN_REFCON","CTT",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_NU1AUX","CTT",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_NU2AUX","CTT",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_NU3AUX","CTT",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_NU4AUX","CTT",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_NU5AUX","CTT",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_CA1AUX","CTT",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_CA2AUX","CTT",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_CA3AUX","CTT",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_CA4AUX","CTT",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_CA5AUX","CTT",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC",""          ,"CTT","CTT_CLASSE","2",""}) 
	aAdd(aRTC,{"NMLOCENC",""          ,"CTT","CTT_BLOQ"  ,"2",""}) 
	aAdd(aRTC,{"NMLOCENC",""          ,"CTT","CTT_DTEXIS","19800101",""}) 	
	aAdd(aRTC,{"NMLOCENC",""          ,"CTT","CTT_CCLP"  ,"","u_MHCveMape('NMLOCENC',M->CEN_KEYCEN ,'CEN_KEYCEN')"}) 		
//	aAdd(aRTC,{"NMLOCENC",""          ,"CTT","CTT_CTACAR","","u_MHCveMape('NMLOCENC',M->CEN_KEYCEN ,'CEN_KEYCEN')"}) 		
	aAdd(aRTC,{"NMLOCENC",""          ,"CTT","CTT_NORMAL","1",""}) 			        		
	aAdd(aRTC,{"NMLOCENC",""          ,"CTT","CTT_ITOBRG","2",""}) 			        
	aAdd(aRTC,{"NMLOCENC",""          ,"CTT","CTT_CLOBRG","2",""}) 			        	
	aAdd(aRTC,{"NMLOCENC",""          ,"CTT","CTT_ACITEM","1",""}) 			        	
	aAdd(aRTC,{"NMLOCENC",""          ,"CTT","CTT_ACCLVL","1",""}) 		   

	aAdd(aRTC,{"NMLOCENC",""          ,"CTT","CTT_FILIAL","","u_MHPxFilial('CTT')"})

	IF lFncMotor
		ConOut("Espere, cargando estructura de centros de costo (NMLOCENC)...")
		MHPLoadTab("NMLOCENC","CTT",@aCENC,aRTC)
	Else
		MsgRun("Espere, cargando estructura de centros de costo (NMLOCENC)...",,{||MHPLoadTab("NMLOCENC","CTT",@aCENC,aRTC)})
	EndIF

	//Centros de costo///////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOCENC","CEN_KEYCEN","SI3","I3_CUSTO" ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_DESCEN","SI3","I3_DESC","",""})
	aAdd(aRTC,{"NMLOCENC","CEN_REFCON","SI3",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_NU1AUX","SI3",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_NU2AUX","SI3",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_NU3AUX","SI3",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_NU4AUX","SI3",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_NU5AUX","SI3",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_CA1AUX","SI3",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_CA2AUX","SI3",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_CA3AUX","SI3",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_CA4AUX","SI3",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC","CEN_CA5AUX","SI3",""          ,"",""})
	aAdd(aRTC,{"NMLOCENC",""          ,"SI3","I3_FILIAL","","u_MHPxFilial('SI3')"})

	IF lFncMotor
		conOut("Espere, cargando estructura de centros de costo (NMLOCENC)...")		
		MHPLoadTab("NMLOCENC","SI3",@aCEN2,aRTC)		
	Else
		MsgRun("Espere, cargando estructura de centros de costo (NMLOCENC)...",,{||MHPLoadTab("NMLOCENC","SI3",@aCEN2,aRTC)})
	EndIF
		

	//Puestos/////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMCOPUES","PUE_KEYPUE","SQ3","Q3_CARGO"  ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_DESPUE","SQ3","Q3_DESCSUM","",""})
	aAdd(aRTC,{"NMCOPUES","PUE_REFCON","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NU1AUX","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NU2AUX","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NU3AUX","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NU4AUX","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NU5AUX","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_CA1AUX","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_CA2AUX","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_CA3AUX","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_CA4AUX","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_CA5AUX","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_SUENIV","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_SUBNIV","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_KEYSUE","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_COBERT","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_AREPUE","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_SUBARE","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NIVPUE","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_GRPPUE","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_SUBGRP","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_TIPPUE","SQ3",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES",""          ,"SQ3","Q3_CC"    ,"","" })
	aAdd(aRTC,{"NMCOPUES",""          ,"SQ3","Q3_FILIAL","","u_MHPxFilial('SQ3')" })

	IF lFncMotor
		conOut("Espere, cargando estructura de puestos (NMCOPUES)...")
		MHPLoadTab("NMCOPUES","SQ3",@aPUE2,aRTC)
	Else
		MsgRun("Espere, cargando estructura de puestos (NMCOPUES)...",,{||MHPLoadTab("NMCOPUES","SQ3",@aPUE2,aRTC)})
	EndIF

	//Puestos/////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMCOPUES","PUE_KEYPUE","SRJ","RJ_FUNCAO","","" })
	aAdd(aRTC,{"NMCOPUES","PUE_KEYPUE","SRJ","RJ_CARGO","","" })
	aAdd(aRTC,{"NMCOPUES","PUE_DESPUE","SRJ","RJ_DESC"  ,"",""})
	aAdd(aRTC,{"NMCOPUES","PUE_REFCON","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NU1AUX","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NU2AUX","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NU3AUX","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NU4AUX","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NU5AUX","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_CA1AUX","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_CA2AUX","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_CA3AUX","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_CA4AUX","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_CA5AUX","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_SUENIV","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_SUBNIV","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_KEYSUE","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_COBERT","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_AREPUE","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_SUBARE","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_NIVPUE","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_GRPPUE","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_SUBGRP","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES","PUE_TIPPUE","SRJ",""         ,"","" })
	aAdd(aRTC,{"NMCOPUES",""          ,"SRJ","RJ_FILIAL","","u_MHPxFilial('SRJ')" })

          
	IF lFncMotor
		Conout("Espere, cargando estructura de puestos (NMCOPUES)...")
		MHPLoadTab("NMCOPUES","SRJ",@aPUES,aRTC)
	Else
		MsgRun("Espere, cargando estructura de puestos (NMCOPUES)...",,{||MHPLoadTab("NMCOPUES","SRJ",@aPUES,aRTC)})
	EndIF




	//Departamentos/////////////////////////////////////////////////
	//Tabla,Campo Hrp,Tabla,CampoP,Valor default,Función
	aRTC := {}
	aAdd(aRTC,{"NMCODEPS","DEP_KEYDEP","SQB","QB_DEPTO" ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_DESDEP","SQB","QB_DESCRIC","","" })
	aAdd(aRTC,{"NMCODEPS","DEP_REFCON","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_KEYCEN","SQB","QB_CC"    ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_TIPDEP","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_NU1AUX","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_NU2AUX","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_NU3AUX","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_NU4AUX","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_NU5AUX","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_CA1AUX","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_CA2AUX","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_CA3AUX","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_CA4AUX","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS","DEP_CA5AUX","SQB",""         ,"","" })
	aAdd(aRTC,{"NMCODEPS",""          ,"SQB","QB_REGIAO","","" })
	aAdd(aRTC,{"NMCODEPS",""          ,"SQB","QB_FILIAL","","u_MHPxFilial('SQB')" })

          
	IF lFncMotor
		ConOut("Espere, cargando estructura de departamentos (NMLODEPS)...")    
		MHPLoadTab("NMCODEPS","SQB",@aDEPS,aRTC)
	Else
		MsgRun("Espere, cargando estructura de departamentos (NMLODEPS)...",,{||MHPLoadTab("NMCODEPS","SQB",@aDEPS,aRTC)})
	EndIF



	//Localidades de pago/////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOLOCP","LOC_KEYLOC","RGC","RGC_KEYLOC" ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_DESLOC","RGC","RGC_DESLOC" ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_DOMLOC","RGC","RGC_ENDER" , "","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_COLLOC","RGC","RGC_BAIRRO" ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_CIULOC","RGC","RGC_CIDADE" ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_ESTLOC","RGC","RGC_ESTADO" ,"","u_MHCveMape(u_MHPVPar('PAR100'),M->LOC_ESTLOC)" })
	aAdd(aRTC,{"NMLOLOCP","LOC_CODPOS","RGC","RGC_CODPOS" ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_LARDIS","RGC","RGC_CODAREA","","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_TELUNO","RGC","RGC_FONE"   ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_TELDOS","RGC",""           ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_TELTRE","RGC",""           ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_CVEZON","RGC","RGC_CVEZON" ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_REGGEO","RGC",""           ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_KEYBAN","RGC",""           ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_KEYSUC","RGC",""           ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_CA1AUX","RGC",""           ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_CA2AUX","RGC",""           ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_CA3AUX","RGC",""           ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_CA4AUX","RGC",""           ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_CA5AUX","RGC",""           ,"","" })
	aAdd(aRTC,{"NMLOLOCP","LOC_REFCON","RGC",""           ,"","" })
	aAdd(aRTC,{"NMLOLOCP",""          ,"RGC","RGC_FILIAL","","u_MHPxFilial('RGC')" })

	IF lFncMotor
		ConOut("Espere, cargando estructura de loocalidades de pago (NMLOLOCP)...")    
		MHPLoadTab("NMLOLOCP","RGC",@aLOCP,aRTC)
	Else
		MsgRun("Espere, cargando estructura de loocalidades de pago (NMLOLOCP)...",,{||MHPLoadTab("NMLOLOCP","RGC",@aLOCP,aRTC)})
	EndIF

	//Tablas numericas////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOTANU","TAN_KEYTAB","RCB","RCB_CODIGO" ,"","" })
	aAdd(aRTC,{"NMLOTANU","TAN_DE1TAB","RCB","RCB_DESC"   ,"","" })
	aAdd(aRTC,{"NMLOTANU","TAN_IDEVER","RCB","RCB_VERSAO" ,"","" })
	aAdd(aRTC,{"NMLOTANU",""          ,"RCB","RCB_ORDEM"  ,"","TAN_ORDENN" })
	aAdd(aRTC,{"NMLOTANU",""          ,"RCB","RCB_CAMPOS" ,"","TAN_NOMELE" })
	aAdd(aRTC,{"NMLOTANU",""          ,"RCB","RCB_DESCPO" ,"","TAN_NOMELE" })
	aAdd(aRTC,{"NMLOTANU",""          ,"RCB","RCB_TIPO"   ,"N","" })
	aAdd(aRTC,{"NMLOTANU",""          ,"RCB","RCB_TAMAN"  ,"20","" })
	aAdd(aRTC,{"NMLOTANU",""          ,"RCB","RCB_DECIMA" ,"6","" })
	aAdd(aRTC,{"NMLOTANU",""          ,"RCB","RCB_PICTUR" ,"9999999999999.999999","" })
	aAdd(aRTC,{"NMLOTANU",""          ,"RCB","RCB_FILIAL","","u_MHPxFilial('RCB')" })

	IF lFncMotor	
		ConOut("Espere, cargando estructura de tablas numéricas encabezado..")
		MHPLoadTab("NMLOTANU","RCB",@aTANU,aRTC)
	Else
		MsgRun("Espere, cargando estructura de tablas numéricas encabezado..",,{||MHPLoadTab("NMLOTANU","RCB",@aTANU,aRTC)})
	EndIF

	//Tablas numericas////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOTABN","TAB_KEYTAB","RCC","RCC_CODIGO" ,"","" })
	aAdd(aRTC,{"NMLOTABN","TAB_SECTAB","RCC","RCC_SEQUEN" ,"","strZero(M->TAB_SECTAB,3)" })
	aAdd(aRTC,{"NMLOTABN","TAB_ELEUNO","RCC","" ,"","" })
	aAdd(aRTC,{"NMLOTABN","TAB_ELEDOS","RCC","" ,"","" })
	aAdd(aRTC,{"NMLOTABN","TAB_ELETRE","RCC","" ,"","" })
	aAdd(aRTC,{"NMLOTABN","TAB_ELECUA","RCC","" ,"","" })
	aAdd(aRTC,{"NMLOTABN",""          ,"RCC","RCC_CONTEU" ,"","u_MHPTranCont(TAB_ELEUNO,TAB_ELEDOS,TAB_ELETRE,TAB_ELECUA,'9999999999999.999999')" })
	aAdd(aRTC,{"NMLOTABN",""          ,"RCC","RCC_FILIAL","","u_MHPxFilial('RCC')" })

	IF lFncMotor	    
		ConOut("Espere, cargando estructura de tablas numéricas detalle...")    
		MHPLoadTab("NMLOTABN","RCC",@aTABN,aRTC)
	Else
		MsgRun("Espere, cargando estructura de tablas numéricas detalle...",,{||MHPLoadTab("NMLOTABN","RCC",@aTABN,aRTC)})
	EndIF



	//Nóminas/////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLONOMI","NOM_KEYNOM","SRY","RY_CALCULO","","" })
	aAdd(aRTC,{"NMLONOMI","NOM_DESTIP","SRY","RY_DESC"   ,"","" })
	aAdd(aRTC,{"NMLONOMI",""          ,"SRY","RY_FILIAL","","u_MHPxFilial('SRY')" })
	aAdd(aRTC,{"NMLONOMI",""          ,"SRY","RY_ORIGEM","2","" })
	aAdd(aRTC,{"NMLONOMI",""          ,"SRY","RY_CODOBS","","" })
	aAdd(aRTC,{"NMLONOMI",""          ,"SRY","RY_VERSAO","","" })
	aAdd(aRTC,{"NMLONOMI",""          ,"SRY","RY_ALIAS","SRA","" })
	aAdd(aRTC,{"NMLONOMI",""          ,"SRY","RY_RECOMP","1","" })
	aAdd(aRTC,{"NMLONOMI",""          ,"SRY","RY_ORDINAR","","IIF(NOM_KEYNOM==1,'1','2')" })
	aAdd(aRTC,{"NMLONOMI",""          ,"SRY","RY_TIPO","","IIF(NOM_KEYNOM==1,'1','7')" })
    
	IF lFncMotor
		conOut("Espere, cargando estructura de tipos de nómina (NMLOLOCP)...")
		MHPLoadTab("NMLONOMI","SRY",@aNOMI,aRTC)
	Else
		MsgRun("Espere, cargando estructura de tipos de nómina (NMLOLOCP)...",,{||MHPLoadTab("NMLONOMI","SRY",@aNOMI,aRTC)})
	EndIF

	aRTC := {}
	//Municipios
	//Tabla,Campo Hrp,Tabla,CampoP,Valor default,Función
	aAdd(aRTC,{"GLCOPAMS","PAM_CVESEC","VAM","VAM_IBGE","",""})
	aAdd(aRTC,{"GLCOPAMS","PAM_NOMPAR","VAM","VAM_DESCID","",""})
	aAdd(aRTC,{"GLCOPAMS","PAM_FOLINI","VAM","VAM_ESTADO","","u_MHCveMape(u_MHPVPar('PAR100'),M->PAM_FOLINI)"}) //Entidades federativas
	aAdd(aRTC,{"GLCOPAMS","PAM_FOLFIN","VAM","","",""})
	aAdd(aRTC,{"GLCOPAMS","","VAM","VAM_DDD","",""})
	aAdd(aRTC,{"GLCOPAMS","","VAM","VAM_CEP1","",""})
	aAdd(aRTC,{"GLCOPAMS","","VAM","VAM_FILIAL","","u_MHPxFilial('VAM')"})
	
	IF lFncMotor
		ConOut("Espere, cargando estructura de municipioas (GLCOPAMS.MU)...")
		MHPLoadTab("GLCOPAMS","VAM",@aMUNI,aRTC)
	Else
		MsgRun("Espere, cargando estructura de municipioas (GLCOPAMS.MU)...",,{||MHPLoadTab("GLCOPAMS","VAM",@aMUNI,aRTC)})
	EndIF





	//Procesos///////////////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOPROC","PRO_KEYPRO","RCJ","RCJ_CODIGO","","" })
	aAdd(aRTC,{"NMLOPROC","PRO_DESPRO","RCJ","RCJ_DESCRI","","" })
	aAdd(aRTC,{"NMLOPROC",""           ,"RCJ","RCJ_FILIAL","","IIF(Empty(u_MHPxFilial('RCJ')),'  ',M->PRO_KEYCIA)" })
	aAdd(aRTC,{"NMLOPROC","PRO_TIPSAL","RCJ","RCJ_TPSAL","","" })
	aAdd(aRTC,{"NMLOPROC","PRO_DIRPAG","RCJ","","","" })
	aAdd(aRTC,{"NMLOPROC","PRO_DIAPER","RCJ","RCJ_DIAPRO","","" })
	aAdd(aRTC,{"NMLOPROC","PRO_PERANO","RCJ","","","" })
	aAdd(aRTC,{"NMLOPROC","PRO_FACCON","RCJ","RCJ_FACCON","","" })
	aAdd(aRTC,{"NMLOPROC","PRO_KEYNOM","RCJ","","","" })
	aAdd(aRTC,{"NMLOPROC","PRO_PEREJE","RCJ","","","" })
	aAdd(aRTC,{"NMLOPROC","PRO_VERCON","RCJ","","","" })
/*	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_FACSUB","0","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_DIAAGU","15","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_TIVCV" ,"25","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_FACPVA","0.25","" })
*/
  	aAdd(aRTC,{"NMLOPROC","PRO_NU1AUX","RCJ","RCJ_FACSUB","0","" })
  	aAdd(aRTC,{"NMLOPROC","PRO_NU2AUX","RCJ","RCJ_DIAAGU","15","" })
  	aAdd(aRTC,{"NMLOPROC","PRO_NU3AUX","RCJ","RCJ_TIVCV" ,"25","" })
  	aAdd(aRTC,{"NMLOPROC","PRO_NU4AUX","RCJ","RCJ_FACPVA","0.25","" })
	aAdd(aRTC,{"NMLOPROC","PRO_NU5AUX","RCJ","RCJ_FAC7MO","1.166667","" })
	aAdd(aRTC,{"NMLOPROC","PRO_CA1AUX","RCJ","RCJ_FACFAH","0","" })
	aAdd(aRTC,{"NMLOPROC","PRO_CA2AUX","RCJ","RCJ_VALDES","0","" })
	aAdd(aRTC,{"NMLOPROC","PRO_CA3AUX","RCJ","RCJ_PORAUM","0","" })
	aAdd(aRTC,{"NMLOPROC","PRO_CA4AUX","RCJ","RCJ_PORSIN","0","" })
	aAdd(aRTC,{"NMLOPROC","PRO_CA5AUX","RCJ","","","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_AJUANU","0","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_APL7MO","1","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_AJUANU","0","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_ART142","1","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_AYUESC","0","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_AYUFUN","2","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_BAJORD","2","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_BONPUN","0","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_CALSUB","2","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_CLASIM","0","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_DIASVA","1","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_DPROYE","0","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_FATOPE","1","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_IETU"  ,"17","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_IMPSIN"  ,"0","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_FACAGU","","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_MESCAJ","01","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_MESFON","01","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_MESFON","01","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_ORIGEM","2","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_ORISDO","1","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_PAGIMS","2","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_PAGPVA","","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_PERPVA","","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_PVTIPO","2","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_REDINF","1","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_SUBIEG","3","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_SDIVIN","104.52","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_TOPEAA","400000.00","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_TIPAGU","1","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_TIPVAC","1","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_TEXSEM","1","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_TIPSIN","4","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_VALRES","0","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_VDTPIM","0","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_VIGVAC","1","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_VDTOPE","1","" })
	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_7MODIA","1","" })




//	aAdd(aRTC,{"NMLOPROC",""          ,"RCJ","RCJ_FILIAL","","u_MHPxFilial('RCJ')" })
          
	IF lFncMotor
		Conout("Espere, cargando tabla:  Procesos (NMLOPROC)...")
		MHPLoadTab("NMLOPROC","RCJ",@aPROC,aRTC)
	Else
		MsgRun("Espere, cargando tabla:  Procesos (NMLOPROC)...",,{||MHPLoadTab("NMLOPROC","RCJ",@aPROC,aRTC)})
	EndIF


	//Periodos///////////////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOPERI","PER_KEYPRO","RCH","RCH_PROCES","","" })
	aAdd(aRTC,{"NMLOPERI","PER_KEYNOM","RCH","RCH_ROTEIR","","" })
	aAdd(aRTC,{"NMLOPERI","PER_KEYPER","RCH","RCH_PER"   ,"200801","u_MHPerMap(PER_KEYPRO,PER_KEYNOM,PER_KEYPER)" })
	aAdd(aRTC,{"NMLOPERI",""          ,"RCH","RCH_NUMPAG","01","u_MHNumPagoMap(PER_KEYPRO,PER_KEYNOM,PER_KEYPER)"})
	aAdd(aRTC,{"NMLOPERI","PER_FECINI","RCH","RCH_DTINI" ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_FECFIN","RCH","RCH_DTFIM" ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_FECPAG","RCH","RCH_DTPAGO","","IIF(Empty(M->PER_FECPAG),M->PER_FECFIN,M->PER_FECPAG)" })
	aAdd(aRTC,{"NMLOPERI","PER_FECCOR","RCH","RCH_DTCORT","","IIF(Empty(M->PER_FECCOR),M->PER_FECFIN,M->PER_FECCOR)" })
	aAdd(aRTC,{"NMLOPERI","PER_NUMMES","RCH","RCH_ACUM1" ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_ACUDOS","RCH","RCH_ACUM2" ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_ACUTRE","RCH","RCH_ACUM3" ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_ACUCUA","RCH","RCH_ACUM4" ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_NU1AUX","RCH","RCH_ACUM4" ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_NU2AUX","RCH",""          ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_NU3AUX","RCH",""          ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_NU4AUX","RCH",""          ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_NU5AUX","RCH",""          ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_KEYPOL","RCH",""          ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_IMPNOM","RCH",""          ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_TOTEMP","RCH",""          ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_FECACT","RCH",""          ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_HORACT","RCH",""          ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_PERSEL","RCH","RCH_PERSEL","","IIf(M->PER_PERSEL<>'*','2','1')" })
	aAdd(aRTC,{"NMLOPERI","PER_FECPOL","RCH",""          ,"","" })
	aAdd(aRTC,{"NMLOPERI","PER_DESPOL","RCH",""          ,"","" })
	aAdd(aRTC,{"NMLOPERI",""          ,"RCH","RCH_CRITER","","M->(u_MHPCriPer(PER_NUMMES,PER_ACUDOS,PER_ACUTRE,PER_ACUCUA))" })
	aAdd(aRTC,{"NMLOPERI",""          ,"RCH","RCH_MODULO","GPE","" })
	aAdd(aRTC,{"NMLOPERI",""          ,"RCH","RCH_DIAUTI","11","" })
	aAdd(aRTC,{"NMLOPERI",""          ,"RCH","RCH_STATUS","","IIF(Empty(M->PER_FECACT),'0','1')" })
	aAdd(aRTC,{"NMLOPERI",""          ,"RCH","RCH_MES"   ,"","u_MHMesAcuMap(PER_KEYPRO,PER_KEYNOM,PER_KEYPER)" })
	aAdd(aRTC,{"NMLOPERI",""          ,"RCH","RCH_ANO"   ,"","u_MHAnioPerMap(PER_KEYPRO,PER_KEYNOM,PER_KEYPER)" })
	aAdd(aRTC,{"NMLOPERI",""          ,"RCH","RCH_SEQUE" ,"","u_MHPSeqPer(PER_NUMMES,PER_ACUDOS,PER_ACUTRE,PER_ACUCUA)" })
	aAdd(aRTC,{"NMLOPERI",""          ,"RCH","RCH_DIABIM","61","" })

	aAdd(aRTC,{"NMLOPERI",""          ,"RCH","RCH_FILIAL","","u_MHPxFilial('RCH')" })

	IF lFncMotor
		ConOut("Espere, cargando tabla:  Periodos (NMLOPERI)...")
		MHPLoadTab("NMLOPERI","RCH",@aPERI,aRTC)
	Else
		MsgRun("Espere, cargando tabla:  Periodos (NMLOPERI)...",,{||MHPLoadTab("NMLOPERI","RCH",@aPERI,aRTC)})
	EndIF


	//Mnemonicos//////////////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOMNEM","MNE_KEYNEM","RCA","RCA_MNEMON","","" })
	aAdd(aRTC,{"NMLOMNEM","MNE_KEYTAB","RCA","RCA_ALIAS" ,"","" })
	aAdd(aRTC,{"NMLOMNEM","MNE_KEYCAM","RCA","RCA_CAMPO" ,"","" })
	aAdd(aRTC,{"NMLOMNEM","MNE_TIPDAT","RCA","RCA_TIPO"  ,"","u_MHPTipoMNE(M->MNE_KEYTAB)" })
	aAdd(aRTC,{"NMLOMNEM",""          ,"RCA","RCA_DESC"  ,"","M->MNE_KEYNEM" })
	aAdd(aRTC,{"NMLOMNEM",""          ,"RCA","RCA_ACUMUL","1","" })
	aAdd(aRTC,{"NMLOMNEM",""          ,"RCA","RCA_CONTEU","N","u_MHPContMNE(M->MNE_KEYTAB,M->MNE_KEYCAM)" })
	aAdd(aRTC,{"NMLOMNEM",""          ,"RCA","RCA_FILIAL","","u_MHPxFilial('RCA')" })
          
	IF lFncMotor
		ConOut("Espere, cargando tabla:  Mnemónicos (NMLOMNEM)...")
		MHPLoadTab("NMLOMNEM","RCA",@aMNEM,aRTC)
	Else
		MsgRun("Espere, cargando tabla:  Mnemónicos (NMLOMNEM)...",,{||MHPLoadTab("NMLOMNEM","RCA",@aMNEM,aRTC)})
	EndIF

	//Encabezado de formulas///////////////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOENFM","ENF_KEYFOR","RC2","RC2_CODIGO","","" })
	aAdd(aRTC,{"NMLOENFM","ENF_DE1FOR","RC2","RC2_DESC"  ,"","" })
	aAdd(aRTC,{"NMLOENFM","ENF_DE2FOR","RC2","RC2_DESC2" ,"","" })
	aAdd(aRTC,{"NMLOENFM","ENF_DE3FOR","RC2","RC2_DESC3" ,"","" })
	aAdd(aRTC,{"NMLOENFM",""          ,"RC2","RC2_ORIGEM","U_","" })
	aAdd(aRTC,{"NMLOENFM",""          ,"RC2","RC2_FILIAL","","u_MHPxFilial('RC2')" })
          
	IF lFncMotor
		ConOut("Espere, cargando tabla: Encabedados de formulas (NMLOENFM)...")
		MHPLoadTab("NMLOENFM","RC2",@aENFM,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Encabedados de formulas (NMLOENFM)...",,{||MHPLoadTab("NMLOENFM","RC2",@aENFM,aRTC)})
	EndIF
	


	//Detalle de formulas///////////////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOFORM","FOR_KEYFOR","RC3","RC3_CODIGO" ,"","" })
	aAdd(aRTC,{"NMLOFORM","FOR_NUMINS","RC3",""           ,"","" })
	aAdd(aRTC,{"NMLOFORM",""          ,"RC3","RC3_SEQFOR" ,"","u_MHPSqForm()" })
	aAdd(aRTC,{"NMLOFORM","FOR_OPERA1","RC3","RC3_FORM01" ,"","" })
	aAdd(aRTC,{"NMLOFORM","FOR_OPERAD","RC3","RC3_OPERA1" ,"","" })
	aAdd(aRTC,{"NMLOFORM","FOR_OPERA2","RC3","RC3_FORM02" ,"","" })
	aAdd(aRTC,{"NMLOFORM","FOR_RESULT","RC3","RC3_RESULT" ,"","" })
	aAdd(aRTC,{"NMLOFORM",""          ,"RC3","RC3_FILIAL" ,"","u_MHPxFilial('RC3')" })
          
	IF lFncMotor
		ConOut("Espere, cargando tabla: Detalle de formulas (NMLOFORM)...")
		MHPLoadTab("NMLOFORM","RC3",@aFORM,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Detalle de formulas (NMLOFORM)...",,{||MHPLoadTab("NMLOFORM","RC3",@aFORM,aRTC)})
	EndIF

	//Conceptos ///////////////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOCONC","CON_KEYCON","SRV","RV_COD"    ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_DESCON","SRV","RV_DESCDET","","" })
	aAdd(aRTC,{"NMLOCONC","CON_DESCOR","SRV","RV_DESC","","" })
	aAdd(aRTC,{"NMLOCONC","CON_KEYFOR","SRV","RV_CODFOR" ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_LEEINC","SRV","RV_LEEINC" ,"","IIF(M->CON_LEEINC=='S' .OR. M->CON_LEEDFI=='S','1','2') " })
	aAdd(aRTC,{"NMLOCONC","CON_LEEDFI","SRV",""          ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_LEEPRE","SRV","RV_LEEPRE" ,"","IIF(M->CON_LEEPRE=='S','1','2')" })
	aAdd(aRTC,{"NMLOCONC","CON_LEEACU","SRV","RV_LEEACU" ,"","IIF(M->CON_LEEACU=='S','1','2')" })
	aAdd(aRTC,{"NMLOCONC","CON_LEEAUS","SRV","RV_LEEAUS" ,"","IIF(M->CON_LEEAUS=='S','1','2')" })
	aAdd(aRTC,{"NMLOCONC","CON_LEEBEN","SRV",""          ,"","IIF(M->CON_LEEBEN=='S','1','2')" })
	aAdd(aRTC,{"NMLOCONC","CON_LEEDFC","SRV",""          ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_CODIMP","SRV","RV_TIPOCOD","","IIF(M->CON_CODIMP=='PE','1',IIF(M->CON_CODIMP=='DE','2','3'))" })
	aAdd(aRTC,{"NMLOCONC","CON_CODACU","SRV","RV_CODACU" ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_CODVAL","SRV",""          ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_UNIINI","SRV","RV_RLIMDE" ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_UNIFIN","SRV","RV_RLIMATE","","" })
	aAdd(aRTC,{"NMLOCONC","CON_IMPINI","SRV","RV_VLIMDE" ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_IMPFIN","SRV","RV_VLIMATE","","" })
	aAdd(aRTC,{"NMLOCONC","CON_CTAREF","SRV",""          ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_CTAAUX","SRV",""          ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_NU1AUX","SRV",""          ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_NU2AUX","SRV",""          ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_CA1AUX","SRV",""          ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_CA2AUX","SRV",""          ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_FORVAL","SRV",""          ,"","" })
	aAdd(aRTC,{"NMLOCONC","CON_PORCEN","SRV","RV_PERC"   ,"0","" })


	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_QTDLANC","","IIF(M->CON_LEEINC=='S' .OR. M->CON_LEEDFI=='S','1','0')" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_LCTODIA","","IIF(M->CON_LEEPRE=='S' .OR. M->CON_LEEAUS=='S','S','N')" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_IMPRIPD","","IIF(M->CON_CODIMP=='PE' .OR. M->CON_CODIMP=='DE','1','2')" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_TIPO"   ,"","IIF(M->CON_CODVAL=='UN','D','V')" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_FILIAL","","u_MHPxFilial('SRV')" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_OBRIGAT","N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_INSS"   ,"N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_IR"     ,"3","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_FGTS"   ,"N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_INCORP" ,"N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_REF13"  ,"N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_REFFER" ,"N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_ADIANTA","N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_PERICUL","N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_INSALUB","N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_PENSAO" ,"S","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_DSRHE"  ,"N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_ADICTS" ,"N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_SINDICA","N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_SALFAMI","N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_SEGVIDA","N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_DEDINSS","N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_PIS"    ,"N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_ENCARCC","N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_CUSTO"  ,"N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_MED13"  ,"N ","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_CONVCOL","N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_MEDREAJ","N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_VALDISS","2","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_RAIS"   ,"N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_COMPL_" ,"N","" })
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_CODCOM_" ,"N",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_DSRPROF" ,"N",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_HRSATIV" ,"N",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_CUSTEMP" ,"2",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_CODMSEG" ,"",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_LANCPCO" ,"",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_CODCRI" ,"01",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_VAR100" ,"2",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_PROISN" ,"N",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_COMPRO" ,"N",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_FECCOMP" ,"N",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_REFTAB"  ,"N",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_DECLANU"  ,"",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_COD13"  ,"",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_CODFER"  ,"",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_COMPMED"  ,"N",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_CODDIFE"  ,"N",""})
	aAdd(aRTC,{"NMLOCONC",""          ,"SRV","RV_ACUMULA"  ,"2",""})
          
	IF lFncMotor
		COnOut("Espere, cargando tabla: Conceptos (NMLOCONC)...")
		MHPLoadTab("NMLOCONC","SRV",@aCONC,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Conceptos (NMLOCONC)...",,{||MHPLoadTab("NMLOCONC","SRV",@aCONC,aRTC)})
	EndIF

	//Conceptos ///////////////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"MOLOCONC","CON_KEYCON","RCM","RCM_TIPO"    ,"","" })
	aAdd(aRTC,{"MOLOCONC","CON_DESCON","RCM","RCM_DESCRI","","" })
	aAdd(aRTC,{"MOLOCONC","CON_EQINOM","RCM","RCM_PD","","" })
	aAdd(aRTC,{"MOLOCONC",""          ,"RCM","RCM_PROG"  ,"","" })
	aAdd(aRTC,{"MOLOCONC",""          ,"RCM","RCM_TPIMSS"  ,"","u_MHPTipIMSS(M->CON_KEYCON)" })
	aAdd(aRTC,{"MOLOCONC","CON_TIPDIA","RCM","RCM_TIPODI" ,"","IIF(M->CON_TIPDIA=='1','1','2')" })
	aAdd(aRTC,{"MOLOCONC","CON_TIPCON","RCM","RCM_TIPOAF" ,"","IIF(M->CON_TIPCON='S','1',IIF(M->CON_TIPCON='C','2',4))" })
	aAdd(aRTC,{"MOLOCONC",""          ,"RCM","RCM_DIASEM"  ,"999","" })
	aAdd(aRTC,{"MOLOCONC",""          ,"RCM","RCM_SOBREP"  ,"","u_MHPSuperPos(M->CON_KEYCON)" })
	aAdd(aRTC,{"MOLOCONC","CON_LETKAR","RCM","RCM_LETRAK" ,"","" })
	aAdd(aRTC,{"MOLOCONC","CON_COLKAR","RCM","RCM_CORK" ,"","" })
	aAdd(aRTC,{"MOLOCONC",""          ,"RCM","RCM_DNPIMS"  ,"0","" })
	aAdd(aRTC,{"MOLOCONC",""          ,"RCM","RCM_7MODIA"  ,"","u_MHP7MoDia(M->CON_KEYCON)" })
	aAdd(aRTC,{"MOLOCONC",""          ,"RCM","RCM_FERIAS"  ,"","" })
	aAdd(aRTC,{"MOLOCONC",""          ,"RCM","RCM_DECIMO"  ,"","" })
	aAdd(aRTC,{"MOLOCONC",""          ,"RCM","RCM_PROVFE"  ,"","" })
	aAdd(aRTC,{"MOLOCONC",""          ,"RCM","RCM_PROV13"  ,"","" })
	aAdd(aRTC,{"MOLOCONC",""          ,"RCM","RCM_FILIAL","","u_MHPxFilial('RCM')" })
          
	IF lFncMotor
		ConOut("Espere, cargando tabla: Conceptos (MOLOCONC)...")
		MHPLoadTab("MOLOCONC","RCM",@aCON2,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Conceptos (MOLOCONC)...",,{||MHPLoadTab("MOLOCONC","RCM",@aCON2,aRTC)})
	EndIF

	//Conceptos ///////////////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOCXPR","CXP_KEYPRO","SRM","RM_PROCES" ,"","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_KEYNOM","SRM","RM_CALCULO","","" })
	aAdd(aRTC,{"NMLOCXPR",""          ,"SRM","RM_HABILIT","1","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_NUMSEC","SRM","RM_SEQ"    ,"","strZero(CXP_NUMSEC,5)" })
	aAdd(aRTC,{"NMLOCXPR",""          ,"SRM","RM_DESCRIC","","u_MHPDConc(M->CXP_KEYCON)" })
	aAdd(aRTC,{"NMLOCXPR","CXP_KEYCON","SRM","RM_VERBA"  ,"","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_KEYFOR","SRM","RM_CODFOR" ,"","" })
	aAdd(aRTC,{"NMLOCXPR",""          ,"SRM","RM_FORMULA","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_CODACU","SRM","RM_CODCRI","","M->(IIF(CXP_CODACU=='ME','01',IIF(CXP_CODACU=='A2','02',IIF(CXP_CODACU=='A3','03',IIF(CXP_CODACU=='A4','04','01')))))" })
	aAdd(aRTC,{"NMLOCXPR","CXP_LEEINC","SRM","RM_LEEINC" ,"","M->(IIF(CXP_LEEINC=='S' .OR. CXP_LEEDFI=='S','1','2'))" })
	aAdd(aRTC,{"NMLOCXPR","CXP_LEEDFI","SRM","","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_LEEDFC","SRM","","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_LEEPRE","SRM","RM_LEEPRE","","M->(IIF(CXP_LEEPRE=='S','1','2'))" })
	aAdd(aRTC,{"NMLOCXPR","CXP_LEEACU","SRM","RM_LEEACU","","u_MHPLeeAcum(M->CXP_KEYFOR)" })
	aAdd(aRTC,{"NMLOCXPR","CXP_CODIMP","SRM","","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_CODVAL","SRM","","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_UNIINI","SRM","","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_UNIFIN","SRM","","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_IMPINI","SRM","","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_IMPFIN","SRM","","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_FORVAL","SRM","","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_PORCEN","SRM","","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_LEEAUS","SRM","RM_LEEAUS","","M->(IIF(CXP_LEEAUS=='S','1','2'))" })
	aAdd(aRTC,{"NMLOCXPR","CXP_LEEBEN","SRM","","","" })
	aAdd(aRTC,{"NMLOCXPR",""          ,"SRM","RM_MEMO" ,"","" })
	aAdd(aRTC,{"NMLOCXPR",""          ,"SRM","RM_CHAVE","","" })
	aAdd(aRTC,{"NMLOCXPR",""          ,"SRM","RM_VERSAO","","" })
	aAdd(aRTC,{"NMLOCXPR",""          ,"SRM","RM_SUBSEQ","","" })
	aAdd(aRTC,{"NMLOCXPR",""          ,"SRM","RM_IF","","" })
	aAdd(aRTC,{"NMLOCXPR",""          ,"SRM","RM_FALSE","","" })
	aAdd(aRTC,{"NMLOCXPR",""          ,"SRM","RM_FILIAL","","u_MHPxFilial('SRM')" })        

	IF lFncMotor                                                      
		conOut("Espere, cargando tabla: Conc. por proc. (NMLOCXPR)...")                                            
		MHPLoadTab("NMLOCXPR","SRM",@aCXPR,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Conc. por proc. (NMLOCXPR)...",,{||MHPLoadTab("NMLOCXPR","SRM",@aCXPR,aRTC)})
	EndIF
	//MHPLoadTab("NMLOCXPR","SRM",@aCXPR,aRTC)


	//Conceptos ///////////////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOCXPR","CXP_KEYPRO","RGA","RGA_PROCES","","" })
	aAdd(aRTC,{"NMLOCXPR","CXP_KEYNOM","RGA","RGA_CALCUL","","" })
	aAdd(aRTC,{"NMLOCXPR",""          ,"RGA","RGA_FILIAL","","u_MHPxFilial('RGA')" })

	IF lFncMotor 
		conOut("Espere, cargando tabla: Conc. por proc. (NMLOCXPR)...")
		MHPLoadTab("NMLOCXPR","RGA",@aECXP,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Conc. por proc. (NMLOCXPR)...",,{||MHPLoadTab("NMLOCXPR","RGA",@aECXP,aRTC)})
	EndIF

	//Conceptos ///////////////////////////////////////////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMWKMOVT","MOV_KEYEMP","SRC","RC_MAT","","StrZero(Val(M->MOV_KEYEMP),6)" })
	aAdd(aRTC,{"NMWKMOVT","MOV_KEYCON","SRC","RC_PD","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_KEYNOM","SRC","RC_ROTEIR","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_KEYDEP","SRC","RC_DEPTO","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_KEYPUE","SRC","RC_POSTO","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_CANTID","SRC","RC_HORAS","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_IMPORT","SRC","RC_VALOR","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_FECMOV","SRC","RC_DATA","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_KEYPER","SRC","RC_PERIODO","200801","u_MHPerMap(MOV_KEYPRO,MOV_KEYNOM,MOV_KEYPER)" })
	aAdd(aRTC,{"NMWKMOVT","MOV_KEYPRO","SRC","RC_PROCES","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_KEYFOR","SRC","","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_CODIMP","SRC","","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_CODACU","SRC","","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_ROWIDE","SRC","","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_CA1AUX","SRC","RC_CC","","u_MHCveMape('NMLOCENC',M->MOV_CA1AUX ,'CEN_KEYCEN')" })
	aAdd(aRTC,{"NMWKMOVT","MOV_CA2AUX","SRC","","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_UNIOPE","SRC","","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_KEYPLZ","SRC","","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_TIPPLZ","SRC","","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_KEYBEN","SRC","","","" })
	aAdd(aRTC,{"NMWKMOVT","MOV_COMFAM","SRC","","","" })
	aAdd(aRTC,{"NMWKMOVT",""          ,"SRC","RC_SEQ","","u_MHPSqMov()" })
	aAdd(aRTC,{"NMWKMOVT",""          ,"SRC","RC_SEMANA","","u_MHNumPagoMap(MOV_KEYPRO,MOV_KEYNOM,MOV_KEYPER)" })
	aAdd(aRTC,{"NMWKMOVT",""          ,"SRC","RC_TIPO1","","" })
	aAdd(aRTC,{"NMWKMOVT",""          ,"SRC","RC_FILIAL","","u_MHPxFilial('SRC')" })
          
	IF lFncMotor
		ConOut("Espere, cargando tabla:  Movimientos (NMWKMOVT)...")
		MHPLoadTab("NMWKMOVT","SRC",@aMOVT,aRTC)
	Else
		MsgRun("Espere, cargando tabla:  Movimientos (NMWKMOVT)...",,{||MHPLoadTab("NMWKMOVT","SRC",@aMOVT,aRTC)})
	EndIF

	//Historico de movimientos
	aRTC := {}
	aAdd(aRTC,{"NMLOHISM","HIS_KEYEMP","SRD","RD_MAT","","StrZero(Val(M->HIS_KEYEMP),6)" })
	aAdd(aRTC,{"NMLOHISM","HIS_KEYCON","SRD","RD_PD","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_KEYPRO","SRD","RD_PROCES","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_KEYDEP","SRD","RD_DEPTO","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_KEYPUE","SRD","RD_POSTO","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_CANTID","SRD","RD_HORAS","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_IMPORT","SRD","RD_VALOR","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_FECMOV","SRD","RD_DATPGT","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_KEYPER","SRD","RD_PERIODO","200801","u_MHPerMap(HIS_KEYPRO,HIS_KEYNOM,HIS_KEYPER)" })
	aAdd(aRTC,{"NMLOHISM","HIS_KEYNOM","SRD","RD_ROTEIR","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_CODIMP","SRD","","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_CODACU","SRD","","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_CA1AUX","SRD","RD_CC","","u_MHCveMape('NMLOCENC',M->HIS_CA1AUX ,'CEN_KEYCEN')" })
	aAdd(aRTC,{"NMLOHISM","HIS_CA2AUX","SRD","","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_ROWIDE","SRD","","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_UNIOPE","SRD","","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_KEYPLZ","SRD","","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_TIPPLZ","SRD","","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_KEYBEN","SRD","","","" })
	aAdd(aRTC,{"NMLOHISM","HIS_COMFAM","SRD","","","" })
	aAdd(aRTC,{"NMLOHISM",""          ,"SRD","RD_SEQ","","u_MHPSqMov()" })
	aAdd(aRTC,{"NMLOHISM",""          ,"SRD","RD_SEMANA","","u_MHNumPagoMap(HIS_KEYPRO,HIS_KEYNOM,HIS_KEYPER)" })
	aAdd(aRTC,{"NMLOHISM",""          ,"SRD","RD_TIPO1","V","" })
	aAdd(aRTC,{"NMLOHISM",""          ,"SRD","RD_DATARQ","","SubStr(M->HIS_FECMOV,1,6)" })
	aAdd(aRTC,{"NMLOHISM",""          ,"SRD","RD_EMPRESA","","u_MHPxFilial('SRD')" })
	aAdd(aRTC,{"NMLOHISM",""          ,"SRD","RD_TIPO2","I","" })
	aAdd(aRTC,{"NMLOHISM",""          ,"SRD","RD_MES","","SubStr(M->HIS_FECMOV,5,2)" })
	aAdd(aRTC,{"NMLOHISM",""          ,"SRD","RD_STATUS","I","" })
	aAdd(aRTC,{"NMLOHISM",""          ,"SRD","RD_FILIAL","","u_MHPxFilial('SRD')" })

	IF lFncMotor
		conOut("Espere, cargando tabla: Histórico de movimientos (NMLOHIMSS)...")
		MHPLoadTab("NMLOHISM","SRD",@aHISM,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Histórico de movimientos (NMLOHIMSS)...",,{||MHPLoadTab("NMLOHISM","SRD",@aHISM,aRTC)})
	EndIF
		

	//Historico de ACUMULADOS
	aRTC := {}
	aAdd(aRTC,{"NMLOACUM","ACU_KEYPRO","RG7","RG7_PROCES","","" })
	aAdd(aRTC,{"NMLOACUM",""          ,"RG7","RG7_ROTEIR","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_KEYEMP","RG7","RG7_MAT","","StrZero(Val(M->ACU_KEYEMP),6)" })
	//aAdd(aRTC,{"NMLOACUM","EMP_NOMEMP","RG7","RG7_NOME","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_KEYCON","RG7","RG7_PD","","" })
	//aAdd(aRTC,{"NMLOACUM",""          ,"RG7","RG7_DESCPD","","u_MHPDConc(M->ACU_KEYCON)" })
	
	aAdd(aRTC,{"NMLOACUM",""          ,"RG7","RG7_ANOINI","2008","" })
	aAdd(aRTC,{"NMLOACUM",""          ,"RG7","RG7_ANOFIM","2008","" })
	aAdd(aRTC,{"NMLOACUM",""          ,"RG7","RG7_CODCRI","","" })
	aAdd(aRTC,{"NMLOACUM",""          ,"RG7","RG7_SEQACU","1","" })
	

	aAdd(aRTC,{"NMLOACUM","ACU_UNIUNO","RG7","RG7_HRS01","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNIDOS","RG7","RG7_HRS02","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNITRE","RG7","RG7_HRS03","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNICUA","RG7","RG7_HRS04","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNICIN","RG7","RG7_HRS05","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNISEI","RG7","RG7_HRS06","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNISIE","RG7","RG7_HRS07","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNIOCH","RG7","RG7_HRS08","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNINUE","RG7","RG7_HRS09","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNIDIE","RG7","RG7_HRS10","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNIONC","RG7","RG7_HRS11","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNIDOC","RG7","RG7_HRS12","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_UNITRC","RG7","RG7_HRS13","","" })

	
	aAdd(aRTC,{"NMLOACUM","ACU_IMPUNO","RG7","RG7_ACUM01","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPDOS","RG7","RG7_ACUM02","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPTRE","RG7","RG7_ACUM03","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPCUA","RG7","RG7_ACUM04","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPCIN","RG7","RG7_ACUM05","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPSEI","RG7","RG7_ACUM06","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPSIE","RG7","RG7_ACUM07","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPOCH","RG7","RG7_ACUM08","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPNUE","RG7","RG7_ACUM09","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPDIE","RG7","RG7_ACUM10","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPONC","RG7","RG7_ACUM11","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPDOC","RG7","RG7_ACUM12","","" })
	aAdd(aRTC,{"NMLOACUM","ACU_IMPTRC","RG7","RG7_ACUM13","","" })
	
	aAdd(aRTC,{"NMLOACUM",""          ,"RG7","RG7_USUARI","","" })
	aAdd(aRTC,{"NMLOACUM",""          ,"RG7","RG7_DTATUA","","dDatabase" })
	aAdd(aRTC,{"NMLOACUM",""          ,"RG7","RG7_FILIAL","","u_MHPxFilial('RG7')" })

	IF lFncMotor
		conOut("Espere, cargando tabla: Histórico de movimientos (NMLOHIMSS)...")
		MHPLoadTab("NMLOACUM","RG7",@aACUM,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Histórico de movimientos (NMLOHIMSS)...",,{||MHPLoadTab("NMLOACUM","RG7",@aACUM,aRTC)})
	EndIF

	//eMPLEADOS
	aRTC := {}

	aAdd(aRTC,{"NMCOEMPL","EMP_KEYEMP","SRA","RA_MAT","","StrZero(Val(M->EMP_KEYEMP),6)"})
	aAdd(aRTC,{"NMCOEMPL","EMP_KEYDEP","SRA","RA_DEPTO","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_KEYPUE","SRA","RA_CODFUNC","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_KEYCEN","SRA","RA_CC","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_KEYCAT","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_NOMEMP","SRA","RA_NOME"   ,"","u_MHPNomComp(M->EMP_NOMEMP)"})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_PRINOME","","u_MHPNomEmp(M->EMP_NOMEMP)"})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_SECNOME","","u_MHPSecNomEmp(M->EMP_NOMEMP)"})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_PRISOBR","","u_MHPApPEmp(M->EMP_NOMEMP)"})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_SECSOBR","","u_MHPApMEmp(M->EMP_NOMEMP)"})
	aAdd(aRTC,{"NMCOEMPL","EMP_NOMCOR","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_DOMEMP","SRA","RA_ENDEREC","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_COLEMP","SRA","RA_BAIRRO","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_CIDEMP","SRA","RA_COMPLEM","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_POBEMP","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_MUNEMP","SRA","RA_MUNICIP","",""}) //MUNCIPIOS
	aAdd(aRTC,{"NMCOEMPL","EMP_ENTEMP","SRA","RA_ESTADO","" ,"u_MHCveMape(u_MHPVPar('PAR100'),M->EMP_ENTEMP)"}) //Entidades FED
	aAdd(aRTC,{"NMCOEMPL","EMP_CODEMP","SRA","RA_CEP","76130",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_TELEMP","SRA","RA_TELEFON","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_REGRFC","SRA","RA_CIC","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_RECURP","SRA","RA_CURP","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_REGIMS","SRA","RA_RG","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_REGINF","SRA","RA_NUMINF","","u_MHPNumCInf()"})//EMP_REGINF,&('DA_'+u_MHPVPar('PAR005')))
	aAdd(aRTC,{"NMCOEMPL",          "","SRA","RA_VALINF","","u_MHPImpInf()"})
	aAdd(aRTC,{"NMCOEMPL",          "","SRA","RA_TIPINF","","u_MHPTipInf()"})
	aAdd(aRTC,{"NMCOEMPL",          "","SRA","RA_DTCINF","","u_MHPFecInf()"})

	aAdd(aRTC,{"NMCOEMPL","EMP_CVESEX","SRA","RA_SEXO","","IIF(M->EMP_CVESEX=='1','M','F')"})
	aAdd(aRTC,{"NMCOEMPL","EMP_KEYIMS","SRA","RA_CODRPAT","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_CVEZON","SRA","RA_CVEZON","","M->(IIF(EMP_CVEZON==1,'A',IIF(EMP_CVEZON==2,'B','C')))"})
	aAdd(aRTC,{"NMCOEMPL","EMP_KEYPRO","SRA","RA_PROCES","",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_CATFUNC","M",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_CHAPA","","StrZero(Val(M->EMP_KEYEMP),6)"})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_CRACHA","","StrZero(Val(M->EMP_KEYEMP),6)"})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_TPCONTR","1",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_CVETUR","SRA","RA_TNOTRAB","","StrZero(M->EMP_CVETUR,2)"})
	aAdd(aRTC,{"NMCOEMPL","EMP_TIPEMP","SRA","RA_TEIMSS","","u_MHCveMape(u_MHPVPar('PAR103'),M->EMP_TIPEMP)"}) //TIPOS DE EMPLEADOS
	aAdd(aRTC,{"NMCOEMPL","EMP_TIPSAL","SRA","RA_TSIMSS","","u_MHCveMape(u_MHPVPar('PAR104'),M->EMP_TIPSAL)"}) //Tipos de salario
	aAdd(aRTC,{"NMCOEMPL","EMP_STATUS","SRA","RA_SITFOLH","","IIF(M->EMP_STATUS==1,' ','D')"})
	aAdd(aRTC,{"NMCOEMPL","EMP_SALHOR","SRA","RA_SALHOR","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_SALDIA","SRA","RA_SALDIA","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_SALMES","SRA","RA_SALMES","",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_SALARIO","","M->(u_MHPTPSAL(EMP_SALMES,EMP_SALDIA,EMP_SALHOR))"})
	aAdd(aRTC,{"NMCOEMPL","EMP_SALINT","SRA","RA_SALINT","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_SALIVC","SRA","RA_SALIVC","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_SALINF","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_INTSIN","SRA","RA_SALINS","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_INFSIN","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_VARIMS","SRA","RA_PARVAR","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_VARINF","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_ANTHOR","SRA","RA_SALHORA","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_ANTDIA","SRA","RA_SALDIAA","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_ANTMES","SRA","RA_SALMESA","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_ANTINT","SRA","RA_SALINTA","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_ANTIVC","SRA","RA_SALIVCA","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_ANTINF","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_ANTITS","SRA","RA_SALINSA","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_ANTIFS","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_REFCON","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_CVEBAN","SRA","RA_BCDEPSA","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_CTABAN","SRA","RA_CTDEPSA","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FORPAG","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_DIADES","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_NUMLIQ","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_KEYLOC","SRA","RA_KEYLOC","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FECING","SRA","RA_ADMISSA","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FECREI","SRA","RA_FECREI","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FECVEN","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FECPLA","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FECAUM","SRA","RA_DATAALT","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_PERAUM","SRA","RA_PERAUM","",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_PAGAUM","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FECBAJ","SRA","RA_DEMISSA","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_CVEBAJ","SRA","RA_TIPOAFA","","M->(u_MHPBajaIMSS(u_MHCveMape(u_MHPVPar('PAR102'),EMP_CVEBAJ),EMP_STATUS))"}) //Tipos de baja
	aAdd(aRTC,{"NMCOEMPL","EMP_JORLAB","SRA","RA_TJRNDA","","M->(IIF(EMP_JORLAB='1','0', IIF(EMP_JORLAB='2','6', IIF(EMP_UNIJOR<=5,cValToChar(EMP_UNIJOR),'0'))))"})
	aAdd(aRTC,{"NMCOEMPL","EMP_UNIJOR","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_PERING","SRA","RA_PERADM","",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_PAGADM","01",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_PERBAJ","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_PERDEP","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_PERPUE","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_PERCAT","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_PERPRO","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FECAUX","SRA","RA_DTREC","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_CA1AUX","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_CA2AUX","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_CA3AUX","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_CA4AUX","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_PCTBEC","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FECMOD","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_HORMOD","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FECALT","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_BAJFEC","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FECSAL","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_PERPAG","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_INIFEC","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_FINFEC","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_COBERT","SRA","","",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_HRSMES","240",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_HRSEMAN","48",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_ESTCIVI","S",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_NATURAL","QRO","u_MHPEFNacim(M->EMP_RECURP)"})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_NACIONA","10",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_NASC","20080101","u_MHPFecNac(M->EMP_REGRFC)"})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_TIPOPGT","M",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_TIPOADM","9A",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_TNOTRAB","01",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_SEQTURN","01",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_REGRA"  ,"01",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_BHFOL"  ,"N",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_ACUMBH" ,"N",""})
	

	aAdd(aRTC,{"NMCOEMPL",""          ,"SRA","RA_FILIAL","","u_MHPxFilial('SRA')"})
		
	IF lFncMotor
		ConOut("Espere, cargando tabla: datos adicionales (NMLODATA)...")
                MHPDatAdic(u_MHPVPar("PAR003"),@aRTC)
		
		
	Else
		MsgRun("Espere, cargando tabla: datos adicionales (NMLODATA)...",,{||MHPDatAdic(u_MHPVPar("PAR003"),@aRTC)})
	EndIF
                   
	aDAES:={}
	IF lFncMotor
		ConOut("Espere, cargando tabla: Maestro de empleados (NMCOEMPL)...")
		MHPLoadTab("NMCOEMPL","SRA",@aEMPL,aRTC)
		
		
	Else
		MsgRun("Espere, cargando tabla: Maestro de empleados (NMCOEMPL)...",,{||MHPLoadTab("NMCOEMPL","SRA",@aEMPL,aRTC)})
	EndIF
	//MHPLoadTab("NMCOEMPL","SRA",@aEMPL,aRTC)

	//Turnos////////////////////
	aRTC := {}

	aAdd(aRTC,{"NMCOEMPL","EMP_KEYEMP","SPF","PF_MAT","","StrZero(Val(M->EMP_KEYEMP),6)"})
	aAdd(aRTC,{"NMCOEMPL","EMP_FECING","SPF","PF_DATA","",""})
	//aAdd(aRTC,{"NMCOEMPL","EMP_CVETUR","SPF","PF_TURNODE","",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SPF","PF_SEQUEDE","01",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SPF","PF_REGRADE"  ,"01",""})
	aAdd(aRTC,{"NMCOEMPL","EMP_CVETUR","SPF","PF_TURNOPA","",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SPF","PF_SEQUEPA","01",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SPF","PF_REGRAPA"  ,"01",""})
	aAdd(aRTC,{"NMCOEMPL",""          ,"SPF","PF_FILIAL","","u_MHPxFilial('SPF')" })
	//AAAAAAA

	IF lFncMotor
		ConOut("Espere, cargando tabla: Empl&Turnos(NMCOEMPL2)...")
		MHPLoadTab("NMCOEMPL","SPF",@aTurn,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Empl&Turnos(NMCOEMPL2)...",,{||MHPLoadTab("NMCOEMPL","SPF",@aTurn,aRTC)})
	EndIF


	

	//Trayectoria////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYEMP","RCP","RCP_MAT","","StrZero(Val(M->TRA_KEYEMP),6)"})
	aAdd(aRTC,{"NMLOTRAY","TRA_FECMOV","RCP","RCP_DTMOV","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_TIPMOV","RCP","RCP_TPMOV","","StrZero(Val(M->TRA_TIPMOV),2)"})
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYDEP","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYPUE","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYCAT","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYCEN","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_SALDIA","RCP","RCP_SALDIA","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_SALMES","RCP","RCP_SALMES","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_SALINT","RCP","RCP_SALDII","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_SALIVC","RCP","RCP_SALIVC","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_SALINF","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_INTSIN","RCP","RCP_SALINS","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_INFSIN","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYIMS","RCP","RCP_CODRPA","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYPER","RCP","RCP_PERMOV","","M->(SubStr(TRA_KEYPER,1,4) + SubStr(TRA_FECMOV,5,2))"})
	aAdd(aRTC,{"NMLOTRAY",""          ,"RCP","RCP_NPGMOV","01",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_CODLOC","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYPLA","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYPRO","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_JORLAB","RCP","RCP_TJRNDA","","M->(IIF(TRA_JORLAB='1','0', IIF(TRA_JORLAB='2','6', IIF(TRA_UNIJOR<=5,cValToChar(TRA_UNIJOR),'0'))))"})
	aAdd(aRTC,{"NMLOTRAY","TRA_UNIJOR","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_SUBMOV","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_CA1AUX","RCP","RCP_DTIMSS","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_CA2AUX","RCP","RCP_HRIMSS","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_FECMOD","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_HORMOD","RCP","","",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"RCP","RCP_CBIMSS","","M->(u_MHPBajaIMSS(u_MHCveMape(u_MHPVPar('PAR102'),TRA_SUBMOV),TRA_TIPMOV))"}) //Tipos de baja
	aAdd(aRTC,{"NMLOTRAY","EMP_TIPEMP","RCP","RCP_TEIMSS","","u_MHCveMape(u_MHPVPar('PAR103'),M->EMP_TIPEMP)"}) //AQUIIIIIIIIII
	aAdd(aRTC,{"NMLOTRAY","EMP_TIPSAL","RCP","RCP_TSIMSS","","u_MHCveMape(u_MHPVPar('PAR104'),M->EMP_TIPSAL)"}) //Tipos de salario

	aAdd(aRTC,{"NMLOTRAY",""          ,"RCP","RCP_FILIAL","","u_MHPxFilial('RCP')" })
          
	IF lFncMotor
		ConOut("Espere, cargando tabla: Trayectoria (NMLOTRAY)...")
		MHPLoadTab("NMLOTRAY","RCP",@aTRAY,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Trayectoria (NMLOTRAY)...",,{||MHPLoadTab("NMLOTRAY","RCP",@aTRAY,aRTC)})
	EndIF
	



	//Trayectoria////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYEMP","SR3","R3_MAT","","StrZero(Val(M->TRA_KEYEMP),6)"})
	aAdd(aRTC,{"NMLOTRAY","TRA_FECMOV","SR3","R3_DATA","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_TIPMOV","SR3","R3_TIPO","","IIF(AllTrim(M->TRA_TIPMOV)=='1','001','004')"})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR3","R3_SEQ","1",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR3","R3_PD","001",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR3","R3_DESCPD","","IIF(AllTrim(M->TRA_TIPMOV)=='1','Sueldo Inicial','Ajuste Salarial')"})
	aAdd(aRTC,{"NMLOTRAY","TRA_SALDIA","SR3","R3_VALOR","","IIF(M->TRA_SALDIA==0,1,M->TRA_SALDIA) "})
	aAdd(aRTC,{"NMLOTRAY","TRA_SALINT","SR3","R3_ANTEAUM","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYDEP","SR3","R3_DEPTO","",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR3","R3_POSTO","",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR3","R3_FILIAL","","u_MHPxFilial('SR3')" })
          
	IF lFncMotor
		ConOut("Espere, cargando tabla: Tray historico de salarios (Enc).")
		MHPLoadTab("NMLOTRAY","SR3",@aTSR3,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Tray historico de salarios (Enc).",,{||MHPLoadTab("NMLOTRAY","SR3",@aTSR3,aRTC)})
	EndIF

	//Trayectoria////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYEMP","SR7","R7_MAT","","StrZero(Val(M->TRA_KEYEMP),6)"})
	aAdd(aRTC,{"NMLOTRAY","TRA_FECMOV","SR7","R7_DATA","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_TIPMOV","SR7","R7_TIPO","","IIF(AllTrim(M->TRA_TIPMOV)=='1','001','004')"})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR7","R7_SEQ","1",""})
//	aAdd(aRTC,{"NMLOTRAY",""          ,"SR7","R7_DESCTIP","","IIF(AllTrim(M->TRA_TIPMOV)=='1','Sueldo Inicial','Ajuste Salarial')"})
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYPUE","SR7","R7_FUNCAO","",""})
	aAdd(aRTC,{"NMLOTRAY","PUE_DESPUE","SR7","R7_DESCFUN","",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR7","R7_TIPOPGT","M",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR7","R7_CARGO","",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR7","R7_CATFUNC","M",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR7","R7_DESCCAR","",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR7","R7_USUARIO","Admin",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_KEYDEP","SR7","R7_DEPTO","",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR7","R7_POSTO","",""})
	aAdd(aRTC,{"NMLOTRAY","TRA_SALDIA","SR7","","",""})
	aAdd(aRTC,{"NMLOTRAY",""          ,"SR7","R7_FILIAL","","u_MHPxFilial('SR7')" })

	IF lFncMotor
		COnOut("Espere, cargando tabla: Tray historico de salarios.")
		MHPLoadTab("NMLOTRAY","SR7",@aTSR7,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Tray historico de salarios.",,{||MHPLoadTab("NMLOTRAY","SR7",@aTSR7,aRTC)})
	EndIF

		//Beneficiarios////////////////////
	aRTC := {}
	aAdd(aRTC,{"NMLOBENE","BEN_KEYEMP","SRB","RB_MAT","","StrZero(Val(M->BEN_KEYEMP),6)"})
	aAdd(aRTC,{"NMLOBENE","BEN_COMFAM","SRB","RB_COD","","StrZero(M->BEN_COMFAM,2)"})
	aAdd(aRTC,{"NMLOBENE","BEN_NOMBEN","SRB","RB_NOME","",""})
	aAdd(aRTC,{"NMLOBENE","BEN_FECNAC","SRB","RB_DTNASC","",""})
	aAdd(aRTC,{"NMLOBENE","BEN_CVESEX","SRB","RB_SEXO","","IIF(M->BEN_CVESEX=='1','M','F')"})
	aAdd(aRTC,{"NMLOBENE","BEN_TIPPAR","SRB","RB_GRAUPAR","","u_MHCveMape(u_MHPVPar('PAR106'),M->BEN_TIPPAR)"})
	aAdd(aRTC,{"NMLOBENE",""          ,"SRB","RB_FILIAL","","u_MHPxFilial('SRB')" })
          
	IF lFncMotor
		ConOut("Espere, cargando tabla: Beneficiarios(NMLOBENE)..")
		MHPLoadTab("NMLOBENE","SRB",@aBENE,aRTC)		
	Else
		MsgRun("Espere, cargando tabla: Beneficiarios(NMLOBENE)..",,{||MHPLoadTab("NMLOBENE","SRB",@aBENE,aRTC)})
	EndIF

	//FALTAS E INCAPACIDADES
	aRTC := {}
	aAdd(aRTC,{"NMCOFALT","FAL_KEYEMP","SR8","R8_MAT","","StrZero(Val(M->FAL_KEYEMP),6)"})
	aAdd(aRTC,{"NMCOFALT","FAL_FECINI","SR8","R8_DATAINI","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_FECEXP","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_DIAINC","SR8","R8_DURACAO","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_CONINC","SR8","R8_CONTINU","","IIF(M->FAL_CONINC<>'1','2','1')"})
	aAdd(aRTC,{"NMCOFALT","FAL_NUMINC","SR8","R8_NCERINC","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_TIPIMS","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_TIPEMP","SR8","R8_TIPOAFA","","" } )//Se debe de pasar directo porque se guara la clave de concepto de mano de obra //"u_MHCveMape(u_MHPVPar('PAR105'),M->FAL_TIPEMP)"})
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_PD","","u_MHPEqiConc(M->FAL_TIPEMP)"}) //Se debe de traer el concepto de nomina de la tabla RCM //"u_MHCveMape(u_MHPVPar('PAR105'),M->TRP_KEYCON)"})
	aAdd(aRTC,{"NMCOFALT","FAL_DIANOA","SR8","R8_DNAPLIC","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_EMIINC","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_KEYIMS","SR8","R8_CODRPAT","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_CODAUX","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_PERTRA","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_CONTRA","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_PERPAG","SR8","R8_PER","200801","u_MHPerMap(EMP_KEYPRO,1,FAL_PERPAG)"})
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_NUMPAGO","01","u_MHNumPagoMap(EMP_KEYPRO,1,FAL_PERPAG)"})
	aAdd(aRTC,{"NMCOFALT","FAL_CONPAG","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_RECINC","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_CIRINC","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_PRORIE","SR8","R8_PRORSC","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_TIPRIE","SR8","R8_TPRSC","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_TIPDIC","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_PORVAL","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_FOLST1","SR8","R8_FOLST1","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_FOLST2","SR8","R8_FOLST2","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_FOLST3","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_FOLST4","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_CODAU2","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_CODAU3","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_CODAU4","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_CODAU5","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","FAL_KEYTRP","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT","EMP_KEYPRO","SR8","R8_PROCES","","M->EMP_KEYPRO"})
	aAdd(aRTC,{"NMCOFALT","TRP_SALNOM","SR8","","",""})
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_NUMID","","'SR8'+strZero(Val(M->FAL_KEYEMP),6)+iif(empty(M->FAL_TIPEMP),'000',M->FAL_TIPEMP)+M->FAL_FECINI"})
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_STATUS","C",""})
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_DATA","","dDataBase"})
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_DPAGAR","",""})
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_SDPAGAR","",""})
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_DURACAO","",""})
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_DPAGOS","",""})
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_DIASEMP","999",""})
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_TIPO","A",""})
	
	aAdd(aRTC,{"NMCOFALT",""          ,"SR8","R8_FILIAL","","u_MHPxFilial('SR8')" })
          
	IF lFncMotor
		ConOut("Espere, cargando tabla: Faltas (NMCOFALT)...")
		MHPLoadTab("NMCOFALT","SR8",@aFALT,aRTC)
	Else
	
		MsgRun("Espere, cargando tabla: Faltas (NMCOFALT)...",,{||MHPLoadTab("NMCOFALT","SR8",@aFALT,aRTC)})
	EndIF
	//MHPLoadTab("NMCOFALT","SR8",@aFALT,aRTC)


	//incidencias
	aRTC := {}
	
	aAdd(aRTC,{"NMCOINCI","INC_KEYEMP","RGB","RGB_MAT","","StrZero(Val(M->INC_KEYEMP),6)"})
	aAdd(aRTC,{"NMCOINCI","INC_KEYCON","RGB","RGB_PD","",""})
	aAdd(aRTC,{"NMCOINCI","INC_KEYPRO","RGB","RGB_PROCES","",""})
	aAdd(aRTC,{"NMCOINCI","INC_KEYPER","RGB","RGB_PERIOD","200801","u_MHPerMap(INC_KEYPRO,1,INC_KEYPER)"})
	aAdd(aRTC,{"NMCOINCI",""          ,"RGB","RGB_SEMANA","01","u_MHNumPagoMap(INC_KEYPRO,1,INC_KEYPER)"})
	aAdd(aRTC,{"NMCOINCI","INC_KEYDEP","RGB","RGB_DEPTO","",""})
	aAdd(aRTC,{"NMCOINCI","INC_KEYPUE","RGB","RGB_CODFUN","",""})
	aAdd(aRTC,{"NMCOINCI","INC_FECMOV","RGB","RGB_DTREF","",""})
	aAdd(aRTC,{"NMCOINCI","INC_CANTID","RGB","RGB_HORAS","",""})
	aAdd(aRTC,{"NMCOINCI","INC_IMPORT","RGB","RGB_VALOR","",""})
	aAdd(aRTC,{"NMCOINCI","INC_DIAUNO","RGB","RGB_DUM","",""})
	aAdd(aRTC,{"NMCOINCI","INC_DIADOS","RGB","RGB_DDOIS","",""})
	aAdd(aRTC,{"NMCOINCI","INC_DIATRE","RGB","RGB_DTRES","",""})
	aAdd(aRTC,{"NMCOINCI","INC_DIACUA","RGB","RGB_DQUATR","",""})
	aAdd(aRTC,{"NMCOINCI","INC_DIACIN","RGB","RGB_DCINCO","",""})
	aAdd(aRTC,{"NMCOINCI","INC_DIASEI","RGB","RGB_DSEIS","",""})
	aAdd(aRTC,{"NMCOINCI","INC_DIASIE","RGB","RGB_DSETE","",""})
	aAdd(aRTC,{"NMCOINCI",""          ,"RGB","RGB_SEQ","","u_MHPSQInc()"})
	aAdd(aRTC,{"NMCOINCI",""          ,"RGB","RGB_TIPO1" ,"","IIF(M->INC_IMPORT<>0,'V','D')"})
	aAdd(aRTC,{"NMCOINCI",""          ,"RGB","RGB_ROTEIR","1","u_MHPRotPer(M->INC_KEYPRO,M->INC_KEYPER)"})
	aAdd(aRTC,{"NMCOINCI",""          ,"RGB","RGB_CC","",""})
	aAdd(aRTC,{"NMCOINCI",""          ,"RGB","RGB_FILIAL","","u_MHPxFilial('RGB')" })
	IF lFncMotor
		ConOut("Espere, cargando tabla: Incidencias (NMCOINCI)...")
		MHPLoadTab("NMCOINCI","RGB",@aINCI,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Incidencias (NMCOINCI)...",,{||MHPLoadTab("NMCOINCI","RGB",@aINCI,aRTC)})
	EndIF
	//MHPLoadTab("NMCOINCI","RGB",@aINCI,aRTC)


	//dias derecho
	aRTC := {}
	aAdd(aRTC,{"MOLODIAD","DIA_KEYEMP","SRF","RF_MAT","","StrZero(Val(M->DIA_KEYEMP),6)"})
	aAdd(aRTC,{"MOLODIAD","DIA_KEYCON","SRF","RF_PD","",""})
	aAdd(aRTC,{"MOLODIAD",""          ,"SRF","RF_DATABAS","","sToD(M->DIA_FECINI)-365"})
	aAdd(aRTC,{"MOLODIAD","DIA_FECINI","SRF","RF_DATAFIM","",""})
	aAdd(aRTC,{"MOLODIAD","DIA_DIADER","SRF","RF_DIASDIR","",""})
	aAdd(aRTC,{"MOLODIAD",""          ,"SRF","RF_DIASANT","0",""})
	aAdd(aRTC,{"MOLODIAD",""          ,"SRF","RF_DFERVAT","","M->DIA_DIADER"})	
	aAdd(aRTC,{"MOLODIAD",""          ,"SRF","RF_DFERAAT","0",""})
	aAdd(aRTC,{"MOLODIAD",""          ,"SRF","RF_DFERANT","","u_MHPVacDisf(M->DIA_DIADER)"})
	aAdd(aRTC,{"MOLODIAD",""          ,"SRF","RF_FERCOLE","N",""})
	aAdd(aRTC,{"MOLODIAD","DIA_DIAANT","SRF","","",""})
	aAdd(aRTC,{"MOLODIAD","DIA_KEYUSU","SRF","","",""})
	aAdd(aRTC,{"MOLODIAD","DIA_FECACT","SRF","","",""})
	
	
	
	
	aAdd(aRTC,{"MOLODIAD",""          ,"SRF","RF_FILIAL","","u_MHPxFilial('SRF')" })
          
	IF lFncMotor
		ConOut("Espere, cargando tabla: Dias derecho (MOLODIAD)...")
		MHPLoadTab("MOLODIAD","SRF",@aDIAD,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Dias derecho (MOLODIAD)...",,{||MHPLoadTab("MOLODIAD","SRF",@aDIAD,aRTC)})
	EndIF
	//MHPLoadTab("MOLODIAD","SRF",@aDIAD,aRTC)

	//AUSENTISMO
	aRTC := {}
	aAdd(aRTC,{"MOLOTRPR","TRP_DBORIG","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_DBOPER","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_KEYEMP","SR8","R8_MAT","","StrZero(Val(M->TRP_KEYEMP),6)"})

	aAdd(aRTC,{"MOLOTRPR","TRP_KEYCON","SR8","R8_TIPOAFA","",""}) //Se debe de copiar directo el valor //"u_MHCveMape(u_MHPVPar('PAR105'),M->TRP_KEYCON)"})	
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_PD","","u_MHPEqiConc(M->TRP_KEYCON)"}) //Se debe de traer el concepto de nomina de la tabla RCM o la moloconc//"u_MHCveMape(u_MHPVPar('PAR105'),M->TRP_KEYCON)"})
	
	aAdd(aRTC,{"MOLOTRPR","TRP_FECINI","SR8","R8_DATAINI","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_FECFIN","SR8","R8_DATAFIM","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_INCCON","SR8","R8_CONTINU","","IIF(M->TRP_INCCON<>'1','2','1')"})
	
	aAdd(aRTC,{"MOLOTRPR","TRP_HORINI","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_HORFIN","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_DURACI","SR8","R8_DURACAO","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_TIPCON","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_SUSREQ","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_IMPORT","SR8","R8_VALOR","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_KEYPUE","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_KEYPLZ","SR8","R8_POSTO","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_KEYDEP","SR8","R8_DEPTO","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_CVETUR","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_CA1AUX","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_CA2AUX","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_KEYTRP","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_EMPSUS","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_DEPSUS","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_PUESUS","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_TURSUS","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_PLZSUS","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_HORACT","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_KEYUSU","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_SALDOD","SR8","R8_SDODIAS","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_KEYJOR","SR8","","",""})
	aAdd(aRTC,{"MOLOTRPR","TRP_KEYHOR","SR8","","",""})
	
	aAdd(aRTC,{"MOLOTRPR","TRP_PERINI","SR8","R8_PER","200801","u_MHPerMap(EMP_KEYPRO,1,TRP_PERINI)"})
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_NUMPAGO","01","u_MHNumPagoMap(EMP_KEYPRO,1,TRP_PERINI)"})
	aAdd(aRTC,{"MOLOTRPR","EMP_KEYIMS","SR8","R8_CODRPAT","",""})
	aAdd(aRTC,{"MOLOTRPR","EMP_KEYPRO","SR8","R8_PROCES","","M->EMP_KEYPRO"})
	
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_PRORSC","",""})	

	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_NCERINC","",""})
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_NUMID","","'SR8'+strZero(Val(M->TRP_KEYEMP),6)+iif(empty(M->TRP_KEYCON),'000',M->TRP_KEYCON)+M->TRP_FECINI"})
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_STATUS","C",""})
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_DATA","","dDataBase"})
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_DPAGAR","",""})
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_SDPAGAR","",""})
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_DURACAO","",""})
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_DPAGOS","",""})
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_DIASEMP","999",""})
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_TIPO","A",""})
	aAdd(aRTC,{"MOLOTRPR",""          ,"SR8","R8_FILIAL","","u_MHPxFilial('SR8')" })
	
	IF lFncMotor
		conOut("Espere, cargando tabla:  Ausentismo (MOLOTRPR)...")
		MHPLoadTab("MOLOTRPR","SR8",@aTRPR,aRTC)
	Else
		MsgRun("Espere, cargando tabla:  Ausentismo (MOLOTRPR)...",,{||MHPLoadTab("MOLOTRPR","SR8",@aTRPR,aRTC)})
	EndIF
	//MHPLoadTab("MOLOTRPR","SR8",@aTRPR,aRTC)



	aRTC := {}
	aAdd(aRTC,{"NMLOPRES","PRE_KEYEMP","SRK","RK_MAT","","StrZero(Val(M->PRE_KEYEMP),6)"})
	aAdd(aRTC,{"NMLOPRES","PRE_KEYCON","SRK","RK_PD","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_KEYPRE","SRK","RK_NUMID","","cValToChar(M->PRE_KEYPRE)"})
	aAdd(aRTC,{"NMLOPRES","PRE_REFERE","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","","SRK","RK_DOCUMEN","","u_MHPNDocPre(' ')"})
	aAdd(aRTC,{"NMLOPRES","PRE_FECREG","SRK","RK_DTMOVI","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_TIPPRE","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_UNIPRE","SRK","RK_QTDE","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_IMPPRE","SRK","RK_VALORTO","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_GASTOS","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_PLAZOP","SRK","RK_PARCELA","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_UNIDES","SRK","RK_QTDEDES","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_IMPDES","SRK","RK_VALORPA","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_PORINT","SRK","RK_JUROANO","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_PERINI","SRK","RK_PERINI","","M->(SubStr(PRE_PERINI,1,4) + SubStr(PRE_FECREG,5,2))"})
	aAdd(aRTC,{"NMLOPRES",""          ,"SRK","RK_NUMPAGO","","IIF(Empty(SubStr(M->PRE_PERINI,6,2)),'01',SubStr(M->PRE_PERINI,6,2))"})
	aAdd(aRTC,{"NMLOPRES","PRE_FECINI","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_FECAUT","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_CVEAUT","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_FECHAB","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_UNIAMO","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_IMPAMO","SRK","RK_VLRPAGO","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_UNISAL","SRK","RK_TQDESDO","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_IMPSAL","SRK","RK_VLSALDO","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_UNIULT","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_IMPULT","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_NUMPAG","SRK","RK_PARCPAG","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_INTPAG","SRK","RK_PGJUROS","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_STATUS","SRK","RK_STATUS","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_ULTACT","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_REFCON","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_CTREVE","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_FE1AUX","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_FE2AUX","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_CA1AUX","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_CA2AUX","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_CA3AUX","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_CA4AUX","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_UNIOPE","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_KEYPRO","SRK","RK_PROCES","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_IMPNOA","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","PRE_PERNOA","SRK","","",""})
	aAdd(aRTC,{"NMLOPRES","","SRK","RK_VALORAR","1",""})
	aAdd(aRTC,{"NMLOPRES","","SRK","RK_DTVENC","20081231",""})
	aAdd(aRTC,{"NMLOPRES","EMP_KEYCEN","SRK","RK_CC","","IIF(Empty(M->EMP_KEYCEN),'000',M->EMP_KEYCEN)"})
	aAdd(aRTC,{"NMLOPRES","","SRK","RK_FILIAL","","u_MHPxFilial('SRK')" })
          
	IF lFncMotor	
		ConOut("Espere, cargando tabla: Prestamos (NMLOPRES)...")
		MHPLoadTab("NMLOPRES","SRK",@aPRES,aRTC)		
	Else
		MsgRun("Espere, cargando tabla: Prestamos (NMLOPRES)...",,{||MHPLoadTab("NMLOPRES","SRK",@aPRES,aRTC)})
	EndIF


	//AMORTIZACIONES
	aRTC := {}
	aAdd(aRTC,{"NMLOAMOR","AMO_KEYEMP","RCK","RCK_MAT","","StrZero(Val(M->AMO_KEYEMP),6)"})
	aAdd(aRTC,{"NMLOAMOR","AMO_KEYCON","RCK","RCK_PD","",""})
	aAdd(aRTC,{"NMLOAMOR",""          ,"RCK","RCK_DESC","","u_MHPDConc(M->AMO_KEYCON)"})
	aAdd(aRTC,{"NMLOAMOR","AMO_KEYPRE","RCK","RCK_NUMID","","cValToChar(M->AMO_KEYPRE)"})
	aAdd(aRTC,{"NMLOAMOR","AMO_REFERE","RCK","RCK_REFERE","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_KEYPRO","RCK","RCK_PROCES","",""})

	aAdd(aRTC,{"NMLOAMOR","AMO_KEYDEP","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_KEYPUE","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_KEYCAT","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_KEYUBI","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_KEYPER","RCK","RCK_PER","","M->(SubStr(AMO_KEYPER,1,4) + SubStr(AMO_FECPAG,5,2))"})
	aAdd(aRTC,{"NMLOAMOR",""          ,"RCK","RCK_NUMPAG","","IIF(Empty(SubStr(M->AMO_KEYPER,6,2)),'01',SubStr(M->AMO_KEYPER,6,2))"})
	aAdd(aRTC,{"NMLOAMOR","AMO_KEYNOM","RCK","RCK_CALCUL","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_NUMPAG","RCK","RCK_SEQUEN","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_TIPTRA","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_REFPAG","RCK","RCK_PARCPAG","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_FECPAG","RCK","RCK_DTPAGO","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_IMPPAG","RCK","RCK_VLPAGO","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_UNIPAG","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_INTPAG","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_PORINT","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_CONPRO","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_FECNOM","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_CTREVE","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_CA1AUX","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_CA2AUX","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR","AMO_UNIOPE","RCK","","",""})
	aAdd(aRTC,{"NMLOAMOR",""          ,"RCK","RCK_POSTO","",""})
	aAdd(aRTC,{"NMLOAMOR",""          ,"RCK","RCK_STATUS","2",""})
	aAdd(aRTC,{"NMLOAMOR",""          ,"RCK","RCK_USUARI","Administrador",""})
	aAdd(aRTC,{"NMLOAMOR",""          ,"RCK","RCK_DTALTE","","dDataBase"})
	aAdd(aRTC,{"NMLOAMOR",""          ,"RCK","RCK_FILIAL","","u_MHPxFilial('RCK')" })
          
	IF lFncMotor
		ConOut("Espere, cargando tabla: Amortizaciones (NMLOAMOR)...")
		MHPLoadTab("NMLOAMOR","RCK",@aAMOR,aRTC)
	Else
		MsgRun("Espere, cargando tabla: Amortizaciones (NMLOAMOR)...",,{||MHPLoadTab("NMLOAMOR","RCK",@aAMOR,aRTC)})
	EndIF


Return .T.






/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPLoadTab ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrae la información de los campos                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MHPLoadTab(cTabHrp,cTabPro,aRelTC,aRTC)
Local cAliTab := "YZA"
Local cTabTmp //:= //CriaTrab(Nil,.F.)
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
Local nPosTab := 0
Local nPosDEH := GdFieldpos("YZA_DESCAH",aHeader)
Local nPosTIH := GdFieldpos("YZA_TIPDAH",aHeader)
Local nPosDEP := GdFieldpos("YZA_DESCAP",aHeader)
Local nPosTIP := GdFieldpos("YZA_TIPDAP",aHeader)
Local nPosOBL := GdFieldpos("YZA_OBLIGA",aHeader)



	aRelTC := {}
	IF len(aProp)<=0
		u_MHPDebug("No hay conexion con HRP error en :" + cTabHrp)
	    return .T.
	EndIF



	cQuery := " SELECT * FROM " + RetSqlName(cAliTab)
	cQuery += " WHERE YZA_FILIAL  = '" + xfilial(cAliTab) + "'"
	cQuery += "   AND YZA_TABHRP  = '" + cTabHrp          + "'"
	cQuery += "   AND YZA_TABPRO  = '" + cTabPro          + "'"
	cQuery += "   AND D_E_L_E_T_  = ' '  "

	cTabTmp:= U_MHPQuery(cQuery)


	nCols:= Len( aHeader ) + 1
	Do While !(cTabTmp)->(eof())
		nRows := nRows + 1
		aAdd( aRelTC, Array( nCols ))

		For nI := 1 To Len( aHeader )
			If aHeader[nI,10] == "V"
				IF aRelTC[nRows,nI] == Nil
				   aRelTC[nRows,nI] := CriaVar( aHeader[nI,2], .T. )
				EndIF
			Else
				aRelTC[nRows,nI] := FieldGet( FieldPos( aHeader[nI,2] ) )
				IF aHeader[nI,2] == "YZA_CAMHRP"
					MHPSetProCam(@aRelTC,nRows,FieldGet(FieldPos("YZA_CAMHRP")) ,FieldGet(FieldPos("YZA_CAMPRO")),nPosDEH,nPosTIH,nPosDEP,nPosTIP,nPosOBL)
				EndIF
			Endif
		Next nI

		aRelTC[ nRows, nCols ] := .F.
		(cTabTmp)->(DBSKIP())

	EndDo

	(cTabTmp)->( dbCloseArea() )


	IF (Len(aRelTC)<=1)
		aRelTC:= {}

		nPosTab := aScan(aCamObl,{|x| AllTrim(x[1])==AllTrim(cTabPro)})
		IF (nPosTab>0)
			For nRows :=  nPosTab to Len(aCamObl)
				IF aCamObl[nRows,1] != cTabPro
					exit
				EndIF
				nPos := aScan(aRTC,{|x| AllTrim(x[4])==AllTrim(aCamObl[nRows,2])})
				IF nPos<=0
					aAdd(aRTC,{cTabHrp   ,Space(10),cTabPro,aCamObl[nRows,2],Space(40),Space(60)})
				EndIF
			Next
		EndIF

		For nRows := 1 to  len(aRTC)
			aAdd( aRelTC, Array( nCols ))
			For nI := 1 To Len( aHeader )
			/*	If aHeader[nI,10] == "V"
					IF aRelTC[nRows,nI] == Nil
					   aRelTC[nRows,nI] := CriaVar( aHeader[nI,2], .T. )
					EndIF
				Else	*/
				IF aHeader[nI,2] == "YZA_TABHRP"
					aRelTC[nRows,nI] := aRTC[nRows,1]
				ElseIF aHeader[nI,2] == "YZA_CAMHRP"
					aRelTC[nRows,nI] := If(Empty(aRTC[nRows,2]),Space(10),Left(aRTC[nRows,2]+Space(10),10))
					MHPSetProCam(@aRelTC,nRows,aRTC[nRows,2],aRTC[nRows,4],nPosDEH,nPosTIH,nPosDEP,nPosTIP,nPosOBL)
				ElseIF aHeader[nI,2] == "YZA_TABPRO"
					aRelTC[nRows,nI] := aRTC[nRows,3]
				ElseIF aHeader[nI,2] == "YZA_CAMPRO"
					aRelTC[nRows,nI] := If(Empty(aRTC[nRows,4]),Space(10),aRTC[nRows,4])
				ElseIF aHeader[nI,2] == "YZA_VALDEF"
					aRelTC[nRows,nI] := If(Empty(aRTC[nRows,5]),Space(40),Left(aRTC[nRows,5]+Space(40),40))
				ElseIF aHeader[nI,2] == "YZA_FUNUSU"
					aRelTC[nRows,nI] := If(Empty(aRTC[nRows,6]),Space(160),Left(aRTC[nRows,6]+sPACE(160),160))
				Else
					IF aRelTC[nRows,nI] == Nil
					   aRelTC[nRows,nI] := CriaVar( aHeader[nI,2], .T. )
					EndIF
				Endif
			Next nI
			aRelTC[ nRows, nCols ] := .F.
		Next
	EndIF




	
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPPropTC   ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carga las propiedades de los campos de las tablas           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPPropTC(aTabsHRP,aTabEP)
Local cStrSql
Local cTabTmp  //:= CriaTrab(Nil,.F.)
Local cTabsHrp := ""
Local cTabPro  := ""
Local cNomTab  := ""
Local cNomCam  := ""
Local cTipDat  := ""
Local nTamCam  := ""
Local nParEnt  := ""
Local nParDec  := ""
Local cDesCam  := ""
Local nII      := 0
Local nJJ      := 0
Local cDesLar  := ""
Local cTmpStr:=""
Local cDBMS:=GetMv("MV_MIGHP02")    
Local aTTmp   := {}                                                          

	IF Empty(cDBMS)
		cDBMS:="SQL"
	EndIF
	

	IF lFncMotor
		aProp	:= {}
		u_MHPProDef()
	Else        
	
		For nII :=  1 To Len(aTabsHRP)
			cTabsHrp += "'"+aTabsHRP[nII,1]+"',"
		Next
	
		                                 
	    if empty(aTabEP)
   			aProp	:= {}
		Else
	    	cTabsHrp:=""
	   	    for nII:= 1 to Len(aTabEP)
	    	    if (aScan(aProp,{|x| x[1]==allTrim(upper(aTabEP[nII][1]))})	)<=0
		    		cTabsHrp += "'"+aTabEP[nII][1]+"',"
	    	    EndIF
	   	    Next
	    endif
	                       
    
	    IF !empty(cTabsHrp)
			cTabsHrp := SubStr(cTabsHrp,1,Len(cTabsHrp)-1)		
	
				cStrSql := "SELECT DISTINCT TABLA,CAMPO,TIPO,LONGITUD,PARTEENTERA as PARENTERA,PARTEDECIMAL as PARDECIMAL,cam_descam,cam_descor "
				cStrSql += " FROM Tabla_Campo_HRP, glcocamp "
				cStrSql += " WHERE TABLA IN (" + cTabsHrp + ") "
				cStrSql += "   AND TABLA = cam_keytab     "
				cStrSql += "   AND CAMPO = cam_keycam     "
				cStrSql += " ORDER BY TABLA,CAMPO,cam_descam    "

				           
			cTabTmp := U_MHPQuery(cStrSql,"HRP")

			Do While !(cTabTmp)->(eof())
				cNomTab	:= AllTrim(Upper((cTabTmp)->TABLA))
				cNomCam := AllTrim(Upper((cTabTmp)->CAMPO))
				cTipDat := (cTabTmp)->TIPO
				IF valType(cTipDat)=="N"
					cTipDat:=allTrim(str(cTipDat))
				EndIF
				
				cTipDat := AllTrim(Upper(cTipDat))
				nTamCam := (cTabTmp)->LONGITUD
				nParEnt := (cTabTmp)->PARENTERA
				nParDec := (cTabTmp)->PARDECIMAL
				cDesCam := AllTrim((cTabTmp)->cam_descam)
				cDesLar := AllTrim((cTabTmp)->cam_descam)
				IF len(cDesCam)>12
					cDesCam := AllTrim((cTabTmp)->cam_descor)
				EndIF
		
				u_MHPMetDatStd(.T.    ,@cTipDat,@nTamCam,@nParEnt,@nParDec)
				aAdd(aProp,{cNomTab, ;
							cNomCam, ;
							cDesCam, ;
							cTipDat, ;
							.T.,     ;     //Campo Requerido
							cDesLar  ;
							} )
		
				(cTabTmp)->(DBSKIP())
			End
		
			(cTabTmp)->( dbCloseArea() )
			//u_MHPQuitHRP()
		EndIF	
	EndIF

	IF Len(aProp)<=0
		Return .T.
	EndIF
	//Carga la tabla de protheus del diccionario de datos
    if empty(aTabEP)
		aCamObl:= {}
		aTTmp :=aTabsHRP
	Else
		aTTmp :=aTabEP
	EndIF
	dbSelectArea("SX3")
	

	
	For nII :=  1 To Len(aTTmp) //Len(aTabsHRP)
		cTabPro:= aTTmp[nII,2]  //aTabsHRP[nII,2]
		IF (aScan(aProp,{|x|x[1]==cTabPro})>0)
			cTabPro:=""
		endIF
		IF !Empty(cTabPro)
			dbGotop()
			dbSetOrder(1)
			dbSeek(cTabPro)
			While !EOF() .And. X3_ARQUIVO == cTabPro
				lObl := Substr( X3Reserv(x3_reserv),7,1)=="x" .or. Substr(Bin2Str(x3_obrigat),1,1)== "x" //Substring(Bin2Str(x3_usado),116,1)=="x"
				If X3Uso(X3_USADO) .Or. ("_FILIAL"$X3_CAMPO) .or. lObl .oR. ("R8_NUMID"$X3_CAMPO) .oR. ("_MAT"$X3_CAMPO)//.And. cNivel >= X3_NIVEL

					IF ("_FILIAL"$X3_CAMPO)
						lObl:= .T.
					EndIF

					cNomCam := AllTrim(X3_CAMPO)
					cDesCam := AllTrim(X3_TITSPA)
					cObliga := If(lObl,"SI","")
					cTipDat := X3_TIPO
					nTamCam := X3_TAMANHO
					nParDec := X3_DECIMAL
					cDesLar := AllTrim(X3_DESCSPA)
					u_MHPMetDatStd(.F.,@cTipDat,@nTamCam,0,@nParDec)

					aAdd(aProp,{ ;
						cTabPro, ;
						cNomCam, ;
						cDesCam, ;
						cTipDat, ;
						lObl   , ;     //Campo Requerido
						cDesLar  ;
						})
					IF lObl
						aAdd(aCamObl,{cTabPro,cNomCam})
					EndIF
				Endif
				dbSkip()
			End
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


Static Function MHPSetProCam(aRelTC,nRows,cNomCaH,cNomCaP,nPosDEH,nPosTIH,nPosDEP,nPosTIP,nPosOBL)
Local nPos := 0

	//IF "DA."$cNomCaH
	IF "DA_"$cNomCaH
		nPos := aScan(aProp,{|x| AllTrim(x[2])==AllTrim(cNomCaH)})
	EndIF

	nPos := aScan(aProp,{|x| AllTrim(x[2])==AllTrim(cNomCaH)})
	IF (nPos >0 .And. nPosTIH>0 .And. nPosDEH>0)
		aRelTC[nRows,nPosDEH] := aProp[nPos,3]
		aRelTC[nRows,nPosTIH] := aProp[nPos,4]
	Else
		aRelTC[nRows,nPosDEH] := space(12)
		aRelTC[nRows,nPosTIH] := space(8)
	EndIF
	nPos := aScan(aProp,{|x| AllTrim(x[2])==AllTrim(cNomCaP)})
	IF (nPos >0 .And. nPosTIP>0 .And. nPosDEP>0)
		aRelTC[nRows,nPosDEP] := aProp[nPos,3]
		aRelTC[nRows,nPosTIP] := aProp[nPos,4]
		aRelTC[nRows,nPosOBL] := IF(aProp[nPos,5],"SI","")
	Else
		aRelTC[nRows,nPosDEP] := space(12)
		aRelTC[nRows,nPosTIP] := space(8)
		aRelTC[nRows,nPosOBL] := space(2)
	EndIF
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPMetDatStd ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Extrae la información de los campos                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MHPMetDatStd(bCamHrp,cNomTip,nTamCam,nParEnt,nParDec)
Local cTipDat := "Char"
Local nTamStd := nTamCam
Local nDecStd := 0                                                                       





	cNomTip=AllTrim(cNomTip)
	DO CASE
		CASE cNomTip == "CHAR" .Or. cNomTip == "VARCHAR" .Or. cNomTip == "C" 
			cTipDat := "Char(" +AllTrim(Str(nTamCam))+")"
		CASE cNomTip == "INTEGER" .Or. cNomTip == "INT" .Or. cNomTip == "SMALLINT" .Or. cNomTip == "DECIMAL" .Or. ;
			cNomTip == "FLOAT" .Or. cNomTip == "NUMBER" .Or. cNomTip == "FLOAT" .Or.  cNomTip == "N"      
			
			cTipDat := "Num("+AllTrim(str(If(bCamHrp, nParEnt,nTamCam)))

			IF nParDec>0
				cTipDat += ","+AllTrim(Str(nParDec))
			Endif
			cTipDat += ")"

			nTamStd := If(bCamHrp, nParEnt,nTamCam)
			nDecStd := nParDec

		CASE cNomTip == "DATE" .Or. cNomTip == "DATETIME" .Or. cNomTip == "SMALLDATETIME" .Or. cNomTip == "D"
			cTipDat := "Fecha"
			nTamStd := 10

		CASE cNomTip == "L"
			cTipDat := "Booleano"
			nTamStd := 1

		CASE cNomTip == "M"
			cTipDat := "Memo"
			nTamStd := 0
	ENDCASE

	cNomTip := cTipDat
	nTamCam := nTamStd
	nParDec := nDecStd

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPDatAdic   ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carga los campos de datos adicionales para empleados        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPDatAdic(cTabDatAdi,aRTC)
Local cStrSql
Local cTabTmp  //:= CriaTrab(Nil,.F.)
Local cNomTab  := ""
Local cNomCam  := ""
Local cTipDat  := ""
Local nII      := 0

   	

	cStrSql := "SELECT DISTINCT pam_cvesec,pam_nompar,pam_folini,pam_folfin "
	cStrSql += " FROM glcopams "
	cStrSql += " WHERE pam_keypar IN ('"+cTabDatAdi+"') "
	cStrSql += " ORDER BY pam_cvesec          "

	cTabTmp := U_MHPQuery(cStrSql,"HRP")

	Do While !(cTabTmp)->(eof())
		cNomTab	:= "NMCOEMPL"
		//cNomCam := "DA."+AllTrim(Upper((cTabTmp)->pam_cvesec))
		cNomCam := "DA_"+AllTrim(Upper((cTabTmp)->pam_cvesec))
		cTipDat := "char(30)"
		cDesCam := AllTrim((cTabTmp)->pam_nompar)
		aAdd(aRTC,{cNomTab   ,cNomCam     ,"SRA",""          , "",""} )

		aAdd(aProp,{cNomTab, ;
					cNomCam, ;
					cDesCam, ;
					cTipDat, ;
					.T.;     //Campo Requerido
					} )

		(cTabTmp)->(DBSKIP())

	End
	(cTabTmp)->( dbCloseArea() )



Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPPopCampo  ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ventana que muestra los campos disponibles para seleccion.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User function MHPPopCampo(cNomSIS)
Local oDlg
Local oRadio
Local nRadio  := 1
Local oBtnAce
Local oBtnCan
Local oList
Local nList   := 1
Local _i      := 0
Local nPosTab := 0
Local aItems  := {}
Local cCamSel := space(10)
Local cTabla  := ""

	IF Empty(_TabHRP) .or. Empty(_TabPRO)
		return .F.
	EndIF
	IF AllTrim(cNomSIS)=="HRP"
		cTabla := _TabHRP
	Else
		cTabla := _TabPRO
	EndIF



	cTabla := AllTrim(cTabla)
	MHPSetOrdCam(cTabla,nRadio,@aItems)

	DEFINE MSDIALOG oDlg TITLE "Lista de campos .."+cTabla+".."  FROM 0,0 TO 340,280 OF oDlg PIXEL
	@ 05, 05 SAY   "Seleccione el campo" SIZE 105,8 PIXEL OF oDlg

	oRadio := tRadMenu():New(148,05, {"Ordenar por clave","Por descripción"},,oDlg,,,,,,,,100,100,,,,.T.)
	oRadio:bSetGet :={|u|IF(Pcount()>0,nRadio:= u, nRadio)}
	oRadio:bChange :={|| MHPSetOrdCam(cTabla,nRadio,@aItems), oList:aItems:=aItems}

	oList  := tListBox():New(14,05,{|u|IF(Pcount()>0,nList:= u, nList)},aItems,100,130,,oDlg,,,,.T.)
	oBtnAce:= SButton():New(14,110,1,{|| oDlg:End()},oDlg,.T.,,)
	oBtnCan:= SButton():New(26,110,2,{|| nList := 0, oDlg:End()},oDlg,.T.,,)

	oBtnAce:lVIsible:=	Len(aItems)>0


//	@ 014,110 BUTTON "&Probar"   SIZE 36,16 PIXEL ACTION (oDlg:End())
	ACTIVATE MSDIALOG oDlg CENTER

	IF nList>0
		cCamSel:= aItems[nList]
		aItems := u_MHPSplit(cCamSel,"~")
		IF Len(aItems)>1
			cCamSel:= AllTrim(aItems[nRadio])
		EndIF
	EndIF



	 _F3YZA := cCamSel

Return !Empty(cCamSel)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPRetF3YZA1 ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ventana que muestra los campos disponibles para seleccion.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPRetF3YZA()
	//oDGMOVT:aCols[oDGMOVT:nAt][2]:="PRUEBA"
	//oDGMOVT:aCols[oDGMOVT:nAt][3]:="PRUEBA"
	//oDGMOVT:Refresh()
Return _F3YZA


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSetOrdCam ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcion que ordena los campos mostrados en el pop           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPSetOrdCam(cTabla,nOrden,aItems)
Local _i:=0
	aItems:= {}
	_i      := aScan(aProp,{|x| AllTrim(x[1])==AllTrim(cTabla)})
	IF _i > 0
		While AllTrim(aProp[_i][1]) == cTabla
			IF nOrden==1
				aAdd(aItems ,aProp[_i][2] + "~......." + aProp[_i][3] + "")
			Else
				aAdd(aItems ,aProp[_i][3] + ".......~" + aProp[_i][2] + "")
			EndIF
			_i += 1
		End
    EndIF

    aSort(aItems)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPGotFocus ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcion que indica cual fue el ultimo grid tocado           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MHPGotFocus(cTabHRP,cTabPro)
	_TabHRP := cTabHRP
	_TabPRO := cTabPro    
	
	
Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPDescObl ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcion detonada de un trigger para obtener si es obligatori³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPDescObl()
Local nPos := 0
Local cRet    := Space(2)

	nPos := aScan(aProp,{|x| AllTrim(x[2])==AllTrim(M->YZA_CAMPRO)})
	IF (nPos >0 )
		cRet := IF(aProp[nPos,5],"SI","")
	EndIF

REturn cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPDescTD ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcion detonada de un trigger para obtener el tipo de dato ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPDescTD(cParam)
Local nPos := 0
Local cRet    := Space(8)
Default cParam := "HRP"

	IF AllTrim(Upper(cParam))=="HRP"
		nPos := aScan(aProp,{|x| AllTrim(x[2])==AllTrim(M->YZA_CAMHRP)})
		IF (nPos >0 )
			cRet := aProp[nPos,4]
		EndIF
	Else
		nPos := aScan(aProp,{|x| AllTrim(x[2])==AllTrim(M->YZA_CAMPRO)})
		IF (nPos >0 )
			cRet := aProp[nPos,4]
		EndIF
	EndIF
REturn cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPDescCam ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcion detonada de un trigger para obtener la descri del cam±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MHPDescCam(cParam)
Local nPos := 0
Local cRet    := Space(12)
Default cParam := "HRP"

	IF AllTrim(Upper(cParam))=="HRP"
		nPos := aScan(aProp,{|x| AllTrim(x[2])==AllTrim(M->YZA_CAMHRP)})
		IF (nPos >0)
			cRet := aProp[nPos,3]
		EndIF
	Else
		nPos := aScan(aProp,{|x| AllTrim(x[2])==AllTrim(M->YZA_CAMPRO)})
		IF (nPos >0 )
			cRet := aProp[nPos,3]
		EndIF
	EndIF
REturn cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPTabEsp ³Autor  ³ Román Díaz     ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcion detonada de un trigger para obtener la descri del cam±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MHPTabEsp(aTabs,aPARM)
Local cRet:=""
Local nPos:=0                  
Local nPosCve  := GdFieldpos("YZB_CVEPAR",aHeadPar)
Local nPosDes := GdFieldpos("YZB_DESPAR",aHeadPar)         
Local nPosVal  := GdFieldpos("YZB_VALPAR",aHeadPar)
Local aTmpTabs := {}   
Local nI   :=0 
Local aRet :={"= = SELECCIONE = ="}
             
	aTabs:={}
	for nI:=1 to len(aPARM)
		
		IF (aPARM[nI][nPosCve] >"PAR800" .And. aPARM[nI][nPosCve] <"PAR900")
		  	aTmpTabs:=u_MHPSplit(aPARM[nI][nPosVal],"-")
		  	IF (Len(aTmpTabs)>1)
		  		IF (aScan(aTablas,{|x| x[1] == upper(AllTrim(aTmpTabs[1])) .And. x[2] == upper(AllTrim(aTmpTabs[2]))})<=0)
					aAdd(aTabs,{upper(AllTrim(aTmpTabs[1])),uPper(AllTrim(aTmpTabs[2])),aPARM[nI][nPosDes] })
				EndIF
			EndIF                            
		EndIF
	Next
                
 	if (Len(aTabs)>0)
		u_MHPLdTCHP(aTabs)
		for nI:= 1 to Len(aTabs)                  
			if (aScan(aProp,{|x|x[1]==aTabs[nI][1]})>1 .And.aScan(aProp,{|x|x[1]==aTabs[nI][2]})>1)
				aAdd(aRet,aTabs[nI][1] + "~" +aTabs[nI][2] +"~......."+ aTabs[nI][3])                                
			Else
				u_MHPMenLog("Una de las tablas de relación (" +aTabs[nI][1] + "~" +aTabs[nI][2]+ ") no existe en HRP o Protheus")
			EndIF
		Next
	EndIF
	If Len(aRet)<=1
			aAdd(aRet, "No hay ninguna tabla especial a migrar de HRP a GPE")			
	EndIF
	

Return aRet

User function MHPExNTabs(cCbTab,cTabHRP,cTabPRO,lPregSal)
Local aTmpTabs :={}        
                

	IF lPregSal
		IF !empty(cRTabAnt)
			IF SubStr(cRTabAnt,1,1)!="="
				cTabHRP := "" 
				cTabPRO := ""          
			  	aTmpTabs:=u_MHPSplit(cRTabAnt,"~")
				IF (Len(aTmpTabs)>1)   
					cTabHRP := AllTrim(aTmpTabs[1])
					cTabPRO := AllTrim(aTmpTabs[2])
				EndIF                            
				IF !Empty(cTabHRP) .and. !Empty(cTabPRO)
					IF MsgYesNo("Deseas guardar la configuración de la relación actual ("+cRTabAnt+")?","Guardar relación actual")
						u_MHPSalEsp(cTabHRP,cTabPRO)
					EndIF
				EndIF
			EndIF
	
		EndIF
	EndIF

	cTabHRP := "" 
	cTabPRO := ""          
	
	IF SubStr(cCbTab,1,1)=="="
		return 
	EndIF
  	aTmpTabs:=u_MHPSplit(cCbTab,"~")
	IF (Len(aTmpTabs)>1)   
		cTabHRP := AllTrim(aTmpTabs[1])
		cTabPRO := AllTrim(aTmpTabs[2])
	EndIF                            
	

return 

User Function MHPCCfgEsp(cCbTab,cTabHRP,cTabPRO)
Local nPos:=0	
Local nHPos:=0	              
Local aRTC:={}           
	IF SubStr(cCbTab,1,1)=="="
		aESPE:={}
		return 
	EndIF
	IF Empty(cTabHRP) .Or. Empty(cTabPRO)
		msgInfo("Selección no válida Tab.HRP:'"+cTabHRP+"' Tab.GPE:'"+cTabPRO+"'","Tablas no validas")
		aESPE:={}
		Return .T.
	EndIF 

	nPos :=  aScan(aProp,{|x| x[1]== cTabHRP})
	IF nPos<=0
		aESPE:={}
		msgInfo("No hay información de campos de la tabla :'"+cTabHRP+" no es posible continuar","Tablas no validas")
		Return .T.
	EndIF

	For nPos := nPos to Len(aProp)	
		IF aProp[nPos][1]!= cTabHRP
			Exit
		EndIF
		                   
		if "_KEYEMP"$aProp[nPos][2]
			aAdd(aRTC,{cTabHRP,aProp[nPos][2],cTabPRO,"","","StrZero(Val(M->"+aProp[nPos][2]+"),6)"})		
		Else			
			aAdd(aRTC,{cTabHRP,aProp[nPos][2],cTabPRO,"","",""})				
		EndIF
	Next                                                            
	
	nPos :=  aScan(aProp,{|x| x[1]== cTabPRO})
	IF nPos<=0
		msgInfo("No hay información de campos de la tabla :'"+cTabPRO+" no es posible continuar","Tablas no validas")
		Return .T.
	EndIF

	For nPos := nPos to Len(aProp)	
		IF aProp[nPos][1]!= cTabPRO
			Exit
		EndIF
		nHPos := aScan(aRTC,{|x| SubStr(x[2],5,6)$aProp[nPos][2] } )
		IF nHPos>0
			aRTC[nHPos][4]:=aProp[nPos][2]
		EndIF                      
		IF "_FILIAL"$aProp[nPos][2]
				aAdd(aRTC,{cTabHRP,"",cTabPRO,aProp[nPos][2],"","u_MHPxFilial('"+cTabPRO+"')"})		
		endIF
		                                  

		
		
	Next                                                            
	

          
	IF lFncMotor
		ConOut("Espere, cargando estructura de tablas "+cTabHRP+"...")
		MHPLoadTab(cTabHRP,cTabPRO,@aESPE,aRTC)
	Else
		MsgRun("Espere, cargando estructura de tablas "+cTabHRP+"...",,{||MHPLoadTab(cTabHRP,cTabPRO,@aESPE,aRTC)})
	EndIF

Return .F.

Static Function MHPUpdDGLEsp(cTabHRP,cTabPRO)
	IF Empty(aEspe)
		oDGESPE:oBrowse:bGotFocus     := nil
	Else
		oDGESPE:oBrowse:bGotFocus     := {|| MHPGotFocus(cTabHRP,cTabPRO) }
	EndIF
	oDGESPE:aCols:=aEspe
	oDGESPE:Refresh()
Return 


User Function MHPDLEsp(aRen)
//Local nRow    := oGrid:nAt
Local nPosCaH := aScan(aHeader,{|x| AllTrim(x[2])=="YZA_CAMHRP" })
Local nPosObP := aScan(aHeader,{|x| AllTrim(x[2])=="YZA_OBLIGA" })   



	IF len(aRen)<=0
		Return .T.
	Endif





	IF upper(AllTrim(aRen[nPosObP]))=="SI"
		MsgInfo("No puede eliminar un renglón que contiene un campo que es requerido en protheus","Eliminar")
		Return .F.
	EndiF


	IF !Empty(AllTrim(aRen[nPosCaH]))
		IF !MsgYesNo("No debería eliminar el campo ¿estás seguro de continuar?","Eliminar un campo de HRP?")
			Return .F.
		EndIF
	EndiF
	
	
Return .T.


User Function MHPSalEsp(cTabHRP,cTabPRO)
                        
	IF Empty(cTabHRP) .Or. Empty(cTabPRO) .Or. Empty(oDGESPE:aCols)
		Return 
	EndIF
	Begin Transaction                       
		IF lFncMotor
			ConOut("Guardando configuración <" + cTabHRP+" ~ " +cTabPRO +">")
			u_MHPSalCfg(cTabHRP,cTabPro,oDGESPE)
		Else
			MsgRun("Guardando configuración <" + cTabHRP+" ~ " +cTabPRO +">",,	{|| u_MHPSalCfg(cTabHRP,cTabPro,oDGESPE)})
		EndIF
	End Transaction                                                                                            
	

	
Return 