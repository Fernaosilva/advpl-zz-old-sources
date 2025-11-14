#include "rwmake.ch"
#include "protheus.ch"
#include "UPDFISMI.ch"          
     
//Fecha de la ultima actualizacion realizada  
#define CMP_LAST_UPDATED "12/11/2013" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdLtFISMI ³ Autor ³ Mayra Camargo       ³ Fecha ³ 15/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga la lista de actualizaciones para Merc. Internacional.³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDMODMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ANTONIO TREJO³06/09/13³Se añade el grupo de Preguntas y campos FISA069 ³±±
±±³ANTONIO TREJO³18/10/13³Se agregan los campos A1_AFIP/A2_AFIP EN SF1/SF2³±±
±±³Laura Medina ³04/11/13³Se agregan el campo B1_RG2849.                  ³±±
±±³ANTONIO TREJO³12/11/13³Se agrega nuevo valor FF_TPLIM  Valor = 4       ³±±
±±³Laura Medina ³21/11/13³Se agregan los campos A2_TASARFT/F1_TASARFT y el³±±  
±±³             ³        ³parametro MV_VALUVT.                            ³±± 
±±³Laura Medina ³27/11/13³Se agrego validacion a los campos A2/F2_TASARFT ³±±  
±±³             ³        ³y el picture correcto.                          ³±±
±±³A. Samaniego ³15/01/14³TGGW36 Alta municipio SALTA                     ³±±  
±±³Laura Medina ³20/01/14³Se agrega el campo Cod. Fiscal (FF_CFORA)       ³±±  
±±³Emanuel V.V. ³24/01/14³Se agrega el campo No Agente (CCO_NROAGE)       ³±±  
±±³A. Samaniego ³15/01/14³Se agregan los campos CCO_COESIR y E5_RG104     ³±±  
±±³Emanuel V.V. ³20/02/14³Se agrega el campo Tip. MINIMO (CO_TPMINRE )    ³±±  
±±³             ³        ³Se agrega el campo Imp. Min Ret. (CO_IMMINRE )  ³±±  
±±³Emanuel V.V. ³24/04/14³THDEZB Creacion de la tabla CGF - Exencion de   ³±±  
±±³             ³        ³Retenciones por actividad.                      ³±±  
±±³Laura Medina ³20/05/14³Se agrega el campo Ret. Municipal (A2_RET_MUN), ³±±  
±±³             ³        ³FE_RET_MUN y FF_RET_MUN.                        ³±±  
±±³Emanuel V.V. ³27/05/14³Se agrega el campo Ret. Municipal (EL_RET_MUN) y³±±  
±±³             ³        ³FE_RET_MUN y se actualizo campo EL_TIPODOC      ³±±  
±±³             ³        ³se actualizo disparador del campo  EL_TIPODOC   ³±± 
±±³L Samaniego  ³18/07/14³Se agrega el campo Importe Maximo CCO_IMPPER.   ³±±  
±±³             ³        ³Se actualiza el campo CCO_CPERNC, se agrega el  ³±± 
±±³             ³        ³valor 6=Importe Máximo (TPLGBS)                 ³±± 
±±³Emanuel V.V. ³22/07/14³Se agrega los campos CCO_CRETOP y CCO_IMPRET    ³±±  
±±³Emanuel V.V. ³01/10/14³Se crean campos A1_RG3572, A2_RG3572            ³±±  
±±³Gpe Stacruz  ³05/11/14³Se modifico la descripcion de MV_IBIMPOR        ³±± 
±±³Emanuel V.V. ³06/03/15³Se crea parametro MV_CFO3668                    ³±±  
±±³Laura Medina ³30/04/15³Se modifico el tamaño el campo FH_ALIQ, el pic- ³±±  
±±³             ³        ³ture y se agrego una validación.                ³±±
±±³L Samaniego  ³08/05/15³Se modifico para ejecutar las opciones 23 y 24  ³±± 
±±³             ³        ³desde UPDLOJMI.                                 ³±± 
±±³Laura Medina ³10/06/15³Se agrega el parámetro MV_5314CO y los campos:  ³±±  
±±³             ³        ³F1/F2_5314CO (TSETG6).                          ³±±
±±³Emanuel V.V. ³30/06/15³Se crea parametro MV_IMPIVAI (TSRLIO)           ³±±
±±³Emanuel V.V. ³07/08/15³Se crean campos F1_TCOMP y F2_TCOMP (TTAWHJ)    ³±±  
±±³Emanuel V.V. ³27/08/15³Se actualiza el campo FB_CLASSIF agregando      ³±±
±±³             ³        ³la lista 9=IVA Importaciones. (TSWOS3)          ³±±
±±³Laura Medina ³13/11/15³Se crea el campo CCO_TPPENI (TTHLMH)            ³±±
±±³Emanuel V.V. ³17/11/15³Se actualiza el campo FF_TIPO (TTQIDW)          ³±±
±±³L. Samaniego ³23/11/15³Campos para RG 3726/15 SIRE                     ³±±
±±³Emanuel V.V. ³17/11/15³Se actualiza el campo FF_REDBASE (TTUNS7)       ³±± 
±±³Laura Medina ³21/12/15³Adecuacion correcta de los campos para la RG    ³±±
±±³             ³        ³3726/15 SIRE                                    ³±± 
±±³Laura Medina ³27/01/16³TTYWGA: Se modifica la lista de opciones de los ³±±
±±³             ³        ³campos A1/A2_TIPO *quitar V=Convenio Multilatera³±±
±±³Marco A. Glz.³20/04/16³TUTKYM: Actualizar la tabla de excepciones      ³±±
±±³             ³        ³fiscales en base al valor del UVT               ³±±
±±³Alf. Medrano ³25/05/16³TUMAXX: Se agrega tablas y campos para CWE y CWF³±±
±±³             ³        ³Relcion de Codigos Fiscales para Cert. Retención³±±
±±³Alf. Medrano ³02/06/16³TUMAXX: se ajusta gatillo CWF_COFISA            ³±±
±±³Alf. Medrano ³15/06/16³TUMAXX: se corrige descripción en SIX de CWE    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LdLtFISMI()

	Do Case
		Case cPaisLoc== "ARG"
			aAdd(aLista, { .F., "01", OemToAnsi(STR0001), Ctod("15/07/2013"), Ctod('/ /') })    
			aAdd(aLista, { .F., "02", OemToAnsi(STR0003), Ctod("06/09/2013"), Ctod('/ /') })
			aAdd(aLista, { .F., "03", OemToAnsi(STR0004), Ctod("18/10/2013"), Ctod('/ /') }) 
			aAdd(aLista, { .F., "04", OemToAnsi(STR0009), Ctod("07/11/2013"), Ctod('/ /') })
			aAdd(aLista, { .F., "05", OemToAnsi(STR0005), Ctod("12/11/2013"), Ctod('20/11/2015') })
			aAdd(aLista, { .F., "06", OemToAnsi(STR0014), Ctod("14/01/2014"), Ctod('/ /') })
			aAdd(aLista, { .F., "07", OemToAnsi(STR0015), Ctod("20/01/2014"), Ctod('/ /') })  //Creacion del campo FF_CFORA
			aAdd(aLista, { .F., "08", OemToAnsi(STR0016)+ " CCO_NROAGE", Ctod("23/01/2014"), Ctod('/ /') })  //Creacion del campo CO_NROAGE
			aAdd(aLista, { .F., "09", OemToAnsi(STR0016)+ " CCO_COESIR y E5_RG104", Ctod("12/02/2014"), Ctod('/ /') })  //Creacion del campo CCO_COESIR			
			aAdd(aLista, { .F., "10", OemToAnsi(STR0016)+ " CCO_TPMINR y CCO_IMMINR ", Ctod("20/02/2014"), Ctod('/ /') })  //Creacion del campo CCO_TPMINR y CCO_IMMINR
			aAdd(aLista, { .F., "11", OemToAnsi(STR0012), Ctod("27/02/2014"), Ctod('/ /') }) // Actualizacion del grupo de preguntas MTA991
			aAdd(aLista, { .F., "12", OemToAnsi(STR0011), Ctod("18/11/2015"), Ctod('/ /') })  //"Creacion de la tabla CGF - Exencion de Retenciones por actividad"
			aAdd(aLista, { .F., "13", OemToAnsi(STR0016) + " CCO_TPMINP y CCO_IMMINP y " + SUBSTR(OemToAnsi(STR0010),1,12) + SUBSTR(OemToAnsi(STR0010),49,12) + " MV_IBMIN", Ctod("07/05/2014"), Ctod('/ /') })  //"Creacion del campo CCO_TPMINP y CCO_IMMINP"
			aAdd(aLista, { .F., "14", OemToAnsi(STR0016)+ " A2_RET_MUN, FF_RET_MUN y FE_RET_MUN", Ctod("30/05/2014"), Ctod('/ /') }) 
			aAdd(aLista, { .F., "15", SUBSTR(OemToAnsi(STR0005),1,23) + " EL_TIPODOC y " + OemToAnsi(STR0016) + " EL_RET_MUN y FE_RET_MUN", Ctod("27/05/2014"), Ctod('/ /') })			
			aAdd(aLista, { .F., "16", OemToAnsi(STR0016)+ " CCO_IMPPER", Ctod("16/07/2014"), Ctod('/ /') })  //"Creacion del campo CCO_IMPPERNC, Actualizacion del campo CCO_CPERNC
			aAdd(aLista, { .F., "17", OemToAnsi(STR0016)+ " CCO_CRETOP y CCO_IMPRET", Ctod("22/07/2014"), Ctod('/ /') })  //"Creacion del campo CCO_CRETOP y CCO_IMPRET	
			aAdd(aLista, { .F., "18", SUBSTR(OemToAnsi(STR0005),1,23) + " CCO_TPPERC ", Ctod("08/08/2014"), Ctod('/ /') })			
			aAdd(aLista, { .F., "19", SUBSTR(OemToAnsi(STR0010),1,23) + "CCO_CRFPER/CCO_CRFRET" + SUBSTR(OemToAnsi(STR0010),45,17) + "MV_R121914", Ctod("13/08/2014"), Ctod('/ /') })
			aAdd(aLista, { .F., "20", OemToAnsi(STR0016) + " CCO_TPRENI ", Ctod("18/08/2014"), Ctod("18/08/2014") })
			aAdd(aLista, { .F., "21", OemToAnsi(STR0016) + " A1_RG3572, A2_RG3572 ", Ctod("01/10/2014"), Ctod("01/10/2014") })
			aAdd(aLista, { .F., "22", OemToAnsi(STR0017) + " MV_IBIMPOR", Ctod("20/10/2014"), Ctod("20/10/2014") }) //Creacion del parametro MV_IBIMPOR
			aAdd(aLista, { .F., "23", OemToAnsi(STR0018), Ctod("23/01/2015"), Ctod('/ /') })
			aAdd(aLista, { .F., "24", OemToAnsi(STR0017) + " MV_CFO3668", Ctod("06/03/2015"), Ctod("06/03/2015") }) //Creacion del parametro MV_CFO3668
			aAdd(aLista, { .F., "25", SUBSTR(OemToAnsi(STR0005),1,24) + " FH_ALIQ", Ctod("30/04/2015"), Ctod('/ /') }) //"Actualizacion del campo "
			aAdd(aLista, { .F., "26", SUBSTR(OemToAnsi(STR0018),1,28) + "RG3711", Ctod("18/05/2015"), Ctod('/ /') })
			aAdd(aLista, { .F., "27", SUBSTR(OemToAnsi(STR0018),1,28) + "RES 53-14", Ctod("03/06/2015"), Ctod('/ /') })
			aAdd(aLista, { .F., "28", OemToAnsi(STR0017) + "MV_IMPIVAI", Ctod("30/06/2015"), Ctod('/ /') }) //Creacion del parametro MV_IMPIVAI
			aAdd(aLista, { .F., "29", OemToAnsi(STR0022) , Ctod("20/07/2015"), Ctod('/ /') })//Adecuación del grupo de preguntas
			aAdd(aLista, { .F., "30", OemToAnsi(STR0016)+ " F1_TCOMP y F2_TCOMP", Ctod("07/08/2015"), Ctod('/ /') }) //"Creacion del campo F1_TCOMP y F2_TCOMP
			aAdd(aLista, { .F., "31", SUBSTR(OemToAnsi(STR0005),1,23) + " FB_CLASSIF ", Ctod("27/08/2015"), Ctod('/ /') }) // Actualizacion del campo FB_CLASSIF
			aAdd(aLista, { .F., "32", OemToAnsi(STR0016) + " CCO_TPPENI ", Ctod("12/11/2015"), Ctod('/ /') })  //Creacion del campo CCO_TPPENI	
			aAdd(aLista, { .F., "33", SUBSTR(OemToAnsi(STR0005),1,23) + " FF_TIPO ", Ctod("17/11/2015"), Ctod('/ /') }) // Actualizacion del campo FF_TIPO
			aAdd(aLista, { .F., "34", OemToAnsi(STR0016) + ": EL_SIRECER, EL_SIRESEG, FE_SIRECER y FE_SIRESEG" , CTOD("21/12/2015"), CTOD('/ /') })
			aAdd(aLista, { .F., "35", SUBSTR(OemToAnsi(STR0005),1,23) + " FF_REDBASE ", Ctod("01/12/2015"), Ctod('/ /') }) // Actualizacion del campo FF_REDBASE
			aAdd(aLista, { .F., "36", SUBSTR(OemToAnsi(STR0005),1,23) + " CCO_CPERNC ", Ctod("11/01/2016"), Ctod('/ /') }) // Actualizacion del campo CCO_CPERNC 
			aAdd(aLista, { .F., "37", SUBSTR(OemToAnsi(STR0005),1,23) + " A1_TIPO y A2_TIPO", Ctod("19/01/2016"), Ctod('/ /') }) //"Actualizacion del campo A1_TIPO y A2_TIPO"
			aAdd(aLista, { .F., "38", OemToAnsi(STR0017) + "MV_RG99401", Ctod("04/02/2016"), Ctod('/ /') }) //Creacion del parametro MV_RG99401
			aAdd(aLista, { .F., "39", OemToAnsi(STR0023), Ctod("15/02/2016"), Ctod('/ /') })
			aAdd(aLista, { .F., "40", OemToAnsi(STR0025), Ctod("04/05/2016"), Ctod('/ /') })
			aAdd(aLista, { .F., "41", OemToAnsi("Archivo de Retenciones y Percepciones de la Municipalidad de Córdoba."), Ctod("27/06/2016"), Ctod('/ /') })
			aAdd(aLista, { .F., "42", OemToAnsi(STR0028), CTOD("13/07/2016"), CTOD('/ /')})
			aAdd(aLista, { .F., "43", OemToAnsi(STR0029), CTOD("22/07/2016"), CTOD('/ /')})
			aAdd(aLista, { .F., "44", OemToAnsi(STR0030), CTOD("08/09/2016"), CTOD('/ /')})
			aAdd(aLista, { .F., "45", OemToAnsi(STR0031), CTOD("04/10/2016"), CTOD('/ /')})
		Case cPaisLoc== "PER"
			aAdd(aLista, { .F., "01", OemToAnsi(STR0002), Ctod("21/10/2013"), Ctod('/ /') })  //"Creación de grupo de preguntas FISA066 y Creación de campos A2_NOMEPAT, A2_NOMEMAT y A2_NOMEPES."
		Case cPaisLoc== "COL"
			aAdd(aLista, { .F., "01", OemToAnsi(STR0010), Ctod("21/11/2013"), Ctod('/ /') })  //"Creacion de los campos A2_TASARFT/F1_TASARFT y del parametro MV_VALUVT."
			aAdd(aLista, { .F., "02", OemToAnsi(STR0024), Ctod("20/04/2016"), Ctod('/ /') })  //"Actualiza Límite Inicial por el valor del UVT"
			aAdd(aLista, { .F., "03", OemToAnsi(STR0026), Ctod("25/05/2016"), Ctod('/ /') })  //Creación de Tablas y Campos de CWE y CWF Relación de Códigos Fiscales
	End Case
	
	
Return (Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdUpFISMI³ Autor ³ mAYRA cAMARGO        ³ Fecha ³23/05/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las actualizaciones del SIGAFIN.                     ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDFISMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ANTONIO TREJO³03/09/13³Se añade el grupo de Preguntas y campos FISA069 ³±±
±±³ANTONIO TREJO³18/10/13³Se agregan los campos A1_AFIP/A2_AFIP EN SF1/SF2³±±
±±³ANTONIO TREJO³12/11/13³Se agrega nuevo valor SFF_TPLIM  Valor = 4      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LdUpFISMI( cAtu, cTblTOp, cTblSus ) 

	Local aArea		:= GetArea()
	Local cOrd		:= ""	
	Local aOrden    := {{0,""},{0,""},{0,""}}
	Local nOrden    := 0       
	Local aHelpSpa	:= {}
	Local aHelpEng	:= {}
	Local aHelpPor	:= {}
	Local cTblActD	:= "ZX"
	Local aHelp := {}
	Local cCodPF := "ZY"
	Local nI	:= 0
	Local aSX5   := {}
	DEFAULT cAtu 	:= ""
	DEFAULT cTblTOp := "ZV"
	DEFAULT cTblSus := "ZW"
	
	
	Do Case 
	
		Case cPaisLoc == "ARG"//If ( cAtu == "01" )
		
		If ( cAtu == "23" )
			If !ValParam(@cTblTOp, @cTblSus)
				cTblTOp := ""
				cTblSus := ""
				Return
			Else
				CTipoOpe(cTblTOp)
				CSuscriptor(cTblSus)
			EndIf
		EndIf 
		
		If ( cAtu == "26" )
			If !ValParamAD(@cTblActD)
				cTblActD = ""
				Return
			Else
				CTipoAD(cTblActD)
			EndIf
		EndIf
				
			If ( cAtu == "01" ) 
				cOrd	:= RetAsc(174,2,.t.)
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campo nuevo en SA2.-PROVEEDORES								                               	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								
				aAdd(aSX3Cpos,{	"SA2"      ,;					// X3_ARQUIVO
								cOrd      ,;					// X3_ORDEM
								"A2_TIPROV",;					// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								1          ,;					// X3_TAMANHO
								0          ,;					// X3_DECIMAL
								"Tipo Prov.  ",;				// X3_TITULO 
								"Tipo Prov.  " 	,;				// X3_TITSPA
								"Provider type."	,;			// X3_TITENG 
								"Tipo de Proveedor.      ",;	// X3_DESCRIC 
								"Tipo de Proveedor.      ",;	// X3_DESCSPA
								"Tipo de Proveedor.      ",;	// X3_DESCENG 
								""       		,;				// X3_PICTURE
								''           ,;					// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								"" 	,;							// X3_RELACAO
								""	,;							// X3_F3
								1	,;							// X3_NIVEL
								"þA",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"U" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								"A"	,;							// X3_VISUAL
								"R"	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"P=Proveedor;D=Despachante;A=Aduana;B=Banco",;	// X3_CBOX
								"P=Proveedor;D=Despachante;A=Aduana;B=Banco",;	// X3_CBOXSPA
								"P=Proveedor;D=Despachante;A=Aduana;B=Banco",;	// X3_CBOXENG
								""     	,;						// X3_PICTVAR
								""     	,;						// X3_WHEN
								""		,;						// X3_INIBRW
								""     	,;						// X3_GRPSXG
								"1"    	,;						// X3_FOLDER
								"S"} )							// X3_PYME
											
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Indica el tipo de proveedor.          ") 
				AADD(aHelpSpa,"Indica el tipo de proveedor.          ")                     	
				AADD(aHelpEng,"Indicates provider type.              ")       
				                                                                                                                    
				PutSX1Help("P"+"A2_TIPROV", aHelpPor,aHelpEng,aHelpSpa) 	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos nuevos en SA6.- BANCOS				                                             	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cOrd	:= RetAsc(73,2,.t.)
				aAdd(aSX3Cpos,{	"SA6"      ,;					// X3_ARQUIVO
								cOrd      ,;					// X3_ORDEM
								"A6_CBU",;					// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								22          ,;					// X3_TAMANHO
								0          ,;					// X3_DECIMAL
								"Clave Ban Un",;				// X3_TITULO 
								"Clave Ban Un" 	,;				// X3_TITSPA
								"Clave Ban Un"	,;				// X3_TITENG 
								"Clave Bancaria Unificada",;	// X3_DESCRIC 
								"Clave Bancaria Unificada",;	// X3_DESCSPA
								"Clave Bancaria Unificada",;	// X3_DESCENG 
								""       		,;				// X3_PICTURE
								''           ,;					// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								"" 	,;							// X3_RELACAO
								""	,;							// X3_F3
								1	,;							// X3_NIVEL
								"þA",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"U" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								"A"	,;							// X3_VISUAL
								"R"	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								""	,;							// X3_CBOX
								""	,;							// X3_CBOXSPA
								""	,;							// X3_CBOXENG
								""     	,;						// X3_PICTVAR
								""     	,;						// X3_WHEN
								""		,;						// X3_INIBRW
								""     	,;						// X3_GRPSXG
								"1"    	,;						// X3_FOLDER
								"S"} )							// X3_PYME
											
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Indica la Clave Bancaria Unificada.   ") 
				AADD(aHelpSpa,"Indica la Clave Bancaria Unificada.   ")                     	
				AADD(aHelpEng,"Indicates the Unified Banking Code.   ")       
				                                                                                                                    
				PutSX1Help("P"+"A6_CBU", aHelpPor,aHelpEng,aHelpSpa) 	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grupo de Preguntas FISA065				                                             	  	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				aHelpPor:= {"Fecha inicial de intervalo de emisión ",;
							"a ser considerada en la selección de los datos ",;
							"para el informe. " }
				aHelpEng:= {"Fecha inicial de intervalo de emisión ",;
							"a ser considerada en la selección de los datos ",;
							"para el informe. " }
				aHelpSpa:= {"Fecha inicial de intervalo de emisión ",;
							"a ser considerada en la selección de los datos ",;
							"para el informe. " }
				PutSX1Help("P"+".FISA0651.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor:= {"Fecha final de intervalo de emisión ",;
							"a ser considerada en la selección de los datos ",;
							"para el informe. " }
				aHelpEng:=  {"Fecha final de intervalo de emisión ",;
							"a ser considerada en la selección de los datos ",;
							"para el informe. " }
				aHelpSpa:=  {"Fecha final de intervalo de emisión ",;
							"a ser considerada en la selección de los datos ",;
							"para el informe. " }
				PutSX1Help("P"+".FISA0652.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor:= {"Provincia " }
				aHelpEng:= {"Provincia " }
				aHelpSpa:= {"Provincia " }
				PutSX1Help("P"+".FISA0653.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor:= {"Ruta física en dónde será creado ",; 
							"el archivo de texto.  " }
				aHelpEng:= {"Ruta física en dónde será creado ",; 
							"el archivo de texto.  " }
				aHelpSpa:= {"Ruta física en dónde será creado ",; 
							"el archivo de texto.  " }
				PutSX1Help("P"+".FISA0654.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor:= {"Tipo de Archivo requerido para ",; 
							"el SI.Ap/SiFeRe. "  }
				aHelpEng:= {"Tipo de Archivo requerido para ",; 
							"el SI.Ap/SiFeRe. "  }
				aHelpSpa:= {"Tipo de Archivo requerido para ",; 
							"el SI.Ap/SiFeRe. "  }
				PutSX1Help("P"+".FISA0655.",aHelpPor,aHelpEng,aHelpSpa)
				
				//			"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"
				// 			   Grupo 		Ordem Pergunta Portugues  	Pergunta Espanhol   Pergunta Ingles		Variavel 	Tipo Tamanho	Decimal Presel  GSC		Valid		 Var01			Def01 		DefSPA1  	DefEng1		Cnt01	Var02	Def02		 DefSpa2 	  DefEng2 	   Cnt02	Var03	Def03		  DefSpa3 		DefEng3 	  Cnt03 Var04 	Def04 		   DefSpa4 		  DefEng4 		 Cnt04	Var05	Def05	DefSpa5	DefEng5	Cnt05	XF3 	cPyme  cGrpSxg 	CHelp	cPicture
				Aadd(aSX1Cpos,{"FISA065",	"01","De fecha?"			,"De Fecha?"		,"Date From?"		,"MV_CH1"	,"D",8			,0		,0		,"G"	,""			 ,"MV_PAR01"	,""			,""			,""			,""		,""		,""			 ,""		  ,""		   ,""		,""		,""			  ,""	  		,""			  ,""	,""		,""			   ,""			  ,""			 ,"" 	,""		,""		,""		,""		,""		,""		,""		,""		,".FISA0651."		,""})
				Aadd(aSX1Cpos,{"FISA065",	"02","Hasta Fecha?"			,"Hasta Fecha?"		,"Date To?"			,"MV_CH2"	,"D",8			,0		,0		,"G"	,""			 ,"MV_PAR02"	,""			,""			,""			,""		,""		,""			 ,""		  ,""		   ,""		,""		,""			  ,""	  		,""			  ,""	,""		,""			   ,""			  ,""			 ,""	,""		,""		,""		,""		,""		,""		,""		,""		,".FISA0652."		,""})
				Aadd(aSX1Cpos,{"FISA065",	"03","De Provincia?"		,"De Provincia?"	,"Code From?"		,"MV_CH3"	,"C",3			,0		,0		,"G"	,"NaoVazio()","MV_PAR03"	,""			,""			,""			,""		,""		,""			 ,""		  ,""		   ,""		,""		,""			  ,""	  		,""			  ,""	,""		,""			   ,""			  ,""			 ,""	,""		,""		,""		,""		,""		,"12"	,""		,""		,".FISA0653."		,""})
				Aadd(aSX1Cpos,{"FISA065",	"04","Ruta?"				,"Ruta?"			,"Code To?"			,"MV_CH4"	,"C",40			,0		,0		,"G"	,"NaoVazio()","MV_PAR04"	,""			,""			,""			,""		,""		,""			 ,""		  ,""		   ,""		,""		,""			  ,""			,""			  ,""	,""		,""			   ,""			  ,""			 ,""	,""		,""		,""		,""		,""		,""		,""		,""		,".FISA0654."		,""})
				Aadd(aSX1Cpos,{"FISA065",	"05","Tipo de Arquivo?"		,"Tipo de Archivo?"	,"Tipo de Archivo?"	,"MV_CH5"	,"C",8			,0		,0		,"K"	,""			 ,"MV_PAR05"	,"Retención","Retención","Retention",""		,""		,"Percepción","Percepción","Perception",""		,""		,"Per.Aduanal","Per.Aduanal","Per.Aduanal",""	,""		,"Per.Bancaria","Per.Bancaria","Per.Bancaria",""	,""		,""		,""		,""		,""		,""		,""		,""		,".FISA0655."		,""})
									
				
			End If
			
			If ( cAtu == "02" ) 			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grupo de Preguntas FISA069				                                             	  	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				aHelpPor:= {"Fecha inicial de intervalo de emisión ",;
							"a ser considerada en la selección ",;
							"de los datos para el archivo. " }
				aHelpEng:= {"Fecha inicial de intervalo de emisión ",;
							" a ser considerada en la selección ",;
							"de los datos para el archivo. " }
				aHelpSpa:= {"Fecha inicial de intervalo de emisión ",;
							"a ser considerada en la selección ",;
							"de los datos para el archivo. " }
				PutSX1Help("P"+".FISA0691.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor:= {"Fecha final de intervalo de emisión ",;
							"a ser considerada en la selección ",;
							"de los datos para el archivo. " }
				aHelpEng:=  {"Fecha final de intervalo de emisión ",;
							"a ser considerada en la selección ",;
							"de los datos para el archivo. " }
				aHelpSpa:=  {"Fecha final de intervalo de emisión ",;
							"a ser considerada en la selección ",;
							"de los datos para el archivo. " }
				PutSX1Help("P"+".FISA0692.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor:= {"Provincia " }
				aHelpEng:= {"Provincia " }
				aHelpSpa:= {"Provincia " }
				PutSX1Help("P"+".FISA0693.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor:= {"Tipo de Archivo requerido" }
				aHelpEng:= {"Tipo de Archivo requerido" }
				aHelpSpa:= {"Tipo de Archivo requerido" }
				PutSX1Help("P"+".FISA0694.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor:= {"Ruta física y nombre del archivo ",; 
						 "dónde será creado el archivo",;
						 " de texto.  " }
				aHelpEng:= {"Ruta física y nombre del archivo ",; 
						 "dónde será creado el archivo",;
						 " de texto.  " }
				aHelpSpa:= {"Ruta física y nombre del archivo ",; 
						 "dónde será creado el archivo",;
						 " de texto.  " }
				PutSX1Help("P"+".FISA0695.",aHelpPor,aHelpEng,aHelpSpa)
								
				//			"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"
				// 			   Grupo 		Ordem Pergunta Portugues  		Pergunta Espanhol   	Pergunta Ingles		Variavel 	Tipo 	Tamanho		Decimal Presel  GSC		Valid		 					Var01			Def01 		DefSPA1  	DefEng1		Cnt01	Var02	Def02		 DefSpa2  		DefEng2  	Cnt02	Var03	Def03	DefSpa3 	DefEng3 Cnt03 	Var04 	Def04 	DefSpa4 DefEng4 Cnt04	Var05	Def05	DefSpa5	DefEng5	Cnt05	XF3 	cPyme  cGrpSxg 	CHelp		cPicture
				Aadd(aSX1Cpos,{"FISA069",			"01",		"De fecha?"				,"De Fecha?"				,"Date From?"			,"MV_CH1"	,"D",		8			,0		,0		,"G"	,	""			 					,"MV_PAR01"		,""			,""			,""			,""		,""		,""			 ,""		  		,""		   	,""		,""		,""		,""	  		,""		,""		,""		,""		,""		,""		,"" 		,""		,""		,""		,""		,""		,""		,""	   ,""		,".FISA0691."	,""})
				Aadd(aSX1Cpos,{"FISA069",			"02",		"Hasta Fecha?"				,"Hasta Fecha?"				,"Date To?"			,"MV_CH2"	,"D",		8			,0		,0		,"G"	,	"IIF(M->MV_PAR02<MV_PAR01,.F.,.T.) "	,"MV_PAR02"		,""			,""			,""			,""		,""		,""			 ,""		 		,""		   	,""		,""		,""		,""	  		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""	   ,""		,".FISA0692."	,""})
				Aadd(aSX1Cpos,{"FISA069",			"03",		"De Provincia?"			,"De Provincia?"			,"Code From?"			,"MV_CH3"	,"C",		3			,0		,0		,"G"	,	"NaoVazio()"	 					,"MV_PAR03"		,""			,""			,""			,""		,""		,""			 ,""		  		,""		   	,""		,""		,""		,""	  		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,"12"		,""	   ,""		,".FISA0693."	,""})
				Aadd(aSX1Cpos,{"FISA069",			"04",		"Tipo de Arquivo?"			,"Tipo de Archivo?"			,"Tipo de Archivo?"		,"MV_CH4"	,"N",		1			,0		,1		,"C"	,	""			 					,"MV_PAR04"	,	"Retenciones",	"Retenciones",	"Retenciones"	,""		,""		,"Percepciones" ,"Percepciones"	,"Percepciones",""		,""		,""		,""			,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,".FISA0694."	,""})
				Aadd(aSX1Cpos,{"FISA069",			"05",		"Ruta y Nombre de Archivo?"	,"Ruta y Nombre de Archivo?"	,"Name and path file?"	,"MV_CH5"	,"C",		80			,8		,0		,"G"	,	"NaoVazio()"	 					,"MV_PAR05"		,""			,""			,""			,""		,""		,""			 ,""		  		,""		   	,""		,""		,""		,""			,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""		,""	   ,""		,".FISA0695."	,""})				
			EndIf
			if ( cAtu == "03" )      
		   		 
		   		dbSelectArea("SX3")
				SX3->(dbSetOrder(2))
				If !MsSeek("A2_AFIP")

					//CAMPOS SA2 - PROVEEDORES	 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Actualizacion de campos en Proveedores (SA2): A2_CGC                                     	  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					nOrden		:= EspOrdem("SA2","A2_CGC") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA2
					
					dbSelectArea("SX3")
	   				dbSetOrder(1)		 
	   				If  MsSeek("SA2"+RetAsc(Alltrim(Str(nOrden)),2,.T.))
						Do While SX3->X3_ARQUIVO+SX3->X3_ORDEM == "SA2"+Alltrim(Str(nOrden))  .And. !SX3->(Eof())
							RecLock("SX3",.F.) 
							SX3->X3_ORDEM:= RetAsc(Alltrim(Str(ProxOrdem("SA2"))),2,.T.)  
							MsUnLock()
							SX3->(dbSkip())
						Enddo
					Endif		
					
													
			
					dbSelectArea("SX3")
					dbSetOrder(2)
					
					//A2_CGC
					If dbSeek("A2_CGC")
						RecLock("SX3",.f.) 
						SX3->X3_TITULO  := "Nro Doc"
						SX3->X3_TITSPA  := "Nro Doc"  
						SX3->X3_TITENG  := "Num Doc"   
						SX3->X3_PICTURE := ""
						SX3->X3_VALID 	:= 'IIF(ALLTRIM(M->A2_AFIP) $"80|86", CUIT(), .T.) '
						SX3->X3_ORDEM:= RetAsc(Alltrim(Str(nOrden)),2,.T.)  
						MsUnLock()   
						
						aHelpPor	:= {}
						aHelpEng	:= {}
						aHelpSpa	:= {}
						AADD(aHelpPor,"Digite el número del documento.      ") 
						AADD(aHelpSpa,"Digite el número del documento.      ")                   	
						AADD(aHelpEng,"Enter the document number.           ")       
						                                                                                                                    
						PutSX1Help("P"+"A2_CGC", aHelpPor,aHelpEng,aHelpSpa) 	
					EndIf
					
						
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Campos nuevo en Proveedores (SA2): A2_AFIP                                               	  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
	                
	 				//A2_AFIP					
					aOrden[1,1] := Alltrim(Str(nOrden-1))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
					
					SX3->(dbselectarea("SX3"))
					SX3->(DbSetOrder(2))
					If  !SX3->(dbseek(PADR("A2_AFIP",10))) 
						aAdd(aSX3Cpos,{	"SA2"      ,;					// X3_ARQUIVO
										aOrden[1,2]      ,;				// X3_ORDEM
										"A2_AFIP",;					    // X3_CAMPO 
										"C"     	,;					// X3_TIPO 
										6          ,;					// X3_TAMANHO
										0          ,;					// X3_DECIMAL
										"Tipo Doc",;		   		    // X3_TITULO 
										"Tipo Doc" 	,;				    // X3_TITSPA
										"Tipo Doc"	,; 			        // X3_TITENG 
										"Tipo de Documento        ",;	// X3_DESCRIC 
										"Tipo de Documento        ",;	// X3_DESCSPA
										"Type of document         ",;	// X3_DESCENG 
										"@!"       		,;				// X3_PICTURE
										"Vazio() .Or. ExistCpo('SX5','OC'+M->A2_AFIP)" ,; // X3_VALID
										"€€€€€€€€€€€€€€ "	,;			// X3_USADO
										"" 	,;							// X3_RELACAO
										"OC"	,;				     	// X3_F3
										1	,;							// X3_NIVEL
										"þA",;							// X3_RESERV
										"" 	,;							// X3_CHECK
										""  ,;							// X3_TRIGGER
										"U" ,;							// X3_PROPRI
										"N" ,;							// X3_BROWSE
										"R"	,;							// X3_VISUAL
										"A"	,;							// X3_CONTEXT
										"" 	,;							// X3_OBRIGAT
										"" 	,;							// X3_VLDUSER
										"",;							// X3_CBOX
										"",;							// X3_CBOXSPA
										"",;							// X3_CBOXENG
										""     	,;						// X3_PICTVAR
										""     	,;						// X3_WHEN
										""		,;						// X3_INIBRW
										""     	,;						// X3_GRPSXG
										"1"    	,;						// X3_FOLDER
										""} )							// X3_PYME
													
						aHelpPor	:= {}
						aHelpEng	:= {}
						aHelpSpa	:= {}
						AADD(aHelpPor,"Códigos correspondientes a documentos de identificación según maestro entregado por AFIP.") 
						AADD(aHelpSpa,"Códigos correspondientes a documentos de identificación según maestro entregado por AFIP.")                     	
						AADD(aHelpEng,"Codes for identification documents as catalog delivered by AFIP.")       
						                                                                                                                    
						PutSX1Help("P"+"A2_AFIP", aHelpPor,aHelpEng,aHelpSpa) 	
					Endif	 
				
				EndIf
				If !MsSeek("A1_AFIP")

					//CAMPOS SA1 - PROVEEDORES	 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Actualizacion de campos en Clientes (SA1): A1_CGC                                     	  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					nOrden		:= EspOrdem("SA1","A1_CGC") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA1
					
					dbSelectArea("SX3")
	   				dbSetOrder(1)		 
	   				If  MsSeek("SA1"+RetAsc(Alltrim(Str(nOrden)),2,.T.))
						Do While SX3->X3_ARQUIVO+SX3->X3_ORDEM == "SA1"+Alltrim(Str(nOrden))  .And. !SX3->(Eof())
							RecLock("SX3",.F.) 
							SX3->X3_ORDEM:= RetAsc(Alltrim(Str(ProxOrdem("SA1"))),2,.T.)  
							MsUnLock()
							SX3->(dbSkip())
						Enddo
					Endif		
					
													
			
					dbSelectArea("SX3")
					dbSetOrder(2)
					
					//A1_CGC
					If dbSeek("A1_CGC")
						RecLock("SX3",.f.) 
						SX3->X3_TITULO  := "Nro Doc"
						SX3->X3_TITSPA  := "Nro Doc"  
						SX3->X3_TITENG  := "Num Doc"   
						SX3->X3_PICTURE := ""
						SX3->X3_VALID 	:= 'IIF(ALLTRIM(M->A1_AFIP) $"80|86", CUIT(), .T.) '
						SX3->X3_ORDEM:= RetAsc(Alltrim(Str(nOrden)),2,.T.)  
						MsUnLock()   
						
						aHelpPor	:= {}
						aHelpEng	:= {}
						aHelpSpa	:= {}
						AADD(aHelpPor,"Digite el número del documento.      ") 
						AADD(aHelpSpa,"Digite el número del documento.      ")                   	
						AADD(aHelpEng,"Enter the document number.           ")       
						                                                                                                                    
						PutSX1Help("P"+"A1_CGC", aHelpPor,aHelpEng,aHelpSpa) 	
					EndIf
					
						
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Campos nuevo en Clientes (SA1): A1_AFIP                                               	  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
	                
	 				//A1_AFIP					
					aOrden[1,1] := Alltrim(Str(nOrden-1))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
					
					SX3->(dbselectarea("SX3"))
					SX3->(DbSetOrder(2))
					If  !SX3->(dbseek(PADR("A1_AFIP",10))) 
						aAdd(aSX3Cpos,{	"SA1"      ,;					// X3_ARQUIVO
										aOrden[1,2]      ,;				// X3_ORDEM
										"A1_AFIP",;					    // X3_CAMPO 
										"C"     	,;					// X3_TIPO 
										6          ,;					// X3_TAMANHO
										0          ,;					// X3_DECIMAL
										"Tipo Doc",;		   		    // X3_TITULO 
										"Tipo Doc" 	,;				    // X3_TITSPA
										"Tipo Doc"	,; 			        // X3_TITENG 
										"Tipo de Documento        ",;	// X3_DESCRIC 
										"Tipo de Documento        ",;	// X3_DESCSPA
										"Type of document         ",;	// X3_DESCENG 
										"@!"       		,;				// X3_PICTURE
										"Vazio() .Or. ExistCpo('SX5','OC'+M->A1_AFIP)" ,; // X3_VALID
										"€€€€€€€€€€€€€€ "	,;			// X3_USADO
										"" 	,;							// X3_RELACAO
										"OC"	,;				     	// X3_F3
										1	,;							// X3_NIVEL
										"þA",;							// X3_RESERV
										"" 	,;							// X3_CHECK
										""  ,;							// X3_TRIGGER
										"U" ,;							// X3_PROPRI
										"N" ,;							// X3_BROWSE
										"R"	,;							// X3_VISUAL
										"A"	,;							// X3_CONTEXT
										"" 	,;							// X3_OBRIGAT
										"" 	,;							// X3_VLDUSER
										"",;							// X3_CBOX
										"",;							// X3_CBOXSPA
										"",;							// X3_CBOXENG
										""     	,;						// X3_PICTVAR
										""     	,;						// X3_WHEN
										""		,;						// X3_INIBRW
										""     	,;						// X3_GRPSXG
										"1"    	,;						// X3_FOLDER
										""} )							// X3_PYME
													
						aHelpPor	:= {}
						aHelpEng	:= {}
						aHelpSpa	:= {}
						AADD(aHelpPor,"Códigos correspondientes a documentos de identificación según maestro entregado por AFIP.") 
						AADD(aHelpSpa,"Códigos correspondientes a documentos de identificación según maestro entregado por AFIP.")                     	
						AADD(aHelpEng,"Codes for identification documents as catalog delivered by AFIP.")       
						                                                                                                                    
						PutSX1Help("P"+"A1_AFIP", aHelpPor,aHelpEng,aHelpSpa) 	
					Endif 	   						
				EndIf   
			EndIf		
			
			If ( cAtu == "04" )      
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ SB1 - Productos: B1_RG2849                                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
				
				nOrden		:= ProxOrdem("SB1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SED
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				If  !SX3->(dbseek(PADR("B1_RG2849",10))) 
					aAdd(aSX3Cpos,{	"SB1"      ,;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"B1_RG2849",;					// X3_CAMPO 
									"N"     	,;					// X3_TIPO 
									2           ,;					// X3_TAMANHO
									0           ,;					// X3_DECIMAL
									"Cod RG2849",;		     		// X3_TITULO 
									"Cod RG2849",;					// X3_TITSPA
									"Cod RG2849",; 			        // X3_TITENG 
									"Codigo RG2849",;  				// X3_DESCRIC 
									"Codigo RG2849",;				// X3_DESCSPA
									"RG2849 Code  ",;				// X3_DESCENG 
									"@E 99"        	,;				// X3_PICTURE
									""           ,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									"" ,;				  			// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"1" ,;							// X3_FOLDER
									""} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indica el codigo RG2849. ") 
					AADD(aHelpSpa,"Indica el codigo RG2849. ")                     	
					AADD(aHelpEng,"Indica el codigo RG2849. ")    
					                                                                                                                    
					PutSX1Help("P"+"B1_RG2849", aHelpPor,aHelpEng,aHelpSpa) 	
					
				Endif		
		   		 
		   	Endif
		   	
		   	if ( cAtu == "05" )
		   		dbSelectArea("SX3")
				dbSetOrder(2)   
				
				If dbSeek("FF_TPLIM")
					RecLock("SX3")
					SX3->X3_VALID		:= "Pertence(' 012345') .And. If(FindFunction('A994VldLim'),A994VldLim(),.T.) "						
					SX3->X3_CBOX  	:= "#fBoxTPLIM('P')"
					SX3->X3_CBOXSPA	:= "#fBoxTPLIM('E')"  
					SX3->X3_CBOXENG	:= "#fBoxTPLIM('I')"                                                 						

					MsUnLock()	
				EndIf		
		   	endif
		 
			If ( cAtu == "06" )
				SX5->(dbselectarea("SX5"))
				SX5->(DbSetOrder(1))
			   	If !dbSeek(Space(Len(SX5->X5_FILIAL))+'S1'+'00003')
					RecLock("SX5",.T.)
			    	X5_FILIAL := Space(Len(SX5->X5_FILIAL))
				    X5_TABELA := 'S1'
				    X5_CHAVE := '00003'
			    	X5_DESCSPA 	:='SALTA'
				    X5_DESCENG 	:='SALTA' 
				    X5_DESCRI	:='SALTA' 
			   	 	MsUnLock()
			    Else    
			    	RecLock("SX5",.F.)
				    X5_DESCRI	:='SALTA'
			    	X5_DESCSPA 	:='SALTA'
				    X5_DESCENG 	:='SALTA'  
			   	 	MsUnLock()
			    EndIf         
			End IF	
			
			If ( cAtu == "07" )      
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ SB1 - Productos: B1_RG2849                                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
				
				nOrden		:= ProxOrdem("SFF") //Buscar el siguiente consecutivo para agregar los campos a la tabla SED
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				If  !SX3->(dbseek(PADR("FF_CFORA",10))) 
					aAdd(aSX3Cpos,{	"SFF"      ,;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"FF_CFORA",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5           ,;					// X3_TAMANHO
									0           ,;					// X3_DECIMAL
									"Cod.Fis.Adic",;		     	// X3_TITULO 
									"Cod.Fis.Adic",;			   	// X3_TITSPA
									"Purch.Tax Ad",; 			    // X3_TITENG 
									"Codigo Fiscal Adicional",;     // X3_DESCRIC 
									"Codigo Fiscal Adicional",;		// X3_DESCSPA
									"Aditional Tax Code",;	    	// X3_DESCENG 
									"@!"        	,;				// X3_PICTURE
									"ExistCpo('SX5','13'+M->FF_CFORA)",; // X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"13",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;				  			// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"1" ,;							// X3_FOLDER
									""} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo Fiscal utilizado para retencion ") 
					AADD(aHelpPor,"de determinados impuestos") 
					AADD(aHelpSpa,"Codigo Fiscal utilizado para retencion ") 
					AADD(aHelpSpa,"de determinados impuestos") 
					AADD(aHelpEng,"Codigo Fiscal utilizado para retencion ") 
					AADD(aHelpEng,"de determinados impuestos")                     	
					                                                                                                                    
					PutSX1Help("P"+"FF_CFORA", aHelpPor,aHelpEng,aHelpSpa) 	
					
				Endif  
			Endif
			If ( cAtu == "08" )      
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ CCO - ESTADO VS ING BRUTO                                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								

				nOrden		:= ProxOrdem("CCO") //Buscar el siguiente consecutivo para agregar los campos a la tabla SED
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_NROAGE",10))) 
					aAdd(aSX3Cpos,{	"CCO"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_NROAGE",;				// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									15           ,;					// X3_TAMANHO
									0           ,;					// X3_DECIMAL
									"Nro Agente P",;				// X3_TITULO 
									"Nro Agente P",;				// X3_TITSPA
									"Nro Agente P",;				// X3_TITENG 
									"Numero agente percepcion",;	// X3_DESCRIC 
									"Numero agente percepcion",;	// X3_DESCSPA
									"Numero agente percepcion",;	// X3_DESCENG 
									"@!"        	,;				// X3_PICTURE
									"",; 							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;				  			// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Numero de agente de percepcion")
					AADD(aHelpSpa,"Numero de agente de percepcion")
					AADD(aHelpEng,"Numero de agente de percepcion")
					PutSX1Help("P"+"CCO_NROAGE", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  
			Endif
           
			If ( cAtu == "09" )      
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ CCO - ESTADO VS ING BRUTO                                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								

				nOrden		:= ProxOrdem("CCO") //Buscar el siguiente consecutivo para agregar los campos a la tabla CCO
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_COESIR",10))) 
					aAdd(aSX3Cpos,{	"CCO"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_COESIR",;				// X3_CAMPO 
									"N"     	,;					// X3_TIPO 
									8           ,;					// X3_TAMANHO
									5           ,;					// X3_DECIMAL
									"Coef. SIRCREB",;				// X3_TITULO 
									"Coef. SIRCREB",;				// X3_TITSPA
									"Coef. SIRCREB",;				// X3_TITENG 
									"Coeficiente SIRCREB",;	// X3_DESCRIC 
									"Coeficiente SIRCREB",;	// X3_DESCSPA
									"Coeficiente SIRCREB",;	// X3_DESCENG 
									"@E 9.99999"        	,;				// X3_PICTURE
									"",; 							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									'Positivo()' 	,;							// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;				  			// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Coeficiente SIRCREB")
					AADD(aHelpSpa,"Coeficiente SIRCREB")
					AADD(aHelpEng,"Coeficiente SIRCREB")
					PutSX1Help("P"+"CCO_COESIR", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  
			
		   			 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ SE5							                                                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								

				nOrden		:= ProxOrdem("SE5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SE5
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("E5_RG104",10))) 
					aAdd(aSX3Cpos,{	"SE5"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"E5_RG104",;				// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									1           ,;					// X3_TAMANHO
									0           ,;					// X3_DECIMAL
									"RG104/2004",;				// X3_TITULO 
									"RG104/2004",;				// X3_TITSPA
									"RG104/2004",;				// X3_TITENG 
									"Distrib. Conv. RG104/2004",;	// X3_DESCRIC 
									"Distrib. Conv. RG104/2004",;	// X3_DESCSPA
									"Distrib. Conv. RG104/2004",;	// X3_DESCENG 
									"@!"        	,;				// X3_PICTURE
									"",; 							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"V" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									'Pertence("SN")' 	,;							// X3_VLDUSER
									"S=Si;N=No"  ,;							// X3_CBOX
									"S=Si;N=No"  ,;							// X3_CBOXSPA
									"S=Si;N=No"  ,;				  			// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Distribuye según convenio multilateral RG104/2004")
					AADD(aHelpSpa,"Distribuye según convenio multilateral RG104/2004")
					AADD(aHelpEng,"Distribuye según convenio multilateral RG104/2004")
					PutSX1Help("P"+"E5_RG104", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  
				
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("SED", Len(SXB->XB_ALIAS))))		
						//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",	"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
					aAdd(aSXBCpos,{"SED",		"1", 			"01", 		"DB",			"Naturaleza", 		"Naturaleza", 			"Naturaleza", 			"SED" })
					aAdd(aSXBCpos,{"SED", 	"2", 			"01",   		"01", 			"Codigo", 		"Codigo",				"Codigo",				"" })		
					aAdd(aSXBCpos,{"SED", 	"3",			"01",			"01", 			"Nuevo Registro",	"Nuevo Registro",		"Nuevo Registro",		"01" })
					aAdd(aSXBCpos,{"SED", 	"4",			"01",			"01", 			"Codigo",			"Codigo",				"Codigo",				"ED_CODIGO" })
					aAdd(aSXBCpos,{"SED", 	"4",			"01",			"02", 			"Descripción",		"Descripción",			"Descripción",			"ED_DESCRIC" })
					aAdd(aSXBCpos,{"SED", 	"5",			"01",			"", 				"",				"",					"",					"SED->ED_CODIGO" })
				EndIf	
				
				SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
				SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
				If  SX3->(dbSeek("E5_NATUREZ")) // Validar si ya existe un campo con el nombre E5_NATUREZ
					reclock("SX3",.F.)
					SX3->X3_F3   := "SED"
					SX3->(MSUNLOCK()) 
				EndIF	
				
			Endif
			
			If ( cAtu == "10" )      
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ CCO - ESTADO VS ING BRUTO                                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								

				nOrden		:= ProxOrdem("CCO") //Buscar el siguiente consecutivo para agregar los campos a la tabla SED
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_TPMINR",10))) 
					aAdd(aSX3Cpos,{	"CCO"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_TPMINR",;				// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									1           ,;					// X3_TAMANHO
									0           ,;					// X3_DECIMAL
									"Tipo de Min.",;				// X3_TITULO 
									"Tipo de Min.",;				// X3_TITSPA
									"Tipo de Min.",;				// X3_TITENG 
									"Tipo de Minimo",;				// X3_DESCRIC 
									"Tipo de Minimo",;				// X3_DESCSPA
									"Tipo de Minimo",;				// X3_DESCENG 
									"@!"        	,;				// X3_PICTURE
									"",; 							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"1=Base Imponible Mínima;2=Retención Mínima",; // X3_CBOX
									"1=Base Imponible Mínima;2=Retención Mínima",; // X3_CBOXSPA
									"1=Base Imponible Mínima;2=Retención Mínima",; // X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo Minimo 1-> Base Imponible minima, 2-> Retención Minima")
					AADD(aHelpSpa,"Tipo Minimo 1-> Base Imponible minima, 2-> Retención Minima")
					AADD(aHelpEng,"Tipo Minimo 1-> Base Imponible minima, 2-> Retención Minima")
					PutSX1Help("P"+"CCO_TPMINR", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  

				aOrden[1,1] := Alltrim(Str(nOrden+1))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_IMMINR",10))) 
					aAdd(aSX3Cpos,{	"CCO"      ,;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_IMMINR",;					// X3_CAMPO 
									"N"     	,;					// X3_TIPO 
									12          ,;					// X3_TAMANHO
									2           ,;					// X3_DECIMAL
									"Imp. Min Ret",;				// X3_TITULO 
									"Imp. Min Ret",;				// X3_TITSPA
									"Imp. Min Ret",;				// X3_TITENG 
									"Importe Minimo de Ret.",;		// X3_DESCRIC 
									"Importe Minimo de Ret.",;		// X3_DESCSPA
									"Importe Minimo de Ret.",;		// X3_DESCENG 
									"@E 999999999.99",;				// X3_PICTURE
									"",; 							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"Positivo()",;					// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;				  			// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Importe Mínimo Retención")
					AADD(aHelpSpa,"Importe Mínimo Retención")
					AADD(aHelpEng,"Importe Mínimo Retención")
					PutSX1Help("P"+"CCO_IMMINR", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  
			Endif

			IF (cAtu == "11")
			
				dbSelectArea("SX1")
				SX1->(dbSetOrder(1)) 
				If SX1->(dbSeek("MTA991"))
					While !SX1->(EOF()) .AND. Alltrim(SX1->X1_GRUPO) == "MTA991"
						SX1->(RecLock("SX1",.F.))
						SX1->(dbDelete())
						SX1->(MsUnlock())
						SX1->(dbSkip())
					EndDo
				EndIf

					//		"X1_GRUPO", 	"X1_ORDEM",				"X1_PERGUNT",			"X1_PERSPA",			"X1_PERENG",		"X1_VARIAVL",	"X1_TIPO",	"X1_TAMANHO",	"X1_DECIMAL",	"X1_PRESEL",	"X1_GSC",	"X1_VALID",			"X1_VAR01",		"X1_DEF01",		"X1_DEFSPA1",	"X1_DEFENG1",	"X1_CNT01",		"X1_VAR02",		"X1_DEF02",		"X1_DEFSPA2",	"X1_DEFENG2",	"X1_CNT02",		"X1_VAR03",		"X1_DEF03",		"X1_DEFSPA3",	"X1_DEFENG3",	"X1_CNT03",		"X1_VAR04",		"X1_DEF04",		"X1_DEFSPA4",	"X1_DEFENG4",	"X1_CNT04",		"X1_VAR05",		"X1_DEF05",		"X1_DEFSPA5",	"X1_DEFENG5",	"X1_CNT05",		"X1_F3",	"X1_PYME",	"X1_GRPSXG",	"X1_HELP",		"X1_PICTURE"
					//		Grupo 	  		Ordem Pergunta 			Portugues    			Pergunta Espanhol		Pergunta Ingles		Variavel 	    Tipo       	Tamanho   	 	Decimal       	Presel       	GSC		 	Valid		    	Var01			Def01			DefSPA1			DefEng1			Cnt01			Var02			Def02		 	DefSpa2 	  	DefEng2 	   	Cnt02			Var03			Def03		  	DefSpa3 		DefEng3 	  	Cnt03 			Var04 			Def04 		   	DefSpa4 		DefEng4 		Cnt04			Var05			Def05			DefSpa5			DefEng5			Cnt05			XF3 		cPyme  		cGrpSxg 	  	CHelp   		cPicture
				Aadd(aSX1Cpos,{"MTA991",			"01",						"Ano para Geracao ?",		"¿Ano para Generar ? ",		"Generation Year ?",		"MV_CH1", 		"C", 			4, 				0, 				1, 				"G", 		"NaoVazio()",			"MV_PAR01", 		"",				"",				"", 				"",			"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",	 		"",			"", 				".MTA99101.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"02",						"Mes para Geracao ?",		"¿Mes para Generar ?",		"Generation Month ?",	"MV_CH2", 		"C", 			2, 				0, 				1, 				"G", 		"NaoVazio()",			"MV_PAR02", 		"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"XC2",	 	"",			"", 				".MTA99102.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"03",						"De Filial ?",				"¿De Sucursal ?",			"Of Branch ?",			"MV_CH3", 		"C", 			8, 				0, 				1, 				"G", 		"",					"MV_PAR03", 		"",				"",				"", 				"  ",				"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"SM0",	 	"",			"", 				".MTA99103.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"04",						"A Filial ?",				"¿A Sucursal ?",				"To Branch ?",			"MV_CH4", 		"C", 			8, 				0, 				1, 				"G", 		"",					"MV_PAR04", 		"",				"",				"", 				"ZZ",				"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"SM0",	 	"",			"", 				".MTA99103.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"05",						"Local de Gravacao ?",		"¿Lugar de Grabacion ?",		"Saving Place ?",		"MV_CH5", 		"C", 			50, 				0, 				1, 				"G", 		"",					"MV_PAR05", 		"",				"",				"", 				"",		"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",	 		"",			"", 				".MTA99104.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"06",						"Impostos IVA ?",			"¿Impuestos IVA ?",			"IVA Taxes ? ",			"MV_CH6", 		"C", 			50, 				0, 				1, 				"G", 		"fImpsMta991('1')",		"MV_PAR06", 		"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",	 		"",			"", 				".MTA99105.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"07",						"Impostos RNI ?",			"¿Impuestos RNI ? ",			"RNI Taxes ?",			"MV_CH7", 		"C", 			50, 				0, 				1, 				"G", 		"fImpsMta991('2')",		"MV_PAR07", 		"",				"",				"", 				"",			"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",	 		"",			"", 				".MTA99106.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"08",						"Ingressos Brutos ?",			"¿Ingresos Brutos ?",			"Gross Revenue ?",		"MV_CH8", 		"C", 			50, 				0, 				1, 				"G", 		"fImpsMta991('3')",		"MV_PAR08", 		"",				"",				"", 				"",			"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",	 		"",			"", 				".MTA99107.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"09",						"Impostos Nacionais ?",		"¿Impuestos Nacionales ?",	"Brazilian Taxes ?",		"MV_CH9", 		"C", 			50, 				0, 				1, 				"G", 		"fImpsMta991('4')",		"MV_PAR09", 		"",				"",				"", 				"",			"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",	 		"",			"", 				".MTA99108.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"10",						"Impostos Municipais ?",		"¿Impuestos Municipales ? ",	"City Taxes ?",			"MV_CHA", 		"C", 			50, 				0, 				1, 				"G", 		"fImpsMta991('5')",		"MV_PAR10", 		"",				"",				"", 				"",			"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",	 		"",			"", 				".MTA99109.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"11",						"Impostos Internos ?",		"¿Impuestos Internos ?",		"Internal Taxes ?",		"MV_CHB", 		"C", 			50, 				0, 				1, 				"G", 		"fImpsMta991('6')",		"MV_PAR11", 		"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",	 		"",			"", 				".MTA99110.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"12",						"Percepcao de IVA ?",		"¿Percepion de IVA ?",		"IVA Perception ?",		"MV_CHC", 		"C", 			50, 				0, 				1, 				"G", 		"fImpsMta991('7')",		"MV_PAR12", 		"",				"",				"", 				"",			"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",	 		"",			"", 				".MTA99111.",		""})
				Aadd(aSX1Cpos,{"MTA991",			"13",						"Gera Arquivo ?",			"¿Genera Archivo ?",			"Generate File ?",		"MV_CHD", 		"C", 			1, 				0, 				1, 				"C", 			"",					"MV_PAR13", 		"NF Emitidas",		"Fact. Emitidas ",	"Invoices Issued", 	"",				"",				"Vendas",			"Ventas",			"Sales",			"",				"",				"Compras", 		"Compras",		"Purchases",		"",				"",				"Todos",			"Todos",			 "All",			"",				"",				"",				"",				"",				"",				"",	 		"",			"", 				".MTA99112.",		""})
			EndIf
			
			If (cAtu == "12")
				//Tabla CGF - Exencion de Ret. por Actividad
				If  !SX2->(dbseek("CGF"))
			        //        {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME",                  "X2_NOMESPA",           "X2_NOMEENG",                 "X2_ROTINA",  "X2_MODO", "X2_DELET", "X2_TTS",        "X2_UNICO","X2_PYME","X2_MODOUN", "X2_MODOEMP"}
					aadd(aSX2Cpos,{"CGF","","CGF","Exencion de Ret. por Actividad","Exencion de Ret. por Actividad","Exencion de Ret. por Actividad",   "",           "E",        0,         "", "CGF_FILIAL+CGF_COD+CGF_LOJA+CGF_ZONFIS+CGF_IMPOST+CGF_CODACT+CGF_CFO+CGF_INIVIG+CGF_FIMVIG+CGF_CODCLI", "","E","E"})
					//             "INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"
					aadd(aSiXCpos,{"CGF",   "1",   "CGF_FILIAL+CGF_COD+CGF_LOJA+CGF_ZONFIS+CGF_IMPOST+CGF_CODACT+CGF_CFO ","Codigo+Loja+Zona Fiscal+Imposto+Cod. Activid+Cod. Fiscal" ,"Codigo+Tienda+Zona Fiscal+Impuesto+Cod. Activid+Cod Fiscal","Supplier+Tienda+Zona Fiscal+Impuesto+Cod. Activid+Cod Fiscal", "U","","","N"})
					aadd(aSiXCpos,{"CGF",   "2",   "CGF_FILIAL+CGF_COD+CGF_LOJA+CGF_ZONFIS+CGF_IMPOST+CGF_CFO+CGF_CODACT ","Codigo+Loja+Zona Fiscal+Imposto+Cod. Fiscal+Cod. Activid" ,"Codigo+Tienda+Zona Fiscal+Impuesto+Cod Fiscal+Cod. Activid","Supplier+Tienda+Zona Fiscal+Impuesto+Cod Fiscal+Cod. Activid", "U","","","N"})
					aadd(aSiXCpos,{"CGF",   "3",   "CGF_FILIAL+CGF_CODCLI+CGF_LOJA+CGF_ZONFIS+CGF_IMPOST+CGF_CODACT+CGF_CFO ","Cliente+Loja+Zona Fiscal+Imposto+Cod. Activid+Cod. Fiscal" ,"Cliente+Tienda+Zona Fiscal+Impuesto+Cod. Activid+Cod Fiscal","Cliente+Tienda+Zona Fiscal+Impuesto+Cod. Activid+Cod Fiscal", "U","","","N"})
					aadd(aSiXCpos,{"CGF",   "4",   "CGF_FILIAL+CGF_CODCLI+CGF_LOJA+CGF_ZONFIS+CGF_IMPOST+CGF_CFO+CGF_CODACT ","Cliente+Loja+Zona Fiscal+Imposto+Cod. Fiscal+Cod. Activid" ,"Cliente+Tienda+Zona Fiscal+Impuesto+Cod Fiscal+Cod. Activid","Cliente+Tienda+Zona Fiscal+Impuesto+Cod Fiscal+Cod. Activid", "U","","","N"})
				Else
					SX2->(dbSelectArea("SX2"))
					SX2->(DbGoTop())
					SX2->(DbSetOrder(1))
					If SX2->(DbSeek("CGF"))
						If AllTrim(SX2->X2_UNICO) <> "CGF_FILIAL+CGF_COD+CGF_LOJA+CGF_ZONFIS+CGF_IMPOST+CGF_CODACT+CGF_CFO+CGF_INIVIG+CGF_FIMVIG+CGF_CODCLI"
							RecLock("SX2",.F.)
								SX2->X2_UNICO := "CGF_FILIAL+CGF_COD+CGF_LOJA+CGF_ZONFIS+CGF_IMPOST+CGF_CODACT+CGF_CFO+CGF_INIVIG+CGF_FIMVIG+CGF_CODCLI"
							MsUnlock()
							X31UpdTable("CGF")
							If __GetX31Error()
								Alert(__GetX31Trace)
							EndIf
						EndIf
					EndIf
					If RETORDEM("CGF","CGF_FILIAL+CGF_CODCLI+CGF_LOJA+CGF_ZONFIS+CGF_IMPOST+CGF_CODACT+CGF_CFO") <= 1
				
						nOrden		:= ProxOrdemSIX("CGF") //Buscar el siguiente consecutivo para agregar Indices
						aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))
						
						aadd(aSiXCpos,{"CGF",;								//"INDICE"
										aOrden[1,1],;									//"ORDEM"
										"CGF_FILIAL+CGF_CODCLI+CGF_LOJA+CGF_ZONFIS+CGF_IMPOST+CGF_CODACT+CGF_CFO",;			//"CHAVE"
										"Cliente+Loja+Zona Fiscal+Imposto+Cod. Activid+Cod. Fiscal" ,;					//"DESCRICAO"
										"Cliente+Tienda+Zona Fiscal+Impuesto+Cod. Activid+Cod Fiscal",;					//"DESCSPA"
										"Cliente+Tienda+Zona Fiscal+Impuesto+Cod. Activid+Cod Fiscal",;					//"DESCENG"
										"U",;									//"PROPRI"
										"",;									//"F3"
										"",;									//"NICKNAME"
										"S"})									//"SHOWPESQ"
					EndIf
					If RETORDEM("CGF","CGF_FILIAL+CGF_CODCLI+CGF_LOJA+CGF_ZONFIS+CGF_IMPOST+CGF_CFO+CGF_CODACT") <= 1
				
						nOrden		+= 1//Buscar el siguiente consecutivo para agregar Indices
						aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))
						
						aadd(aSiXCpos,{"CGF",;								//"INDICE"
										aOrden[1,1],;									//"ORDEM"
										"CGF_FILIAL+CGF_CODCLI+CGF_LOJA+CGF_ZONFIS+CGF_IMPOST+CGF_CFO+CGF_CODACT",;			//"CHAVE"
										"Cliente+Loja+Zona Fiscal+Imposto+Cod. Fiscal+Cod. Activid" ,;					//"DESCRICAO"
										"Cliente+Tienda+Zona Fiscal+Impuesto+Cod Fiscal+Cod. Activid",;					//"DESCSPA"
										"Cliente+Tienda+Zona Fiscal+Impuesto+Cod Fiscal+Cod. Activid",;					//"DESCENG"
										"U",;									//"PROPRI"
										"",;									//"F3"
										"",;									//"NICKNAME"
										"S"})									//"SHOWPESQ"
					EndIf
				EndIf
						//	           X3_ARQUIVO,X3_ORDEM,X3_CAMPO,X3_TIPO,X3_TAMANHO,X3_DECIMAL,X3_TITULO,X3_TITSPA, X3_TITENG,        X3_DESCRIC,                 X3_DESCSPA,                      X3_DESCENG,                X3_PICTURE,   X3_VALID,   X3_USADO,            X3_RELACAO, X3_F3,X3_NIVEL, X3_RESERV,  X3_CHECK, X3_TRIGGER, X3_PROPRI, X3_BROWSE, X3_VISUAL,X3_CONTEXT,X3_OBRIGAT, X3_VLDUSER, X3_CBOX,X3_CBOXSPA, X3_CBOXENG,X3_PICTVAR,X3_WHENX3_INIBRW,X3_GRPSXG,X3_FOLDER,  X3_PYME															
				If  !SX3->(dbseek(PADR("CGF_FILIAL",10))) 
					aAdd(aSX3Cpos,{	"CGF", "01"	, "CGF_FILIAL"   , "C", FWGETTAMFILIAL, 0, "Filial"        , "Sucursal"	       , "Branch"   	 , "Filial do Sistema"	     , "Sucursal del Sistema"      , "System Branch"        	 , "@!"       , ""        ,"€€€€€€€€€€€€€€ ",   "" ,         "",       1 , "þA" ,       "",         "",         "U",   "N",       "R",       "A",          "",      ""	,          ""	, ""		, ""		, "",      "",      "",     ""   ,   "1",         ""})
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Sucursal del sistema.") 
					AADD(aHelpSpa,"Sucursal del sistema.")                     	
					AADD(aHelpEng,"Sucursal del sistema.")     
																																			
					PutSX1Help("P"+"CGF_FILIAL", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
				If  !SX3->(dbseek(PADR("CGF_COD",10))) 
					aAdd(aSX3Cpos,{	"CGF", "02"	, "CGF_COD"   , "C", 06, 0, "Codigo"        , "Codigo"	       , "Supplier"   	 , "Codigo do Fornecedor"	    , "Codigo del Proveedor"     , "Supplier´s Code"         , "@!"       , ""        ,"€€€€€€€€€€€€€€ ",   "" ,         "",       1 , "þA" ,       "",         "",         "U",   "N",       "R",       "A",          "",      ""	,          ""	, ""		, ""		, "",      "",      "",     ""   ,   "1",         ""})
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código que identifica cada una de las unidades (sucursales) de un proveedor.")  
					AADD(aHelpSpa,"Código que identifica cada una de las unidades (sucursales) de un proveedor.") 
					AADD(aHelpEng,"Código que identifica cada una de las unidades (sucursales) de un proveedor.") 
																																			
					PutSX1Help("P"+"CGF_COD", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
				If  !SX3->(dbseek(PADR("CGF_LOJA",10))) 
					aAdd(aSX3Cpos,{	"CGF", "03"	, "CGF_LOJA"   , "C", 02, 0, "Loja"        , "Tienda"	       , "Unit"   	     , "Loja do Fornecedor"	        , "Tienda del Proveedor"     , "Supplier Unit"         , "@!"       , ""        ,"€€€€€€€€€€€€€€ ",   "" ,         "",       1 , "þA" ,       "",         "",         "U",   "N",       "R",       "A",          "",      ""	,          ""	, ""		, ""		, "",      "",      "",     ""   ,   "1",         ""})
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código para individualizar cada uno de los proveedores de la empresa.") 
					AADD(aHelpSpa,"Código para individualizar cada uno de los proveedores de la empresa.")                     	
					AADD(aHelpEng,"Código para individualizar cada uno de los proveedores de la empresa.")     
																																			
					PutSX1Help("P"+"CGF_COD", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
				If  !SX3->(dbseek(PADR("CGF_IMPOST",10))) 
					aAdd(aSX3Cpos,{	"CGF", "04"	, "CGF_IMPOST"   , "C", 03, 0, "Imposto"    , "Impuesto"	       , "Tax"   	  , "Codigo do Imposto"	       , "Codigo de Impuesto"         , "Tax Code"             , "@!"       , ""        ,"€€€€€€€€€€€€€€ ",   "" ,         "",       1 , "þA" ,       "",         "",         "U",   "N",       "R",       "A",          "",      ""	,          ""	, ""		, ""		, "",      "",      "",     ""   ,   "1",         ""})
					aHelpPor	:= {}                                                                                                                                                     
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código del Impuesto.") 
					AADD(aHelpSpa,"Código del Impuesto.")                     	
					AADD(aHelpEng,"Código del Impuesto.")     
																																			
					PutSX1Help("P"+"CGF_IMPOST", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
				If  !SX3->(dbseek(PADR("CGF_ZONFIS",10))) 
					aAdd(aSX3Cpos,{	"CGF", "05"	, "CGF_ZONFIS"   , "C", 02, 0, "Zona Fiscal"    , "Zona Fiscal"	  , "Fiscal Area"   , "Regiao Fiscal"	       , "Zona Fiscal"               , "Fiscal Area"             , "@!"       , ""        ,"€€€€€€€€€€€€€€ ",   "" ,         "",       1 , "þA" ,       "",         "",         "U",   "N",       "R",       "A",          "",      ""	,          ""	, ""		, ""		, "",      "",      "",     ""   ,   "1",         ""})
					aHelpPor	:= {}                                                                                                                                                     
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Zona Fiscal: Region, Ciudad o Provincia determinada fiscalmente para tributacion del impuesto especifico.")  
					AADD(aHelpSpa,"Zona Fiscal: Region, Ciudad o Provincia determinada fiscalmente para tributacion del impuesto especifico.")                    	
					AADD(aHelpEng,"Zona Fiscal: Region, Ciudad o Provincia determinada fiscalmente para tributacion del impuesto especifico.")       
																																			
					PutSX1Help("P"+"CGF_ZONFIS", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
				If  !SX3->(dbseek(PADR("CGF_CFO",10))) 
					aAdd(aSX3Cpos,{	"CGF", "06"	, "CGF_CFO"   , "C", 05, 0, "Cod. Fiscal"    , "Cod Fiscal"	  , "Fiscal Code"   , "Codigo Fiscal"	       , "Codigo Fiscal"           , "Codigo Fiscal"             , "@9"       , ""        ,"€€€€€€€€€€€€€€ ",   "" ,         "",       1 , "þA" ,       "",         "",         "U",   "N",       "R",       "A",          "",      ""	,          ""	, ""		, ""		, "",      "",      "",     ""   ,   "1",         ""})
					aHelpPor	:= {}                                                                                                                                                     
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indique el Codigo Fiscal")  
					AADD(aHelpSpa,"Indique el Codigo Fiscal")                    	
					AADD(aHelpEng,"Indique el Codigo Fiscal")       
																																			
					PutSX1Help("P"+"CGF_CFO", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif    
				If  !SX3->(dbseek(PADR("CGF_CODACT",10))) 
					aAdd(aSX3Cpos,{	"CGF", "07"	, "CGF_CODACT"   , "C", 06, 0, "Cod. Actividad"    , "Cod. Actividad"	  , "Cod. Actividad"   , "Codigo de la Actividad"	       , "Codigo de la Actividad"           , "Codigo de la Actividad"             , "@!"       , ""        ,"€€€€€€€€€€€€€€ ",   "" ,         "",       1 , "þA" ,       "",         "",         "U",   "N",       "R",       "A",          "",      ""	,          ""	, ""		, ""		, "",      "",      "",     ""   ,   "1",         ""})
					aHelpPor	:= {}                                                                                                                                                     
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indique el Codigo de la Actividad.")  
					AADD(aHelpSpa,"Indique el Codigo de la Actividad.")                    	
					AADD(aHelpEng,"Indique el Codigo de la Actividad.")       
																																			
					PutSX1Help("P"+"CGF_CODACT", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
				If  !SX3->(dbseek(PADR("CGF_PEREXE",10))) 
					aAdd(aSX3Cpos,{	"CGF", "08"	, "CGF_PEREXE"   , "N", 06, 2, "% Isencao"    , "% Exencion"	  , "Exemption %"   , "Porcentagem de Isencao"	       , "Porcentaje de exencion"           , "Exemption Percentage"             , "@E 999.99"       , ""        ,"€€€€€€€€€€€€€€ ",   "" ,         "",       1 , "þA" ,       "",         "",         "U",   "N",       "R",       "A",          "",      ""	,          ""	, ""		, ""		, "",      "",      "",     ""   ,   "1",         ""})
					aHelpPor	:= {}                                                                                                                                                     
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Porcentaje de exencion.")  
					AADD(aHelpSpa,"Porcentaje de exencion.")                    	
					AADD(aHelpEng,"Porcentaje de exencion.")       
																																			
					PutSX1Help("P"+"CGF_PEREXE", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				If  !SX3->(dbseek(PADR("CGF_INIVIG",10))) 
					aAdd(aSX3Cpos,{	"CGF", "09"	, "CGF_INIVIG"   , "D", 08, 0, "Ini.Vigencia"    , "Ini.Vigencia"	  , "Valid. Start","Inicio vigência"	            , "Inicio vigencia"           , "Rate validity start"                     , ""                 , ""        ,"€€€€€€€€€€€€€€ ",   "" ,         "",       1 , "þA" ,       "",         "",         "U",   "N",       "R",       "A",          "",      ""	,          ""	, ""		, ""		, "",      "",      "",     ""   ,   "1",         ""})
					aHelpPor	:= {}                                                                                                                                                     
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha de inicio de la vigencia de exencion.")  
					AADD(aHelpSpa,"Fecha de inicio de la vigencia de exencion.")                      	
					AADD(aHelpEng,"Fecha de inicio de la vigencia de exencion.")         
																																			
					PutSX1Help("P"+"CGF_INIVIG", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				If  !SX3->(dbseek(PADR("CGF_FIMVIG",10))) 
					aAdd(aSX3Cpos,{	"CGF", "10"	, "CGF_FIMVIG"   , "D", 08, 0, "Fim Vigencia"    , "Fin Vigencia"	  , "Valid. End  ","Final vigência"	                  , "Fin vigencia"             , "Rate validity"                     , ""                 , ""        ,"€€€€€€€€€€€€€€ ",   "" ,         "",       1 , "þA" ,       "",         "",         "U",   "N",       "R",       "A",          "",      ""	,          ""	, ""		, ""		, "",      "",      "",     ""   ,   "1",         ""})
					aHelpPor	:= {}                                                                                                                                                       
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha del termino de la vigencia de exencion.")  
					AADD(aHelpSpa,"Fecha del termino de la vigencia de exencion.")                      	
					AADD(aHelpEng,"Fecha del termino de la vigencia de exencion.")         
																																			
					PutSX1Help("P"+"CGF_FIMVIG", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				If  !SX3->(dbseek(PADR("CGF_CODCLI",10))) 
					aAdd(aSX3Cpos,{	"CGF", "11"	, "CGF_CODCLI"   , "C", TAMSX3("FH_CLIENTE")[1], 0, "Cliente"        , "Cliente"	       , "Cliente"   	 , "Codigo do Cliente"	    , "Codigo del Cliente"     , "Cliente Code"         , "@!"       , ""        ,"€€€€€€€€€€€€€€ ",   "" ,         "",       1 , "þA" ,       "",         "",         "U",   "N",       "R",       "A",          "",      ""	,          ""	, ""		, ""		, "",      "",      "",     ""   ,   "1",         ""})
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código que identifica cada una de las unidades (sucursales) de un cliente.")  
					AADD(aHelpSpa,"Código que identifica cada una de las unidades (sucursales) de un cliente.") 
					AADD(aHelpEng,"Código que identifica cada una de las unidades (sucursales) de un cliente.") 
																																			
					PutSX1Help("P"+"CGF_CODCLI", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
					
	     		//Endif //Solo sino existe la tabla CGF

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se agrega nuevo parámetro MV_RETMZFC				                                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DBSELECTAREA("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RETMZFC"))
					aAdd(aSX6Cpos,{ Space( Len( SX6->X6_FIL ) ),;                      	    //	"X6_FIL"
									"MV_RETMZFC",;											//	"X6_VAR"
									"C"		,;												//	"X6_TIPO"	
									"Ultima fecha del proceso de importacion del       ",;	// 	"X6_DESCRIC"	
									"Ultima fecha del proceso de importacion del       ",;	// 	"X6_DSCSPA"
									"Ultima fecha del proceso de importacion del       ",;	// 	"X6_DSCENG"
									"padron de IIBB de la provincia de Mendoza         ",;	//	"X6_DESC2"
									"padron de IIBB de la provincia de Mendoza         ",;	//	"X6_DSCSPA2"
									"padron de IIBB de la provincia de Mendoza         ",;	//	"X6_DSCENG2"  
									"",;													//	"X6_DESC2"
									"",;													//	"X6_DSCSPA2"
									"",;													//	"X6_DSCENG2"  
									"",;									     	//	"X6_CONTEUD"
									"",;											//	"X6_CONTSPA"
									"",;											//	"X6_CONTENG"
									"U",;													//	"X6_PROPRI"
									"" })													//	"X6_PYME"
				EndIf
				
				
			EndIf

			If ( cAtu == "13" )      
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ CCO - ESTADO VS ING BRUTO                                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								

				nOrden		:= ProxOrdem("CCO") //Buscar el siguiente consecutivo para agregar los campos a la tabla SED
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_TPMINP",10))) 
					aAdd(aSX3Cpos,{	"CCO"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_TPMINP",;				// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									1           ,;					// X3_TAMANHO
									0           ,;					// X3_DECIMAL
									"Tpo Min Per.",;				// X3_TITULO 
									"Tpo Min Per.",;				// X3_TITSPA
									"Tpo Min Per.",;				// X3_TITENG 
									"Tipo de Minimo Percepción",;	// X3_DESCRIC 
									"Tipo de Minimo Percepción",;	// X3_DESCSPA
									"Tipo de Minimo Percepción",;	// X3_DESCENG 
									"@!"        	,;				// X3_PICTURE
									"",; 							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"1=Base Imponible Mínima;2=Percepción Mínima",; // X3_CBOX
									"1=Base Imponible Mínima;2=Percepción Mínima",; // X3_CBOXSPA
									"1=Base Imponible Mínima;2=Percepción Mínima",; // X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo Minimo 1-> Base Imponible minima, 2-> Percepción Minima")
					AADD(aHelpSpa,"Tipo Minimo 1-> Base Imponible minima, 2-> Percepción Minima")
					AADD(aHelpEng,"Tipo Minimo 1-> Base Imponible minima, 2-> Percepción Minima")
					PutSX1Help("P"+"CCO_TPMINP", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  

				aOrden[1,1] := Alltrim(Str(nOrden+1))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_IMMINP",10))) 
					aAdd(aSX3Cpos,{	"CCO"      ,;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_IMMINP",;					// X3_CAMPO 
									"N"     	,;					// X3_TIPO 
									12          ,;					// X3_TAMANHO
									2           ,;					// X3_DECIMAL
									"Imp. Min Per",;				// X3_TITULO 
									"Imp. Min Per",;				// X3_TITSPA
									"Imp. Min Per",;				// X3_TITENG 
									"Importe Minimo de Per.",;		// X3_DESCRIC 
									"Importe Minimo de Per.",;		// X3_DESCSPA
									"Importe Minimo de Per.",;		// X3_DESCENG 
									"@E 999999999.99",;				// X3_PICTURE
									"",; 							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"Positivo()",;					// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;				  			// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Importe Mínimo Percepción")
					AADD(aHelpSpa,"Importe Mínimo Percepción")
					AADD(aHelpEng,"Importe Mínimo Percepción")
					PutSX1Help("P"+"CCO_IMMINP", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se agrega nuevo parametro MV_IBMIN				                                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DBSELECTAREA("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_IBMIN"))
					aAdd(aSX6Cpos,{ Space( Len( SX6->X6_FIL ) ),;           //	"X6_FIL"
									"MV_IBMIN",;									//	"X6_VAR"
									"L"		,;										//	"X6_TIPO"	
									"¿Usa minimos de Ing. Brutos?",;			// 	"X6_DESCRIC"	
									"¿Usa minimos de Ing. Brutos?",;			// 	"X6_DSCSPA"
									"¿Usa minimos de Ing. Brutos?",;			// 	"X6_DSCENG"
									"",;											//	"X6_DESC2"
									"",;											//	"X6_DSCSPA2"
									"",;											//	"X6_DSCENG2"  
									"",;											//	"X6_DESC2"
									"",;											//	"X6_DSCSPA2"
									"",;											//	"X6_DSCENG2"  
									".T.",;										//	"X6_CONTEUD"
									".T.",;										//	"X6_CONTSPA"
									".T.",;										//	"X6_CONTENG"
									"U",;											//	"X6_PROPRI"
									"" })											//	"X6_PYME"
				EndIf

			Endif
			If ( cAtu == "14" )
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campo nuevo en SA1								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				nOrden		:= ProxOrdem("SA2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA2
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				If  !SX3->(dbseek(PADR("A2_RET_MUN",10))) 
				
					aAdd(aSX3Cpos,{	"SA2" 		,;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"A2_RET_MUN",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Cod. Ret Mun" 	,;				// X3_TITULO   
									"Cod. Ret Mun" 	,;				// X3_TITSPA
									"Cod. Ret Mun"	,;		    	// X3_TITENG 
									"Cod. Ret Municipal",; 	  		// X3_DESCRIC 
									"Cod. Ret Municipal",; 			// X3_DESCSPA
									"Cod. Ret Municipal",;	  		// X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									'Vazio() .Or. ExistCpo("SX5","S1"+M->A2_RET_MUN)',;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									''	,;							// X3_RELACAO
									"S1"	,;							// X3_F3
									0	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"A" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;					  		// X3_CBOX
									""	,;					  		// X3_CBOXSPA
									"",;				   			// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									""    	,;						// X3_FOLDER
									"S"} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo del Municipio de Retencion")   
					AADD(aHelpSpa,"Codigo del Municipio de Retencion")                      	
					AADD(aHelpEng,"Codigo del Municipio de Retencion")       
																																		
					PutSX1Help("P"+"A2_RET_MUN", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif

				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campo nuevo en SFF								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				nOrden		:= ProxOrdem("SFF") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				If  !SX3->(dbseek(PADR("FF_RET_MUN",10))) 

					aAdd(aSX3Cpos,{	"SFF" 		,;					// X3_ARQUIVO
									aOrden[1,2]      ,;					// X3_ORDEM
									"FF_RET_MUN",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Cod. Ret Mun" 	,;			// X3_TITULO 
									"Cod. Ret Mun" 	,;			// X3_TITSPA
									"Cod. Ret Mun"	,;		    // X3_TITENG 
									"Cod. Ret Municipal",;	// X3_DESCRIC 
									"Cod. Ret Municipal",;	// X3_DESCSPA
									"Cod. Ret Municipal",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									'Vazio() .Or. ExistCpo("SX5","S1"+M->FF_RET_MUN)',;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									''	,;							// X3_RELACAO
									"S1"	,;							// X3_F3
									0	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"A" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;					// X3_CBOX
									""	,;					// X3_CBOXSPA
									"",;					// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									""    	,;						// X3_FOLDER
									"S"} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo del Municipio de Retencion")   
					AADD(aHelpSpa,"Codigo del Municipio de Retencion")                     	
					AADD(aHelpEng,"Codigo del Municipio de Retencion")      
																																		
					PutSX1Help("P"+"FF_RET_MUN", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
				
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campo nuevo en SFE								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				nOrden		:= ProxOrdem("SFE") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				If  !SX3->(dbseek(PADR("FE_RET_MUN",10))) 

					aAdd(aSX3Cpos,{	"SFE" 		,;					// X3_ARQUIVO
									aOrden[1,2]      ,;					// X3_ORDEM
									"FE_RET_MUN",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Cod. Ret Mun" 	,;			// X3_TITULO 
									"Cod. Ret Mun" 	,;			// X3_TITSPA
									"Cod. Ret Mun"	,;		    // X3_TITENG 
									"Cod. Ret Municipal",;	    // X3_DESCRIC 
									"Cod. Ret Municipal",;	    // X3_DESCSPA
									"Cod. Ret Municipal",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									'Vazio() .Or. ExistCpo("SX5","S1"+M->FE_RET_MUN)',;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									''	,;							// X3_RELACAO
									"S1"	,;							// X3_F3
									0	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"A" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									"",;							// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									""    	,;						// X3_FOLDER
									"S"} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo del Municipio de Retencion")   
					AADD(aHelpSpa,"Codigo del Municipio de Retencion")                     	
					AADD(aHelpEng,"Codigo del Municipio de Retencion")      
																																		
					PutSX1Help("P"+"FE_RET_MUN", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				If SX3->(dbSeek("FF_INCIMP"))
					RecLock("SX3",.F.)	
						SX3->X3_USADO	:= "€€€€€€€€€€€€€€ "//X3_USADO_EMUSO
						SX3->X3_F3 := ""
					MsUnLock()
				End If 
			EndIf	

			If ( cAtu == "15" )
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campo nuevo en SEL								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				nOrden		:= ProxOrdem("SEL") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				If  !SX3->(dbseek(PADR("EL_RET_MUN",10))) 

					aAdd(aSX3Cpos,{	"SEL" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"EL_RET_MUN",;				// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Cod. Ret Mun" 	,;			// X3_TITULO 
									"Cod. Ret Mun" 	,;			// X3_TITSPA
									"Cod. Ret Mun"	,;		    // X3_TITENG 
									"Cod. Ret Municipal",;	   // X3_DESCRIC 
									"Cod. Ret Municipal",;	    // X3_DESCSPA
									"Cod. Ret Municipal",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									'Vazio() .Or. ExistCpo("SX5","S1"+M-> EL_RET_MUN)',;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									''	,;							// X3_RELACAO
									"S1"	,;							// X3_F3
									0	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"A" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;					        // X3_CBOX
									""	,;					        // X3_CBOXSPA
									"",;					        // X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									""    	,;						// X3_FOLDER
									"S"} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo del Municipio de Retencion")   
					AADD(aHelpSpa,"Codigo del Municipio de Retencion")                     	
					AADD(aHelpEng,"Codigo del Municipio de Retencion")      
																																		
					PutSX1Help("P"+"EL_RET_MUN", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif

				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campo nuevo en SFE								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				nOrden		:= ProxOrdem("SFE") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				If  !SX3->(dbseek(PADR("FE_RET_MUN",10))) 

					aAdd(aSX3Cpos,{	"SFE" 		,;					// X3_ARQUIVO
									aOrden[1,2]      ,;					// X3_ORDEM
									"FE_RET_MUN",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Cod. Ret Mun" 	,;			// X3_TITULO 
									"Cod. Ret Mun" 	,;			// X3_TITSPA
									"Cod. Ret Mun"	,;		    // X3_TITENG 
									"Cod. Ret Municipal",;	    // X3_DESCRIC 
									"Cod. Ret Municipal",;	    // X3_DESCSPA
									"Cod. Ret Municipal",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									'Vazio() .Or. ExistCpo("SX5","S1"+M-> FE_RET_MUN)',;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									''	,;							// X3_RELACAO
									"S1"	,;							// X3_F3
									0	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"A" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									"",;							// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									""    	,;						// X3_FOLDER
									"S"} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo del Municipio de Retencion")   
					AADD(aHelpSpa,"Codigo del Municipio de Retencion")                     	
					AADD(aHelpEng,"Codigo del Municipio de Retencion")      
																																		
					PutSX1Help("P"+"FE_RET_MUN", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Actualizacion campo EL_TIPODOC								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/			
				
				If SX3->(dbSeek("EL_TIPODOC"))
					RecLock("SX3",.F.)	
						SX3->X3_VALID	:= 'Pertence(MVCHEQUE+"|RS|RI|RB|RG|EF|TF|DC|RM")' //X3_USADO_EMUSO
					MsUnLock()
				End If 
				
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Actualizacion Disparador						                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/			
				
				If SX7->(dbSeek("EL_TIPODOC003"))
					RecLock("SX7",.F.)	
						SX7->X7_CONDIC	:= 'M->EL_TIPODOC$ "RG|RB|RS|RI|RM"'
					MsUnLock()
				End If 
							
			Endif 				
			
			If ( cAtu == "16" )
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campo nuevo en CCO								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				nOrden		:= ProxOrdem("CCO") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				If  !SX3->(dbseek(PADR("CCO_IMPPER",10))) 

					aAdd(aSX3Cpos,{	"CCO" 		,;					// X3_ARQUIVO
									aOrden[1,2]      ,;					// X3_ORDEM
									"CCO_IMPPER",;					// X3_CAMPO 
									"N"     	,;					// X3_TIPO 
									12          ,;					// X3_TAMANHO
									2          ,;					// X3_DECIMAL
									"Imp. Máximo" 	,;			// X3_TITULO 
									"Imp. Máximo" 	,;			// X3_TITSPA
									"Imp. Máximo"	,;		    // X3_TITENG 
									"Importe máximo IIBB",;	    // X3_DESCRIC 
									"Importe máximo IIBB",;	    // X3_DESCSPA
									"Importe máximo IIBB",;	    // X3_DESCENG 
									"@E 999999999.99"       		,;				// X3_PICTURE
									'',;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									''	,;							// X3_RELACAO
									""	,;							// X3_F3
									0	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									"",;							// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									""    	,;						// X3_FOLDER
									"S"} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Importe máximo para calcular percepciones de IIBB")   
					AADD(aHelpSpa,"Importe máximo para calcular percepciones de IIBB")                     	
					AADD(aHelpEng,"Importe máximo para calcular percepciones de IIBB")      
																																		
					PutSX1Help("P"+"CCO_IMPPER", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Actualizacion campo EL_TIPODOC								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/			
				
				If SX3->(dbSeek("CCO_CPERNC"))
					RecLock("SX3",.F.)	
						SX3->X3_VALID	:= 'Pertence ("123456")' 
						SX3->X3_CBOX    := "1=Sempe; 2=Dev. Total; 3=FC/NC Mesmo Periodo; 4= Dev. Total e FC/NC Mesmo Per.; 5=Nao Calcula; 6=Importe Máximo"
						SX3->X3_CBOXSPA    := "1=Siempre;2=Dev. Total;3=FC/NC Mismo Periodo;4= Dev. Total y FC/NC Mismo Per.;5=No Calcula; 6=Importe Máximo"
						SX3->X3_CBOXENG    := "1=Always;2=Total Ret.;3=Same Period FC/NC;4= Total Ret. and Same Per.FC/NC;5=Does Not Calculate; 6=Importe Máximo"
					MsUnLock()
				End If	
			EndIf
			
			If ( cAtu == "17" )
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campo nuevo en CCO								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/

				nOrden		:= ProxOrdem("CCO") //Buscar el siguiente consecutivo para agregar los campos a la tabla CCO
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_CRETOP",10))) 
					aAdd(aSX3Cpos,{	"CCO"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_CRETOP",;				// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									1           ,;				// X3_TAMANHO
									0           ,;				// X3_DECIMAL
									"Cr. Rev IB",;				// X3_TITULO C(12)
									"Cr. Rev IB",;				// X3_TITSPA
									"Cr. Rev IB",;				// X3_TITENG 
									"Criterio Rev. IIBB",;	// X3_DESCRIC C(25)
									"Criterio Rev. IIBB",;	// X3_DESCSPA
									"Criterio Rev. IIBB",;	// X3_DESCENG 
									"@!"        	,;				// X3_PICTURE
									"",; 							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"1=Revierte Siempre;2=Importe Maximo",; // X3_CBOX
									"1=Revierte Siempre;2=Importe Maximo",; // X3_CBOXSPA
									"1=Revierte Siempre;2=Importe Maximo",; // X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Criterio de Reversión Retención IB")
					AADD(aHelpPor,"1=Revierte Siempre")
					AADD(aHelpPor,"2=Importe Maximo")
					AADD(aHelpSpa,"Criterio de Reversión Retención IB")
					AADD(aHelpSpa,"1=Revierte Siempre")
					AADD(aHelpSpa,"2=Importe Maximo")
					AADD(aHelpEng,"Criterio de Reversión Retención IB")
					AADD(aHelpEng,"1=Revierte Siempre")
					AADD(aHelpEng,"2=Importe Maximo")
					
					PutSX1Help("P"+"CCO_CRETOP", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  

				aOrden[1,1] := Alltrim(Str(nOrden+1))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_IMPRET",10))) 
					aAdd(aSX3Cpos,{	"CCO"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_IMPRET",;				// X3_CAMPO 
									"N"     	,;					// X3_TIPO 
									12          ,;				// X3_TAMANHO
									2           ,;				// X3_DECIMAL
									"Imp. Max Anu",;				// X3_TITULO C(12)
									"Imp. Max Anu",;				// X3_TITSPA
									"Imp. Max Anu",;				// X3_TITENG 
									"Importe Max. Anulación IB",;	// X3_DESCRIC C(25)
									"Importe Max. Anulación IB",;	// X3_DESCSPA
									"Importe Max. Anulación IB",;	// X3_DESCENG 
									"@E 999999999.99",;				// X3_PICTURE
									"",; 							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				       // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"Positivo()",;				// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;				  			// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Importe Maximo para anulación") 
					AADD(aHelpPor,"de retenciones de IIBB")
					AADD(aHelpSpa,"Importe Maximo para anulación")
					AADD(aHelpSpa,"de retenciones de IIBB")
					AADD(aHelpEng,"Importe Maximo para anulación")
					AADD(aHelpEng,"de retenciones de IIBB")
					PutSX1Help("P"+"CCO_IMPRET", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  


			Endif
			
			If ( cAtu == "18" )
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³ Actualizacion campo CCO_TPPERC								                                          	  ³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/	
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If SX3->(dbSeek("CCO_TPPERC"))
					RecLock("SX3",.F.)	
						SX3->X3_VALID	:= 'Vazio() .Or. Pertence("1234")' 
						SX3->X3_CBOX    := "1=Entrega/Radicacao;2=Inscricao;3=Entrega;4=Radicacao"
						SX3->X3_CBOXSPA    := "1=Entrega/Radicacion;2=Inscripcion;3=Entrega;4=Radicacion"
						SX3->X3_CBOXENG    := "1=Delivery/Rootedness;2=Registration;3=Delivery;4=Rootedness"
					MsUnLock()
				End If
			EndIf
			
			If ( cAtu == "19" )
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campo nuevo en CCO								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/

				nOrden		:= ProxOrdem("CCO") //Buscar el siguiente consecutivo para agregar los campos a la tabla CCO
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_CRFPER",10))) 
					aAdd(aSX3Cpos,{	"CCO"      ,;					// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_CRFPER",;					// X3_CAMPO 
									"N"     	,;					// X3_TIPO 
									7           ,;					// X3_TAMANHO
									2           ,;					// X3_DECIMAL
									"C.Risco Per",;					// X3_TITULO C(12)
									"C.Riesgo Per",;				// X3_TITSPA
									"C.Risk Per",;					// X3_TITENG 
									"C. Risco Percepcao",; 			// X3_DESCRIC C(25)
									"C. Riesgo Percepcion",;		// X3_DESCSPA
									"C. Risk Perception",; 			// X3_DESCENG 
									"@E 9999.99"	,;				// X3_PICTURE
									"",; 							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"" 	,;							// X3_CBOX
									"" 	,;							// X3_CBOXSPA
									"" 	,;							// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" 	,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Coeficiente incremento alícuota de Percepcion por Riego Fiscal")
					AADD(aHelpSpa,"Coeficiente incremento alícuota de Percepcion por Riego Fiscal")
					AADD(aHelpEng,"Coeficiente incremento alícuota de Percepcion por Riego Fiscal")

					
					PutSX1Help("P"+"CCO_CRFPER", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  

				aOrden[1,1] := Alltrim(Str(nOrden+1))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_CRFRET",10))) 
					aAdd(aSX3Cpos,{	"CCO"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_CRFRET",;				// X3_CAMPO 
									"N"     	,;					// X3_TIPO 
									7          ,;				// X3_TAMANHO
									2           ,;				// X3_DECIMAL
									"C.Risco Ret",;				// X3_TITULO C(12)
									"C.Riesgo Ret",;				// X3_TITSPA
									"C.Risk Ret",;				// X3_TITENG 
									"C. Risco Ret",;	// X3_DESCRIC C(25)
									"C. Riesgo Ret",;	// X3_DESCSPA
									"C. Risk Ret",;	// X3_DESCENG 
									"@E 9999.99",;					// X3_PICTURE
									"",; 							// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				       	// X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"",;			   				// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;				  			// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
			   		AADD(aHelpPor,"Coeficiente incremento alícuota de Retencion por Riego Fiscal")
					AADD(aHelpSpa,"Coeficiente incremento alícuota de Retencion por Riego Fiscal")
					AADD(aHelpEng,"Coeficiente incremento alícuota de Retencion por Riego Fiscal")
					
					PutSX1Help("P"+"CCO_CRFRET", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  
			    
			    DBSELECTAREA("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_R121914"))
					aAdd(aSX6Cpos,{ Space( Len( SX6->X6_FIL ) ),;                      	    //	"X6_FIL"
									"MV_R121914",;											//	"X6_VAR"
									"C"		,;												//	"X6_TIPO"	
									"Ultima fecha del proceso de importacion del       ",;	// 	"X6_DESCRIC"	
									"Ultima fecha del proceso de importacion del       ",;	// 	"X6_DSCSPA"
									"Ultima fecha del proceso de importacion del       ",;	// 	"X6_DSCENG"
									"padron de Riesgo de la provincia de San Juan      ",;	//	"X6_DESC2"
									"padron de Riesgo de la provincia de San Juan      ",;	//	"X6_DSCSPA2"
									"padron de Riesgo de la provincia de San Juan      ",;	//	"X6_DSCENG2"  
									"",;													//	"X6_DESC2"
									"",;													//	"X6_DSCSPA2"
									"",;													//	"X6_DSCENG2"  
									"",;									     	//	"X6_CONTEUD"
									"",;											//	"X6_CONTSPA"
									"",;											//	"X6_CONTENG"
									"U",;													//	"X6_PROPRI"
									"" })													//	"X6_PYME"
				EndIf 
				
			
			EndIf

			If ( cAtu == "20" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ CCO - ESTADO VS ING BRUTO                                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								

				nOrden		:= ProxOrdem("CCO") //Buscar el siguiente consecutivo para agregar los campos a la tabla SED
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_TPRENI",10))) 
					aAdd(aSX3Cpos,{"CCO"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_TPRENI",;				// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									1           ,;				// X3_TAMANHO
									0           ,;				// X3_DECIMAL
									"Tp Ret No In",;				// X3_TITULO 
									"Tp Ret No In",;				// X3_TITSPA
									"Tp Ret No In",;				// X3_TITENG 
									"Tpo Ret. No Inscripto",;	// X3_DESCRIC 
									"Tpo Ret. No Inscripto",;	// X3_DESCSPA
									"Tpo Ret. No Inscripto",;	// X3_DESCENG 
									"@!"        	,;				// X3_PICTURE
									'Vazio() .Or. Pertence("1234")',;	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"1=Entrega/Radicación;2=Entrega;3=Radicación;4=No Calcula",; // X3_CBOX
									"1=Entrega/Radicación;2=Entrega;3=Radicación;4=No Calcula",; // X3_CBOXSPA 
									"1=Entrega/Radicación;2=Entrega;3=Radicación;4=No Calcula",; // X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo Retencion para No Inscripto")
					AADD(aHelpPor,"1=Entrega/Radicación")
					AADD(aHelpPor,"2=Entrega")
					AADD(aHelpPor,"3=Radicación")
					AADD(aHelpPor,"4=No Calcula")
					AADD(aHelpSpa,"Tipo Retencion para No Inscripto")
					AADD(aHelpSpa,"1=Entrega/Radicación")
					AADD(aHelpSpa,"2=Entrega")
					AADD(aHelpSpa,"3=Radicación")
					AADD(aHelpSpa,"4=No Calcula")
					AADD(aHelpEng,"Tipo Retencion para No Inscripto")
					AADD(aHelpEng,"1=Entrega/Radicación")
					AADD(aHelpEng,"2=Entrega")
					AADD(aHelpEng,"3=Radicación")
					AADD(aHelpEng,"4=No Calcula")
					PutSX1Help("P"+"CCO_TPRENI", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  
			ElseIf ( cAtu == "21" ) //01 - Creacion de los campos A1_RG3572, A2_RG3572
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campo nuevo en SA1								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				nOrden		:= ProxOrdem("SA1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SED
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				If  !SX3->(dbseek(PADR("A1_RG3572",10))) 
				
					aAdd(aSX3Cpos,{	"SA1" 		,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"A1_RG3572",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									1          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"RG 3572" 	,;					// X3_TITULO 
									"RG 3572" 	,;					// X3_TITSPA
									"RG 3572"	,;		    		// X3_TITENG 
									"Sujeto Vinculado RG 3572",;	// X3_DESCRIC 
									"Sujeto Vinculado RG 3572",;	// X3_DESCSPA
									"Linked subject RG 3572",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									'Pertence("12")',;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									'"2"'	,;						// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"1=Sim;2=Nao",;				// X3_CBOX
									"1=Si;2=No"	,;				// X3_CBOXSPA
									"1=Yes;2=No",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									"3"    	,;					// X3_FOLDER
									"S"} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indica se o cliente está ligado")   
					AADD(aHelpPor,"RG 3572/13") 
					AADD(aHelpPor,"Operações de Mercado Interno.") 
					AADD(aHelpSpa,"Indica si el Cliente es vinculado") 
					AADD(aHelpSpa,"RG 3572/13")
					AADD(aHelpSpa,"Operaciones Mercado Interno.")                      	
					AADD(aHelpEng,"Indicates whether the customer is linked")
					AADD(aHelpEng,"RG 3572/13")      
					AADD(aHelpEng,"Domestic Market Operations.")        
																																		
					PutSX1Help("P"+"A1_RG3572", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif

				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campo nuevo en SA2								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				nOrden		:= ProxOrdem("SA2") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				If  !SX3->(dbseek(PADR("A2_RG3572",10))) 

					aAdd(aSX3Cpos,{	"SA2" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"A2_RG3572",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									1          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"RG 3572" 	,;					// X3_TITULO 
									"RG 3572" 	,;					// X3_TITSPA
									"RG 3572"	,;		    		// X3_TITENG 
									"Sujeto Vinculado RG 3572",;	// X3_DESCRIC 
									"Sujeto Vinculado RG 3572",;	// X3_DESCSPA
									"Linked subject RG 3572",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									'Pertence("12")',;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									'"2"'	,;						// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"1=Sim;2=Nao",;				// X3_CBOX
									"1=Si;2=No"	,;				// X3_CBOXSPA
									"1=Yes;2=No",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									"3"    	,;					// X3_FOLDER
									"S"} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indica se o provedor está ligado")   
					AADD(aHelpPor,"RG 3572/13") 
					AADD(aHelpPor,"Operações de Mercado Interno.") 
					AADD(aHelpSpa,"Indica si el Proveedor es vinculado") 
					AADD(aHelpSpa,"RG 3572/13")
					AADD(aHelpSpa,"Operaciones Mercado Interno.")                      	
					AADD(aHelpEng,"Indicates whether the provider is linked")
					AADD(aHelpEng,"RG 3572/13")      
					AADD(aHelpEng,"Domestic Market Operations.")        
																																		
					PutSX1Help("P"+"A2_RG3572", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
				
			Endif //Fin
			If ( cAtu == "22" )
				dbSelectArea("SX6")
            	SX6->(dbSetOrder(1))
            	If !SX6->(dbSeek(xFilial("SX6")+"MV_IBIMPOR"))
	            	aAdd(aSX6Cpos,{ "",;				//	"X6_FIL"
					"MV_IBIMPOR",;					//	"X6_VAR"
					"C"		,;						//	"X6_TIPO"
					"Codigo de la TES utilizada para Importaciones para",;// 	"X6_DESCRIC"
					"Codigo de la TES utilizada para Importaciones para",;// 	"X6_DSCSPA"
					"Codigo de la TES utilizada para Importaciones para",;// 	"X6_DSCENG"
					"el cálculo de Mínimos de Ingresos Brutos",;							// 	"X6_DESC1"
					"el cálcuco de Mínimos de Ingresos Brutos",;							// 	"X6_DSCSPA1"
					"el cálculo de Mínimos de Ingresos Brutos",;							// 	"X6_DSCENG1"
					"",;							//	"X6_DESC2"
					"",;							//	"X6_DSCSPA2"
					"",;							//	"X6_DSCENG2"
					"",;							//	"X6_CONTEUD"
					"",;							//	"X6_CONTSPA"
					"",;							//	"X6_CONTENG"
					"U",;							//	"X6_PROPRI"
					"" })
				EndIf
			EndIf
			If ( cAtu == "23" )
			
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campos nuevo en SA1								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				nOrden		:= ProxOrdem("SA1") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				If  !SX3->(dbseek(PADR("A1_ADIC5",10))) 

					aAdd(aSX3Cpos,{	"SA1" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"A1_ADIC5",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Dato Operación" 	,;					// X3_TITULO 
									"Dato Operación" 	,;					// X3_TITSPA
									"Dato Operación"	,;		    		// X3_TITENG 
									"Dato Operación",;	// X3_DESCRIC 
									"Dato Operación",;	// X3_DESCSPA
									"Dato Operación",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','"+cTblTOp+"'+M->A1_ADIC5)",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									cTblTOp	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código del tipo de operación.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Código del tipo de operación.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Código del tipo de operación.")
					AADD(aHelpEng,"RG 3668/14")          
																																		
					PutSX1Help("P"+"A1_ADIC5", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
				
				If  !SX3->(dbseek(PADR("A1_ADIC61",10))) 

					aAdd(aSX3Cpos,{	"SA1" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"A1_ADIC61",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Dato ID documento" 	,;					// X3_TITULO 
									"Dato ID documento" 	,;					// X3_TITSPA
									"Dato ID documento"	,;		    		// X3_TITENG 
									"Dato ID documento",;	// X3_DESCRIC 
									"Dato ID documento",;	// X3_DESCSPA
									"Dato ID documento",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','OC'+M->A1_ADIC61)",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									"OC"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código del ID del documento.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Código del ID del documento.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Código del ID del documento.")
					AADD(aHelpEng,"RG 3668/14")      
																																		
					PutSX1Help("P"+"A1_ADIC61", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif 
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
				
				If  !SX3->(dbseek(PADR("A1_ADIC62",10))) 

					aAdd(aSX3Cpos,{	"SA1" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"A1_ADIC62",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									20          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Numero de documento" 	,;					// X3_TITULO 
									"Numero de documento" 	,;					// X3_TITSPA
									"Numero de documento"	,;		    		// X3_TITENG 
									"Numero de documento",;	// X3_DESCRIC 
									"Numero de documento",;	// X3_DESCSPA
									"Numero de documento",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Numero de documento.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Numero de documento.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Numero de documento.")
					AADD(aHelpEng,"RG 3668/14")      
																																		
					PutSX1Help("P"+"A1_ADIC62", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
				
				If  !SX3->(dbseek(PADR("A1_ADIC7",10))) 

					aAdd(aSX3Cpos,{	"SA1" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"A1_ADIC7",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Suscriptor" 	,;					// X3_TITULO 
									"Suscriptor" 	,;					// X3_TITSPA
									"Suscriptor"	,;		    		// X3_TITENG 
									"Suscriptor",;	// X3_DESCRIC 
									"Suscriptor",;	// X3_DESCSPA
									"Suscriptor",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','"+cTblSus+"'+M->A1_ADIC7)",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									cTblSus	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código del suscriptor.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Código del suscriptor.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Código del suscriptor.")
					AADD(aHelpEng,"RG 3668/14")      
																																		
					PutSX1Help("P"+"A1_ADIC7", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
				
				If  !SX3->(dbseek(PADR("A1_DESDE",10))) 

					aAdd(aSX3Cpos,{	"SA1" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"A1_DESDE",;					// X3_CAMPO 
									"D"     	,;					// X3_TIPO 
									8          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Fch. Inicio" 	,;					// X3_TITULO 
									"Fch. Inicio" 	,;					// X3_TITSPA
									"Fch. Inicio"	,;		    		// X3_TITENG 
									"Fecha de inicio",;	// X3_DESCRIC 
									"Fecha de inicio",;	// X3_DESCSPA
									"Fecha de inicio",;	    // X3_DESCENG 
									""       		,;				// X3_PICTURE
									"VldFch()",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha de inicio de vigencia.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Fecha de inicio de vigencia.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Fecha de inicio de vigencia.")
					AADD(aHelpEng,"RG 3668/14")      
																																		
					PutSX1Help("P"+"A1_DESDE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
				
				If  !SX3->(dbseek(PADR("A1_HASTA",10))) 

					aAdd(aSX3Cpos,{	"SA1" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"A1_HASTA",;					// X3_CAMPO 
									"D"     	,;					// X3_TIPO 
									8          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Fch. Final" 	,;					// X3_TITULO 
									"Fch. Final" 	,;					// X3_TITSPA
									"Fch. Final"	,;		    		// X3_TITENG 
									"Fecha de fin de vigencia",;	// X3_DESCRIC 
									"Fecha de fin de vigencia",;	// X3_DESCSPA
									"Fecha de fin de vigencia",;	    // X3_DESCENG 
									""       		,;				// X3_PICTURE
									"VldFch()",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha de termino de vigencia.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Fecha de termino de vigencia.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Fecha de termino de vigencia.")
					AADD(aHelpEng,"RG 3668/14")      
																																		
					PutSX1Help("P"+"A1_HASTA", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campos nuevo en SF1								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				
				nOrden		:= ProxOrdem("SF1") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
				
				If  !SX3->(dbseek(PADR("F1_ADIC5",10))) 

					aAdd(aSX3Cpos,{	"SF1" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"F1_ADIC5",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Dato Operación" 	,;					// X3_TITULO 
									"Dato Operación" 	,;					// X3_TITSPA
									"Dato Operación"	,;		    		// X3_TITENG 
									"Dato Operación",;	// X3_DESCRIC 
									"Dato Operación",;	// X3_DESCSPA
									"Dato Operación",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','"+cTblTOp+"'+M->F1_ADIC5)",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									cTblTOp	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código del tipo de operación.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Código del tipo de operación.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Código del tipo de operación.")
					AADD(aHelpEng,"RG 3668/14")          
																																		
					PutSX1Help("P"+"F1_ADIC5", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
				
				If  !SX3->(dbseek(PADR("F1_ADIC61",10))) 

					aAdd(aSX3Cpos,{	"SF1" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"F1_ADIC61",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Dato ID documento" 	,;					// X3_TITULO 
									"Dato ID documento" 	,;					// X3_TITSPA
									"Dato ID documento"	,;		    		// X3_TITENG 
									"Dato ID documento",;	// X3_DESCRIC 
									"Dato ID documento",;	// X3_DESCSPA
									"Dato ID documento",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','OC'+M->F1_ADIC61)",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									"OC"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código del ID del documento.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Código del ID del documento.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Código del ID del documento.")
					AADD(aHelpEng,"RG 3668/14")      
																																		
					PutSX1Help("P"+"F1_ADIC61", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0
				
				If  !SX3->(dbseek(PADR("F1_ADIC62",10))) 

					aAdd(aSX3Cpos,{	"SF1" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"F1_ADIC62",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									20          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Numero de documento" 	,;					// X3_TITULO 
									"Numero de documento" 	,;					// X3_TITSPA
									"Numero de documento"	,;		    		// X3_TITENG 
									"Numero de documento",;	// X3_DESCRIC 
									"Numero de documento",;	// X3_DESCSPA
									"Numero de documento",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Numero de documento.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Numero de documento.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Numero de documento.")
					AADD(aHelpEng,"RG 3668/14")      
																																		
					PutSX1Help("P"+"F1_ADIC62", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
				
				If  !SX3->(dbseek(PADR("F1_ADIC7",10))) 

					aAdd(aSX3Cpos,{	"SF1" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"F1_ADIC7",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Suscriptor" 	,;					// X3_TITULO 
									"Suscriptor" 	,;					// X3_TITSPA
									"Suscriptor"	,;		    		// X3_TITENG 
									"Suscriptor",;	// X3_DESCRIC 
									"Suscriptor",;	// X3_DESCSPA
									"Suscriptor",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','"+cTblSus+"'+M->F1_ADIC7)",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									cTblSus	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código del suscriptor.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Código del suscriptor.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Código del suscriptor.")
					AADD(aHelpEng,"RG 3668/14")      
																																		
					PutSX1Help("P"+"F1_ADIC7", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				  ³ Campos nuevo en SF2								                                          	  ³
				  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				*/
				
				nOrden		:= ProxOrdem("SF2") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
				
				If  !SX3->(dbseek(PADR("F2_ADIC5",10))) 

					aAdd(aSX3Cpos,{	"SF2" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"F2_ADIC5",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Dato Operación" 	,;					// X3_TITULO 
									"Dato Operación" 	,;					// X3_TITSPA
									"Dato Operación"	,;		    		// X3_TITENG 
									"Dato Operación",;	// X3_DESCRIC 
									"Dato Operación",;	// X3_DESCSPA
									"Dato Operación",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','"+cTblTOp+"'+M->F2_ADIC5)",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									cTblTOp	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código del tipo de operación.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Código del tipo de operación.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Código del tipo de operación.")
					AADD(aHelpEng,"RG 3668/14")          
																																		
					PutSX1Help("P"+"F2_ADIC5", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
				
				If  !SX3->(dbseek(PADR("F2_ADIC61",10))) 

					aAdd(aSX3Cpos,{	"SF2" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"F2_ADIC61",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Dato ID documento" 	,;					// X3_TITULO 
									"Dato ID documento" 	,;					// X3_TITSPA
									"Dato ID documento"	,;		    		// X3_TITENG 
									"Dato ID documento",;	// X3_DESCRIC 
									"Dato ID documento",;	// X3_DESCSPA
									"Dato ID documento",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','OC'+M->F2_ADIC61)",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									"OC"	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código del ID del documento.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Código del ID del documento.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Código del ID del documento.")
					AADD(aHelpEng,"RG 3668/14")      
																																		
					PutSX1Help("P"+"F2_ADIC61", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0
				
				If  !SX3->(dbseek(PADR("F2_ADIC62",10))) 

					aAdd(aSX3Cpos,{	"SF2" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"F2_ADIC62",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									20          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Numero de documento" 	,;					// X3_TITULO 
									"Numero de documento" 	,;					// X3_TITSPA
									"Numero de documento"	,;		    		// X3_TITENG 
									"Numero de documento",;	// X3_DESCRIC 
									"Numero de documento",;	// X3_DESCSPA
									"Numero de documento",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Numero de documento.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Numero de documento.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Numero de documento.")
					AADD(aHelpEng,"RG 3668/14")      
																																		
					PutSX1Help("P"+"F2_ADIC62", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
				
				If  !SX3->(dbseek(PADR("F2_ADIC7",10))) 

					aAdd(aSX3Cpos,{	"SF2" 		,;				// X3_ARQUIVO
									aOrden[1,2]      ,;			// X3_ORDEM
									"F2_ADIC7",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Suscriptor" 	,;					// X3_TITULO 
									"Suscriptor" 	,;					// X3_TITSPA
									"Suscriptor"	,;		    		// X3_TITENG 
									"Suscriptor",;	// X3_DESCRIC 
									"Suscriptor",;	// X3_DESCSPA
									"Suscriptor",;	    // X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','"+cTblSus+"'+M->F2_ADIC7)",;				// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;						// X3_RELACAO
									cTblSus	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;				// X3_CBOX
									""	,;				// X3_CBOXSPA
									"",;				// X3_CBOXENG
									""     	,;					// X3_PICTVAR
									""     	,;					// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;					// X3_GRPSXG
									""    	,;					// X3_FOLDER
									""} )							// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código del suscriptor.")   
					AADD(aHelpPor,"RG 3668/14")  
					AADD(aHelpSpa,"Código del suscriptor.") 
					AADD(aHelpSpa,"RG 3668/14")                    	
					AADD(aHelpEng,"Código del suscriptor.")
					AADD(aHelpEng,"RG 3668/14")      
																																		
					PutSX1Help("P"+"F2_ADIC7", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++ 	
				Endif
				
				dbSelectArea("SX6")
		       dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RG3668"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",											"X6_DSCSPA",											"X6_DSCENG",											"X6_DESC2",		"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",				"X6_CONTSPA",				"X6_CONTENG",					"X6_PROPRI",	"X6_PYME"
		       	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_RG3668",	"C",		"Clave de catalogo de Tipo de Operaciones",		"Clave de catalogo de Tipo de Operaciones",		"Clave de catalogo de Tipo de Operaciones",		"y Suscriptor",	"y Suscriptor",	"y Suscriptor",	"",				"",				"",				cTblTOp+"|"+cTblSus,		cTblTOp+"|"+cTblSus,		cTblTOp+"|"+cTblSus,			"U",			"S"	})			
				Endif
				
			EndIf
			If ( cAtu == "24" ) //Creacion del parametro MV_CFO3668
				dbSelectArea("SX6")
            	SX6->(dbSetOrder(1))

				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFO3668"))
					aAdd(aSX6Cpos,{ Space( Len( SX6->X6_FIL ) ),;           //	"X6_FIL"
					"MV_CFO3668",;					//	"X6_VAR"
					"C"		,;							//	"X6_TIPO"
					"CFO correspondiente gastos de Hoteles, Bares,",;// 	"X6_DESCRIC"
					"CFO correspondiente gastos de Hoteles, Bares,",;// 	"X6_DSCSPA"
					"CFO correspondiente gastos de Hoteles, Bares,",;// 	"X6_DSCENG"
					"Restaurantes, Gimnasios, etc.",;					// 	"X6_DESC1"
					"Restaurantes, Gimnasios, etc.",;					// 	"X6_DSCSPA1"
					"Restaurantes, Gimnasios, etc.",;					// 	"X6_DSCENG1"
					"",;							//	"X6_DESC2"
					"",;							//	"X6_DSCSPA2"
					"",;							//	"X6_DSCENG2"
					"",;							//	"X6_CONTEUD"
					"",;							//	"X6_CONTSPA"
					"",;							//	"X6_CONTENG"
					"U",;							//	"X6_PROPRI"
					"" })
				EndIf
			EndIf
			
			If ( cAtu == "25" ) 
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))     
				
				If  SX3->(dbSeek("FH_ALIQ"))
					RecLock("SX3",.F.)	
					SX3->X3_TAMANHO:= 6
					SX3->X3_DECIMAL:= 2 
					SX3->X3_PICTURE:= "@E 999.99"
					SX3->X3_VALID:= " Positivo() .and. M->FH_ALIQ<=100.00"
					MsUnLock("SX3") 
					dbCommit()					
												
					//Recrea la tabla SFH
					X31UpdTable("SFH")
					If __GetX31Error()
						Alert(__GetX31Trace())
					Endif	
					If  ASCAN(aSX3Upds,{|x| x[1]=="FH_ALIQ"})== 0
						aAdd(aSX3Upds,{"FH_ALIQ"})  
					Endif
				End If 
			EndIf
			
			If ( cAtu == "26" ) 
								
				dbSelectArea("SX6")
				SX6->(dbSetOrder(1))

				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RG3711"))
					aAdd(aSX6Cpos,{ Space( Len( SX6->X6_FIL ) ),;			//	"X6_FIL"
					"MV_RG3711",;											//	"X6_VAR"
					"C"		,;											//	"X6_TIPO"
					"Código del catálogo de Actividades Declaradas.",;				// 	"X6_DESCRIC"
					"Código del catálogo de Actividades Declaradas.",;				// 	"X6_DSCSPA"
					"Código del catálogo de Actividades Declaradas.",;				// 	"X6_DSCENG"
					"",;													// 	"X6_DESC1"
					"",;													// 	"X6_DSCSPA1"
					"",;													// 	"X6_DSCENG1"
					"",;													//	"X6_DESC2"
					"",;													//	"X6_DSCSPA2"
					"",;													//	"X6_DSCENG2"
					cTblActD,;											//	"X6_CONTEUD"
					cTblActD,;											//	"X6_CONTSPA"
					cTblActD,;											//	"X6_CONTENG"
					"U",;												//	"X6_PROPRI"
					"" })
				EndIf
				
				nOrden		:= ProxOrdem("SB1") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
				dbSelectArea("SX3")
				SX3->(dbSetOrder(2))
				If  !SX3->(dbseek(PADR("B1_ACTDEC",10))) 

					aAdd(aSX3Cpos,{	"SB1" ,;												// X3_ARQUIVO
									aOrden[1,2] ,;										// X3_ORDEM
									"B1_ACTDEC" ,;											// X3_CAMPO 
									"C" ,;												// X3_TIPO 
									6 ,;													// X3_TAMANHO
									0 ,;													// X3_DECIMAL
									"Act. Dec." ,;											// X3_TITULO 
									"Act. Dec." ,;											// X3_TITSPA
									"Act. Dec." ,;		  					 				// X3_TITENG 
									"Actividad Declarada" ,;									// X3_DESCRIC 
									"Actividad Declarada" ,;									// X3_DESCSPA
									"Actividad Declarada" ,;	   								// X3_DESCENG 
									"@!" ,;												// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','"+cTblActD+"'+M->B1_ACTDEC)" ,;		// X3_VALID
									"€€€€€€€€€€€€€€ " ,;										// X3_USADO
									"" ,;												// X3_RELACAO
									cTblActD ,;											// X3_F3
									1 ,;													// X3_NIVEL
									"þA" ,;												// X3_RESERV
									"" ,;												// X3_CHECK
									"" ,;												// X3_TRIGGER
									"" ,;												// X3_PROPRI
									"S" ,;												// X3_BROWSE
									"A" ,;												// X3_VISUAL
									"R" ,;												// X3_CONTEXT
									"" ,;												// X3_OBRIGAT
									"" ,;												// X3_VLDUSER
									"" ,;												// X3_CBOX
									"" ,;												// X3_CBOXSPA
									"" ,;												// X3_CBOXENG
									"" ,;												// X3_PICTVAR
									"" ,;												// X3_WHEN
									"" ,;												// X3_INIBRW
									"" ,;												// X3_GRPSXG
									"2" ,;												// X3_FOLDER
									""} )												// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de Actividad Declarada.")   
					AADD(aHelpPor,"RG 3711/15")  
					AADD(aHelpSpa,"Código de Actividad Declarada.") 
					AADD(aHelpSpa,"RG 3711/15")                    	
					AADD(aHelpEng,"Código de Actividad Declarada.")
					AADD(aHelpEng,"RG 3711/15")          																												
					PutSX1Help("P"+"B1_ACTDEC", aHelpPor,aHelpEng,aHelpSpa)
				EndIf
            Endif
            
        	
  			If ( cAtu == "27" ) 
								
				dbSelectArea("SX6")
				SX6->(dbSetOrder(1))

				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_5314CO"))
					aAdd(aSX6Cpos,{ Space( Len( SX6->X6_FIL ) ),;			//	"X6_FIL"
					"MV_5314CO",;											//	"X6_VAR"
					"C"		,;												//	"X6_TIPO"
					"Se debe informar el consecutivo de número de compr",;	// 	"X6_DESCRIC"
					"Se debe informar el consecutivo de número de compr",;	// 	"X6_DSCSPA"
					"Se debe informar el consecutivo de número de compr",;	// 	"X6_DSCENG"
					"obante",;												// 	"X6_DESC1"
					"obante",;												// 	"X6_DSCSPA1"
					"obante",;												// 	"X6_DSCENG1"
					"",;													//	"X6_DESC2"
					"",;													//	"X6_DSCSPA2"
					"",;													//	"X6_DSCENG2"
					"000001",;												//	"X6_CONTEUD"
					"000001",;												//	"X6_CONTSPA"
					"000001",;												//	"X6_CONTENG"
					"U",;													//	"X6_PROPRI"
					"" })
				EndIf
						
			
				nOrden		:= ProxOrdem("SF1") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
				dbSelectArea("SX3")
				SX3->(dbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_5314CO",10))) 

					aAdd(aSX3Cpos,{	"SF1" ,;										// X3_ARQUIVO
									aOrden[1,2] ,;									// X3_ORDEM
									"F1_5314CO" ,;									// X3_CAMPO 
									"C" ,;												// X3_TIPO 
									6 ,;												// X3_TAMANHO
									0 ,;												// X3_DECIMAL
									"Num Compr   " ,;						   			// X3_TITULO 
									"Num Compr   " ,;									// X3_TITSPA
									"Num Compr   " ,;		  						 	// X3_TITENG 
									"Número de Comprobante" ,;						// X3_DESCRIC 
									"Número de Comprobante" ,;						// X3_DESCSPA
									"Número de Comprobante" ,;	   					// X3_DESCENG 
									"" ,;												// X3_PICTURE
									"" ,;												// X3_VALID
									"€€€€€€€€€€€€€€ " ,;								// X3_USADO
									"" ,;												// X3_RELACAO
									"" ,;											    // X3_F3
									1 ,;												// X3_NIVEL
									"þA" ,;												// X3_RESERV
									"" ,;												// X3_CHECK
									"" ,;												// X3_TRIGGER
									"" ,;												// X3_PROPRI
									"N" ,;												// X3_BROWSE
									"V" ,;												// X3_VISUAL
									"R" ,;												// X3_CONTEXT
									"" ,;												// X3_OBRIGAT
									"" ,;												// X3_VLDUSER
									"" ,;												// X3_CBOX
									"" ,;												// X3_CBOXSPA
									"" ,;												// X3_CBOXENG
									"" ,;												// X3_PICTVAR
									"" ,;												// X3_WHEN
									"" ,;												// X3_INIBRW
									"" ,;												// X3_GRPSXG
									"" ,;												// X3_FOLDER
									""} )												// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Número de Comprobante")   
					AADD(aHelpSpa,"Número de Comprobante")                	
					AADD(aHelpEng,"Número de Comprobante")   																												
					PutSX1Help("P"+"F1_5314CO", aHelpPor,aHelpEng,aHelpSpa)
				EndIf
				
				nOrden		:= ProxOrdem("SF2") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
				dbSelectArea("SX3")
				SX3->(dbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_5314CO",10))) 

					aAdd(aSX3Cpos,{	"SF2" ,;										// X3_ARQUIVO
									aOrden[1,2] ,;									// X3_ORDEM
									"F2_5314CO" ,;									// X3_CAMPO 
									"C" ,;												// X3_TIPO 
									6 ,;												// X3_TAMANHO
									0 ,;												// X3_DECIMAL
									"Num Compr   " ,;	  								// X3_TITULO 
									"Num Compr   " ,;									// X3_TITSPA
									"Num Compr   " ,;		   						 	// X3_TITENG 
									"Número de Comprobante" ,;						// X3_DESCRIC 
									"Número de Comprobante" ,;						// X3_DESCSPA
									"Número de Comprobante" ,;	   					// X3_DESCENG 
									"" ,;												// X3_PICTURE
									"" ,;												// X3_VALID
									"€€€€€€€€€€€€€€ " ,;								// X3_USADO
									"" ,;												// X3_RELACAO
									"" ,;												// X3_F3
									1 ,;												// X3_NIVEL
									"þA" ,;											// X3_RESERV
									"" ,;												// X3_CHECK
									"" ,;												// X3_TRIGGER
									"" ,;												// X3_PROPRI
									"N" ,;												// X3_BROWSE
									"V" ,;												// X3_VISUAL
									"R" ,;												// X3_CONTEXT
									"" ,;												// X3_OBRIGAT
									"" ,;												// X3_VLDUSER
									"" ,;												// X3_CBOX
									"" ,;												// X3_CBOXSPA
									"" ,;												// X3_CBOXENG
									"" ,;												// X3_PICTVAR
									"" ,;												// X3_WHEN
									"" ,;												// X3_INIBRW
									"" ,;												// X3_GRPSXG
									"" ,;												// X3_FOLDER
									""} )												// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Número de Comprobante")   
					AADD(aHelpSpa,"Número de Comprobante")                	
					AADD(aHelpEng,"Número de Comprobante")   																												
					PutSX1Help("P"+"F2_5314CO", aHelpPor,aHelpEng,aHelpSpa)
				EndIf
			EndIf
			If ( cAtu == "28" ) //Creacion del parametro MV_IMPIVAI
				dbSelectArea("SX6")
            	SX6->(dbSetOrder(1))

				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_IMPIVAI"))
					aAdd(aSX6Cpos,{ Space( Len( SX6->X6_FIL ) ),;           //	"X6_FIL"
					"MV_IMPIVAI",;					//	"X6_VAR"
					"C"		,;							//	"X6_TIPO"
					"Impuestos con IVA incluido",;	// 	"X6_DESCRIC"
					"Impuestos con IVA incluido",;	// 	"X6_DSCSPA"
					"Impuestos con IVA incluido",;	// 	"X6_DSCENG"
					"Ej: IVC|IVX",;					// 	"X6_DESC1"
					"Ej: IVC|IVX",;					// 	"X6_DSCSPA1"
					"Ej: IVC|IVX",;					// 	"X6_DSCENG1"
					"",;								//	"X6_DESC2"
					"",;								//	"X6_DSCSPA2"
					"",;								//	"X6_DSCENG2"
					"IVC|",;							//	"X6_CONTEUD"
					"IVC|",;							//	"X6_CONTSPA"
					"IVC|",;							//	"X6_CONTENG"
					"U",;								//	"X6_PROPRI"
					"" })
				EndIf
			EndIf	
			If ( cAtu == "29")
				/*//////////////////////////////////////////////////////////////
				//Adecuación de pregunta SX1->Provincia para el grupo FISA065///
				//////////////////////////////////////////////////////////////*/
				dbSelectArea("SX1")
				dbSetOrder(1)

				If SX1->(DbSeek(PADR("FISA065",Len(SX1->X1_GRUPO))+"03"))
					RecLock("SX1",.F.)
					If  ALLTRIM(SX1->X1_F3)  == "12"
						X1_F3:= "FI065P" // Tamaño del parámetro
						SX1->(MsUnlock())

					EndIf
					RecLock("SX1",.F.)
					If  SX1->X1_TAMANHO  <> 90
						X1_TAMANHO:= 90 // Tamaño del parámetro
						SX1->(MsUnlock())

					EndIf
					
					
				eNDiF
				/*///////////////////////////////////////////////////////////
				//Creación de pregunta Estandar FI065P                  /////
				//////////////////////////////////////////////////////////*/
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("FI065P", Len(SXB->XB_ALIAS))))
					//		 "XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",	"XB_DESCSPA",		"XB_DESCENG",    "XB_CONTEM"
					aAdd(aSXBCpos,{"FI065P",      "1",         "01",        "RE",        "Provincias",    "Provincias",        "Provincias",   "SX5"  })
					aAdd(aSXBCpos,{"FI065P",      "2",         "01",        "01",          ""        ,        ""      ,            ""      ,   "FI065P()"})
					aAdd(aSXBCpos,{"FI065P",      "5",         "01",        "",            ""        ,        ""      ,            ""      ,   "SX5->X5_CHAVE"})
				EndIf

				
			Endif
  			If ( cAtu == "30" ) 
				nOrden		:= ProxOrdem("SF1") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
				dbSelectArea("SX3")
				SX3->(dbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_TCOMP",10))) 

					aAdd(aSX3Cpos,{	"SF1" ,;										// X3_ARQUIVO
									aOrden[1,2] ,;									// X3_ORDEM
									"F1_TCOMP" ,;										// X3_CAMPO 
									"C" ,;												// X3_TIPO 
									3 ,;												// X3_TAMANHO
									0 ,;												// X3_DECIMAL
									"Tip Comprob." ,;				   			// X3_TITULO 
									"Tip Comprob." ,;							// X3_TITSPA
									"Tip Comprob." ,;						 	// X3_TITENG 
									"Tpo. Comprob. RG-3685-14" ,;	 			// X3_DESCRIC 
									"Tpo. Comprob. RG-3685-14" ,;				// X3_DESCSPA
									"Tpo. Comprob. RG-3685-14" ,;	   			// X3_DESCENG 
									"@!" ,;											// X3_PICTURE
									"" ,;												// X3_VALID
									"€€€€€€€€€€€€€€ " ,;								// X3_USADO
									"" ,;												// X3_RELACAO
									"" ,;											    // X3_F3
									1 ,;												// X3_NIVEL
									"þA" ,;											// X3_RESERV
									"" ,;												// X3_CHECK
									"" ,;												// X3_TRIGGER
									"" ,;												// X3_PROPRI
									"S" ,;												// X3_BROWSE
									"A" ,;												// X3_VISUAL
									"R" ,;												// X3_CONTEXT
									"" ,;												// X3_OBRIGAT
									"" ,;												// X3_VLDUSER
									"" ,;												// X3_CBOX
									"" ,;												// X3_CBOXSPA
									"" ,;												// X3_CBOXENG
									"" ,;												// X3_PICTVAR
									"" ,;												// X3_WHEN
									"" ,;												// X3_INIBRW
									"" ,;												// X3_GRPSXG
									"" ,;												// X3_FOLDER
									""} )												// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo Comprobante")
					AADD(aHelpPor,"RG-3685-14")
					AADD(aHelpSpa,"Tipo Comprobante")                	
					AADD(aHelpSpa,"RG-3685-14")
					AADD(aHelpEng,"Tipo Comprobante")   																												
					AADD(aHelpEng,"RG-3685-14")
					PutSX1Help("P"+"F1_TCOMP", aHelpPor,aHelpEng,aHelpSpa)
				EndIf
				
				nOrden		:= ProxOrdem("SF2") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
				dbSelectArea("SX3")
				SX3->(dbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_TCOMP",10))) 

					aAdd(aSX3Cpos,{	"SF2" ,;										// X3_ARQUIVO
									aOrden[1,2] ,;									// X3_ORDEM
									"F2_TCOMP" ,;									// X3_CAMPO 
									"C" ,;												// X3_TIPO 
									3 ,;												// X3_TAMANHO
									0 ,;												// X3_DECIMAL
									"Tip Comprob." ,;	  								// X3_TITULO 
									"Tip Comprob." ,;									// X3_TITSPA
									"Tip Comprob." ,;		   						 	// X3_TITENG 
									"Tpo. Comprob. RG-3685-14" ,;					// X3_DESCRIC 
									"Tpo. Comprob. RG-3685-14" ,;					// X3_DESCSPA
									"Tpo. Comprob. RG-3685-14" ,;					// X3_DESCENG 
									"@!" ,;											// X3_PICTURE
									"" ,;												// X3_VALID
									"€€€€€€€€€€€€€€ " ,;								// X3_USADO
									"" ,;												// X3_RELACAO
									"" ,;												// X3_F3
									1 ,;												// X3_NIVEL
									"þA" ,;											// X3_RESERV
									"" ,;												// X3_CHECK
									"" ,;												// X3_TRIGGER
									"" ,;												// X3_PROPRI
									"S" ,;												// X3_BROWSE
									"A" ,;												// X3_VISUAL
									"R" ,;												// X3_CONTEXT
									"" ,;												// X3_OBRIGAT
									"" ,;												// X3_VLDUSER
									"" ,;												// X3_CBOX
									"" ,;												// X3_CBOXSPA
									"" ,;												// X3_CBOXENG
									"" ,;												// X3_PICTVAR
									"" ,;												// X3_WHEN
									"" ,;												// X3_INIBRW
									"" ,;												// X3_GRPSXG
									"" ,;												// X3_FOLDER
									""} )												// X3_PYME
											
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo Comprobante")
					AADD(aHelpPor,"RG-3685-14")
					AADD(aHelpSpa,"Tipo Comprobante")                	
					AADD(aHelpSpa,"RG-3685-14")
					AADD(aHelpEng,"Tipo Comprobante")
					AADD(aHelpEng,"RG-3685-14")   																												
					PutSX1Help("P"+"F2_TCOMP", aHelpPor,aHelpEng,aHelpSpa)
				EndIf
			EndIf
  			If ( cAtu == "31" )
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If SX3->(dbSeek("FB_CLASSIF"))
					RecLock("SX3",.F.)		
					SX3->X3_VALID	:= 'PERTENCE("123456789")'
					SX3->X3_CBOX		:= "1=Ingressos Brutos;2=Internos;3=IVA;4=Ganancias;5=Municipais;6=Surss;7=Importacao;8=Otras Ret. Provinciales;9=IVA Importaciones"             
					SX3->X3_CBOXSPA	:= "1=Ingresos Brutos;2=Internos;3=IVA;4=Ganancias;5=Municipales;6=Surss;7=Importacion;8=Otras Ret Provinciales;9=IVA Importaciones"             
					SX3->X3_CBOXENG	:= "1=Gross Ticket;2=Internal;3=IVA;4=Usury;5=Municipal;6=Surss;7=Import;8=Other provincial deductions;9=IVA Imports"		
					MsUnLock()
				EndIf
			EndIf
			
			If ( cAtu == "32" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ CCO - ESTADO VS ING BRUTO                                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								

				nOrden		:= ProxOrdem("CCO") //Buscar el siguiente consecutivo para agregar los campos a la tabla SED
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("CCO_TPPENI",10))) 
					aAdd(aSX3Cpos,{"CCO"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_TPPENI",;				// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									1           ,;				// X3_TAMANHO
									0           ,;				// X3_DECIMAL
									"Tp Per No In",;				// X3_TITULO 
									"Tp Per No In",;				// X3_TITSPA
									"Tp Per No In",;				// X3_TITENG 
									"Tpo Perc. No Inscripto",;	// X3_DESCRIC 
									"Tpo Perc. No Inscripto",;	// X3_DESCSPA
									"Tpo Perc. No Inscripto",;	// X3_DESCENG 
									"@!"        	,;				// X3_PICTURE
									'Vazio() .Or. Pertence("1234")',;	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				        // X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"1=Entrega/Radicación;2=Entrega;3=Radicación;4=No Calcula",; // X3_CBOX
									"1=Entrega/Radicación;2=Entrega;3=Radicación;4=No Calcula",; // X3_CBOXSPA 
									"1=Entrega/Radicación;2=Entrega;3=Radicación;4=No Calcula",; // X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo Percepción para No Inscripto")
					AADD(aHelpPor,"1=Entrega/Radicación")
					AADD(aHelpPor,"2=Entrega")
					AADD(aHelpPor,"3=Radicación")
					AADD(aHelpPor,"4=No Calcula")
					AADD(aHelpSpa,"Tipo Percepción para No Inscripto")
					AADD(aHelpSpa,"1=Entrega/Radicación")
					AADD(aHelpSpa,"2=Entrega")
					AADD(aHelpSpa,"3=Radicación")
					AADD(aHelpSpa,"4=No Calcula")
					AADD(aHelpEng,"Tipo Percepción para No Inscripto")
					AADD(aHelpEng,"1=Entrega/Radicación")
					AADD(aHelpEng,"2=Entrega")
					AADD(aHelpEng,"3=Radicación")
					AADD(aHelpEng,"4=No Calcula")
					PutSX1Help("P"+"CCO_TPPENI", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif  
			Endif
			If ( cAtu == "33" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ SFF - configuracion adicional de impuestos                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				//FF_TIPO
				If SX3->(dbSeek("FF_TIPO"))
					RecLock("SX3")
					SX3->X3_CBOXSPA	:= "I=Resp Inscr.;N=Resp No Inscr.;X=Exento;E=Exportacion;F=Cons Final;S=No Incide;M=Monotributarista;V=Multilateral;*=Indeterminado"
					SX3->X3_CBOX		:= "I=Resp Inscr.;N=Resp Nao Inscr.;X=Isento;E=Exportacao;F=Cons Final;S=Nao Sujeito;M=Monotrib.;V=Multilateral;*=Indeterminado"             
					SX3->X3_CBOXENG	:= "I=Resp Enrolled;N=Resp Not Enrolled;X=Exempt;E=Export;F=Final Cons;S=Not Subject;M=Monotax-payer;V=Multilateral;*=Undetermined"		
					MsUnLock()		   
				Endif
											
			Endif
			/*/RG 3726/15 SIRE/*/
 			If ( cAtu == "34" )
 			
 				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Rango inicial de proveedores a consultar")
				aAdd(aHelpEng, "Rango inicial de proveedores a consultar")
				aAdd(aHelpSpa, "Rango inicial de proveedores a consultar")
				PutSX1Help("P"+".FISA8031.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Rango final de proveedores a consultar")
				aAdd(aHelpEng, "Rango final de proveedores a consultar")
				aAdd(aHelpSpa, "Rango final de proveedores a consultar")
				PutSX1Help("P"+".FISA8032.",aHelpPor,aHelpEng,aHelpSpa)	
				
				
				//				"X1_GRUPO",		"X1_ORDEM",	"X1_PERGUNT",				"X1_PERSPA",				"X1_PERENG",				"X1_VARIAVL",		"X1_TIPO",		"X1_TAMANHO",		"X1_DECIMAL",		"X1_PRESEL",		"X1_GSC",		"X1_VALID",				"X1_VAR01",		"X1_DEF01",		"X1_DEFSPA1",		"X1_DEFENG1",		"X1_CNT01",		"X1_VAR02",		"X1_DEF02",		"X1_DEFSPA2",		"X1_DEFENG2",		"X1_CNT02",		"X1_VAR03",		"X1_DEF03",		"X1_DEFSPA3",		"X1_DEFENG3",		"X1_CNT03",		"X1_VAR04",		"X1_DEF04",		"X1_DEFSPA4",		"X1_DEFENG4",		"X1_CNT04",		"X1_VAR05",		"X1_DEF05",		"X1_DEFSPA5",		"X1_DEFENG5",		"X1_CNT05",		"X1_F3",		"X1_PYME",		"X1_GRPSXG",		"X1_HELP",			"X1_PICTURE"
				Aadd(aSX1Cpos,{"FISA803",		"01",			"¿De Proveedor?",			"¿De Proveedor?",			"¿De Proveedor?",			"MV_CH1",			"C",			60,					0,					0,					"G",			"",							"MV_PAR01",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SA2",			"S",			"",					".FISA8031.",		""})
				Aadd(aSX1Cpos,{"FISA803",		"02",			"¿A Proveedor?",			"¿A Proveedor?",			"¿A Proveedor?",			"MV_CH2",			"C",			60,					0,					0,					"G",			"",							"MV_PAR02",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"SA2",			"S",			"",					".FISA8032.",		""})
				
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				
				nOrden		:= ProxOrdem("SEL") 				
				If  !SX3->(dbseek(PADR("EL_SIRECER",10))) 
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  
					aAdd(aSX3Cpos,{	"SEL",;								// X3_ARQUIVO
									aOrden[1,2],;								// X3_ORDEM
									"EL_SIRECER",;							// X3_CAMPO 
									"C",;										// X3_TIPO 
									25,;										// X3_TAMANHO
									0,;											// X3_DECIMAL
									"Cert. SIRE",;							// X3_TITULO 
									"Cert. SIRE",;							// X3_TITSPA
									"Cert. SIRE",;							// X3_TITENG 
									"Número certificado SIRE",;			// X3_DESCRIC 
									"Número certificado SIRE",;			// X3_DESCSPA
									"Número certificado SIRE",;			// X3_DESCENG 
									"@!",;										// X3_PICTURE
									"",;										// X3_VALID
									"€€€€€€€€€€€€€€ "	,;						// X3_USADO
									"",;				    					// X3_RELACAO
									"",;										// X3_F3
									1,;											// X3_NIVEL
									"þA",;										// X3_RESERV
									"",;										// X3_CHECK
									"",;										// X3_TRIGGER
									"S",;										// X3_PROPRI
									"S",;										// X3_BROWSE
									"A",;										// X3_VISUAL
									"R",;										// X3_CONTEXT
									"S",;										// X3_OBRIGAT
									"",;										// X3_VLDUSER
									"",;										// X3_CBOX
									"",;										// X3_CBOXSPA
									"",;										// X3_CBOXENG
									"",;										// X3_PICTVAR
									"",;										// X3_WHEN
									"",;										// X3_INIBRW
									"",;										// X3_GRPSXG
									"1",;										// X3_FOLDER
									""} )										// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Número de certificado del SIRE.") 
					AADD(aHelpSpa,"Número de certificado del SIRE.")                     	
					AADD(aHelpEng,"Número de certificado del SIRE.")       
					                                                                                                                    
					PutSX1Help("P"+"EL_SIRECER", aHelpPor,aHelpEng,aHelpSpa) 	
					nOrden ++
				Endif
				
				nOrden		:= ProxOrdem("SEL") 				
				If  !SX3->(dbseek(PADR("EL_SIRESEG",10))) 
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  
					aAdd(aSX3Cpos,{	"SEL",;								// X3_ARQUIVO
									aOrden[1,2],;								// X3_ORDEM
									"EL_SIRESEG",;							// X3_CAMPO 
									"C",;										// X3_TIPO 
									5,;											// X3_TAMANHO
									0,;											// X3_DECIMAL
									"Cód Seg SIRE",;						// X3_TITULO 
									"Cód Seg SIRE",;						// X3_TITSPA
									"Cód Seg SIRE",;						// X3_TITENG 
									"Código de Seguridad SIRE",;			// X3_DESCRIC 
									"Código de Seguridad SIRE",;			// X3_DESCSPA
									"Código de Seguridad SIRE",;			// X3_DESCENG 
									"@!",;										// X3_PICTURE
									"",;										// X3_VALID
									"€€€€€€€€€€€€€€ "	,;						// X3_USADO
									"",;				    					// X3_RELACAO
									"",;										// X3_F3
									1,;											// X3_NIVEL
									"þA",;										// X3_RESERV
									"",;										// X3_CHECK
									"",;										// X3_TRIGGER
									"S",;										// X3_PROPRI
									"S",;										// X3_BROWSE
									"A",;										// X3_VISUAL
									"R",;										// X3_CONTEXT
									"",;										// X3_OBRIGAT
									"",;										// X3_VLDUSER
									"",;										// X3_CBOX
									"",;										// X3_CBOXSPA
									"",;										// X3_CBOXENG
									"",;										// X3_PICTVAR
									"",;										// X3_WHEN
									"",;										// X3_INIBRW
									"",;										// X3_GRPSXG
									"1",;										// X3_FOLDER
									""} )										// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de seguridad del SIRE.") 
					AADD(aHelpSpa,"Código de seguridad del SIRE.")                     	
					AADD(aHelpEng,"Código de seguridad del SIRE.")       
					                                                                                                                    
					PutSX1Help("P"+"EL_SIRESEG", aHelpPor,aHelpEng,aHelpSpa) 	
					nOrden ++
				Endif
				
				nOrden		:= ProxOrdem("SFE") 				
				If  !SX3->(dbseek(PADR("FE_SIRECER",10))) 
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  
					aAdd(aSX3Cpos,{	"SFE",;								// X3_ARQUIVO
									aOrden[1,2],;								// X3_ORDEM
									"FE_SIRECER",;							// X3_CAMPO 
									"C",;										// X3_TIPO 
									25,;										// X3_TAMANHO
									0,;											// X3_DECIMAL
									"Cert. SIRE",;							// X3_TITULO 
									"Cert. SIRE",;							// X3_TITSPA
									"Cert. SIRE",;							// X3_TITENG 
									"Número certificado SIRE",;			// X3_DESCRIC 
									"Número certificado SIRE",;			// X3_DESCSPA
									"Número certificado SIRE",;			// X3_DESCENG 
									"@!",;										// X3_PICTURE
									"",;										// X3_VALID
									"€€€€€€€€€€€€€€ "	,;						// X3_USADO
									"",;				    					// X3_RELACAO
									"",;										// X3_F3
									1,;											// X3_NIVEL
									"þA",;										// X3_RESERV
									"",;										// X3_CHECK
									"",;										// X3_TRIGGER
									"S",;										// X3_PROPRI
									"S",;										// X3_BROWSE
									"A",;										// X3_VISUAL
									"R",;										// X3_CONTEXT
									"S",;										// X3_OBRIGAT
									"",;										// X3_VLDUSER
									"",;										// X3_CBOX
									"",;										// X3_CBOXSPA
									"",;										// X3_CBOXENG
									"",;										// X3_PICTVAR
									"",;										// X3_WHEN
									"",;										// X3_INIBRW
									"",;										// X3_GRPSXG
									"1",;										// X3_FOLDER
									""} )										// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Número de certificado del SIRE.") 
					AADD(aHelpSpa,"Número de certificado del SIRE.")                     	
					AADD(aHelpEng,"Número de certificado del SIRE.")       
					                                                                                                                    
					PutSX1Help("P"+"FE_SIRECER", aHelpPor,aHelpEng,aHelpSpa) 	
					nOrden ++
				Endif
				
				If  !SX3->(dbseek(PADR("FE_SIRESEG",10))) 
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  
					aAdd(aSX3Cpos,{	"SFE",;								// X3_ARQUIVO
									aOrden[1,2],;								// X3_ORDEM
									"FE_SIRESEG",;							// X3_CAMPO 
									"C",;										// X3_TIPO 
									5,;											// X3_TAMANHO
									0,;											// X3_DECIMAL
									"Cód Seg SIRE",;						// X3_TITULO 
									"Cód Seg SIRE",;						// X3_TITSPA
									"Cód Seg SIRE",;						// X3_TITENG 
									"Código de Seguridad SIRE",;			// X3_DESCRIC 
									"Código de Seguridad SIRE",;			// X3_DESCSPA
									"Código de Seguridad SIRE",;			// X3_DESCENG 
									"@!",;										// X3_PICTURE
									"",;										// X3_VALID
									"€€€€€€€€€€€€€€ "	,;						// X3_USADO
									"",;				    					// X3_RELACAO
									"",;										// X3_F3
									1,;											// X3_NIVEL
									"þA",;										// X3_RESERV
									"",;										// X3_CHECK
									"",;										// X3_TRIGGER
									"S",;										// X3_PROPRI
									"S",;										// X3_BROWSE
									"A",;										// X3_VISUAL
									"R",;										// X3_CONTEXT
									"",;										// X3_OBRIGAT
									"",;										// X3_VLDUSER
									"",;										// X3_CBOX
									"",;										// X3_CBOXSPA
									"",;										// X3_CBOXENG
									"",;										// X3_PICTVAR
									"",;										// X3_WHEN
									"",;										// X3_INIBRW
									"",;										// X3_GRPSXG
									"1",;										// X3_FOLDER
									""} )										// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de seguridad del SIRE.") 
					AADD(aHelpSpa,"Código de seguridad del SIRE.")                     	
					AADD(aHelpEng,"Código de seguridad del SIRE.")       
					                                                                                                                    
					PutSX1Help("P"+"FE_SIRESEG", aHelpPor,aHelpEng,aHelpSpa) 	
					nOrden ++
				Endif
 			EndIf 
			If ( cAtu == "35" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ SFF - configuracion adicional de impuestos                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				//FF_REDBASE
				If SX3->(dbSeek("FF_REDBASE"))
					RecLock("SX3")
					SX3->X3_VALID		:= "IIf(FindFunction('A994VdRBase'),A994VdRBase(),.F.)"
					MsUnLock()		   
				Endif
											
			Endif
			If ( cAtu == "36" )
			
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))			
			
				If SX3->(dbSeek("CCO_CPERNC"))
					RecLock("SX3",.F.)	
						SX3->X3_VALID	:= 'Pertence ("1234567890")' 
						SX3->X3_CBOX    := "#fBoxCPERNC('P')"
						SX3->X3_CBOXSPA    := "#fBoxCPERNC('E')"
						SX3->X3_CBOXENG    := "#fBoxCPERNC('I')"
					MsUnLock()
				End If 
			
			EndIf      
			
			If ( cAtu == "37" )
			
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))	    
				                                 
				If  SX3->(dbSeek("A1_TIPO"))
					RecLock("SX3",.F.)	
						SX3->X3_VALID	:= "pertence('INXEFSM')" 
						SX3->X3_CBOX    := "I=Resp.Inscrito;N=Resp.Nao Inscrito;X=Isento;E=Exportacao;F=Cons.Final;S=Nao Sujeito;M=Monotributarista"
						SX3->X3_CBOXSPA := "I=Resp.Inscripto;N=Resp.No Inscripto;X=Exento;E=Deudores del Exterior;F=Cons.Final;S=No Sujeto;M=Monotributista"
						SX3->X3_CBOXENG := "I=Inscript Resp.;N=Inscript no Resp.;X=Exempt;E=Exportation;F=Final Cons.;S=No Affected;M=Monotributista"
					MsUnLock()
				Endif	  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))	    
				
				If  SX3->(dbSeek("A2_TIPO"))
					RecLock("SX3",.F.)	
						SX3->X3_VALID	:= "Pertence('INXESM')" 
						SX3->X3_CBOX    := "I=Resp.Insc.;N=Resp.nao Insc.;X=Isento;E=Fornecedor do Exterior;S=Nao Sujeito;M=Monotributarista"
						SX3->X3_CBOXSPA := "I=Resp.Inscripto;N=Resp.No Inscripto;X=Exento;E=Proveedor del Exterior;S=No Sujeto;M=Monotributista"
						SX3->X3_CBOXENG := "I=Inscript Responsible;N=Not Inscript Responsible;X=Exempt;E=Foreign Supplier;S=No Affected;M=Monotributista"
					MsUnLock()
				Endif	   
			Endif
			
			If ( cAtu == "38" ) //Creacion del parametro MV_IMPIVAI
				dbSelectArea("SX6")
            	SX6->(dbSetOrder(1))

				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RG99401"))
					aAdd(aSX6Cpos,{ Space( Len( SX6->X6_FIL ) ),;           //	"X6_FIL"
					"MV_RG99401",;					//	"X6_VAR"
					"N"		,;							//	"X6_TIPO"
					"Número Presentación (Valores entre 0 y 9)",;	// 	"X6_DESCRIC"
					"Número Presentación (Valores entre 0 y 9)",;	// 	"X6_DSCSPA"
					"Número Presentación (Valores entre 0 y 9)",;	// 	"X6_DSCENG"
					"",;					// 	"X6_DESC1"
					"",;					// 	"X6_DSCSPA1"
					"",;					// 	"X6_DSCENG1"
					"",;								//	"X6_DESC2"
					"",;								//	"X6_DSCSPA2"
					"",;								//	"X6_DSCENG2"
					"",;							//	"X6_CONTEUD"
					"",;							//	"X6_CONTSPA"
					"",;							//	"X6_CONTENG"
					"U",;								//	"X6_PROPRI"
					"" })
				EndIf
			EndIf	   
			
			If ( cAtu == "39" )
			
				nOrden		:= ProxOrdem("CCO") 				
				If  !SX3->(dbseek(PADR("CCO_PCLIAG",10))) 
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  
					aAdd(aSX3Cpos,{	"CCO",;								// X3_ARQUIVO
									aOrden[1,2],;								// X3_ORDEM
									"CCO_PCLIAG",;							// X3_CAMPO 
									"C",;										// X3_TIPO 
									1,;											// X3_TAMANHO
									0,;											// X3_DECIMAL
									"Perc. Client",;							// X3_TITULO 
									"Perc. Client",;							// X3_TITSPA
									"Perc. Client",;							// X3_TITENG 
									"Perc. Clientes entre Ag.",;			// X3_DESCRIC 
									"Perc. Clientes entre Ag.",;			// X3_DESCSPA
									"Perc. Clientes entre Ag.",;			// X3_DESCENG 
									"@!",;										// X3_PICTURE
									'Pertence("SN")',;						// X3_VALID
									"€€€€€€€€€€€€€€ "	,;						// X3_USADO
									"",;				    					// X3_RELACAO
									"",;										// X3_F3
									1,;											// X3_NIVEL
									"þA",;										// X3_RESERV
									"",;										// X3_CHECK
									"",;										// X3_TRIGGER
									"S",;										// X3_PROPRI
									"S",;										// X3_BROWSE
									"A",;										// X3_VISUAL
									"R",;										// X3_CONTEXT
									"N",;										// X3_OBRIGAT
									"",;										// X3_VLDUSER
									"S=Si;N=No",;								// X3_CBOX
									"S=Si;N=No",;								// X3_CBOXSPA
									"S=Si;N=No",;								// X3_CBOXENG
									"",;										// X3_PICTVAR
									"",;										// X3_WHEN
									"",;										// X3_INIBRW
									"",;										// X3_GRPSXG
									"1",;										// X3_FOLDER
									""} )										// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Percepción a clientes entre agentes.") 
					AADD(aHelpSpa,"Percepción a clientes entre agentes.")                     	
					AADD(aHelpEng,"Percepción a clientes entre agentes.")       
					                                                                                                                    
					PutSX1Help("P"+"CCO_PCLIAG", aHelpPor,aHelpEng,aHelpSpa) 	
					nOrden ++
				Endif
				
				If  !SX3->(dbseek(PADR("CCO_PPROAG",10))) 
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  
					aAdd(aSX3Cpos,{	"CCO",;								// X3_ARQUIVO
									aOrden[1,2],;								// X3_ORDEM
									"CCO_PPROAG",;							// X3_CAMPO 
									"C",;										// X3_TIPO 
									1,;											// X3_TAMANHO
									0,;											// X3_DECIMAL
									"Perc. Prov.",;							// X3_TITULO 
									"Perc. Prov.",;							// X3_TITSPA
									"Perc. Prov.",;							// X3_TITENG 
									"Perc. Prov. entre Ag.",;				// X3_DESCRIC 
									"Perc. Prov. entre Ag.",;				// X3_DESCSPA
									"Perc. Prov. entre Ag.",;				// X3_DESCENG 
									"@!",;										// X3_PICTURE
									'Pertence("SN")',;						// X3_VALID
									"€€€€€€€€€€€€€€ "	,;						// X3_USADO
									"",;				    					// X3_RELACAO
									"",;										// X3_F3
									1,;											// X3_NIVEL
									"þA",;										// X3_RESERV
									"",;										// X3_CHECK
									"",;										// X3_TRIGGER
									"S",;										// X3_PROPRI
									"S",;										// X3_BROWSE
									"A",;										// X3_VISUAL
									"R",;										// X3_CONTEXT
									"N",;										// X3_OBRIGAT
									"",;										// X3_VLDUSER
									"S=Si;N=No",;								// X3_CBOX
									"S=Si;N=No",;								// X3_CBOXSPA
									"S=Si;N=No",;								// X3_CBOXENG
									"",;										// X3_PICTVAR
									"",;										// X3_WHEN
									"",;										// X3_INIBRW
									"",;										// X3_GRPSXG
									"1",;										// X3_FOLDER
									""} )										// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Percepción de proveedores entre agentes.") 
					AADD(aHelpSpa,"Percepción de proveedores entre agentes.")                     	
					AADD(aHelpEng,"Percepción de proveedores entre agentes.")       
					                                                                                                                    
					PutSX1Help("P"+"CCO_PPROAG", aHelpPor,aHelpEng,aHelpSpa) 	
					nOrden ++
				Endif
				
				If  !SX3->(dbseek(PADR("CCO_RPROAG",10))) 
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  
					aAdd(aSX3Cpos,{	"CCO",;								// X3_ARQUIVO
									aOrden[1,2],;								// X3_ORDEM
									"CCO_RPROAG",;							// X3_CAMPO 
									"C",;										// X3_TIPO 
									1,;											// X3_TAMANHO
									0,;											// X3_DECIMAL
									"Ret. Prov.",;							// X3_TITULO 
									"Ret. Prov.",;							// X3_TITSPA
									"Ret. Prov.",;							// X3_TITENG 
									"Ret. Prov. entre agentes",;				// X3_DESCRIC 
									"Ret. Prov. entre agentes",;				// X3_DESCSPA
									"Ret. Prov. entre agentes",;				// X3_DESCENG 
									"@!",;										// X3_PICTURE
									'Pertence("SN")',;						// X3_VALID
									"€€€€€€€€€€€€€€ "	,;						// X3_USADO
									"",;				    					// X3_RELACAO
									"",;										// X3_F3
									1,;											// X3_NIVEL
									"þA",;										// X3_RESERV
									"",;										// X3_CHECK
									"",;										// X3_TRIGGER
									"S",;										// X3_PROPRI
									"S",;										// X3_BROWSE
									"A",;										// X3_VISUAL
									"R",;										// X3_CONTEXT
									"N",;										// X3_OBRIGAT
									"",;										// X3_VLDUSER
									"S=Si;N=No",;								// X3_CBOX
									"S=Si;N=No",;								// X3_CBOXSPA
									"S=Si;N=No",;								// X3_CBOXENG
									"",;										// X3_PICTVAR
									"",;										// X3_WHEN
									"",;										// X3_INIBRW
									"",;										// X3_GRPSXG
									"1",;										// X3_FOLDER
									""} )										// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Retención a proveedores entre agentes.") 
					AADD(aHelpSpa,"Retención a proveedores entre agentes.")                     	
					AADD(aHelpEng,"Retención a proveedores entre agentes.")       
					                                                                                                                    
					PutSX1Help("P"+"CCO_RPROAG", aHelpPor,aHelpEng,aHelpSpa) 	
					nOrden ++
				Endif
				
			EndIf
			If ( cAtu == "40" )
			
				dbSelectArea("SX3")
				dbSetOrder(2)
				If dbSeek("A1_SITUACA")
					RecLock("SX3",.F.) 
						SX3->X3_CBOX     := "1=Normal;2=Risco;3=Monotributista;4=Facturas Apócrifas"
						SX3->X3_CBOXSPA  := "1=Normal;2=Riesgo;3=Monotributista;4=Facturas Apócrifas"  
						SX3->X3_CBOXENG  := "1=Regular;2=Risk;3=Single-tax;4=Facturas Apócrifas"    
						SX3->X3_VALID := "Pertence('1234')"
					MsUnLock()
				EndIf
				
				If dbSeek("A2_SITUACA")
					RecLock("SX3",.F.) 
						SX3->X3_CBOX     := "1=Normal;2=Risco;3=Monotributista;4=Facturas Apócrifas"
						SX3->X3_CBOXSPA  := "1=Normal;2=Riesgo;3=Monotributista;4=Facturas Apócrifas"  
						SX3->X3_CBOXENG  := "1=Regular;2=Risk;3=Single-tax;4=Facturas Apócrifas"
						SX3->X3_VALID := "Pertence('1234')"
					MsUnLock()
				EndIf
				
				aHelpPor:= {"Seleccionar Clientes, Proveedores"," o Ambos."}
				aHelpEng:= {"Seleccionar Clientes, Proveedores"," o Ambos."}
				aHelpSpa:= {"Seleccionar Clientes, Proveedores"," o Ambos."}
				PutSX1Help("P"+".FISA8061.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor:= {"Fecha de Inicio de Vigencia."}
				aHelpEng:= {"Fecha de Inicio de Vigencia."}
				aHelpSpa:= {"Fecha de Inicio de Vigencia."}
				PutSX1Help("P"+".FISA8062.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor:= {"Seleccionar el padrón a procesar."}
				aHelpEng:= {"Seleccionar el padrón a procesar."}
				aHelpSpa:= {"Seleccionar el padrón a procesar."}
				PutSX1Help("P"+".FISA8063.",aHelpPor,aHelpEng,aHelpSpa)
				
				//			"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"
				// 			   Grupo 		Ordem Pergunta Portugues  	Pergunta Espanhol   Pergunta Ingles		Variavel 	Tipo Tamanho	Decimal Presel  GSC		Valid		    Var01			Def01 		       DefSPA1  				DefEng1			Cnt01	Var02	Def02		    DefSpa2 	   DefEng2 	    Cnt02	Var03	Def03		  DefSpa3 		DefEng3 	  Cnt03 Var04 	Def04 		   DefSpa4 		  DefEng4 		 Cnt04	Var05	Def05	DefSpa5	DefEng5	Cnt05	XF3 	cPyme  cGrpSxg 	CHelp	       cPicture
				Aadd(aSX1Cpos,{"FISA806",	"01","¿Contribuyente?", "¿Contribuyente?",  "¿Contribuyente?",    "MV_CH1",  "C", 1,       0,      0,      "C",    "",            "MV_PAR01",  "1=Proveedores", "1=Proveedores",      "1=Proveedores", "",    "",    "2=Clientes", "2=Clientes", "2=Clientes",  "",    "",   "3=Ambos",  "3=Ambos",  "3=Ambos",   "",   "",       "",          "",             "",           "",   "",   "",    "",        "",        "",    "",    "",   "",        ".FISA8061.", ""})
				Aadd(aSX1Cpos,{"FISA806",	"02","¿Fecha Vigencia?","¿Fecha Vigencia?", "¿Fecha Vigencia?",   "MV_CH2",  "D", 8,       0,      0,      "G",    "",            "MV_PAR02",  "",              "",                   "",       			"",    "",    "",           "",           "",            "",    "",   "",         "",         "",          "",   "",       "",          "",             "",           "",   "",   "",    "",        "",        "",    "",    "",   "",        ".FISA8062.", ""})
				Aadd(aSX1Cpos,{"FISA806",	"03","¿Archivo Padrón?","¿Archivo Padrón?", "¿Archivo Padrón?",   "MV_CH3",  "C", 60,      0,      0,      "C",    "FGetDir806()","MV_PAR03",  " ",             "",                   "",       			"",    "",    "",           "",           "",            "",    "",   "",         "",         "",          "",   "",       "",          "",             "",           "",   "",   "",    "",        "",        "",    "",    "",   "",        ".FISA8063.", ""})
			EndIf
			If ( cAtu == "41" )		
			
				DBSELECTAREA("SX6")
				dbSetOrder(1)
				If SX6->(dbSeek(xFilial("SX6")+"MV_CODPF"))
					cCodPf:= SuperGetmv( "MV_CODPF" )					
				Else
					If !ValParamCod(@cCodPf)
						Return
					EndIf
					aAdd(aSX6Cpos,{xFilial("SX6"),;							//	"X6_FIL"
									"MV_CODPF",;								//	"X6_VAR"
									"C"		,;									//	"X6_TIPO"	
									"Codigo Punto de Facturacion",;	// 	"X6_DESCRIC"	
									"Codigo Punto de Facturacion",;	// 	"X6_DSCSPA"
									"Codigo Punto de Facturacion",;	// 	"X6_DSCENG"
									"",;										//	"X6_DESC2"
									"",;										//	"X6_DSCSPA2"
									"",;										//	"X6_DSCENG2"  
									"",;										//	"X6_DESC2"
									"",;										//	"X6_DSCSPA2"
									"",;										//	"X6_DSCENG2"  
									cCodPf,;									//	"X6_CONTEUD"
									cCodPf,;									//	"X6_CONTSPA"
									cCodPf,;									//	"X6_CONTENG"
									"U",;										//	"X6_PROPRI"
									"" })										//	"X6_PYME"
		
				Endif
				
				dbSelectArea("SX5")
		       dbSetOrder(1)	
				IF !dbSeek(xFilial("SX5")+"00"+cCodPf)
					aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }
					DbSelectArea("SX5")
					SX5->(DbSetOrder(1))
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cCodPf, "Cod Punto Venta", "Cod Punto Venta", "Cod Punto Venta" })
						aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cCodPf, "L", "0000/", "0000/", "0000/"})
												
					Begin Transaction
						For nI := 1 To Len(aSX5)
							RecLock("SX5",.T.)
							Replace X5_FILIAL		With aSX5[nI][1]
							Replace X5_TABELA		With aSX5[nI][2]
							Replace X5_CHAVE 		With aSX5[nI][3]
							Replace X5_DESCSPA 	With aSX5[nI][4]
							Replace X5_DESCENG 	With aSX5[nI][5]
							Replace X5_DESCRI		With aSX5[nI][6]
						MsUnLock()
						Next
					End Transaction
				EndIf
			EndIf
			If cAtu == "42" //RG 2854-11 - IVA - Régimen General Retenciones – Compensaciones, SUSS e Ingresos Brutos.
				//CCO_TPCALC
				nOrden	:= ProxOrdem("CCO") //Buscar el siguiente consecutivo para agregar los campos a la tabla CCO //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CCO_TPCALC",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"CCO",;						// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"CCO_TPCALC",;				// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Tip Cal Ret",;				// X3_TITULO
									"Tip Cal Ret",;				// X3_TITSPA
									"Tip Cal Ret",; 			    // X3_TITENG
									"Tipo Cálculo Retenciones.",;// X3_DESCRIC
									"Tipo Cálculo Retenciones.",;// X3_DESCSPA
									"Tipo Cálculo Retenciones.",;// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"Vazio() .Or. Pertence('12')",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"1=Por cuota;2=Por total",;	// X3_CBOX
									"1=Por cuota;2=Por total",;	// X3_CBOXSPA
									"1=Por cuota;2=Por total",;	// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo de calculo de Retenciones.")
					AADD(aHelpSpa,"Tipo de calculo de Retenciones.")
					AADD(aHelpEng,"Tipo de calculo de Retenciones.")
					
					PutSX1Help("P"+"CCO_TPCALC", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
			EndIf
			If cAtu == "43"
				
				nOrden	:= ProxOrdem("SA1") //Buscar el siguiente consecutivo para agregar los campos a la tabla CCO //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A1_PADRBA",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SA1",;						// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"A1_PADRBA",;				// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Pad. ARBA",;				// X3_TITULO
									"Pad. ARBA",;				// X3_TITSPA
									"Pad. ARBA",; 			    // X3_TITENG
									"Padrón ARBA",;// X3_DESCRIC
									"Padrón ARBA",;// X3_DESCSPA
									"Padrón ARBA",;// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"Vazio() .Or. Pertence('SN')",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S"	,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"S=Si;N=No",;					// X3_CBOX
									"S=Si;N=No",;					// X3_CBOXSPA
									"S=Si;N=No",;					// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Actualiza Padrón Prov. BA DN 38/11")
					AADD(aHelpSpa,"Actualiza Padrón Prov. BA DN 38/11")
					AADD(aHelpEng,"Actualiza Padrón Prov. BA DN 38/11")
					
					PutSX1Help("P"+"A1_PADRBA", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				nOrden	:= ProxOrdem("SA2") //Buscar el siguiente consecutivo para agregar los campos a la tabla CCO //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_PADRBA",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
					aAdd(aSX3Cpos,{"SA2",;						// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"A2_PADRBA",;				// X3_CAMPO
									"C"			,;					// X3_TIPO
									1			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Pad. ARBA",;				// X3_TITULO
									"Pad. ARBA",;				// X3_TITSPA
									"Pad. ARBA",; 			    // X3_TITENG
									"Padrón ARBA",;// X3_DESCRIC
									"Padrón ARBA",;// X3_DESCSPA
									"Padrón ARBA",;// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"Vazio() .Or. Pertence('SN')",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S"	,;							// X3_BROWSE
									""	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									"S=Si;N=No",;					// X3_CBOX
									"S=Si;N=No",;					// X3_CBOXSPA
									"S=Si;N=No",;					// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Actualiza Padrón Prov. BA DN 38/11")
					AADD(aHelpSpa,"Actualiza Padrón Prov. BA DN 38/11")
					AADD(aHelpEng,"Actualiza Padrón Prov. BA DN 38/11")
					
					PutSX1Help("P"+"A2_PADRBA", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
			EndIf
			
			If cAtu == "44"
			
				SX3->(dbSelectArea("SX3"))
				SX3->(dbSetOrder(2))
				If SX3->(dbSeek("FH_SITUACA"))
					RecLock("SX3",.F.) 
						SX3->X3_CBOX     := "1=Normal;2=Risco;3=Monotributista;4=Embargo;5=Regímenes Especiales"
						SX3->X3_CBOXSPA  := "1=Normal;2=Risco;3=Monotributista;4=Embargo;5=Regímenes Especiales"  
						SX3->X3_CBOXENG  := "1=Normal;2=Risco;3=Monotributista;4=Embargo;5=Regímenes Especiales"    
						SX3->X3_VALID := 'Pertence("12345")'
					MsUnLock()
				EndIf
				
			EndIf
			
			If cAtu == "45"
				aHelpPor:= {"Seleccionar Sucursales."}
				aHelpEng:= {"Seleccionar Sucursales."}
				aHelpSpa:= {"Seleccionar Sucursales."}
				PutSX1Help("P"+".FISA0656.",aHelpPor,aHelpEng,aHelpSpa)
				
				//			"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"
				// 			   Grupo 		Ordem Pergunta Portugues  			Pergunta Espanhol   			Pergunta Ingles					Variavel 	Tipo Tamanho	Decimal Presel  GSC		Valid		    Var01			Def01 	DefSPA1  DefEng1	Cnt01	Var02	Def02	 DefSpa2 DefEng2 	Cnt02	Var03	Def03	DefSpa3 	DefEng3 	Cnt03 Var04 	Def04 		   DefSpa4 		  DefEng4 		 Cnt04	Var05	Def05	DefSpa5	DefEng5	Cnt05	XF3 	cPyme  cGrpSxg 	CHelp	       cPicture
				Aadd(aSX1Cpos,{"FISA065",	"06","¿Selecciona Sucursales?", "¿Selecciona Sucursales?",  "¿Selecciona Sucursales?",    "MV_CH0",  "N", 		1,       0,      1,      "C",    "",      "MV_PAR06",  "1=Sí", "1=Sí",  "1=Sí", 	"",    "",    "2=No", "2=No", "2=No",  "",    	"",   "",  "",  		"",   		"",   "",       "",          "",             "",           "",   "",   "",    "",        "",        "",    "",    "",   "",        ".FISA0656.", ""})
			EndIf
			
		Case cPaisLoc == "PER"	
			
			If ( cAtu == "01" )   
			
		   		//CAMPOS SA2 - PROVEEDORES			
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos nuevo en Proveedores (SA2): A2_NOMEPAT, A2_NOMEMAT y A2_NOMEPES                    	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
				
				//A2_NOMEPAT  
				nOrden		:= ProxOrdem("SA2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA2
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_NOMEPAT",10))) 
					aAdd(aSX3Cpos,{	"SA2"      ,;					// X3_ARQUIVO
									aOrden[1,2]      ,;				// X3_ORDEM
									"A2_NOMEPAT",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									20          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Nome paterno",;				// X3_TITULO 
									"Apellido pat" 	,;				// X3_TITSPA
									"Apellido pat"	,; 			    // X3_TITENG 
									"Nome paterno             ",;	// X3_DESCRIC 
									"Apellido paterno         ",;	// X3_DESCSPA
									"Apellido paterno         ",;	// X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									""           ,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									"" 	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"R"	,;							// X3_VISUAL
									"A"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;							// X3_CBOX
									"",;							// X3_CBOXSPA
									"",;							// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									"1"    	,;						// X3_FOLDER
									""} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indica el Apellido Paterno.          ") 
					AADD(aHelpSpa,"Indica el Apellido Paterno.          ")                     	
					AADD(aHelpEng,"Indica el Apellido Paterno.          ")       
					                                                                                                                    
					PutSX1Help("P"+"A2_NOMEPAT", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif	 
				
				//A2_NOMEMAT  
				nOrden		:= ProxOrdem("SA2") 
				aOrden[2,1] := Alltrim(Str(nOrden))
				aOrden[2,2] := RetAsc(aOrden[2,1],2,.T.)  //100 -> A0 
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_NOMEMAT",10))) 
					aAdd(aSX3Cpos,{	"SA2"      ,;					// X3_ARQUIVO
									aOrden[2,2]  ,;					// X3_ORDEM
									"A2_NOMEMAT",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									20          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Nome materno",;				// X3_TITULO 
									"Apellido mat" 	,;				// X3_TITSPA
									"Apellido mat"	,; 			    // X3_TITENG 
									"Nome materno             ",;	// X3_DESCRIC 
									"Apellido materno         ",;	// X3_DESCSPA
									"Apellido materno         ",;	// X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									""           ,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									"" 	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"R"	,;							// X3_VISUAL
									"A"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;							// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"1" ,;							// X3_FOLDER
									""} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indica el Apellido Materno.          ") 
					AADD(aHelpSpa,"Indica el Apellido Materno.          ")                     	
					AADD(aHelpEng,"Indica el Apellido Materno.          ")       
					                                                                                                                    
					PutSX1Help("P"+"A2_NOMEMAT", aHelpPor,aHelpEng,aHelpSpa) 	    
				Endif
				
				//A2_NOMEPES 
				nOrden      := ProxOrdem("SA2")
				aOrden[3,1] := Alltrim(Str(nOrden))
				aOrden[3,2] := RetAsc(aOrden[3,1],2,.T.)  //100 -> A0
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_NOMEPES",10))) 
					aAdd(aSX3Cpos,{	"SA2"      ,;					// X3_ARQUIVO
									aOrden[3,2],;					// X3_ORDEM
									"A2_NOMEPES",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									20          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Nome pessoa",;					// X3_TITULO 
									"Nombre Pers." ,;				// X3_TITSPA
									"Nombre Pers.",;  		    	// X3_TITENG 
									"Nome pessoa fis.",;			// X3_DESCRIC 
									"Nombre Pers.Fis.",;			// X3_DESCSPA
									"Nombre Pers.Fis.",;			// X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									""           ,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									"" 	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"R"	,;							// X3_VISUAL
									"A"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;							// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"1" ,;							// X3_FOLDER
									""} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indica el Nombre de la persona.      ") 
					AADD(aHelpSpa,"Indica el Nombre de la persona.      ")                     	
					AADD(aHelpEng,"Indica el Nombre de la persona.      ")       
					                                                                                                                    
					PutSX1Help("P"+"A2_NOMEPES", aHelpPor,aHelpEng,aHelpSpa)    
				Endif
				
				
				
				//CAMPOS SA1 - CLIENTES	  
				aOrden      := {{0,""},{0,""},{0,""}}
	            nOrden      := 0   
	            		 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos nuevo en Clientes (SA1): A1_NOMEPAT, A1_NOMEMAT y A1_NOMEPES                    	      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
			   
				//A2_NOMEPAT     
				nOrden		:= ProxOrdem("SA1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A1_NOMEPAT",10))) 
				
					aAdd(aSX3Cpos,{	"SA1"      ,;					// X3_ARQUIVO
									aOrden[1,2]      ,;					// X3_ORDEM
									"A1_NOMEPAT",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									20          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Nome paterno",;				// X3_TITULO 
									"Apellido pat" 	,;				// X3_TITSPA
									"Apellido pat"	,; 			    // X3_TITENG 
									"Nome paterno             ",;	// X3_DESCRIC 
									"Apellido paterno         ",;	// X3_DESCSPA
									"Apellido paterno         ",;	// X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									""           ,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									"" 	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"R"	,;							// X3_VISUAL
									"A"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;							// X3_CBOX
									"",;							// X3_CBOXSPA
									"",;							// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									"1"    	,;						// X3_FOLDER
									""} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indica el Apellido Paterno.          ") 
					AADD(aHelpSpa,"Indica el Apellido Paterno.          ")                     	
					AADD(aHelpEng,"Indica el Apellido Paterno.          ")       
					                                                                                                                    
					PutSX1Help("P"+"A1_NOMEPAT", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
					     
				
				//A2_NOMEMAT
				nOrden       := ProxOrdem("SA1")
				aOrden[2,1] := Alltrim(Str(nOrden))
				aOrden[2,2] := RetAsc(aOrden[2,1],2,.T.)  //100 -> A0      
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A1_NOMEMAT",10))) 
					aAdd(aSX3Cpos,{	"SA1"      ,;					// X3_ARQUIVO
									aOrden[2,2]  ,;					// X3_ORDEM
									"A1_NOMEMAT",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									20          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Nome materno",;				// X3_TITULO 
									"Apellido mat" 	,;				// X3_TITSPA
									"Apellido mat"	,; 			    // X3_TITENG 
									"Nome materno             ",;	// X3_DESCRIC 
									"Apellido materno         ",;	// X3_DESCSPA
									"Apellido materno         ",;	// X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									""           ,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									"" 	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"R"	,;							// X3_VISUAL
									"A"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;							// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"1" ,;							// X3_FOLDER
									""} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indica el Apellido Materno.          ") 
					AADD(aHelpSpa,"Indica el Apellido Materno.          ")                     	
					AADD(aHelpEng,"Indica el Apellido Materno.          ")       
					                                                                                                                    
					PutSX1Help("P"+"A1_NOMEMAT", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				//A2_NOMEPES
				nOrden		 := ProxOrdem("SA1")
				aOrden[3,1] := Alltrim(Str(nOrden))
				aOrden[3,2] := RetAsc(aOrden[3,1],2,.T.)  //100 -> A0    

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A1_NOMEPES",10))) 
					aAdd(aSX3Cpos,{	"SA1"      ,;					// X3_ARQUIVO
									aOrden[3,2],;					// X3_ORDEM
									"A1_NOMEPES",;					// X3_CAMPO 
									"C"     	,;					// X3_TIPO 
									20          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Nome pessoa",;					// X3_TITULO 
									"Nombre Pers." ,;				// X3_TITSPA
									"Nombre Pers.",;  		    	// X3_TITENG 
									"Nome pessoa fis.",;			// X3_DESCRIC 
									"Nombre Pers.Fis.",;			// X3_DESCSPA
									"Nombre Pers.Fis.",;			// X3_DESCENG 
									"@!"       		,;				// X3_PICTURE
									""           ,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									"" 	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"R"	,;							// X3_VISUAL
									"A"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;							// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"1" ,;							// X3_FOLDER
									""} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indica el Nombre de la persona.      ") 
					AADD(aHelpSpa,"Indica el Nombre de la persona.      ")                     	
					AADD(aHelpEng,"Indica el Nombre de la persona.      ")       
					                                                                                                                    
					PutSX1Help("P"+"A1_NOMEPES", aHelpPor,aHelpEng,aHelpSpa)    
				Endif
						
			
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grupo de Preguntas FISA066				                                             	  	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				aHelpPor:= {"Indica el año del ejercicio para la ",;
							"Declaración Anual." }
				aHelpEng:= {"Indica el año del ejercicio para la ",;
							"Declaración Anual." }
				aHelpSpa:= {"Indica el año del ejercicio para la ",;
							"Declaración Anual." }
				PutSX1Help("P"+".FISA0661.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor:= {"Directorio destino donde se deben grabar ",;
							"los archivos" }
				aHelpEng:=  {"Directorio destino donde se deben grabar ",;
							"los archivos" }
				aHelpSpa:=  {"Directorio destino donde se deben grabar ",;
							"los archivos" }
				PutSX1Help("P"+".FISA0662.",aHelpPor,aHelpEng,aHelpSpa)
						
				/*aHelpPor:= {"Selecciona las sucursales deseadas. Si ",; 
							"NO, solo afectara a la sucursal         ",;
							"corriente."}   							
				aHelpEng:= {"Selecciona las sucursales deseadas. Si ",; 
							"NO, solo afectara a la sucursal         ",;
							"corriente."}  
				aHelpSpa:= {"Selecciona las sucursales deseadas. Si ",; 
							"NO, solo afectara a la sucursal         ",;
							"corriente."} 
				PutSX1Help("P"+".FISA0663.",aHelpPor,aHelpEng,aHelpSpa)  */

				
				//		      "X1_GRUPO", "X1_ORDEM","X1_PERGUNT",     "X1_PERSPA",                 "X1_PERENG",          "X1_VARIAVL", "X1_TIPO", "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL","X1_GSC", "X1_VALID",          "X1_VAR01",      "X1_DEF01",  "X1_DEFSPA1", "X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"
				// 			  Grupo 	   Ordem Pergunta Portugues    Pergunta Espanhol            Pergunta Ingles		  Variavel 	    Tipo       Tamanho   	 Decimal       Presel       GSC		 Valid		          Var01			   Def01 		DefSPA1  	  DefEng1		Cnt01	Var02	Def02		 DefSpa2 	  DefEng2 	   Cnt02	Var03	Def03		  DefSpa3 		DefEng3 	  Cnt03 Var04 	Def04 		   DefSpa4 		  DefEng4 		 Cnt04	Var05	Def05	DefSpa5	DefEng5	Cnt05	XF3 	cPyme  cGrpSxg 	  CHelp   	        cPicture
				Aadd(aSX1Cpos,{"FISA066", "01", "¿Ano ?",              "¿Ano ?" ,                  "¿Ano ?",             "MV_CH1",     "N",       4,            0,            0,          "G",     "(MV_PAR01 > 2005)", "MV_PAR01",      ""			,""			  ,""			,""		,""		,""			 ,""		  ,""		   ,""		,""		,""			  ,""	  		,""			  ,""	,""		,""			   ,""			  ,""			 ,"" 	,""		,""		,""		,""		,""		,""		,""		,""		, ".FISA0661."		,""})
				Aadd(aSX1Cpos,{"FISA066", "02", "Diretorio ?",         "¿Directorio ?" ,           "Directory ?",        "MV_CH2",  	"C",       60,           0,            0,          "G",     "",                  "MV_PAR02",      ""			,""			  ,""			,""		,""		,""			 ,""		  ,""		   ,""		,""		,""			  ,""	  		,""			  ,""	,""		,""			   ,""			  ,""			 ,""	,""		,""		,""		,""		,""		,""		,""		,""		, ".FISA0662."		,""})
				//Aadd(aSX1Cpos,{"FISA066", "03", "Seleciona filiais ?", "¿Selecciona sucursales ?", "Select branches ? ", "MV_CH3",     "N",       1,            0,            0,          "C",     "",                  "MV_PAR03",      "Sim"		,"Si"		  ,"Yes"		,""		,""		,"Nao"		 ,"No"		  ,"No"		   ,""		,""		,""			  ,""	  		,""			  ,""	,""		,""			   ,""			  ,""			 ,""	,""		,""		,""		,""		,""		,""	    ,""		,""		, ".FISA0663."		,""})					
				
			End If	
	
		Case cPaisLoc == "COL"
				
			If ( cAtu == "01" ) 
				
				//CAMPOS SA2 - PROVEEDORES			
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campo nuevo en Proveedores (SA2): A2_TASARFT                                             	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
				
				//A2_TASARFT  
				nOrden		:= ProxOrdem("SA2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA2
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))  
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_TASARFT",10))) 
					aAdd(aSX3Cpos,{	"SA2"      ,;					// X3_ARQUIVO
									aOrden[1,2]      ,;				// X3_ORDEM
									"A2_TASARFT",;					// X3_CAMPO 
									"N"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									3          ,;					// X3_DECIMAL
									"% Base Cal",;			    	// X3_TITULO 
									"% Base Cal" 	,;				// X3_TITSPA
									"% Base Cal"	,; 			    // X3_TITENG 
									"% Base de caculo         ",;	// X3_DESCRIC 
									"% Base de caculo         ",;	// X3_DESCSPA
									"% Base de caculo         ",;	// X3_DESCENG 
									"@E 9.999"       	,;			// X3_PICTURE
									"POSITIVO() .AND. (M->A2_TASARFT >= 0.000 .AND.  M->A2_TASARFT <= 1.000)  " ,;		    	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									"" 	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"R"	,;							// X3_VISUAL
									"A"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;							// X3_CBOXENG
									""  ,;					     	// X3_PICTVAR
									""  ,;						    // X3_WHEN
									""	,;						    // X3_INIBRW
									""  ,;						    // X3_GRPSXG
									"1" ,;						    // X3_FOLDER
									""} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indicar el % Base de cáculo para retención en la fuente (debe ser positivo y comprendido entre 0.000 y 1.000).") 
					AADD(aHelpSpa,"Indicar el % Base de cáculo para retención en la fuente (debe ser positivo y comprendido entre 0.000 y 1.000).")                       	
					AADD(aHelpEng,"Indicar el % Base de cáculo para retención en la fuente (debe ser positivo y comprendido entre 0.000 y 1.000).")          
					                                                                                                                    
					PutSX1Help("P"+"A2_TASARFT", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
			
				//F1_TASARFT  
				nOrden		:= ProxOrdem("SF1") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)   
				
				SX3->(dbselectarea("SX3"))  
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_TASARFT",10))) 
					aAdd(aSX3Cpos,{	"SF1"      ,;					// X3_ARQUIVO
									aOrden[1,2]      ,;				// X3_ORDEM
									"F1_TASARFT",;					// X3_CAMPO 
									"N"     	,;					// X3_TIPO 
									5          ,;					// X3_TAMANHO
									3          ,;					// X3_DECIMAL
									"% Base Cal",;			    	// X3_TITULO 
									"% Base Cal" 	,;				// X3_TITSPA
									"% Base Cal"	,; 			    // X3_TITENG 
									"% Base de caculo         ",;	// X3_DESCRIC 
									"% Base de caculo         ",;	// X3_DESCSPA
									"% Base de caculo         ",;	// X3_DESCENG 
									"@E 9.999"   		,;			// X3_PICTURE
									"POSITIVO() .AND. (M->F1_TASARFT >= 0.000 .AND.  M->F1_TASARFT <= 1.000)  ",;// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									"" 	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"U" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"R"	,;							// X3_VISUAL
									"A"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									""  ,;							// X3_CBOX
									""  ,;							// X3_CBOXSPA
									""  ,;							// X3_CBOXENG
									""  ,;					     	// X3_PICTVAR
									""  ,;						    // X3_WHEN
									""	,;						    // X3_INIBRW
									""  ,;						    // X3_GRPSXG
									"1" ,;						    // X3_FOLDER
									""} )							// X3_PYME
												
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indicar el % Base de cáculo para retención en la fuente (debe ser positivo y comprendido entre 0.000 y 1.000).")  
					AADD(aHelpSpa,"Indicar el % Base de cáculo para retención en la fuente (debe ser positivo y comprendido entre 0.000 y 1.000).")                     	
					AADD(aHelpEng,"Indicar el % Base de cáculo para retención en la fuente (debe ser positivo y comprendido entre 0.000 y 1.000).")        
					                                                                                                                    
					PutSX1Help("P"+"F1_TASARFT", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se agrega nuevo parámetro MV_VALUVT				                                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DBSELECTAREA("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(xFilial("SX6")+"MV_VALUVT"))
					aAdd(aSX6Cpos,{xFilial("SX6"),;							//	"X6_FIL"
									"MV_VALUVT",;								//	"X6_VAR"
									"N"		,;									//	"X6_TIPO"	
									"Valor del UVT en pesos colombianos",;	// 	"X6_DESCRIC"	
									"Valor del UVT en pesos colombianos",;	// 	"X6_DSCSPA"
									"Valor del UVT en pesos colombianos",;	// 	"X6_DSCENG"
									"",;										//	"X6_DESC2"
									"",;										//	"X6_DSCSPA2"
									"",;										//	"X6_DSCENG2"  
									"",;										//	"X6_DESC2"
									"",;										//	"X6_DSCSPA2"
									"",;										//	"X6_DSCENG2"  
									"26841",;									//	"X6_CONTEUD"
									"26841",;									//	"X6_CONTSPA"
									"26841",;									//	"X6_CONTENG"
									"U",;										//	"X6_PROPRI"
									"" })										//	"X6_PYME"
		
				Endif
			Endif
			
			If (cAtu == "02")
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tabla SFF- Excepciones Fiscales ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				nOrden		:= ProxOrdem("SFF") //Buscar el siguiente consecutivo para agregar el campo a la tabla SFF
				aOrden[1,2] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,2],2,.T.)  	// 100 -> A0
				//ÚÄÄÄÄÄÄÄÄ¿
				//³ CAMPOS ³
				//ÀÄÄÄÄÄÄÄÄÙ
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ FF_VALUVT ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
				
				SX3->(dbselectarea("SX3"))  
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("FF_VALUVT",10))) 
					aAdd(aSX3Cpos,{	"SFF"						,;	// X3_ARQUIVO
									aOrden[1,2]					,;	// X3_ORDEM
									"FF_VALUVT"					,;	// X3_CAMPO 
									"N"     						,;	// X3_TIPO 
									16          					,;	// X3_TAMANHO
									2          					,;	// X3_DECIMAL
									"De en UVT's"					,;	// X3_TITULO 
									"De en UVT's"					,;	// X3_TITSPA
									"De en UVT's"					,;	// X3_TITENG 
									"De en UVT's"					,;	// X3_DESCRIC 
									"De en UVT's"					,;	// X3_DESCSPA
									"De en UVT's"					,;	// X3_DESCENG 
									"@E 9,999,999,999,999.99"	,;	// X3_PICTURE
									"" 								,;	// X3_VALID
									"€€€€€€€€€€€€€€ "				,;	// X3_USADO
									""		,;							// X3_RELACAO
									""		,;							// X3_F3
									1		,;							// X3_NIVEL
									"„€"	,;							// X3_RESERV
									""		,;							// X3_CHECK
									""		,;							// X3_TRIGGER
									"U"		,;							// X3_PROPRI
									"N"		,;							// X3_BROWSE
									"A"		,;							// X3_VISUAL
									"R"		,;							// X3_CONTEXT
									""		,;							// X3_OBRIGAT
									""		,;							// X3_VLDUSER
									""		,;							// X3_CBOX
									""		,;							// X3_CBOXSPA
									""		,;							// X3_CBOXENG
									""		,;							// X3_PICTVAR
									""		,;							// X3_WHEN
									""		,;							// X3_INIBRW
									""		,;							// X3_GRPSXG
									""		,;							// X3_FOLDER
									""} )								// X3_PYME
															
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor del límite inicial en UVT's") 
					AADD(aHelpSpa,"Valor del límite inicial en UVT's")                       	
					AADD(aHelpEng,"Valor del límite inicial en UVT's")          
					                                                                                                                    
					PutSX1Help("P"+"FF_VALUVT", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ PREGUNTAS ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
				
				dbSelectArea("SX1")
				SX1->(dbSetOrder(1)) 
				If SX1->(dbSeek("MATA994"))
					While !SX1->(EOF()) .AND. Alltrim(SX1->X1_GRUPO) == "MATA994"
						SX1->(RecLock("SX1",.F.))
						SX1->(dbDelete())
						SX1->(MsUnlock())
						SX1->(dbSkip())
					EndDo
				EndIf

				//	"X1_GRUPO",	"X1_ORDEM",		"X1_PERGUNT",	"X1_PERSPA",			"X1_PERENG",		"X1_VARIAVL",	"X1_TIPO",	"X1_TAMANHO",	"X1_DECIMAL",	"X1_PRESEL",	"X1_GSC",	"X1_VALID",	"X1_VAR01",	"X1_DEF01",	"X1_DEFSPA1",	"X1_DEFENG1",	"X1_CNT01",	"X1_VAR02",	"X1_DEF02",	"X1_DEFSPA2",	"X1_DEFENG2",	"X1_CNT02",	"X1_VAR03",	"X1_DEF03",	"X1_DEFSPA3",	"X1_DEFENG3",	"X1_CNT03",	"X1_VAR04",	"X1_DEF04",	"X1_DEFSPA4",	"X1_DEFENG4",	"X1_CNT04",	"X1_VAR05",	"X1_DEF05",	"X1_DEFSPA5",	"X1_DEFENG5",	"X1_CNT05",	"X1_F3",	"X1_PYME",	"X1_GRPSXG",	"X1_HELP",	"X1_PICTURE"
				//	Grupo			Ordem Pergunta	Portugues		Pergunta Espanhol		Pergunta Ingles	Variavel		Tipo		Tamanho		Decimal		Presel			GSC			Valid			Var01			Def01			DefSPA1		DefEng1		Cnt01			Var02			Def02			DefSpa2		DefEng2		Cnt02			Var03			Def03			DefSpa3		DefEng3		Cnt03			Var04			Def04			DefSpa4 		DefEng4 		Cnt04			Var05			Def05			DefSpa5		DefEng5		Cnt05			XF3			cPyme		cGrpSxg		CHelp		cPicture
				Aadd(aSX1Cpos,{"MATA994",	"01",	"¿Del Impuesto?",			"¿Del Impuesto?",			"¿Del Impuesto?",			"MV_CH1",	"C",	5,	0,	1,	"G",	"",	"MV_PAR01",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"13",	"",	"",	"Código de impuesto inicial.",	""})
				Aadd(aSX1Cpos,{"MATA994",	"02",	"¿Al Impuesto?",			"¿Al Impuesto?",			"¿Al Impuesto?",			"MV_CH2",	"C",	5,	0,	1,	"G",	"NaoVazio()",	"MV_PAR02",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"13",	"",	"",	"Código de impuesto final.",	""})
				Aadd(aSX1Cpos,{"MATA994",	"03",	"¿Tipo Cód. Fiscal?",	"¿Tipo Cód. Fiscal?",	"¿Tipo Cód. Fiscal?",	"MV_CH3",	"C",	1,	0,	1,	"C",	"NaoVazio()",	"MV_PAR03",	"Compras",	"Compras",	"Compras",	"",	"",	"Ventas",	"Ventas",	"Ventas",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",		"",	"",	"Seleccione el tipo de Código fiscal, si aplica para Compras o aplica para Ventas.",	""})
							
			EndIf
			
			
			If ( cAtu == "03" ) 
			
			//Tabla CWE - Códigos Fiscales Entrada
				SX2->(dbselectarea("SX2"))
				SX2->(DbSetOrder(1))
				If  !SX2->(dbseek("CWE"))
			       
					aadd(aSX2Cpos,{"CWE",;								//"X2_CHAVE"
									"",;									//"X2_PATH"
									"CWE",;         						//"X2_ARQUIVO"
									"CODIGO FISCAL ENTRADA",;			//"X2_NOME"
									"CODIGO FISCAL ENTRADA",;			//"X2_NOMESPA"
									"CODIGO FISCAL ENTRADA",;			//"X2_NOMEENG"
									"",;									//"X2_ROTINA"
									"C",;									//"X2_MODO"
									0,;										//"X2_DELET"
									"",;									//"X2_TTS"
									"",;			                   //"X2_UNICO"
									"S",;									//"X2_PYME"
									"E",;									//"X2_MODOEMP
									"E"})									//"X2_MODOUN"
																		
									
					aadd(aSiXCpos,{"CWE",;								//"INDICE"
						   			"1",;									//"ORDEM"
						   			"CWE_FILIAL+CWE_COFIEN",;			//"CHAVE"
						   			"Filial + Cod Fis Entrada",;			//"DESCRICAO"
						   			"Filial + Cod Fis Entrada",;			//"DESCSPA"
						   			"Filial + Cod Fis Entrada",;			//"DESCENG"
						   			"U",;									//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"N"})									//"SHOWPESQ"
					
						   			
				EndIf
				
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CWE_FILIAL",10)))
		
						AADD( aSX3Cpos, {  'CWE'														, ; //X3_ARQUIVO
									'01'																	, ; //X3_ORDEM
									'CWE_FILIAL'															, ; //X3_CAMPO
									'C'																		, ; //X3_TIPO
									10																		, ; //X3_TAMANHO
									0																		, ; //X3_DECIMAL
									'Filial'																, ; //X3_TITULO
									'Sucursal'																, ; //X3_TITSPA
									'Branch'																, ; //X3_TITENG
									'Filial do Sistema'													, ; //X3_DESCRIC
									'Sucursal'																, ; //X3_DESCSPA
									'Branch of the System'												, ; //X3_DESCENG
									'@!'																	, ; //X3_PICTURE
									''																		, ; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
									''																		, ; //X3_RELACAO
									''																		, ; //X3_F3
									1																		, ; //X3_NIVEL
									Chr(254) + Chr(192)													, ; //X3_RESERV
									''																		, ; //X3_CHECK
									''																		, ; //X3_TRIGGER
									'U'																		, ; //X3_PROPRI
									'N'																		, ; //X3_BROWSE
									''																		, ; //X3_VISUAL
									''																		, ; //X3_CONTEXT
									''																		, ; //X3_OBRIGAT
									''																		, ; //X3_VLDUSER
									''																		, ; //X3_CBOX
									''																		, ; //X3_CBOXSPA
									''																		, ; //X3_CBOXENG
									''																		, ; //X3_PICTVAR
									''																		, ; //X3_WHEN
									''																		, ; //X3_INIBRW
									'033'																	, ; //X3_GRPSXG
									''																		, ; //X3_FOLDER
									''																		} ) //X3_PYME
									
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Informe el Código de la Sucursal")
					AADD(aHelpSpa,"Informe el Código de la Sucursal")
					AADD(aHelpEng,"Informe el Código de la Sucursal")

					PutSX1Help("P"+"CWE_FILIAL", aHelpPor,aHelpEng,aHelpSpa)
					
				EndIf
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CWE_COFIEN",10)))
		
						AADD( aSX3Cpos, { 'CWE'														   , ; //X3_ARQUIVO
									'02'																	, ; //X3_ORDEM
									'CWE_COFIEN'															, ; //X3_CAMPO
									'C'																		, ; //X3_TIPO
									5																		, ; //X3_TAMANHO
									0																		, ; //X3_DECIMAL
									'Cod.Fis.Ent.'														, ; //X3_TITULO
									'Cod.Fis.Ent.'														, ; //X3_TITSPA
									'Cod.Fis.Ent.'														, ; //X3_TITENG
									'Codigo Fiscal Entrada'												, ; //X3_DESCRIC
									'Codigo Fiscal Entrada'												, ; //X3_DESCSPA
									'Codigo Fiscal Entrada'												, ; //X3_DESCENG
									''																		, ; //X3_PICTURE
									'NaoVazio().and.ExistCpo("SX5","13"+M->CWE_COFIEN).AND.ExistChav("CWE")'	, ; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
									''																		, ; //X3_RELACAO
									'13'																	, ; //X3_F3
									0																		, ; //X3_NIVEL
									Chr(254) + Chr(192)													, ; //X3_RESERV
									''																		, ; //X3_CHECK
									'S'																		, ; //X3_TRIGGER
									'U'																		, ; //X3_PROPRI
									'S'																		, ; //X3_BROWSE
									'A'																		, ; //X3_VISUAL
									'R'																		, ; //X3_CONTEXT
									'€'																		, ; //X3_OBRIGAT
									''																		, ; //X3_VLDUSER
									''																		, ; //X3_CBOX
									''																		, ; //X3_CBOXSPA
									''																		, ; //X3_CBOXENG
									''																		, ; //X3_PICTVAR
									''																		, ; //X3_WHEN
									''																		, ; //X3_INIBRW
									''																	   , ; //X3_GRPSXG
									''																		, ; //X3_FOLDER
									''																		} ) //X3_PYME
									
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código Fiscal de Entrada que se ")
					AADD(aHelpPor,"utilizará para el Certificado de")
					AADD(aHelpPor," Retención en el impuesto FUENTE")
					aHelpSpa  := ACLONE(aHelpPor)
					aHelpEng	:= ACLONE(aHelpPor)
					
					PutSX1Help("P"+"CWE_COFIEN", aHelpPor,aHelpEng,aHelpSpa)
					
				EndIf
				
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CWE_DESCRI",10)))
		
						AADD( aSX3Cpos, { 'CWE'														   , ; //X3_ARQUIVO
									'03'																	, ; //X3_ORDEM
									'CWE_DESCRI'															, ; //X3_CAMPO
									'C'																		, ; //X3_TIPO
									60																		, ; //X3_TAMANHO
									0																		, ; //X3_DECIMAL
									'Descripcion'															, ; //X3_TITULO
									'Descripcion'															, ; //X3_TITSPA
									'Descripcion'															, ; //X3_TITENG
									'Descripcion'															, ; //X3_DESCRIC
									'Descripcion'															, ; //X3_DESCSPA
									'Descripcion'															, ; //X3_DESCENG
									'@!'																	, ; //X3_PICTURE
									''																		, ; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
									'IF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+ "13" +CWE->CWE_COFIEN,"X5DESCRI()"),"")', ; //X3_RELACAO
									''																		, ; //X3_F3
									0																		, ; //X3_NIVEL
									Chr(254) + Chr(192)														, ; //X3_RESERV
									''																		, ; //X3_CHECK
									''																		, ; //X3_TRIGGER
									'U'																		, ; //X3_PROPRI
									'N'																		, ; //X3_BROWSE
									'V'																		, ; //X3_VISUAL
									'V'																		, ; //X3_CONTEXT
									''																		, ; //X3_OBRIGAT
									''																		, ; //X3_VLDUSER
									''																		, ; //X3_CBOX
									''																		, ; //X3_CBOXSPA
									''																		, ; //X3_CBOXENG
									''																		, ; //X3_PICTVAR
									''																		, ; //X3_WHEN
									''																		, ; //X3_INIBRW
									''																	   , ; //X3_GRPSXG
									''																		, ; //X3_FOLDER
									''																		} ) //X3_PYME
									
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Descripción del Código Fiscal ")
					AADD(aHelpSpa,"Descripción del Código Fiscal ")
					AADD(aHelpEng,"Descripción del Código Fiscal ")
					
					PutSX1Help("P"+"CWE_DESCRI", aHelpPor,aHelpEng,aHelpSpa)
					
				EndIf				
				
				
				
				
				//Tabla CWF - Códigos Fiscales Salida
				SX2->(dbselectarea("SX2"))
				SX2->(DbSetOrder(1))
				If  !SX2->(dbseek("CWF"))
			       
					aadd(aSX2Cpos,{"CWF",;								//"X2_CHAVE"
									"",;									//"X2_PATH"
									"CWF",;         						//"X2_ARQUIVO"
									"CODIGO FISCAL SALIDA",;				//"X2_NOME"
									"CODIGO FISCAL SALIDA",;				//"X2_NOMESPA"
									"CODIGO FISCAL SALIDA",;				//"X2_NOMEENG"
									"",;									//"X2_ROTINA"
									"C",;									//"X2_MODO"
									0,;										//"X2_DELET"
									"",;									//"X2_TTS"
									"",;			                   //"X2_UNICO"
									"S",;									//"X2_PYME"
									"E",;									//"X2_MODOEMP
									"E"})									//"X2_MODOUN"
																		
									
					aadd(aSiXCpos,{"CWF",;								//"INDICE"
						   			"1",;									//"ORDEM"
						   			"CWF_FILIAL+CWF_COFIEN+CWF_COFISA",;//"CHAVE"
						   			"Filial+Cod Fis Ent+Cod Fis Sal",;			//"DESCRICAO"
						   			"Filial+Cod Fis Ent+Cod Fis Sal",;				//"DESCSPA"
						   			"Filial+Cod Fis Ent+Cod Fis Sal",;				//"DESCENG"
						   			"U",;									//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"N"})									//"SHOWPESQ"
					
						   			
				EndIf
				
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CWF_FILIAL",10)))
		
						AADD( aSX3Cpos, {  'CWF'														, ; //X3_ARQUIVO
									'01'																	, ; //X3_ORDEM
									'CWF_FILIAL'															, ; //X3_CAMPO
									'C'																		, ; //X3_TIPO
									10																		, ; //X3_TAMANHO
									0																		, ; //X3_DECIMAL
									'Filial'																, ; //X3_TITULO
									'Sucursal'																, ; //X3_TITSPA
									'Branch'																, ; //X3_TITENG
									'Filial do Sistema'													, ; //X3_DESCRIC
									'Sucursal'																, ; //X3_DESCSPA
									'Branch of the System'												, ; //X3_DESCENG
									'@!'																	, ; //X3_PICTURE
									''																		, ; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)			, ; //X3_USADO
									''																		, ; //X3_RELACAO
									''																		, ; //X3_F3
									1																		, ; //X3_NIVEL
									Chr(254) + Chr(192)													, ; //X3_RESERV
									''																		, ; //X3_CHECK
									''																		, ; //X3_TRIGGER
									'U'																		, ; //X3_PROPRI
									'N'																		, ; //X3_BROWSE
									''																		, ; //X3_VISUAL
									''																		, ; //X3_CONTEXT
									''																		, ; //X3_OBRIGAT
									''																		, ; //X3_VLDUSER
									''																		, ; //X3_CBOX
									''																		, ; //X3_CBOXSPA
									''																		, ; //X3_CBOXENG
									''																		, ; //X3_PICTVAR
									''																		, ; //X3_WHEN
									''																		, ; //X3_INIBRW
									'033'																	, ; //X3_GRPSXG
									''																		, ; //X3_FOLDER
									''																		} ) //X3_PYME
									
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Informe el Código de la Sucursal")
					AADD(aHelpSpa,"Informe el Código de la Sucursal")
					AADD(aHelpEng,"Informe el Código de la Sucursal")

					PutSX1Help("P"+"CWF_FILIAL", aHelpPor,aHelpEng,aHelpSpa)
					
				EndIf
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CWF_COFIEN",10)))
		
						AADD( aSX3Cpos, { 'CWF'														   , ; //X3_ARQUIVO
									'02'																	, ; //X3_ORDEM
									'CWF_COFIEN'															, ; //X3_CAMPO
									'C'																		, ; //X3_TIPO
									5																		, ; //X3_TAMANHO
									0																		, ; //X3_DECIMAL
									'Cod.Fis.Ent.'														, ; //X3_TITULO
									'Cod.Fis.Ent.'														, ; //X3_TITSPA
									'Cod.Fis.Ent.'														, ; //X3_TITENG
									'Codigo Fiscal Entrada'												, ; //X3_DESCRIC
									'Codigo Fiscal Entrada'												, ; //X3_DESCSPA
									'Codigo Fiscal Entrada'												, ; //X3_DESCENG
									''																		, ; //X3_PICTURE
									'NaoVazio().and.ExistCpo("SX5","13"+M->CWE_COFIEN).AND.ExistChav("CWE")'	, ; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
									''																		, ; //X3_RELACAO
									'13'																	, ; //X3_F3
									0																		, ; //X3_NIVEL
									Chr(254) + Chr(192)													, ; //X3_RESERV
									''																		, ; //X3_CHECK
									''																		, ; //X3_TRIGGER
									'U'																		, ; //X3_PROPRI
									'N'																		, ; //X3_BROWSE
									'V'																		, ; //X3_VISUAL
									'R'																		, ; //X3_CONTEXT
									''																		, ; //X3_OBRIGAT
									''																		, ; //X3_VLDUSER
									''																		, ; //X3_CBOX
									''																		, ; //X3_CBOXSPA
									''																		, ; //X3_CBOXENG
									''																		, ; //X3_PICTVAR
									''																		, ; //X3_WHEN
									''																		, ; //X3_INIBRW
									''																	   , ; //X3_GRPSXG
									''																		, ; //X3_FOLDER
									''																		} ) //X3_PYME
									
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código Fiscal de Entrada que se ")
					AADD(aHelpPor,"utilizará para el Certificado de")
					AADD(aHelpPor," Retención en el impuesto FUENTE")
					aHelpSpa  := ACLONE(aHelpPor)
					aHelpEng	:= ACLONE(aHelpPor)
					
					PutSX1Help("P"+"CWF_COFIEN", aHelpPor,aHelpEng,aHelpSpa)
					
				EndIf
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CWF_COFISA",10)))
		
						AADD( aSX3Cpos, { 'CWF'														   , ; //X3_ARQUIVO
									'02'																	, ; //X3_ORDEM
									'CWF_COFISA'															, ; //X3_CAMPO
									'C'																		, ; //X3_TIPO
									5																		, ; //X3_TAMANHO
									0																		, ; //X3_DECIMAL
									'Cod.Fis.Sal.'															, ; //X3_TITULO
									'Cod.Fis.Sal.'															, ; //X3_TITSPA
									'Cod.Fis.Sal.'															, ; //X3_TITENG
									'Codigo Fiscal Salida'													, ; //X3_DESCRIC
									'Codigo Fiscal Salida'													, ; //X3_DESCSPA
									'Codigo Fiscal Salida'													, ; //X3_DESCENG
									''																		, ; //X3_PICTURE
									'(NaoVazio().and.ExistCpo("SX5","13"+M->CWF_COFISA)) .AND. FISA808V()'		, ; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
									''																		, ; //X3_RELACAO
									'13'																	, ; //X3_F3
									0																		, ; //X3_NIVEL
									Chr(254) + Chr(192)														, ; //X3_RESERV
									''																		, ; //X3_CHECK
									'S'																		, ; //X3_TRIGGER
									'U'																		, ; //X3_PROPRI
									'N'																		, ; //X3_BROWSE
									'A'																		, ; //X3_VISUAL
									'R'																		, ; //X3_CONTEXT
									'€'																		, ; //X3_OBRIGAT
									''																		, ; //X3_VLDUSER
									''																		, ; //X3_CBOX
									''																		, ; //X3_CBOXSPA
									''																		, ; //X3_CBOXENG
									''																		, ; //X3_PICTVAR
									''																		, ; //X3_WHEN
									''																		, ; //X3_INIBRW
									''																	   , ; //X3_GRPSXG
									''																		, ; //X3_FOLDER
									''																		} ) //X3_PYME
									
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código Fiscal de Salida que se ")
					AADD(aHelpPor,"utilizará para el Certificado de")
					AADD(aHelpPor," Retención en el impuesto FUENTE")
					aHelpSpa  := ACLONE(aHelpPor)
					aHelpEng	:= ACLONE(aHelpPor)
					
					PutSX1Help("P"+"CWF_COFISA", aHelpPor,aHelpEng,aHelpSpa)
					
				EndIf
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CWF_DESCRI",10)))
		
						AADD( aSX3Cpos, { 'CWF'														   , ; //X3_ARQUIVO
									'03'																	, ; //X3_ORDEM
									'CWF_DESCRI'															, ; //X3_CAMPO
									'C'																		, ; //X3_TIPO
									60																		, ; //X3_TAMANHO
									0																		, ; //X3_DECIMAL
									'Descripcion'															, ; //X3_TITULO
									'Descripcion'															, ; //X3_TITSPA
									'Descripcion'															, ; //X3_TITENG
									'Descripcion'															, ; //X3_DESCRIC
									'Descripcion'															, ; //X3_DESCSPA
									'Descripcion'															, ; //X3_DESCENG
									'@!'																	, ; //X3_PICTURE
									''																		, ; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
									'IF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+ "13" +CWF->CWF_COFISA,"X5DESCRI()"),"")', ; //X3_RELACAO
									''																		, ; //X3_F3
									0																		, ; //X3_NIVEL
									Chr(254) + Chr(192)														, ; //X3_RESERV
									''																		, ; //X3_CHECK
									''																		, ; //X3_TRIGGER
									'U'																		, ; //X3_PROPRI
									'N'																		, ; //X3_BROWSE
									'V'																		, ; //X3_VISUAL
									'V'																		, ; //X3_CONTEXT
									''																		, ; //X3_OBRIGAT
									''																		, ; //X3_VLDUSER
									''																		, ; //X3_CBOX
									''																		, ; //X3_CBOXSPA
									''																		, ; //X3_CBOXENG
									''																		, ; //X3_PICTVAR
									''																		, ; //X3_WHEN
									''																		, ; //X3_INIBRW
									''																	   , ; //X3_GRPSXG
									''																		, ; //X3_FOLDER
									''																		} ) //X3_PYME
									
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Descripción del Código Fiscal ")
					AADD(aHelpSpa,"Descripción del Código Fiscal ")
					AADD(aHelpEng,"Descripción del Código Fiscal ")
					
					PutSX1Help("P"+"CWF_DESCRI", aHelpPor,aHelpEng,aHelpSpa)
					
				EndIf		
			
				SX7->(dbselectarea("SX7"))
				SX7->(DbGoTop())
				SX7->(DbSetOrder(1))	
				If  !SX7->(dbseek(PADR("CWE_COFIEN",10)+"001")) 
					aAdd(aSX7Cpos,{"CWE_COFIEN"    ,;				// X7_CAMPO
								"001"					,;				// X7_SEQUENC
								"X5DESCRI()"	,;				      // X7_REGRA
								"CWE_DESCRI"     	,;				// X7_CDOMIN 
								"P"           		,;				// X7_TIPO
								"N"           		,;				// X7_SEEK
								"SX5"					,;				// X7_ALIAS
								0						,;				// X7_ORDEM
								"xFilial('SX5') + '13' + CWE->CWE_COFIEN",;// X7_CHAVE 
								""						,;				// X7_CONDIC 
								"U"} )									// X7_PROPRI
				EndIf
				
				SX7->(dbselectarea("SX7"))
				SX7->(DbGoTop())
				SX7->(DbSetOrder(1))	
				If  !SX7->(dbseek(PADR("CWF_COFISA",10)+"001")) 
					aAdd(aSX7Cpos,{"CWF_COFISA"    ,;				// X7_CAMPO
								"001"					,;				// X7_SEQUENC
								"X5DESCRI()      "	,;				// X7_REGRA
								"CWF_DESCRI"     	,;				// X7_CDOMIN 
								"P"           		,;				// X7_TIPO
								"S"           		,;				// X7_SEEK
								"SX5"					,;				// X7_ALIAS
								1						,;				// X7_ORDEM
								"xFilial('SX5') + '13' + M->CWF_COFISA",;// X7_CHAVE 
								""						,;				// X7_CONDIC 
								"U"} )									// X7_PROPRI
				EndIf
				
				
									
			EndIf
			
	End Case
	
	RestArea(aArea)
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³ANTONIO TREJO       º Data ³  18/10/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SX3 para la creación de nue- º±±
±±º          ³vos campos.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProxOrdem(cTabSA2,cOrden)

Local nProxOrdem:= 0
Local aAreaSX3  := SX3->(GetArea())     
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabSA2)
		Do While SX3->X3_ARQUIVO == cTabSA2  .And. !SX3->(Eof())
			cOrden := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SX3->(RestArea(aAreaSX3))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³ANTONIO TREJO       º Data ³  18/10/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica el no. de Orden de un campo en especifico.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EspOrdem(cTabSA2,cCampo)

Local nProxOrdem:= 0
Local aAreaSX3  := SX3->(GetArea())     
Local nOrden    := 0 
Local cOrden    := ""  

Default cCampo	:= ""

// Verificando a ultima ordem utilizada
If  !Empty(cCampo)
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	If MsSeek(cCampo)
		//Do While Alltrim(SX3->X3_CAMPO)== cCampo  .And. !SX3->(Eof())
			cOrden := SX3->X3_ORDEM
		   //	SX3->(dbSkip())
		//Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SX3->(RestArea(aAreaSX3))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem       

Static Function ValParam(cTblTOp, cTblSus)
Local cTitulo := OemToAnsi(STR0019)
Local nOpcA   := 0
Local cTipOpe := cTblTOp
Local cTSuscr := cTblSus
Local lOK     := .F.
Private oDlg

Define msDialog oDlg Title cTitulo From 00,00 To 200, 400 Pixel

@ 020,015 Say STR0020 Size 090,8 Pixel Of oDlg
@ 020,105 msGet cTipOpe Picture "@!" Size 040,8 Pixel Of oDlg
@ 040,015 Say STR0021 Size 090,8 Pixel Of oDlg
@ 040,105 msGet cTSuscr Picture "@!" Size 040,8 Pixel Of oDlg

Activate msDialog oDlg On Init EnchoiceBar(oDlg, {||nOpcA := 1, oDlg:End()}, {||oDlg:End()}) Centered

	If nOpcA == 1 .And. !Empty(cTipOpe) .And. !Empty(cTSuscr)
		cTblTOp := cTipOpe
		cTblSus := cTSuscr
		lOk := .T.
	EndIf

Return lOK

Function CTipoOpe(cTabla)
Local aSX5     := {}
Local nI       := 0  

	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))
	If !dbSeek( Space(Len(SX5->X5_FILIAL)) + cTabla )
	
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cTabla, "Tipo de Operación", "Tipo de Operación", "Tipo de Operación" })
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "01", "Locador/ Prestador del mismo", "Locador/ Prestador del mismo", "Locador/ Prestador del mismo"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "02", "Conferencias/Congresos/Convenciones/Eventos Similares", "Conferencias/Congresos/Convenciones/Eventos Similares", "Conferencias/Congresos/Convenciones/Eventos Similares"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "03", "Operaciones Contempladas en la resolución general 74", "Operaciones Contempladas en la resolución general 74", "Operaciones Contempladas en la resolución general 74"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "04", "Bienes de cambio", "Bienes de cambio", "Bienes de cambio"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "05", "Ropa de utilización exclusiva en lugares de trabajo", "Ropa de utilización exclusiva en lugares de trabajo", "Ropa de utilización exclusiva en lugares de trabajo"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "06", "Intermediario", "Intermediario", "Intermediario"})
		
		Begin Transaction
			For nI := 1 To Len(aSX5)
				If !dbSeek(xFilial("SX5")+aSX5[nI][02]+aSX5[nI][03])
					RecLock("SX5",.T.)
					Replace X5_FILIAL		With aSX5[nI][1]
					Replace X5_TABELA		With aSX5[nI][2]
					Replace X5_CHAVE 		With aSX5[nI][3]
					Replace X5_DESCSPA 	With aSX5[nI][4]
					Replace X5_DESCENG 	With aSX5[nI][5]
					Replace X5_DESCRI		With aSX5[nI][6]
					MsUnLock()
				EndIf
			Next
		End Transaction
		
	EndIf	
Return

Function CSuscriptor(cTabla)
Local aSX5     := {}
Local nI       := 0  

	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))
	If !dbSeek( Space(Len(SX5->X5_FILIAL)) + cTabla )
	
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cTabla, "Tipo de Suscriptor", "Tipo de Suscriptor", "Tipo de Suscriptor" })
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "01", "Titular", "Titular", "Titular"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "02", "Director/Presidente", "Director/Presidente", "Director/Presidente"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "03", "Apoderado", "Apoderado", "Apoderado"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "04", "Empleado", "Empleado", "Empleado"})
		
		Begin Transaction
			For nI := 1 To Len(aSX5)
				If !dbSeek(xFilial("SX5")+aSX5[nI][02]+aSX5[nI][03])
					RecLock("SX5",.T.)
					Replace X5_FILIAL		With aSX5[nI][1]
					Replace X5_TABELA		With aSX5[nI][2]
					Replace X5_CHAVE 		With aSX5[nI][3]
					Replace X5_DESCSPA 	With aSX5[nI][4]
					Replace X5_DESCENG 	With aSX5[nI][5]
					Replace X5_DESCRI		With aSX5[nI][6]
					MsUnLock()
				EndIf
			Next
		End Transaction
		
	EndIf	
Return

Static Function ValParamAD(cTblActD)
Local cTitulo := SUBSTR(OemToAnsi(STR0019),1,26) + "Actividades Declaradas"
Local nOpcA   := 0
Local cTipActD := cTblActD
Local lOK     := .F.
Local cDesc := SUBSTR(OemToAnsi(STR0020),1,12) + "Actividades Declaradas"
Private oDlg

Define msDialog oDlg Title cTitulo From 00,00 To 200, 400 Pixel

@ 020,015 Say cDesc Size 090,8 Pixel Of oDlg
@ 020,105 msGet cTipActD Picture "@!" Size 040,8 Pixel Of oDlg

Activate msDialog oDlg On Init EnchoiceBar(oDlg, {||nOpcA := 1, oDlg:End()}, {||oDlg:End()}) Centered

	If nOpcA == 1 .And. !Empty(cTipActD)
		cTblActD := cTipActD
		lOk := .T.
	EndIf

Return lOK

Static Function CTipoAD(cTabla)
Local aSX5	:= {}
Local nI		:= 0 

	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))
	If !dbSeek( Space(Len(SX5->X5_FILIAL)) + cTabla )
	
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cTabla, "Actividades Declaradas", "Actividades Declaradas", "Actividades Declaradas" })
		
		Begin Transaction
			For nI := 1 To Len(aSX5)
				If !dbSeek(xFilial("SX5")+aSX5[nI][02]+aSX5[nI][03])
					RecLock("SX5",.T.)
					Replace X5_FILIAL		With aSX5[nI][1]
					Replace X5_TABELA		With aSX5[nI][2]
					Replace X5_CHAVE 		With aSX5[nI][3]
					Replace X5_DESCSPA 	With aSX5[nI][4]
					Replace X5_DESCENG 	With aSX5[nI][5]
					Replace X5_DESCRI		With aSX5[nI][6]
					MsUnLock()
				EndIf
			Next
		End Transaction
	EndIf	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdemSIX ºAutor  ³Luis Samaniego   º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SIX para la creación de nue- º±±
±±º          ³vos Indices.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGACTB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProxOrdemSIX(cTabSA2,cOrden)

Local nProxOrdem:= 0
Local aAreaSX3  := SIX->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SIX")
	dbSetOrder(1)
	If MsSeek(cTabSA2)
		Do While SIX->INDICE == cTabSA2  .And. !SIX->(Eof())
			cOrden := SIX->ORDEM
			SIX->(dbSkip())
		Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SX3->(RestArea(aAreaSX3))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem


//Obtiene Codigo de Tablas Genericas
Static Function ValParamCod(cCodPF)
Local cTitulo := "Tabla Generica a Utilizar Para Punto de Facturación"
Local nOpcA := 0
Local cCodPFF := cCodPF
Local lOK := .F.
Private oDlg

Define msDialog oDlg Title cTitulo From 00,00 To 100, 380 Pixel

@ 020,015 Say "Ingrese Tabla a crear" Size 070,8 Pixel Of oDlg
@ 020,085 msGet cCodPFF Picture "@!" Size 040,8 Pixel Of oDlg

Activate msDialog oDlg On Init EnchoiceBar(oDlg, {||nOpcA := 1, oDlg:End()}, {||oDlg:End()}) Centered

	If nOpcA == 1 .And. !Empty(cCodPFF)
		cCodPF := cCodPFF
		lOk := .T.
	EndIf

Return Lok