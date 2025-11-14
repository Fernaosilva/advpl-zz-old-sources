#include "rwmake.ch"
#include "protheus.ch"
#include "UPDFINMI.ch"

//Fecha de la ultima actualizacion realizada
#define CMP_LAST_UPDATED "25/11/2013"  // "Actualización del campo F2_CLIENTE, anexo de consulta estándar SA1 en el diccionario de datos. "

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdUpFINMI³ Autor ³ mAYRA cAMARGO        ³ Fecha ³23/05/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las actualizaciones del SIGAGPE.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDFINMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Mayra camargo³23/08/13³THQNQM:Se replican cambios conforme al llamado  ³±±
±±³				  ³23/08/13³TFLAGW para P10 en P11.						    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdLtFINMI ³ Autor ³ Mayra Camargo       ³ Fecha ³ 15/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga la lista de actualizaciones para Mercado Int.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDMODMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ A. Rodriguez³22/11/13³THJRBP: Selección de empresa                    ³±±
±±³ Laura Medina³28/11/13³THJRBP: Se quito las etiquetas fijas            ³±±
±±³ L. Samaniego³24/06/15³TSEUTG: Retención e Info. de Pagos              ³±±
±±³ Laura Medina³10/08/15³TSWSJP: Control de Talonario Arg (creacion del  ³±±
±±³             ³        ³campo EU_TALAO y la consulta FRE550)            ³±±
±±³ Emanuel. V.V³24/09/15³TSJKV2: Se crean campos F1/F2_RETIVA,           ³±±
±±³             ³        ³F1/F2_SALIVA, F1/F2_RETSUSS, F1/F2_SALSUSS      ³±±
±±³Jonathan Glez³10/05/16³TURWBP: TRM pactada en documentos de entrada y  ³±±
±±³             ³        ³salida para colombia.                           ³±±
±±³             ³        ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LdLtFINMI()
	Local aCpySM0   := {}
	Local nChoice   := 1
	Local cExcEmp   := ""
	Local lEjecuta  := .T.

	If  LoadEmp(@aCpySM0) //Diferentes paises, debe seleccionar la empresa
		If  MontaEmp(@nChoice,aCpySM0)
			cPaisLoc:= aCpySM0[nChoice,3] //Se obtiene el pais de eleccion de la empresa
			cExcEmp := aCpySM0[nChoice,1] //Empresa que se va a ejecutar
		Else
			lEjecuta  := .F.
		Endif
	Endif

	If  lEjecuta
		Do Case
			Case cPaisLoc == "ARG"
				aAdd(aLista, { .F., "01", OemToAnsi(STR0001), Ctod("25/11/2013"), Ctod('/ /') })
				aAdd(aLista, { .F., "02", Substr(STR0002,1,19) + "A2_NIF/E2_DTINGIM/E2_ALIQIMP/E2_VLRIMP/E2_IMPTO y" + Substr(STR0002,39,10) + " MV_TITIMPT" , Ctod("16/02/2015"), Ctod('/ /') })
				aAdd(aLista, { .F., "03", OemToAnsi(STR0013) + " EU_TALAO y " + OemToAnsi(STR0015) + " FRE550", CTOD("10/08/2015"), CTOD('/ /') })
				aAdd(aLista, { .F., "04", OemToAnsi(STR0013) + "s F1/F2_RETIVA, F1/F2_SALIVA, F1/F2_RETSUSS, F1/F2_SALSUSS" , CTOD("24/09/2015"), CTOD('/ /') })
				aAdd(aLista, { .F., "05", OemToAnsi(STR0016), CTOD("01/03/2016"), CTOD('/ /')})
				aAdd(aLista, { .F., "06", OemToAnsi(STR0015) + " FRE090", CTOD("17/03/2016"), CTOD('/ /')})
				aAdd(aLista, { .F., "07", OemToAnsi(STR0018), CTOD("11/05/2016"), CTOD('/ /')})
			Case cPaisLoc == "COL"
				aADD(aLista,{.F.,"01", OemToAnsi(STR0002),CTod("05/06/2013"),CtOD('/ /')})
				aADD(aLista,{.F.,"02", OemToAnsi(STR0017),CTod("10/05/2016"),CtOD('/ /')}) //"TRM pactada en documentos de entrada y salida"
				aADD(aLista,{.F.,"03", OemToAnsi(STR0019),CTod("30/05/2016"),CtOD('/ /')})
			Case cPaisLoc == "PER"
				aAdd(aLista, { .F., "01", OemToAnsi(STR0003), Ctod("15/10/2013"), Ctod('/ /') })  //"Creacion del campo ED_OPERADT y actualización del grupo de preguntas MT101N."
			Case cPaisLoc == "MEX"
				aADD(aLista,{.F.,"01", OemToAnsi(STR0007),CTod("19/06/2015"),CtOD('/ /')})
				aADD(aLista,{.F.,"02", OemToAnsi(STR0014),CTod("07/07/2015"),CtOD('/ /')})
		End Case
	End IF
Return (Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdUpFINMI³ Autor ³ mAYRA cAMARGO        ³ Fecha ³23/05/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las actualizaciones del SIGAFIN.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDFINMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ³        ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdUpFINMI³ Autor ³ mAYRA cAMARGO        ³ Fecha ³23/05/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las actualizaciones del SIGAFIN.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDFINMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ M.Camargo   ³30/07/13³Se quita validación campo FH_ZONFIS             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LdUpFINMI( cAtu )

	Local aArea		:= GetArea()
	Local _aCpos	:= {}
	Local cOrd		:= ""
	Local cOrdAux	:= ""
	Local nCont		:= 0
	Local aOrden    := {{0,""}}
	Local cCatRet    := "ZN"
	Local cCatContr  := "ZO"
	Local cCatPais   := "ZP"
	Local cCatImp    := "ZQ"
	Local cDirXML    := ""
	DEFAULT cAtu 	:= ""

	Do Case

		Case cPaisLoc == "ARG"//If ( cAtu == "01" )

		//If cPaisLoc == "ARG" //01 - Creacion del campo A2_IVPDCOB EN LA SA2
			If ( cAtu == "01" )
				cOrd 	:= POSICIONE("SX3",2,"A2_IVPCCOB", "X3_ORDEM")
				ncont 	:= Val(RetAsc(cOrd,2,.f.))
				cOrdAux	:= RetAsc(nCont+1,2,.t.)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campo nuevo en SA2								                                            	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


				aAdd(aSX3Cpos,{	"SA2"      ,;					// X3_ARQUIVO
								cOrd      ,;					// X3_ORDEM
								"A2_IVPDCOB",;					// X3_CAMPO
								"D"     	,;					// X3_TIPO
								8          ,;					// X3_TAMANHO
								0          ,;					// X3_DECIMAL
								"Ini Exen IVA" 	,;				// X3_TITULO
								"Ini Exen IVA" 	,;				// X3_TITSPA
								"Start Tax Exemption"	,;		// X3_TITENG
								"Inicio exencion ret. IVA",;	// X3_DESCRIC
								"Inicio exencion ret. IVA",;	// X3_DESCSPA
								"Inicio exencion ret. IVA",;	// X3_DESCENG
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
								"If(M->A2_PORIVA<100,NaoVazio(),.T.)" 	,;	// X3_VLDUSER
								"" 		,;						// X3_CBOX
								""		,;						// X3_CBOXSPA
								""		,;						// X3_CBOXENG
								""     	,;						// X3_PICTVAR
								""     	,;						// X3_WHEN
								""		,;						// X3_INIBRW
								""     	,;						// X3_GRPSXG
								"3"    	,;						// X3_FOLDER
								"S"} )							// X3_PYME

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Indica a data de início para a isenção de IVA  ")
				AADD(aHelpPor,"de acordo com o censo emitido         ")
				AADD(aHelpPor,"pela AFIP.                            ")
				AADD(aHelpSpa,"Indica la fecha de exención de IVA    ")
				AADD(aHelpSpa,"del proveedor según el padrón emitido ")
				AADD(aHelpSpa,"por la AFIP.                          ")
				AADD(aHelpEng,"Indicates the start date for VAT exemption ")
				AADD(aHelpEng,"according to the census  issued       ")
				AADD(aHelpEng,"by the AFIP.                          ")

				PutSX1Help("P"+"A2_IVPDCOB", aHelpPor,aHelpEng,aHelpSpa)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campos modificados en SA2 y SFH					                                             	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				DbSelectArea("SX3")
				SX3->(dbSetOrder(2))

				If SX3->(dbSeek("A2_IVPCCOB"))
					RecLock("SX3",.F.)
						SX3->X3_VLDUSER := "If(!Empty(M->A2_IVPDCOB), NaoVazio() .And. M->A2_IVPCCOB >= M->A2_IVPDCOB,.T.)"
					MsUnLock()
					If AsCan(aSX3Upds,{|x| ALLTRIM(x[1]) =="A2_IVPCCOB"}) == 0
						AADD(aSX3Upds,{"A2_IVPCCOB"})
					End IF
				End If

				SX3->(dbSetOrder(2))

				If SX3->(dbSeek("A2_PORIVA"))
					RecLock("SX3",.F.)
						SX3->X3_OBRIGAT := ""//X3_NAOOBRIGAT
						sx3->X3_USADO	:= "€€€€€€€€€€€€€€ "//X3_USADO_EMUSO
						SX3->X3_RESERV	:= "øÇ"
					MsUnLock()
					If AsCan(aSX3Upds,{|x| ALLTRIM(x[1]) =="A2_PORIVA"}) == 0
						AADD(aSX3Upds,{"A2_PORIVA"})
					End IF
				End If
				SX3->(DBGOTOP())

				If SX3->(dbSeek("FH_PERCENT"))
					RecLock("SX3",.F.)
						SX3->X3_PICTURE="@E 999.99"
						SX3->X3_TAMANHO := 6
						SX3->X3_VLDUSER	:="Positivo() .and. M->FH_PERCENT>=0 .And. M->FH_PERCENT<=100"
					MsUnLock()
					If AsCan(aSX3Upds,{|x| ALLTRIM(x[1]) =="FH_PERCENT"}) == 0
						AADD(aSX3Upds,{"FH_PERCENT"})
					End IF
				End If

				SX3->(DBGOTOP())


				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se agrega nuevo parámetro MV_RG2226				                                             	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				aAdd(aSX6Cpos,{ "  "		,;											//	"X6_FIL"
								"MV_RG2226",;											//	"X6_VAR"
								"D"		,;												//	"X6_TIPO"
								"Fecha de actualización del padron de porcentajes  ",;	// 	"X6_DESCRIC"
								"Fecha de actualización del padron de porcentajes  ",;	// 	"X6_DSCSPA"
								"Fecha de actualización del padron de porcentajes  ",;	// 	"X6_DSCENG"
								"de percepción y retención del IVA                 ",;	// 	"X6_DESC1"
								"de percepción y retención del IVA                 ",;	// 	"X6_DSCSPA1"
								"de percepción y retención del IVA                 ",;	// 	"X6_DSCENG1"
								"",;													//	"X6_DESC2"
								"",;													//	"X6_DSCSPA2"
								"",;													//	"X6_DSCENG2"
								"",;													//	"X6_CONTEUD"
								"",;													//	"X6_CONTSPA"
								"",;													//	"X6_CONTENG"
								"U",;													//	"X6_PROPRI"
								"" })													//	"X6_PYME"


				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se actualiza el orden de los campos en SA2.                                              	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				dbSelectArea("SX3")
				dbsetorder(1)

				SX3->(DBGOTOP())

				While SX3->(!EOF())

					IF SX3->X3_ARQUIVO == "SA2"
						IF SX3->(dbseek("SA2"+cOrd))
							nCont+=1
							cOrd := RetAsc(STR(nCont),2,.T.)
							RecLock("SX3",.F.)
								SX3->X3_ORDEM := cOrd
							SX3->(MSUnlock())
						End If
					End IF
					SX3->(DbSkip())
				End Do
			ElseIF ( cAtu == "02" )
				nOrden		:= ProxOrdem("SA2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SED
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				SX3->(DbGoTop())
				IF  !SX3->(dbseek(PADR("A2_NIF",10)))
					aAdd(aSX3Cpos,{	"SA2"      ,;					// X3_ARQUIVO
									aOrden[1,2]      ,;					// X3_ORDEM
									"A2_NIF",;					// X3_CAMPO
									"C"     	,;					// X3_TIPO
									14          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"NIF" 	,;				// X3_TITULO
									"NIF" 	,;				// X3_TITSPA
									"NIF"	,;		// X3_TITENG
									"Num Identificacion Fiscal",;	// X3_DESCRIC
									"Num Identificacion Fiscal",;	// X3_DESCSPA
									"Num Identificacion Fiscal",;	// X3_DESCENG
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
									"" 		,;						// X3_CBOX
									""		,;						// X3_CBOXSPA
									""		,;						// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									""    	,;						// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Numero de Identificacion Fiscal del   ")
					AADD(aHelpPor,"Proveedor Exterior			       ")
					AADD(aHelpSpa,"Numero de Identificacion Fiscal del   ")
					AADD(aHelpSpa,"Proveedor Exterior			       ")
					AADD(aHelpEng,"Numero de Identificacion Fiscal del   ")
					AADD(aHelpEng,"Proveedor Exterior			       ")
					PutSX1Help("P"+"A2_NIF", aHelpPor,aHelpEng,aHelpSpa)
				End IF

				nOrden		:= ProxOrdem("SE2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SED
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(DbGoTop())
				IF  !SX3->(dbseek(PADR("E2_DTINGIM",10)))
					aAdd(aSX3Cpos,{	"SE2"      ,;					// X3_ARQUIVO
									aOrden[1,2]      ,;					// X3_ORDEM
									"E2_DTINGIM",;					// X3_CAMPO
									"D"     	,;					// X3_TIPO
									8          ,;					// X3_TAMANHO
									0          ,;					// X3_DECIMAL
									"Fch. Ing Imp" 	,;				// X3_TITULO
									"Fch. Ing Imp" 	,;				// X3_TITSPA
									"Fch. Ing Imp"	,;		// X3_TITENG
									"Fch. Ingreso del Impuesto",;	// X3_DESCRIC
									"Fch. Ingreso del Impuesto",;	// X3_DESCSPA
									"Fch. Ingreso del Impuesto",;	// X3_DESCENG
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
									"" 		,;						// X3_CBOX
									""		,;						// X3_CBOXSPA
									""		,;						// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									""    	,;						// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Se debe informar la fecha de Ingreso  ")
					AADD(aHelpPor,"del Impuesto   			       ")
					AADD(aHelpSpa,"Se debe informar la fecha de Ingreso  ")
					AADD(aHelpSpa,"del Impuesto   			       ")
					AADD(aHelpEng,"Se debe informar la fecha de Ingreso  ")
					AADD(aHelpEng,"del Impuesto   			       ")
					PutSX1Help("P"+"E2_DTINGIM", aHelpPor,aHelpEng,aHelpSpa)

					nOrden 	 += 1
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
				End IF

				SX3->(DbGoTop())
				IF  !SX3->(dbseek(PADR("E2_ALIQIMP",10)))
					aAdd(aSX3Cpos,{	"SE2"      ,;					// X3_ARQUIVO
									aOrden[1,2]      ,;					// X3_ORDEM
									"E2_ALIQIMP",;					// X3_CAMPO
									"N"     	,;					// X3_TIPO
									5          ,;					// X3_TAMANHO
									2          ,;					// X3_DECIMAL
									"Alicuota Imp" 	,;				// X3_TITULO
									"Alicuota Imp" 	,;				// X3_TITSPA
									"Alicuota Imp"	,;		// X3_TITENG
									"Alícuota del Impuesto",;	// X3_DESCRIC
									"Alícuota del Impuesto",;	// X3_DESCSPA
									"Alícuota del Impuesto",;	// X3_DESCENG
									"@E 99.99"       		,;				// X3_PICTURE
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
									"" 		,;						// X3_CBOX
									""		,;						// X3_CBOXSPA
									""		,;						// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									""    	,;						// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Se debe informar la Alícuota del     ")
					AADD(aHelpPor,"Impuesto 				       ")
					AADD(aHelpEng,"Se debe informar la Alícuota del     ")
					AADD(aHelpEng,"Impuesto 				       ")
					AADD(aHelpSpa,"Se debe informar la Alícuota del     ")
					AADD(aHelpSpa,"Impuesto 				       ")
					PutSX1Help("P"+"E2_ALIQIMP", aHelpPor,aHelpEng,aHelpSpa)

					nOrden 	 += 1
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
				End IF

				SX3->(DbGoTop())
				IF  !SX3->(dbseek(PADR("E2_VLRIMP",10)))
					aAdd(aSX3Cpos,{	"SE2"      ,;					// X3_ARQUIVO
									aOrden[1,2]      ,;					// X3_ORDEM
									"E2_VLRIMP",;					// X3_CAMPO
									"N"     	,;					// X3_TIPO
									16          ,;					// X3_TAMANHO
									2          ,;					// X3_DECIMAL
									"Vlr.Impto" 	,;				// X3_TITULO
									"Vlr.Impto" 	,;				// X3_TITSPA
									"Vlr.Impto"	,;		// X3_TITENG
									"Valor del Impuesto",;	// X3_DESCRIC
									"Valor del Impuesto",;	// X3_DESCSPA
									"Valor del Impuesto",;	// X3_DESCENG
									"@E 9,999,999,999,999.99"       		,;				// X3_PICTURE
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
									"" 		,;						// X3_CBOX
									""		,;						// X3_CBOXSPA
									""		,;						// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									""    	,;						// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Se debe informar el Valor del         ")
					AADD(aHelpPor,"Impuesto					       ")
					AADD(aHelpEng,"Se debe informar el Valor del         ")
					AADD(aHelpEng,"Impuesto					       ")
					AADD(aHelpSpa,"Se debe informar el Valor del         ")
					AADD(aHelpSpa,"Impuesto					       ")
					PutSX1Help("P"+"E2_VLRIMP", aHelpPor,aHelpEng,aHelpSpa)

					nOrden 	 += 1
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
				End IF

				SX3->(DbGoTop())
				IF  !SX3->(dbseek(PADR("E2_IMPTO",10)))
					aAdd(aSX3Cpos,{	"SE2"      ,;					// X3_ARQUIVO
									aOrden[1,2]      ,;					// X3_ORDEM
									"E2_IMPTO",;					// X3_CAMPO
									"N"     	,;					// X3_TIPO
									16          ,;					// X3_TAMANHO
									2          ,;					// X3_DECIMAL
									"Impuesto" 	,;				// X3_TITULO
									"Impuesto" 	,;				// X3_TITSPA
									"Impuesto"	,;		// X3_TITENG
									"Impuesto",;	// X3_DESCRIC
									"Impuesto",;	// X3_DESCSPA
									"Impuesto",;	// X3_DESCENG
									"@E 9,999,999,999,999.99"       		,;				// X3_PICTURE
									'M->E2_IMPTO <= M->E2_VLRIMP'           ,;					// X3_VALID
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
									"" 	,;		// X3_VLDUSER
									"" 		,;						// X3_CBOX
									""		,;						// X3_CBOXSPA
									""		,;						// X3_CBOXENG
									""     	,;						// X3_PICTVAR
									""     	,;						// X3_WHEN
									""		,;						// X3_INIBRW
									""     	,;						// X3_GRPSXG
									""    	,;						// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Importe del IVA afectado a operaciones")
					AADD(aHelpPor," gravadas, debe ser <= al monto del   ")
					AADD(aHelpPor,"impuesto.        				  ")
					AADD(aHelpEng,"Importe del IVA afectado a operaciones")
					AADD(aHelpEng," gravadas, debe ser <= al monto del   ")
					AADD(aHelpEng,"impuesto.        				  ")
					AADD(aHelpSpa,"Importe del IVA afectado a operaciones")
					AADD(aHelpSpa," gravadas, debe ser <= al monto del   ")
					AADD(aHelpSpa,"impuesto.        				  ")
					PutSX1Help("P"+"E2_IMPTO", aHelpPor,aHelpEng,aHelpSpa)

					nOrden 	 += 1
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)
				End IF

				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_TITIMPT"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;
					"MV_TITIMPT",;
					"C",;
					"Informar tipos de titulos a ser considerados en el",;
					"Informar tipos de titulos a ser considerados en el",;
					"Informar tipos de titulos a ser considerados en el",;
					' régimen "IVA de locaciones y prestaciones de serv',;
					' régimen "IVA de locaciones y prestaciones de serv',;
					' régimen "IVA de locaciones y prestaciones de serv',;
					'icios realizadas en el exterior", ejemplo: NF, PA ',;
					'icios realizadas en el exterior", ejemplo: NF, PA ',;
					'icios realizadas en el exterior", ejemplo: NF, PA ',;
					"",;
					"",;
					"",;
					"U",;
					""	})
				Endif
			ElseIF ( cAtu == "03" )

				nOrden		:= ProxOrdem("SEU")
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("EU_TALAO",10)))
					aAdd(aSX3Cpos,{	"SEU"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"EU_TALAO",;				// X3_CAMPO
									"C"     	,;					// X3_TIPO
									6           ,;					// X3_TAMANHO
									0           ,;					// X3_DECIMAL
									"Talao?",;				// X3_TITULO
									"Talon",;					// X3_TITSPA
									"Check Book",; 			    // X3_TITENG
									"Num. do Talao",;	// X3_DESCRIC
									"Numero del talon",;	// X3_DESCSPA
									"Check Book Number",;	// X3_DESCENG
									"@!"       		,;				// X3_PICTURE
									""           ,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""   	,;				    // X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"„€",;							// X3_RESERV
									"" 	,;							// X3_CHECK
									""  ,;							// X3_TRIGGER
									"" ,;							// X3_PROPRI
									"N" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									"" 	,;							// X3_VLDUSER
									"",;					// X3_CBOX
									""  ,;					// X3_CBOXSPA
									"" ,;				  	// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"" ,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Num. do Talao")
					AADD(aHelpSpa,"Numero del talon")
					AADD(aHelpEng,"Check Book Number")

					PutSX1Help("P"+"EU_TALAO", aHelpPor,aHelpEng,aHelpSpa)

				Endif
				//Creacion de la consulta FRE550
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("FRE550", Len(SXB->XB_ALIAS))))
						//			"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",			"XB_DESCSPA",			"XB_DESCENG",			"XB_CONTEM"
					aAdd(aSXBCpos,{"FRE550",		"1",		"01",		"DB",		"Talao de Cheques",		"Talon de Cheques",		"Check Book",			"FRE"})
					aAdd(aSXBCpos,{"FRE550", 		"2",   		"01",   	"01",		"Banco+Agencia+Conta", 	"Banco+Agencia+Cuenta",	"Bank+Agency+Account",	"" })
					aAdd(aSXBCpos,{"FRE550", 		"4",		"01",		"01",		"Banco",				"Banco",				"Bank",					"FRE_BANCO" })
					aAdd(aSXBCpos,{"FRE550", 		"4",		"01",		"02",		"Agencia",				"Agencia",		   		"Agency",				"FRE_AGENCI" })
					aAdd(aSXBCpos,{"FRE550", 		"4",		"01",		"02",		"Conta",				"Cuenta",				"Account",				"FRE_CONTA" })
					aAdd(aSXBCpos,{"FRE550", 		"4",		"01",		"04",		"Talao",				"Talon",				"Book ",				"FRE_TALAO" })
					aAdd(aSXBCpos,{"FRE550", 		"5",		"01",		"",			"",						"",			   			"",						"FRE_TALAO" })
					aAdd(aSXBCpos,{"FRE550", 		"6",		"01",		"",			"",						"",						"",						"(Alltrim(FRE->FRE_BANCO) == Alltrim(cBanco) .AND. AllTrim(FRE->FRE_AGENCI) == Alltrim(cAgencia) .AND. AllTrim(FRE->FRE_CONTA) == Alltrim(cConta) .AND. AllTrim(FRE->FRE_TIPO) == '3' )"})
				EndIf
			EndIf
			If ( cAtu == "04" )
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ SF1 - Encabezado facturas de Entrada                                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				nOrden		:= ProxOrdem("SF1")
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)

				If  !SX3->(dbseek(PADR("F1_RETIVA",10)))
					aAdd(aSX3Cpos,{	"SF1"      ,;					// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"F1_RETIVA",;						// X3_CAMPO
									"N"     	,;						// X3_TIPO
									14          ,;					// X3_TAMANHO
									2           ,;					// X3_DECIMAL
									"Val. Ret IVA",;					// X3_TITULO C(12)
									"Val. Ret IVA",;					// X3_TITSPA
									"Val. Ret IVA",;					// X3_TITENG
									"Val. Tot. Retención IVA.",;	// X3_DESCRIC C(25)
									"Val. Tot. Retención IVA.",;	// X3_DESCSPA
									"Val. Tot. Retención IVA.",;	// X3_DESCENG
									"@E  99,999,999,999.99",;		// X3_PICTURE
									"",; 								// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""   	,;				        	// X3_RELACAO
									"",;								// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									"" 	,;								// X3_CHECK
									""  ,;								// X3_TRIGGER
									"U" ,;								// X3_PROPRI
									"N" ,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									"" 	,;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									""  ,;								// X3_CBOX
									""  ,;								// X3_CBOXSPA
									""  ,;				  				// X3_CBOXENG
									""  ,;								// X3_PICTVAR
									""  ,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""  ,;								// X3_GRPSXG
									"" ,;								// X3_FOLDER
									"S"} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor Total de la")
					AADD(aHelpPor,"Retención IVA")
					AADD(aHelpSpa,"Valor Total de la")
					AADD(aHelpSpa,"Retención IVA")
					AADD(aHelpEng,"Valor Total de la")
					AADD(aHelpEng,"Retención IVA")
					PutSX1Help("P"+"F1_RETIVA", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				nOrden 	 += 1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)

				If  !SX3->(dbseek(PADR("F1_SALIVA",10)))
					aAdd(aSX3Cpos,{	"SF1"      ,;					// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"F1_SALIVA",;						// X3_CAMPO
									"N"     	,;						// X3_TIPO
									14          ,;					// X3_TAMANHO
									2           ,;					// X3_DECIMAL
									"Sdo Ret. IVA",;					// X3_TITULO C(12)
									"Sdo Ret. IVA",;					// X3_TITSPA
									"Sdo Ret. IVA",;					// X3_TITENG
									"Saldo Retención del IVA.",;	// X3_DESCRIC C(25)
									"Saldo Retención del IVA.",;	// X3_DESCSPA
									"Saldo Retención del IVA.",;	// X3_DESCENG
									"@E  99,999,999,999.99",;		// X3_PICTURE
									"",; 								// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""   	,;				        	// X3_RELACAO
									"",;								// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									"" 	,;								// X3_CHECK
									""  ,;								// X3_TRIGGER
									"U" ,;								// X3_PROPRI
									"N" ,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									"" 	,;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									""  ,;								// X3_CBOX
									""  ,;								// X3_CBOXSPA
									""  ,;				  				// X3_CBOXENG
									""  ,;								// X3_PICTVAR
									""  ,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""  ,;								// X3_GRPSXG
									"" ,;								// X3_FOLDER
									"S"} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Saldo Retención del IVA")
					AADD(aHelpSpa,"Saldo Retención del IVA")
					AADD(aHelpEng,"Saldo Retención del IVA")
					PutSX1Help("P"+"F1_SALIVA", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				nOrden 	 += 1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)

				If  !SX3->(dbseek(PADR("F1_RETSUSS",10)))
					aAdd(aSX3Cpos,{	"SF1"      ,;					// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"F1_RETSUSS",;					// X3_CAMPO
									"N"     	,;						// X3_TIPO
									14          ,;					// X3_TAMANHO
									2           ,;					// X3_DECIMAL
									"Val Ret SUSS",;					// X3_TITULO C(12)
									"Val Ret SUSS",;					// X3_TITSPA
									"Val Ret SUSS",;					// X3_TITENG
									"Val. Tot. Retención SUSS.",;	// X3_DESCRIC C(25)
									"Val. Tot. Retención SUSS.",;	// X3_DESCSPA
									"Val. Tot. Retención SUSS.",;	// X3_DESCENG
									"@E  99,999,999,999.99",;		// X3_PICTURE
									"",; 								// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""   	,;				        	// X3_RELACAO
									"",;								// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									"" 	,;								// X3_CHECK
									""  ,;								// X3_TRIGGER
									"U" ,;								// X3_PROPRI
									"N" ,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									"" 	,;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									""  ,;								// X3_CBOX
									""  ,;								// X3_CBOXSPA
									""  ,;				  				// X3_CBOXENG
									""  ,;								// X3_PICTVAR
									""  ,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""  ,;								// X3_GRPSXG
									"" ,;								// X3_FOLDER
									"S"} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor Total de la")
					AADD(aHelpPor,"Retención SUSS")
					AADD(aHelpSpa,"Valor Total de la")
					AADD(aHelpSpa,"Retención SUSS")
					AADD(aHelpEng,"Valor Total de la")
					AADD(aHelpEng,"Retención SUSS")
					PutSX1Help("P"+"F1_RETSUSS", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				nOrden 	 += 1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)

				If  !SX3->(dbseek(PADR("F1_SALSUSS",10)))
					aAdd(aSX3Cpos,{	"SF1"      ,;					// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"F1_SALSUSS",;					// X3_CAMPO
									"N"     	,;						// X3_TIPO
									14          ,;					// X3_TAMANHO
									2           ,;					// X3_DECIMAL
									"Sdo Ret SUSS",;					// X3_TITULO C(12)
									"Sdo Ret SUSS",;					// X3_TITSPA
									"Sdo Ret SUSS",;					// X3_TITENG
									"Saldo Retención del SUSS.",;	// X3_DESCRIC C(25)
									"Saldo Retención del SUSS.",;	// X3_DESCSPA
									"Saldo Retención del SUSS.",;	// X3_DESCENG
									"@E  99,999,999,999.99",;		// X3_PICTURE
									"",; 								// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""   	,;				        	// X3_RELACAO
									"",;								// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									"" 	,;								// X3_CHECK
									""  ,;								// X3_TRIGGER
									"U" ,;								// X3_PROPRI
									"N" ,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									"" 	,;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									""  ,;								// X3_CBOX
									""  ,;								// X3_CBOXSPA
									""  ,;				  				// X3_CBOXENG
									""  ,;								// X3_PICTVAR
									""  ,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""  ,;								// X3_GRPSXG
									"" ,;								// X3_FOLDER
									"S"} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Saldo Retención de SUSS")
					AADD(aHelpSpa,"Saldo Retención de SUSS")
					AADD(aHelpEng,"Saldo Retención de SUSS")
					PutSX1Help("P"+"F1_SALSUSS", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ SF2 - Encabezado facturas de Salida                                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				nOrden		:= ProxOrdem("SF2")
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)

				If  !SX3->(dbseek(PADR("F2_RETIVA",10)))
					aAdd(aSX3Cpos,{	"SF2"      ,;					// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"F2_RETIVA",;						// X3_CAMPO
									"N"     	,;						// X3_TIPO
									14          ,;					// X3_TAMANHO
									2           ,;					// X3_DECIMAL
									"Val. Ret IVA",;					// X3_TITULO C(12)
									"Val. Ret IVA",;					// X3_TITSPA
									"Val. Ret IVA",;					// X3_TITENG
									"Val. Tot. Retención IVA.",;	// X3_DESCRIC C(25)
									"Val. Tot. Retención IVA.",;	// X3_DESCSPA
									"Val. Tot. Retención IVA.",;	// X3_DESCENG
									"@E  99,999,999,999.99",;		// X3_PICTURE
									"",; 								// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""   	,;				        	// X3_RELACAO
									"",;								// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									"" 	,;								// X3_CHECK
									""  ,;								// X3_TRIGGER
									"U" ,;								// X3_PROPRI
									"N" ,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									"" 	,;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									""  ,;								// X3_CBOX
									""  ,;								// X3_CBOXSPA
									""  ,;				  				// X3_CBOXENG
									""  ,;								// X3_PICTVAR
									""  ,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""  ,;								// X3_GRPSXG
									"" ,;								// X3_FOLDER
									"S"} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor Total de la")
					AADD(aHelpPor,"Retención IVA")
					AADD(aHelpSpa,"Valor Total de la")
					AADD(aHelpSpa,"Retención IVA")
					AADD(aHelpEng,"Valor Total de la")
					AADD(aHelpEng,"Retención IVA")
					PutSX1Help("P"+"F2_RETIVA", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				nOrden 	 += 1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)

				If  !SX3->(dbseek(PADR("F2_SALIVA",10)))
					aAdd(aSX3Cpos,{	"SF2"      ,;					// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"F2_SALIVA",;						// X3_CAMPO
									"N"     	,;						// X3_TIPO
									14          ,;					// X3_TAMANHO
									2           ,;					// X3_DECIMAL
									"Sdo Ret. IVA",;					// X3_TITULO C(12)
									"Sdo Ret. IVA",;					// X3_TITSPA
									"Sdo Ret. IVA",;					// X3_TITENG
									"Saldo Retención del IVA.",;	// X3_DESCRIC C(25)
									"Saldo Retención del IVA.",;	// X3_DESCSPA
									"Saldo Retención del IVA.",;	// X3_DESCENG
									"@E  99,999,999,999.99",;		// X3_PICTURE
									"",; 								// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""   	,;				        	// X3_RELACAO
									"",;								// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									"" 	,;								// X3_CHECK
									""  ,;								// X3_TRIGGER
									"U" ,;								// X3_PROPRI
									"N" ,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									"" 	,;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									""  ,;								// X3_CBOX
									""  ,;								// X3_CBOXSPA
									""  ,;				  				// X3_CBOXENG
									""  ,;								// X3_PICTVAR
									""  ,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""  ,;								// X3_GRPSXG
									"" ,;								// X3_FOLDER
									"S"} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Saldo Retención del IVA")
					AADD(aHelpSpa,"Saldo Retención del IVA")
					AADD(aHelpEng,"Saldo Retención del IVA")
					PutSX1Help("P"+"F2_SALIVA", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				nOrden 	 += 1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)

				If  !SX3->(dbseek(PADR("F2_RETSUSS",10)))
					aAdd(aSX3Cpos,{	"SF2"      ,;					// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"F2_RETSUSS",;					// X3_CAMPO
									"N"     	,;						// X3_TIPO
									14          ,;					// X3_TAMANHO
									2           ,;					// X3_DECIMAL
									"Val Ret SUSS",;					// X3_TITULO C(12)
									"Val Ret SUSS",;					// X3_TITSPA
									"Val Ret SUSS",;					// X3_TITENG
									"Val. Tot. Retención SUSS.",;	// X3_DESCRIC C(25)
									"Val. Tot. Retención SUSS.",;	// X3_DESCSPA
									"Val. Tot. Retención SUSS.",;	// X3_DESCENG
									"@E  99,999,999,999.99",;		// X3_PICTURE
									"",; 								// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""   	,;				        	// X3_RELACAO
									"",;								// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									"" 	,;								// X3_CHECK
									""  ,;								// X3_TRIGGER
									"U" ,;								// X3_PROPRI
									"N" ,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									"" 	,;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									""  ,;								// X3_CBOX
									""  ,;								// X3_CBOXSPA
									""  ,;				  				// X3_CBOXENG
									""  ,;								// X3_PICTVAR
									""  ,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""  ,;								// X3_GRPSXG
									"" ,;								// X3_FOLDER
									"S"} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Valor Total de la")
					AADD(aHelpPor,"Retención SUSS")
					AADD(aHelpSpa,"Valor Total de la")
					AADD(aHelpSpa,"Retención SUSS")
					AADD(aHelpEng,"Valor Total de la")
					AADD(aHelpEng,"Retención SUSS")
					PutSX1Help("P"+"F2_RETSUSS", aHelpPor,aHelpEng,aHelpSpa)
				Endif

				nOrden 	 += 1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)

				If  !SX3->(dbseek(PADR("F2_SALSUSS",10)))
					aAdd(aSX3Cpos,{	"SF2"      ,;					// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"F2_SALSUSS",;					// X3_CAMPO
									"N"     	,;						// X3_TIPO
									14          ,;					// X3_TAMANHO
									2           ,;					// X3_DECIMAL
									"Sdo Ret SUSS",;					// X3_TITULO C(12)
									"Sdo Ret SUSS",;					// X3_TITSPA
									"Sdo Ret SUSS",;					// X3_TITENG
									"Saldo Retención del SUSS.",;	// X3_DESCRIC C(25)
									"Saldo Retención del SUSS.",;	// X3_DESCSPA
									"Saldo Retención del SUSS.",;	// X3_DESCENG
									"@E  99,999,999,999.99",;		// X3_PICTURE
									"",; 								// X3_VALID
									"€€€€€€€€€€€€€€ "	,;				// X3_USADO
									""   	,;				        	// X3_RELACAO
									"",;								// X3_F3
									1	,;								// X3_NIVEL
									"þA",;								// X3_RESERV
									"" 	,;								// X3_CHECK
									""  ,;								// X3_TRIGGER
									"U" ,;								// X3_PROPRI
									"N" ,;								// X3_BROWSE
									"A"	,;								// X3_VISUAL
									"R"	,;								// X3_CONTEXT
									"" 	,;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									""  ,;								// X3_CBOX
									""  ,;								// X3_CBOXSPA
									""  ,;				  				// X3_CBOXENG
									""  ,;								// X3_PICTVAR
									""  ,;								// X3_WHEN
									""	,;								// X3_INIBRW
									""  ,;								// X3_GRPSXG
									"" ,;								// X3_FOLDER
									"S"} )								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Saldo Retención de SUSS")
					AADD(aHelpSpa,"Saldo Retención de SUSS")
					AADD(aHelpEng,"Saldo Retención de SUSS")
					PutSX1Help("P"+"F2_SALSUSS", aHelpPor,aHelpEng,aHelpSpa)
				Endif
 			Endif
 			If ( cAtu == "05" )
				DbSelectArea("SX6")
				DbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_FCHINSC"))
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;	// "X6_FIL"
					"MV_FCHINSC",;//"X6_VAR"
					"D",;	//"X6_TIPO"
					"Fecha de Inscripción",;	//"X6_DESCRIC"
					"Fecha de Inscripción",;	//"X6_DSCSPA"
					"Fecha de Inscripción",;	//"X6_DSCENG"
					'Formato DD/MM/AAAA',;	//"X6_DESC2"
					'Formato DD/MM/AAAA',;	//"X6_DSCSPA2"
					'Formato DD/MM/AAAA',;	//"X6_DSCENG2"
					'',;	//"X6_DESC3"
					'',;	//"X6_DSCSPA3"
					'',;	//"X6_DSCENG3"
					"",;	//"X6_CONTEUD"
					"",;	//"X6_CONTSPA"
					"",;	//"X6_CONTENG"
					"U",;	//"X6_PROPRI"
					""	})	//	"X6_PYME"
				Endif
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_NROINSC"))
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;	// "X6_FIL"
					"MV_NROINSC",;//"X6_VAR"
					"C",;	//"X6_TIPO"
					"Número de Inscripción",;	//"X6_DESCRIC"
					"Número de Inscripción",;	//"X6_DSCSPA"
					"Número de Inscripción",;	//"X6_DSCENG"
					'',;	//"X6_DESC2"
					'',;	//"X6_DSCSPA2"
					'',;	//"X6_DSCENG2"
					'',;	//"X6_DESC3"
					'',;	//"X6_DSCSPA3"
					'',;	//"X6_DSCENG3"
					"",;	//"X6_CONTEUD"
					"",;	//"X6_CONTSPA"
					"",;	//"X6_CONTENG"
					"U",;	//"X6_PROPRI"
					""	})	//	"X6_PYME"
				Endif
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_LIBINSC"))
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;	// "X6_FIL"
					"MV_LIBINSC",;//"X6_VAR"
					"C",;	//"X6_TIPO"
					"Libro Inscripción",;	//"X6_DESCRIC"
					"Libro Inscripción",;	//"X6_DSCSPA"
					"Libro Inscripción",;	//"X6_DSCENG"
					'',;	//"X6_DESC2"
					'',;	//"X6_DSCSPA2"
					'',;	//"X6_DSCENG2"
					'',;	//"X6_DESC3"
					'',;	//"X6_DSCSPA3"
					'',;	//"X6_DSCENG3"
					"",;	//"X6_CONTEUD"
					"",;	//"X6_CONTSPA"
					"",;	//"X6_CONTENG"
					"U",;	//"X6_PROPRI"
					""	})	//	"X6_PYME"
				Endif
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_TOMINSC"))
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;	// "X6_FIL"
					"MV_TOMINSC",;//"X6_VAR"
					"C",;	//"X6_TIPO"
					"Tomo Inscripción",;	//"X6_DESCRIC"
					"Tomo Inscripción",;	//"X6_DSCSPA"
					"Tomo Inscripción",;	//"X6_DSCENG"
					'',;	//"X6_DESC2"
					'',;	//"X6_DSCSPA2"
					'',;	//"X6_DSCENG2"
					'',;	//"X6_DESC3"
					'',;	//"X6_DSCSPA3"
					'',;	//"X6_DSCENG3"
					"",;	//"X6_CONTEUD"
					"",;	//"X6_CONTSPA"
					"",;	//"X6_CONTENG"
					"U",;	//"X6_PROPRI"
					""	})	//	"X6_PYME"
				Endif
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_FOLINSC"))
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;	// "X6_FIL"
					"MV_FOLINSC",;//"X6_VAR"
					"C",;	//"X6_TIPO"
					"Folio de Inscripción",;	//"X6_DESCRIC"
					"Folio de Inscripción",;	//"X6_DSCSPA"
					"Folio de Inscripción",;	//"X6_DSCENG"
					'',;	//"X6_DESC2"
					'',;	//"X6_DSCSPA2"
					'',;	//"X6_DSCENG2"
					'',;	//"X6_DESC3"
					'',;	//"X6_DSCSPA3"
					'',;	//"X6_DSCENG3"
					"",;	//"X6_CONTEUD"
					"",;	//"X6_CONTSPA"
					"",;	//"X6_CONTENG"
					"U",;	//"X6_PROPRI"
					""	})	//	"X6_PYME"
				Endif
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_TPSINSC"))
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;	// "X6_FIL"
					"MV_TPSINSC",;//"X6_VAR"
					"C",;	//"X6_TIPO"
					"Tipo Sociedad Inscripción",;	//"X6_DESCRIC"
					"Tipo Sociedad Inscripción",;	//"X6_DSCSPA"
					"Tipo Sociedad Inscripción",;	//"X6_DSCENG"
					'',;	//"X6_DESC2"
					'',;	//"X6_DSCSPA2"
					'',;	//"X6_DSCENG2"
					'',;	//"X6_DESC3"
					'',;	//"X6_DSCSPA3"
					'',;	//"X6_DSCENG3"
					"",;	//"X6_CONTEUD"
					"",;	//"X6_CONTSPA"
					"",;	//"X6_CONTENG"
					"U",;	//"X6_PROPRI"
					""	})	//	"X6_PYME"
				Endif
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_VARINSC"))
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;	// "X6_FIL"
					"MV_VARINSC",;//"X6_VAR"
					"C",;	//"X6_TIPO"
					"Varios Inscripción",;	//"X6_DESCRIC"
					"Varios Inscripción",;	//"X6_DSCSPA"
					"Varios Inscripción",;	//"X6_DSCENG"
					'',;	//"X6_DESC2"
					'',;	//"X6_DSCSPA2"
					'',;	//"X6_DSCENG2"
					'',;	//"X6_DESC3"
					'',;	//"X6_DSCSPA3"
					'',;	//"X6_DSCENG3"
					"",;	//"X6_CONTEUD"
					"",;	//"X6_CONTSPA"
					"",;	//"X6_CONTENG"
					"U",;	//"X6_PROPRI"
					""	})	//	"X6_PYME"
				Endif
 			EndIf
 			If ( cAtu == "06" )
 				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("FRE090", Len(SXB->XB_ALIAS))))
						//			"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",				"XB_DESCSPA",				"XB_DESCENG",				"XB_CONTEM"
					aAdd(aSXBCpos,{"FRE090",		"1",		"01",		"DB",			"Talao de Cheques",		"Talon de Cheques",		"Check Book",				"FRE"})
					aAdd(aSXBCpos,{"FRE090", 	"2",   	"01",   	"01",			"Banco+Agencia+Conta", 	"Banco+Agencia+Cuenta",	"Bank+Agency+Account",	"" })
					aAdd(aSXBCpos,{"FRE090", 	"4",		"01",		"01",			"Banco",					"Banco",					"Bank",					"FRE_BANCO" })
					aAdd(aSXBCpos,{"FRE090", 	"4",		"01",		"02",			"Agencia",					"Agencia",		   			"Agency",					"FRE_AGENCI" })
					aAdd(aSXBCpos,{"FRE090", 	"4",		"01",		"02",			"Conta",					"Cuenta",					"Account",					"FRE_CONTA" })
					aAdd(aSXBCpos,{"FRE090", 	"4",		"01",		"04",			"Talao",					"Talon",					"Book ",					"FRE_TALAO" })
					aAdd(aSXBCpos,{"FRE090", 	"5",		"01",		"",				"",							"",			   				"",							"FRE_TALAO" })
					aAdd(aSXBCpos,{"FRE090", 	"6",		"01",		"",				"",							"",							"",							"(Alltrim(FRE->FRE_BANCO) == Alltrim(cBcoSub) .AND. Alltrim(FRE->FRE_AGENCI) == Alltrim(cAgeSub) .AND. Alltrim(FRE->FRE_CONTA) == Alltrim(cCtaSub) .AND. Alltrim(FRE->FRE_TIPO) == Alltrim(cTipoTalao))"})
				EndIf
 			EndIf
 			If ( cAtu == "07" )
 				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RG3806"))
	 				aAdd(aSX6Cpos,{ "  "		,;										//	"X6_FIL"
									"MV_RG3806",;										//	"X6_VAR"
									"N"		,;											//	"X6_TIPO"
									"Régimen Especial Facilidades Pago ",;			// 	"X6_DESCRIC"
									"Régimen Especial Facilidades Pago ",;			// 	"X6_DSCSPA"
									"Régimen Especial Facilidades Pago ",;			// 	"X6_DSCENG"
									"",;												// 	"X6_DESC1"
									"",;												// 	"X6_DSCSPA1"
									"",;												// 	"X6_DSCENG1"
									"",;												//	"X6_DESC2"
									"",;												//	"X6_DSCSPA2"
									"",;												//	"X6_DSCENG2"
									"0",;												//	"X6_CONTEUD"
									"0",;												//	"X6_CONTSPA"
									"0",;												//	"X6_CONTENG"
									"U",;												//	"X6_PROPRI"
									"" })												//	"X6_PYME"
				EndIf
 			EndIf
		Case cPaisLoc == "PER"
			If ( cAtu == "01" )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ SED - Modalidades: ED_OPERADT                                                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				nOrden		:= ProxOrdem("SED") //Buscar el siguiente consecutivo para agregar los campos a la tabla SED
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))

				If  !SX3->(dbseek(PADR("ED_OPERADT",10)))
					aAdd(aSX3Cpos,{	"SED"      ,;				// X3_ARQUIVO
									aOrden[1,2],;					// X3_ORDEM
									"ED_OPERADT",;				// X3_CAMPO
									"C"     	,;					// X3_TIPO
									1           ,;					// X3_TAMANHO
									0           ,;					// X3_DECIMAL
									"Oper Adiant?",;				// X3_TITULO
									"Oper Antic",;					// X3_TITSPA
									"Advan. Oper?",; 			    // X3_TITENG
									"Operacao de Adiantamento?",;	// X3_DESCRIC
									"Operacion de Anticipo    ",;	// X3_DESCSPA
									"Advance Operation        ",;	// X3_DESCENG
									"@!"       		,;				// X3_PICTURE
									""           ,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									"'2'"   	,;				    // X3_RELACAO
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
									"1=Sim;2=Nao",;					// X3_CBOX
									"1=Si;2=No"  ,;					// X3_CBOXSPA
									"1=Yes;2=No" ,;				  	// X3_CBOXENG
									""  ,;							// X3_PICTVAR
									""  ,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""  ,;							// X3_GRPSXG
									"1" ,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indica si es operación de Anticipo.  ")
					AADD(aHelpSpa,"Indica si es operación de Anticipo.  ")
					AADD(aHelpEng,"Indica si es operación de Anticipo.  ")

					PutSX1Help("P"+"ED_OPERADT", aHelpPor,aHelpEng,aHelpSpa)

				Endif

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³MT101N - Grupo de preguntas psrs Facturas de Entrada                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				dbSelectArea("SX1")
				dbSetOrder(1)
				If  dbSeek("MT101N")
					RecLock("SX1",.F.)
					Replace X1_DEF05    with "Anticipo"
					Replace X1_DEFSPA5  with "Anticipo"
					Replace X1_DEFENG5  with "Anticipo"
					MsUnLock()
				EndIf
			Endif

		Case cPaisLoc=="COL"

			If ( cAtu == "01" )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se agregaN nuevos parámetros para el cálculo del 4xmil				                       	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				aAdd(aSX6Cpos,{ "  "		,;											//	"X6_FIL"
								"MV_IMP4MIL",;											//	"X6_VAR"
								"L"		,;												//	"X6_TIPO"
								"Indica si debe o no calcular el impuesto 4x1000  ",;	// 	"X6_DESCRIC"
								"Indica si debe o no calcular el impuesto 4x1000  ",;	// 	"X6_DSCSPA"
								"Indica si debe o no calcular el impuesto 4x1000  ",;	// 	"X6_DSCENG"
								"de Colombia.                                     ",;	// 	"X6_DESC1"
								"de Colombia.                                     ",;	// 	"X6_DSCSPA1"
								"de Colombia.                                     ",;	// 	"X6_DSCENG1"
								"",;													//	"X6_DESC2"
								"",;													//	"X6_DSCSPA2"
								"",;													//	"X6_DSCENG2"
								".T.",;													//	"X6_CONTEUD"
								".T.",;													//	"X6_CONTSPA"
								".T.",;													//	"X6_CONTENG"
								"U",;													//	"X6_PROPRI"
								"" })													//	"X6_PYME"

				aAdd(aSX6Cpos,{ "  "		,;											//	"X6_FIL"
								"MV_AL4XMIL",;											//	"X6_VAR"
								"N"		,;												//	"X6_TIPO"
								"Alicuota para el impuesto 4xMil Colombia         ",;	// 	"X6_DESCRIC"
								"Alicuota para el impuesto 4xMil Colombia         ",;	// 	"X6_DSCSPA"
								"Alicuota para el impuesto 4xMil Colombia         ",;	// 	"X6_DSCENG"
								"",;													// 	"X6_DESC1"
								"",;													// 	"X6_DSCSPA1"
								"",;													// 	"X6_DSCENG1"
								"",;													//	"X6_DESC2"
								"",;													//	"X6_DSCSPA2"
								"",;													//	"X6_DSCENG2"
								"0.4",;													//	"X6_CONTEUD"
								"0.4",;													//	"X6_CONTSPA"
								"0.4",;													//	"X6_CONTENG"
								"U",;													//	"X6_PROPRI"
								"" })													//	"X6_PYME"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Campo nuevo en SA6							                                              	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				cOrd := RetAsc("70",2,.F.)
				aAdd(aSX3Cpos,{	"SA6"      ,;					// X3_ARQUIVO
								cOrd      ,;					// X3_ORDEM
								"A6_IMP4MIL",;					// X3_CAMPO
								"C"     	,;					// X3_TIPO
								1          ,;					// X3_TAMANHO
								0          ,;					// X3_DECIMAL
								"Aplica 4xmil" 	,;				// X3_TITULO
								"Aplica 4xmil" 	,;				// X3_TITSPA
								"Aplica 4xmil"	,;				// X3_TITENG
								"Aplica imp. 4 x mil?     ",;	// X3_DESCRIC
								"Aplica imp. 4 x mil?     ",;	// X3_DESCSPA
								"Aplica imp. 4 x mil?     ",;	// X3_DESCENG
								""       		,;				// X3_PICTURE
								''           ,;					// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								'"S"' 	,;						// X3_RELACAO
								""	,;							// X3_F3
								0	,;							// X3_NIVEL
								"þA",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"U" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								"A"	,;							// X3_VISUAL
								"R"	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"S=Si;N=No",;					// X3_CBOX
								"S=Si;N=No",;					// X3_CBOXSPA
								"S=Si;N=No",;					// X3_CBOXENG
								""     	,;						// X3_PICTVAR
								""     	,;						// X3_WHEN
								""		,;						// X3_INIBRW
								""     	,;						// X3_GRPSXG
								"3"    	,;						// X3_FOLDER
								"S"} )							// X3_PYME

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Indica si la cuenta bancaria aplica   ")
				AADD(aHelpPor,"para el impuesto 4xmil.               ")
				AADD(aHelpSpa,"Indica si la cuenta bancaria aplica   ")
				AADD(aHelpSpa,"para el impuesto 4xmil.               ")
				AADD(aHelpEng,"Indica si la cuenta bancaria aplica   ")
				AADD(aHelpEng,"para el impuesto 4xmil.               ")

				PutSX1Help("P"+"A6_IMP4MIL", aHelpPor,aHelpEng,aHelpSpa)

			ElseIf (cAtu == "02")
				FSAtuSX3() //"TRM pactada en documentos de entrada y salida"

			ElseIf (cAtu == "03")
				dbSelectArea("SX3")
				dbSetOrder(2)
				If dbSeek("E2_DESCONT")
					RecLock("SX3",.F.)
						SX3->X3_VISUAL := "V"
					MsUnLock()
				EndIf

			EndIF

		Case cPaisLoc == "MEX"

			If ( cAtu == "01" )

				If !ObtCveTbl(cCatRet, cCatContr, cCatPais, cCatImp)
					Return
				EndIf

				nOrden		:= ProxOrdem("SFB")
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("FB_TRETSAT",10)))

					aAdd(aSX3Cpos,{"SFB",;							// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"FB_TRETSAT",;					// X3_CAMPO
									"C",;								// X3_TIPO
									2,;									// X3_TAMANHO
									0,;									// X3_DECIMAL
									"Tipo Reten.",;					// X3_TITULO
									"Tipo Reten.",;					// X3_TITSPA
									"Tipo Reten.",;					// X3_TITENG
									"Tipos de retenciones",;			// X3_DESCRIC
									"Tipos de retenciones",;			// X3_DESCSPA
									"Tipos de retenciones",;			// X3_DESCENG
									"",;								// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','" + cCatRet + "'+M->FB_TRETSAT) .And. vldRet(M->FB_TRETSAT)",;	// X3_VALID
									"€€€€€€€€€€€€€€ ",;				// X3_USADO
									"",;								// X3_RELACAO
									cCatRet,;							// X3_F3
									1,;									// X3_NIVEL
									"þA",;								// X3_RESERV
									"",;								// X3_CHECK
									"",;								// X3_TRIGGER
									"",;								// X3_PROPRI
									"S",;								// X3_BROWSE
									"A",;								// X3_VISUAL
									"R",;								// X3_CONTEXT
									"",;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									"",;								// X3_CBOX
									"",;								// X3_CBOXSPA
									"",;								// X3_CBOXENG
									"",;								// X3_PICTVAR
									"",;								// X3_WHEN
									"",;								// X3_INIBRW
									"",;								// X3_GRPSXG
									"",;								// X3_FOLDER
									""})								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo de retencion de acuerdo ")
					AADD(aHelpPor,"al catálogo del SAT.")
					AADD(aHelpSpa,"Tipo de retencion de acuerdo ")
					AADD(aHelpSpa,"al catálogo del SAT.")
					AADD(aHelpEng,"Tipo de retencion de acuerdo ")
					AADD(aHelpEng,"al catálogo del SAT.")

					PutSX1Help("P"+"FB_TRETSAT", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("FB_DESTRET",10)))

					aAdd(aSX3Cpos,{"SFB",;							// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"FB_DESTRET",;					// X3_CAMPO
									"C",;								// X3_TIPO
									100,;								// X3_TAMANHO
									0,;									// X3_DECIMAL
									"Desc. Reten",;					// X3_TITULO
									"Desc. Reten",;					// X3_TITSPA
									"Desc. Reten",;					// X3_TITENG
									"Descripción de la retención",;	// X3_DESCRIC
									"Descripción de la retención",;	// X3_DESCSPA
									"Descripción de la retención",;	// X3_DESCENG
									"@!",;								// X3_PICTURE
									"VldCveRet()",;					// X3_VALID
									"",;				// X3_USADO
									"",;								// X3_RELACAO
									"",;								// X3_F3
									1,;									// X3_NIVEL
									"þA",;								// X3_RESERV
									"",;								// X3_CHECK
									"",;								// X3_TRIGGER
									"",;								// X3_PROPRI
									"N",;								// X3_BROWSE
									"A",;								// X3_VISUAL
									"R",;								// X3_CONTEXT
									"",;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									"",;								// X3_CBOX
									"",;								// X3_CBOXSPA
									"",;								// X3_CBOXENG
									"",;								// X3_PICTVAR
									".F.",;								// X3_WHEN
									"",;								// X3_INIBRW
									"",;								// X3_GRPSXG
									"",;								// X3_FOLDER
									""})								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Descripción del tipo de ")
					AADD(aHelpPor,"retención.")
					AADD(aHelpSpa,"Descripción del tipo de ")
					AADD(aHelpSpa,"retención.")
					AADD(aHelpEng,"Descripción del tipo de ")
					AADD(aHelpEng,"retención.")

					PutSX1Help("P"+"FB_DESTRET", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				nOrden		:= ProxOrdem("SYA")
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("YA_CVESAT",10)))

					aAdd(aSX3Cpos,{"SYA",;							// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"YA_CVESAT",;						// X3_CAMPO
									"C",;								// X3_TIPO
									3,;									// X3_TAMANHO
									0,;									// X3_DECIMAL
									"Cve País",;						// X3_TITULO
									"Cve País",;						// X3_TITSPA
									"Cve País",;						// X3_TITENG
									"Clave País",;							// X3_DESCRIC
									"Clave País",;							// X3_DESCSPA
									"Clave País",;							// X3_DESCENG
									"",;								// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','" + cCatPais + "'+M->YA_CVESAT)",;	// X3_VALID
									"€€€€€€€€€€€€€€ ",;				// X3_USADO
									"",;								// X3_RELACAO
									cCatPais,;							// X3_F3
									1,;									// X3_NIVEL
									"þA",;								// X3_RESERV
									"",;								// X3_CHECK
									"",;								// X3_TRIGGER
									"",;								// X3_PROPRI
									"S",;								// X3_BROWSE
									"A",;								// X3_VISUAL
									"R",;								// X3_CONTEXT
									"",;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									"",;								// X3_CBOX
									"",;								// X3_CBOXSPA
									"",;								// X3_CBOXENG
									"",;								// X3_PICTVAR
									"",;								// X3_WHEN
									"",;								// X3_INIBRW
									"",;								// X3_GRPSXG
									"",;								// X3_FOLDER
									""})								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Clave del país de acuerdo ")
					AADD(aHelpPor,"al catálogo del SAT.")
					AADD(aHelpSpa,"Clave del país de acuerdo ")
					AADD(aHelpSpa,"al catálogo del SAT.")
					AADD(aHelpEng,"Clave del país de acuerdo ")
					AADD(aHelpEng,"al catálogo del SAT.")

					PutSX1Help("P"+"YA_CVESAT", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				nOrden		:= ProxOrdem("SA2")
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_CVESAT",10)))

					aAdd(aSX3Cpos,{"SA2",;							// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"A2_CVESAT",;						// X3_CAMPO
									"C",;								// X3_TIPO
									2,;									// X3_TAMANHO
									0,;									// X3_DECIMAL
									"Tipo Contrib",;					// X3_TITULO
									"Tipo Contrib",;					// X3_TITSPA
									"Tipo Contrib",;					// X3_TITENG
									"Tipo de contribuyente",;		// X3_DESCRIC
									"Tipo de contribuyente",;		// X3_DESCSPA
									"Tipo de contribuyente",;		// X3_DESCENG
									"",;								// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','" + cCatContr + "'+M->A2_CVESAT)",;	// X3_VALID
									"€€€€€€€€€€€€€€ ",;				// X3_USADO
									"",;								// X3_RELACAO
									cCatContr,;						// X3_F3
									1,;									// X3_NIVEL
									"þA",;								// X3_RESERV
									"",;								// X3_CHECK
									"",;								// X3_TRIGGER
									"",;								// X3_PROPRI
									"S",;								// X3_BROWSE
									"A",;								// X3_VISUAL
									"R",;								// X3_CONTEXT
									"",;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									"",;								// X3_CBOX
									"",;								// X3_CBOXSPA
									"",;								// X3_CBOXENG
									"",;								// X3_PICTVAR
									"",;								// X3_WHEN
									"",;								// X3_INIBRW
									"",;								// X3_GRPSXG
									"",;								// X3_FOLDER
									""})								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo de contribuyente sujeto ")
					AADD(aHelpPor,"a retención de acuerdo al ")
					AADD(aHelpPor,"catálogo del SAT.")
					AADD(aHelpSpa,"Tipo de contribuyente sujeto ")
					AADD(aHelpSpa,"a retención de acuerdo al ")
					AADD(aHelpSpa,"catálogo del SAT.")
					AADD(aHelpEng,"Tipo de contribuyente sujeto ")
					AADD(aHelpEng,"a retención de acuerdo al ")
					AADD(aHelpEng,"catálogo del SAT.")

					PutSX1Help("P"+"A2_CVESAT", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_RLRFC",10)))

					aAdd(aSX3Cpos,{"SA2",;							// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"A2_RLRFC",;						// X3_CAMPO
									"C",;								// X3_TIPO
									14,;								// X3_TAMANHO
									0,;									// X3_DECIMAL
									"RFC Repr.",;						// X3_TITULO
									"RFC Repr.",;						// X3_TITSPA
									"RFC Repr.",;						// X3_TITENG
									"RFC representante legal",;		// X3_DESCRIC
									"RFC representante legal",;		// X3_DESCSPA
									"RFC representante legal",;		// X3_DESCENG
									"@!",;								// X3_PICTURE
									"",;								// X3_VALID
									"€€€€€€€€€€€€€€ ",;				// X3_USADO
									"",;								// X3_RELACAO
									"",;								// X3_F3
									1,;									// X3_NIVEL
									"þA",;								// X3_RESERV
									"",;								// X3_CHECK
									"",;								// X3_TRIGGER
									"",;								// X3_PROPRI
									"S",;								// X3_BROWSE
									"A",;								// X3_VISUAL
									"R",;								// X3_CONTEXT
									"",;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									"",;								// X3_CBOX
									"",;								// X3_CBOXSPA
									"",;								// X3_CBOXENG
									"",;								// X3_PICTVAR
									"",;								// X3_WHEN
									"",;								// X3_INIBRW
									"",;								// X3_GRPSXG
									"",;								// X3_FOLDER
									""})								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"RFC del representante legal ")
					AADD(aHelpPor,"en México")
					AADD(aHelpSpa,"RFC del representante legal ")
					AADD(aHelpSpa,"en México")
					AADD(aHelpEng,"RFC del representante legal ")
					AADD(aHelpEng,"en México")

					PutSX1Help("P"+"A2_RLRFC", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_RLCURP",10)))

					aAdd(aSX3Cpos,{"SA2",;							// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"A2_RLCURP",;						// X3_CAMPO
									"C",;								// X3_TIPO
									18,;								// X3_TAMANHO
									0,;									// X3_DECIMAL
									"CURP Repr.",;					// X3_TITULO
									"CURP Repr.",;					// X3_TITSPA
									"CURP Repr.",;					// X3_TITENG
									"CURP representante legal",;	// X3_DESCRIC
									"CURP representante legal",;	// X3_DESCSPA
									"CURP representante legal",;	// X3_DESCENG
									"@!",;								// X3_PICTURE
									"",;								// X3_VALID
									"€€€€€€€€€€€€€€ ",;				// X3_USADO
									"",;								// X3_RELACAO
									"",;								// X3_F3
									1,;									// X3_NIVEL
									"þA",;								// X3_RESERV
									"",;								// X3_CHECK
									"",;								// X3_TRIGGER
									"",;								// X3_PROPRI
									"S",;								// X3_BROWSE
									"A",;								// X3_VISUAL
									"R",;								// X3_CONTEXT
									"",;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									"",;								// X3_CBOX
									"",;								// X3_CBOXSPA
									"",;								// X3_CBOXENG
									"",;								// X3_PICTVAR
									"",;								// X3_WHEN
									"",;								// X3_INIBRW
									"",;								// X3_GRPSXG
									"",;								// X3_FOLDER
									""})								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"CURP del representante ")
					AADD(aHelpPor,"legal en México.")
					AADD(aHelpSpa,"CURP del representante ")
					AADD(aHelpSpa,"legal en México.")
					AADD(aHelpEng,"CURP del representante ")
					AADD(aHelpEng,"legal en México.")

					PutSX1Help("P"+"A2_RLCURP", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_RLCVSAT",10)))

					aAdd(aSX3Cpos,{"SA2",;							// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"A2_RLCVSAT",;					// X3_CAMPO
									"C",;								// X3_TIPO
									2,;									// X3_TAMANHO
									0,;									// X3_DECIMAL
									"Tip Cont Repr",;					// X3_TITULO
									"Tip Cont Repr",;					// X3_TITSPA
									"Tip Cont Repr",;					// X3_TITENG
									"Tipo de contribuyente",;		// X3_DESCRIC
									"Tipo de contribuyente",;		// X3_DESCSPA
									"Tipo de contribuyente",;		// X3_DESCENG
									"",;								// X3_PICTURE
									"Vazio() .Or. EXISTCPO('SX5','" + cCatContr + "'+M->A2_RLCVSAT)",;	// X3_VALID
									"€€€€€€€€€€€€€€ ",;				// X3_USADO
									"",;								// X3_RELACAO
									cCatContr,;						// X3_F3
									1,;									// X3_NIVEL
									"þA",;								// X3_RESERV
									"",;								// X3_CHECK
									"",;								// X3_TRIGGER
									"",;								// X3_PROPRI
									"S",;								// X3_BROWSE
									"A",;								// X3_VISUAL
									"R",;								// X3_CONTEXT
									"",;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									"",;								// X3_CBOX
									"",;								// X3_CBOXSPA
									"",;								// X3_CBOXENG
									"",;								// X3_PICTVAR
									"",;								// X3_WHEN
									"",;								// X3_INIBRW
									"",;								// X3_GRPSXG
									"",;								// X3_FOLDER
									""})								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Tipo de contribuyente sujeto ")
					AADD(aHelpPor,"a retención de acuerdo al ")
					AADD(aHelpPor,"catálogo del SAT.")
					AADD(aHelpSpa,"Tipo de contribuyente sujeto ")
					AADD(aHelpSpa,"a retención de acuerdo al ")
					AADD(aHelpSpa,"catálogo del SAT.")
					AADD(aHelpEng,"Tipo de contribuyente sujeto ")
					AADD(aHelpEng,"a retención de acuerdo al ")
					AADD(aHelpEng,"catálogo del SAT.")

					PutSX1Help("P"+"A2_RLCVSAT", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_ESBENEF",10)))

					aAdd(aSX3Cpos,{"SA2",;							// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"A2_ESBENEF",;					// X3_CAMPO
									"C",;								// X3_TIPO
									1,;									// X3_TAMANHO
									0,;									// X3_DECIMAL
									"Benef. Efect.",;					// X3_TITULO
									"Benef. Efect.",;					// X3_TITSPA
									"Benef. Efect.",;					// X3_TITENG
									"Benef. Efect. Del cobro",;	// X3_DESCRIC
									"Benef. Efect. Del cobro",;	// X3_DESCSPA
									"Benef. Efect. Del cobro",;	// X3_DESCENG
									"",;								// X3_PICTURE
									'pertence("SN")',;				// X3_VALID
									"€€€€€€€€€€€€€€ ",;				// X3_USADO
									"",;								// X3_RELACAO
									"",;								// X3_F3
									1,;									// X3_NIVEL
									"þA",;								// X3_RESERV
									"",;								// X3_CHECK
									"",;								// X3_TRIGGER
									"",;								// X3_PROPRI
									"S",;								// X3_BROWSE
									"A",;								// X3_VISUAL
									"R",;								// X3_CONTEXT
									"",;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									"S=Si;N=No",;						// X3_CBOX
									"S=Si;N=No",;						// X3_CBOXSPA
									"S=Si;N=No",;						// X3_CBOXENG
									"",;								// X3_PICTVAR
									"",;								// X3_WHEN
									"",;								// X3_INIBRW
									"",;								// X3_GRPSXG
									"",;								// X3_FOLDER
									""})								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Expresar si el beneficiario del pago")
					AADD(aHelpPor," es la misma persona que retiene")
					AADD(aHelpSpa,"Expresar si el beneficiario del pago")
					AADD(aHelpSpa," es la misma persona que retiene")
					AADD(aHelpEng,"Expresar si el beneficiario del pago")
					AADD(aHelpEng," es la misma persona que retiene")

					PutSX1Help("P"+"A2_ESBENEF", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				nOrden		:= ProxOrdem("SEK")


				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("EK_XMLRET",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0
					aAdd(aSX3Cpos,{"SEK",;							// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"EK_XMLRET",;					// X3_CAMPO
									"C",;								// X3_TIPO
									60,;									// X3_TAMANHO
									0,;									// X3_DECIMAL
									"Archivo Xml",;					// X3_TITULO
									"Archivo Xml",;					// X3_TITSPA
									"Archivo Xml",;					// X3_TITENG
									"Archivo XML de retencion",;	// X3_DESCRIC
									"Archivo XML de retencion",;	// X3_DESCSPA
									"Archivo XML de retencion",;	// X3_DESCENG
									"",;								// X3_PICTURE
									"",;								// X3_VALID
									"€€€€€€€€€€€€€€ ",;				// X3_USADO
									"",;								// X3_RELACAO
									"",;								// X3_F3
									1,;									// X3_NIVEL
									"þA",;								// X3_RESERV
									"",;								// X3_CHECK
									"",;								// X3_TRIGGER
									"",;								// X3_PROPRI
									"S",;								// X3_BROWSE
									"A",;								// X3_VISUAL
									"R",;								// X3_CONTEXT
									"",;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									"",;								// X3_CBOX
									"",;								// X3_CBOXSPA
									"",;								// X3_CBOXENG
									"",;								// X3_PICTVAR
									"",;								// X3_WHEN
									"",;								// X3_INIBRW
									"",;								// X3_GRPSXG
									"",;								// X3_FOLDER
									""})								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Indica el nombre del archivo ")
					AADD(aHelpPor,"XML de retención.")
					AADD(aHelpSpa,"Indica si fueron generadas ")
					AADD(aHelpSpa,"XML de retención.")
					AADD(aHelpEng,"Indica si fueron generadas ")
					AADD(aHelpEng,"XML de retención.")

					PutSX1Help("P"+"EK_XMLRET", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif


				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("EK_UUID",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0
					aAdd(aSX3Cpos,{	"SEK"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"EK_UUID"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									36			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Folio Fiscal"	,;				// X3_TITULO
									"Folio Fiscal"	,;				// X3_TITSPA
									"Folio Fiscal"	,; 			    // X3_TITENG
									"Folio fiscal"	,;				// X3_DESCRIC
									"Folio fiscal"	,;				// X3_DESCSPA
									"Folio fiscal"	,;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Folio fiscal de timbrado CFDi")
					AADD(aHelpSpa,"Folio fiscal de timbrado CFDi")
					AADD(aHelpEng,"Folio fiscal de timbrado CFDi")

					PutSX1Help("P"+"EK_UUID", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				//EK_FECTIMB
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("EK_FECTIMB",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0
					aAdd(aSX3Cpos,{	"SEK"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"EK_FECTIMB",;					// X3_CAMPO
									"D"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Fecha Timbre"	,;				// X3_TITULO
									"Fecha Timbre"	,;				// X3_TITSPA
									"Fecha Timbre"	,; 			    // X3_TITENG
									"Fecha de timbrado CFDi"	,;	// X3_DESCRIC
									"Fecha de timbrado CFDi"	,;	// X3_DESCSPA
									"Fecha de timbrado CFDi"	,;	// X3_DESCENG
									""			,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha de timbrado CFDi")
					AADD(aHelpSpa,"Fecha de timbrado CFDi")
					AADD(aHelpEng,"Fecha de timbrado CFDi")

					PutSX1Help("P"+"EK_FECTIMB", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				//EK_FECANTF
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("EK_FECANTF",10)))
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0
					aAdd(aSX3Cpos,{	"SEK"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"EK_FECANTF",;					// X3_CAMPO
									"D"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Fch Canc Tim"	,;				// X3_TITULO
									"Fch Canc Tim"	,;				// X3_TITSPA
									"Fch Canc Tim"	,; 		    	// X3_TITENG
									"Fecha cancelacion timbre"	,;	// X3_DESCRIC
									"Fecha cancelacion timbre"	,;	// X3_DESCSPA
									"Fecha cancelacion timbre"	,;	// X3_DESCENG
									""			,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"N"	,;							// X3_BROWSE
									"V"	,;							// X3_VISUAL
									""	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha de cancelacion del timbre CFDi")
					AADD(aHelpSpa,"Fecha de cancelacion del timbre CFDi")
					AADD(aHelpEng,"Fecha de cancelacion del timbre CFDi")

					PutSX1Help("P"+"EK_FECANTF", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif

				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("EK_DCONCEP",10)))

					aAdd(aSX3Cpos,{"SEK",;							// X3_ARQUIVO
									aOrden[1,2],;						// X3_ORDEM
									"EK_DCONCEP",;					// X3_CAMPO
									"M",;								// X3_TIPO
									255,;								// X3_TAMANHO
									0,;									// X3_DECIMAL
									"Desc. Conc.",;					// X3_TITULO
									"Desc. Conc.",;					// X3_TITSPA
									"Desc. Conc.",;					// X3_TITENG
									"Descripción del concepto",;	// X3_DESCRIC
									"Descripción del concepto",;	// X3_DESCSPA
									"Descripción del concepto",;	// X3_DESCENG
									"@!",;								// X3_PICTURE
									"",;					// X3_VALID
									"€€€€€€€€€€€€€€ ",;				// X3_USADO
									"",;								// X3_RELACAO
									"",;								// X3_F3
									1,;									// X3_NIVEL
									"þA",;								// X3_RESERV
									"",;								// X3_CHECK
									"",;								// X3_TRIGGER
									"",;								// X3_PROPRI
									"S",;								// X3_BROWSE
									"V",;								// X3_VISUAL
									"R",;								// X3_CONTEXT
									"",;								// X3_OBRIGAT
									"",;								// X3_VLDUSER
									"",;								// X3_CBOX
									"",;								// X3_CBOXSPA
									"",;								// X3_CBOXENG
									"",;								// X3_PICTVAR
									"",;								// X3_WHEN
									"",;								// X3_INIBRW
									"",;								// X3_GRPSXG
									"",;								// X3_FOLDER
									""})								// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Descripción del concepto")
					AADD(aHelpPor," de retención.")
					AADD(aHelpSpa,"Descripción del concepto")
					AADD(aHelpSpa," de retención.")
					AADD(aHelpEng,"Descripción del concepto")
					AADD(aHelpEng," de retención.")

					PutSX1Help("P"+"EK_DCONCEP", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif

				dbSelectArea("SX6")
        		dbSetOrder(1)
        		If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_KP"))
        			aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
        				"MV_CFDI_KP",;													// "X6_VAR"
        				"C",;																// "X6_TIPO"
        				"CFDi: Complemento recibo de nómina, nombre y exten",;		// "X6_DESCRIC"
        				"CFDi: Complemento recibo de nómina, nombre y exten",;		// "X6_DSCSPA"
        				"CFDi: Complemento recibo de nómina, nombre y exten",;		// "X6_DSCENG"
        				"sión del archivo de la llave privada (.PEM)",;				// "X6_DESC2"
        				"sión del archivo de la llave privada (.PEM)",;				// "X6_DSCSPA2"
        				"sión del archivo de la llave privada (.PEM)",;				// "X6_DSCENG2"
        				"",;																// "X6_DESC3"
        				"",;																// "X6_DSCSPA3"
        				"",;																// "X6_DSCENG3"
        				"",;																// "X6_CONTEUD"
        				"",;																// "X6_CONTSPA"
        				"",;																// "X6_CONTENG"
        				"",;																// "X6_PROPRI"
        				""})																// "X6_PYME"
				Endif

				dbSelectArea("SX6")
				dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CP"))
		       	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
		       	"MV_CFDI_CP",;														// "X6_VAR"
		       	"C",;																	// "X6_TIPO"
		       	"CFDi: Complemento recibo de nómina, nombre y exten",;			// "X6_DESCRIC"
		       	"CFDi: Complemento recibo de nómina, nombre y exten",;			// "X6_DSCSPA"
		       	"CFDi: Complemento recibo de nómina, nombre y exten",;			// "X6_DSCENG"
		       	"sión del archivo del certificado (.PEM)",;						// "X6_DESC2"
		       	"sión del archivo del certificado (.PEM)",;						// "X6_DSCSPA2"
		       	"sión del archivo del certificado (.PEM)",;						// "X6_DSCENG2"
		       	"",;																	// "X6_DESC3"
		       	"",;																	// "X6_DSCSPA3"
		       	"",;																	// "X6_DSCENG3"
		       	"",;																	// "X6_CONTEUD"
		       	"",;																	// "X6_CONTSPA"
		       	"",;																	// "X6_CONTENG"
		       	"",;																	// "X6_PROPRI"
		       	""})																	// "X6_PYME"
				Endif

				dbSelectArea("SX6")
        		dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CS"))
		       	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
		       	"MV_CFDI_CS",;														// "X6_VAR"
		       	"C",;																	// "X6_TIPO"
		       	"CFDi: Complemento recibo de nómina, número de cert",;			// "X6_DESCRIC"
		       	"CFDi: Complemento recibo de nómina, número de cert",;			// "X6_DSCSPA"
		       	"CFDi: Complemento recibo de nómina, número de cert",;			// "X6_DSCENG"
		       	"ificado de sello digital",;										// "X6_DESC2"
		       	"ificado de sello digital",;										// "X6_DSCSPA2"
		       	"ificado de sello digital",;										// "X6_DSCENG2"
		       	"",;																	// "X6_DESC3"
		       	"",;																	// "X6_DSCSPA3"
		       	"",;																	// "X6_DSCENG3"
		       	"'",;																	// "X6_CONTEUD"
		       	"'",;																	// "X6_CONTSPA"
		       	"'",;																	// "X6_CONTENG"
		       	"",;																	// "X6_PROPRI"
		       	""})																	// "X6_PYME"
				Endif

				dbSelectArea("SX6")
				dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CL"))
		       	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
		       	"MV_CFDI_CL",;														// "X6_VAR"
		       	"C",;																	// "X6_TIPO"
		       	"CFDi: Complemento recibo de nómina, clave de auten",;			// "X6_DESCRIC"
		       	"CFDi: Complemento recibo de nómina, clave de auten",;			// "X6_DSCSPA"
		       	"CFDi: Complemento recibo de nómina, clave de auten",;			// "X6_DSCENG"
		       	"ticación o de la llave privada",;									// "X6_DESC2"
		       	"ticación o de la llave privada",;									// "X6_DSCSPA2"
		       	"ticación o de la llave privada",;									// "X6_DSCENG2"
		       	"",;																	// "X6_DESC3"
		       	"",;																	// "X6_DSCSPA3"
		       	"",;																	// "X6_DSCENG3"
		       	"",;																	// "X6_CONTEUD"
		       	"",;																	// "X6_CONTSPA"
		       	"",;																	// "X6_CONTENG"
		       	"U",;																	// "X6_PROPRI"
		       	""})																	// "X6_PYME"
				Endif

				dbSelectArea("SX6")
				dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RTCVRET"))
		       	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
		       	"MV_RTCVRET",;														// "X6_VAR"
		       	"C",;																	// "X6_TIPO"
		       	"Tabla generica del catalogo de retenciones del SAT",;			// "X6_DESCRIC"
		       	"Tabla generica del catalogo de retenciones del SAT",;			// "X6_DSCSPA"
		       	"Tabla generica del catalogo de retenciones del SAT",;			// "X6_DSCENG"
		       	"",;																	// "X6_DESC2"
		       	"",;									      							// "X6_DSCSPA2"
		       	"",;																	// "X6_DSCENG2"
		       	"",;																	// "X6_DESC3"
		       	"",;																	// "X6_DSCSPA3"
		       	"",;																	// "X6_DSCENG3"
		       	cCatRet,;																// "X6_CONTEUD"
		       	cCatRet,;																// "X6_CONTSPA"
		       	cCatRet,;																// "X6_CONTENG"
		       	"U",;																	// "X6_PROPRI"
		       	""})																	// "X6_PYME"
				Endif

				dbSelectArea("SX6")
				dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RTCVIMP"))
		       	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
		       	"MV_RTCVIMP",;														// "X6_VAR"
		       	"C",;																	// "X6_TIPO"
		       	"Tabla generica del catalogo de impuestos del SAT",;				// "X6_DESCRIC"
		       	"Tabla generica del catalogo de impuestos del SAT",;				// "X6_DSCSPA"
		       	"Tabla generica del catalogo de impuestos del SAT",;				// "X6_DSCENG"
		       	"",;																	// "X6_DESC2"
		       	"",;									      							// "X6_DSCSPA2"
		       	"",;																	// "X6_DSCENG2"
		       	"",;																	// "X6_DESC3"
		       	"",;																	// "X6_DSCSPA3"
		       	"",;																	// "X6_DSCENG3"
		       	cCatImp,;																// "X6_CONTEUD"
		       	cCatImp,;																// "X6_CONTSPA"
		       	cCatImp,;																// "X6_CONTENG"
		       	"U",;																	// "X6_PROPRI"
		       	""})																	// "X6_PYME"
				Endif

				dbSelectArea("SX6")
				dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RTCPAIS"))
		       	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
		       	"MV_RTCPAIS",;														// "X6_VAR"
		       	"C",;																	// "X6_TIPO"
		       	"Tabla generica del catalogo de países del SAT",;				// "X6_DESCRIC"
		       	"Tabla generica del catalogo de países del SAT",;				// "X6_DSCSPA"
		       	"Tabla generica del catalogo de países del SAT",;				// "X6_DSCENG"
		       	"",;																	// "X6_DESC2"
		       	"",;									      							// "X6_DSCSPA2"
		       	"",;																	// "X6_DSCENG2"
		       	"",;																	// "X6_DESC3"
		       	"",;																	// "X6_DSCSPA3"
		       	"",;																	// "X6_DSCENG3"
		       	cCatPais,;																// "X6_CONTEUD"
		       	cCatPais,;																// "X6_CONTSPA"
		       	cCatPais,;																// "X6_CONTENG"
		       	"U",;																	// "X6_PROPRI"
		       	""})																	// "X6_PYME"
				Endif

				dbSelectArea("SX6")
				dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RTCCONT"))
		       	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
		       	"MV_RTCCONT",;														// "X6_VAR"
		       	"C",;																	// "X6_TIPO"
		       	"Tabla generica del catalogo de Contribuyentes SAT",;			// "X6_DESCRIC"
		       	"Tabla generica del catalogo de Contribuyentes SAT",;			// "X6_DSCSPA"
		       	"Tabla generica del catalogo de Contribuyentes SAT",;			// "X6_DSCENG"
		       	"",;																	// "X6_DESC2"
		       	"",;									      							// "X6_DSCSPA2"
		       	"",;																	// "X6_DSCENG2"
		       	"",;																	// "X6_DESC3"
		       	"",;																	// "X6_DSCSPA3"
		       	"",;																	// "X6_DSCENG3"
		       	cCatContr,;															// "X6_CONTEUD"
		       	cCatContr,;															// "X6_CONTSPA"
		       	cCatContr,;															// "X6_CONTENG"
		       	"U",;																	// "X6_PROPRI"
		       	""})																	// "X6_PYME"
				Endif

				dbSelectArea("SX6")
				dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RETISR"))
		       	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
		       	"MV_RETISR",;															// "X6_VAR"
		       	"C",;																	// "X6_TIPO"
		       	"Códigos de retención de ISR",;										// "X6_DESCRIC"
		       	"Códigos de retención de ISR",;										// "X6_DSCSPA"
		       	"Códigos de retención de ISR",;										// "X6_DSCENG"
		       	"",;																	// "X6_DESC2"
		       	"",;									      							// "X6_DSCSPA2"
		       	"",;																	// "X6_DSCENG2"
		       	"",;																	// "X6_DESC3"
		       	"",;																	// "X6_DSCSPA3"
		       	"",;																	// "X6_DSCENG3"
		       	"",;																	// "X6_CONTEUD"
		       	"",;																	// "X6_CONTSPA"
		       	"",;																	// "X6_CONTENG"
		       	"U",;																	// "X6_PROPRI"
		       	""})																	// "X6_PYME"
				Endif

				dbSelectArea("SX6")
				dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RETIVAM"))
		       	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
		       	"MV_RETIVAM",;														// "X6_VAR"
		       	"C",;																	// "X6_TIPO"
		       	"Códigos de retención de IVA",;										// "X6_DESCRIC"
		       	"Códigos de retención de IVA",;										// "X6_DSCSPA"
		       	"Códigos de retención de IVA",;										// "X6_DSCENG"
		       	"",;																	// "X6_DESC2"
		       	"",;									      							// "X6_DSCSPA2"
		       	"",;																	// "X6_DSCENG2"
		       	"",;																	// "X6_DESC3"
		       	"",;																	// "X6_DSCSPA3"
		       	"",;																	// "X6_DSCENG3"
		       	"",;																	// "X6_CONTEUD"
		       	"",;																	// "X6_CONTSPA"
		       	"",;																	// "X6_CONTENG"
		       	"U",;																	// "X6_PROPRI"
		       	""})																	// "X6_PYME"
				Endif

				dbSelectArea("SX6")
				dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RETIEPS"))
		       	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
		       	"MV_RETIEPS",;														// "X6_VAR"
		       	"C",;																	// "X6_TIPO"
		       	"Códigos de retención de IEPS",;									// "X6_DESCRIC"
		       	"Códigos de retención de IEPS",;									// "X6_DSCSPA"
		       	"Códigos de retención de IEPS",;									// "X6_DSCENG"
		       	"",;																	// "X6_DESC2"
		       	"",;									      							// "X6_DSCSPA2"
		       	"",;																	// "X6_DSCENG2"
		       	"",;																	// "X6_DESC3"
		       	"",;																	// "X6_DSCSPA3"
		       	"",;																	// "X6_DSCENG3"
		       	"",;																	// "X6_CONTEUD"
		       	"",;																	// "X6_CONTSPA"
		       	"",;																	// "X6_CONTENG"
		       	"U",;																	// "X6_PROPRI"
		       	""})																	// "X6_PYME"
				Endif

				// MV_SRVPORT
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_SRVPORT"))
        			aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
					"MV_SRVPORT",;														// "X6_VAR"
					"N",;																	// "X6_TIPO"
					"CFDi: Puerto de salida de servidor de correo",;					// "X6_DESCRIC"
					"CFDi: Puerto de salida de servidor de correo",;					// "X6_DSCSPA"
					"CFDi: Puerto de salida de servidor de correo",;					// "X6_DSCENG"
					"",;																	// "X6_DESC2"
					"",;																	// "X6_DSCSPA2"
					"",;																	// "X6_DSCENG2"
					"",;																	// "X6_DESC3"
					"",;																	// "X6_DSCSPA3"
					"",;																	// "X6_DSCENG3"
					"",;																	// "X6_CONTEUD"
					"",;																	// "X6_CONTSPA"
					"",;																	// "X6_CONTENG"
					"",;																	// "X6_PROPRI"
					""})																	// "X6_PYME"
				Endif

				// MV_SRVPORT
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_RETZONE"))
        			aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),;							// "X6_FIL"
					"MV_RETZONE",;														// "X6_VAR"
					"C",;																	// "X6_TIPO"
					"Zona Horaria",;														// "X6_DESCRIC"
					"Zona Horaria",;														// "X6_DSCSPA"
					"Zona Horaria",;														// "X6_DSCENG"
					"",;																	// "X6_DESC2"
					"",;																	// "X6_DSCSPA2"
					"",;																	// "X6_DSCENG2"
					"",;																	// "X6_DESC3"
					"",;																	// "X6_DSCSPA3"
					"",;																	// "X6_DSCENG3"
					"",;																	// "X6_CONTEUD"
					"",;																	// "X6_CONTSPA"
					"",;																	// "X6_CONTENG"
					"",;																	// "X6_PROPRI"
					""})																	// "X6_PYME"
				Endif

				// MV_CFDSMAR
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDSMAR"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",					"X6_DSCSPA2",				"X6_DSCENG2",				"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDSMAR",	"C",			"CFDi: Carpeta local en donde se procesaran las fac",	"CFDi: Carpeta local en donde se procesaran las fac",	"CFDi: Carpeta local en donde se procesaran las fac",	"turas para generar el timbre.",		"turas para generar el timbre.",		"turas para generar el timbre.",		"",				"",				"",				"GetClientDir()",		"GetClientDir()",	"GetClientDir()",	"U",				""	})										// "X6_PYME"
				Endif

				// MV_CFDRECN
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDRETP"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",											"X6_DSCSPA2",									"X6_DSCENG2",									"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",							"X6_CONTSPA",							"X6_CONTENG",							"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDRETP",	"C",			"CFDi: Complemento retenciones, ruta del almac",	"CFDi: Complemento retenciones, ruta del almac",	"CFDi: Complemento retenciones, ruta del almac",	"én de ret. pagos (\Protheus_data\System\)",		"én de ret. pagos (\Protheus_data\System\)",		"én de ret. pagos (\Protheus_data\System\)",		"",				"",				"",				"GetSrvProfString('startpath','')+'\cfd\retPagos\'",	"GetSrvProfString('startpath','')+'\cfd\retPagos\'",	"GetSrvProfString('startpath','')+'\cfd\retPagos\'",	"U",				""	})
				Endif

				// MV_CFDI_US
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_US"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",						"X6_DSCSPA2",					"X6_DSCENG2",					"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_US",		"C",			"CFDi: Complemento recibo de nómina, usuario para c",	"CFDi: Complemento recibo de nómina, usuario para c",	"CFDi: Complemento recibo de nómina, usuario para c",	"onectarse al Servicio Web de PAC",		"onectarse al Servicio Web de PAC",		"onectarse al Servicio Web de PAC",		"",				"",				"",				"",					"",				"",				"U",				""	})
				Endif

				// MV_CFDI_CO
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CO"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",						"X6_DSCSPA2",					"X6_DSCENG2",					"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CO",	"C",			"CFDi: Complemento recibo de nómina, contraseña par",	"CFDi: Complemento recibo de nómina, contraseña par",	"CFDi: Complemento recibo de nómina, contraseña par",	"a conectarse al Servicio Web del PAC",	"a conectarse al Servicio Web del PAC",	"a conectarse al Servicio Web del PAC",	"",				"",				"",				"",					"",				"",				"U",				""	})
				Endif

				// MV_CFDI_PA
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_PA"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",								"X6_DSCSPA2",							"X6_DSCENG2",							"X6_DESC3",			"X6_DSCSPA3",		"X6_DSCENG3",		"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_PA",		"C",			"CFDi: Complemento recibo de nómina, nombre del ser",		"CFDi: Complemento recibo de nómina, nombre del ser",		"CFDi: Complemento recibo de nómina, nombre del ser",		"vicio web a utilizar: Ateb, Edicom, DaySoft, Digit",	"vicio web a utilizar: Ateb, Edicom, DaySoft, Digit",	"vicio web a utilizar: Ateb, Edicom, DaySoft, Digit",	"alFactura, FormasDig",	"alFactura, FormasDig",	"alFactura, FormasDig",	"",					"",				"",				"U",				""	})
				Endif

				// MV_CFDI_AM
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_AM"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",									"X6_DSCSPA2",								"X6_DSCENG2",								"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",		"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_AM",	"C",			"CFDi: Complemento recibo de nómina, ambiente de tr",		"CFDi: Complemento recibo de nómina, ambiente de tr",		"CFDi: Complemento recibo de nómina, ambiente de tr",		"abajo con el PAC: T=(Teste) Pruebas, P=Producción",	"abajo con el PAC: T=(Teste) Pruebas, P=Producción",	"abajo con el PAC: T=(Teste) Pruebas, P=Producción",	"",				"",				"",					"T",					"T",				"T",				"U",				""	})
				Endif

				// MV_CFDI_CE
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CE"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",						"X6_DSCSPA2",					"X6_DSCENG2",					"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CE",		"C",			"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"sión del archivo del certificado (.cer)",	"sión del archivo del certificado (.cer)",	"sión del archivo del certificado (.cer)",	"",				"",				"",				"",					"",				"",				"U",				""	})
				Endif

				// MV_CFDI_PR
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_PR"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",								"X6_DSCSPA2",							"X6_DSCENG2",							"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_PR",		"C",			"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"sión del archivo de la llave privada (.key/.pfx)",	"sión del archivo de la llave privada (.key/.pfx)",	"sión del archivo de la llave privada (.key/.pfx)",	"",				"",				"",				"",					"",				"",				"U",				""	})
				Endif

				// MV_PROXYSR
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYSR"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYSR",	"L",			"CFDi: Proxy Server para consumo de servicios web?",		"CFDi: Proxy Server para consumo de servicios web?",		"CFDi: Proxy Server para consumo de servicios web?",		"",				"",				"",				"",				"",				"",				".F.",					".F.",				".F.",				"U",				""	})
				Endif

				// MV_PROXYIP
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYIP"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",				"X6_DSCSPA",				"X6_DSCENG",				"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYIP",	"C",			"CFDi: IP del Proxy Server",		"CFDi: IP del Proxy Server",		"CFDi: IP del Proxy Server",		"",				"",				"",				"",				"",				"",				"",					"",				"",				"U",				""	})
				Endif

				// MV_PROXYPT
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYPT"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",				"X6_DSCSPA",				"X6_DSCENG",					"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYPT",	"N",			"CFDi: Puerto del Proxy Server",	"CFDi: Puerto del Proxy Server",	"CFDi: Puerto del Proxy Server",		"",				"",				"",				"",				"",				"",				"",					"",				"",				"U",				""	})
				Endif

				// MV_PROXYAW
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYAW"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",									"X6_DESC2",			"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYAW",	"L",			"CFDi: Autenticación al Proxy Server con credencial",	"CFDi: Autenticación al Proxy Server con credencial",	"CFDi: Autenticación al Proxy Server con credencial",		"es de Windows?",		"es de Windows?",		"es de Windows?",		"",				"",				"",				".F.",					".F.",				".F.",				"U",				""	})
				Endif

				// MV_PROXYUR
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYUR"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYUR",	"C",			"CFDi: Usuario para autenticación al Proxy Server",		"CFDi: Usuario para autenticación al Proxy Server",		"CFDi: Usuario para autenticación al Proxy Server",		"",				"",				"",					"",				"",				"",				"",					"",				"",				"U",				""	})
				Endif

				// MV_PROXYPW
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYPW"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYPW",	"C",			"CFDi: Contraseña para autenticación al Proxy Serve",	"CFDi: Contraseña para autenticación al Proxy Serve",	"CFDi: Contraseña para autenticación al Proxy Serve",	"r",				"r",				"r",					"",				"",				"",				"",					"",				"",				"U",				""	})
				Endif

				// MV_PROXYDM
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYDM"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYDM",	"C",			"CFDi: Dominio para autenticación al Proxy Server",		"CFDi: Dominio para autenticación al Proxy Server",		"CFDi: Dominio para autenticación al Proxy Server",		"",				"",				"",					"",				"",				"",				"",					"",				"",				"U",				""	})
				Endif

				// MV_CFDDIRS
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDDIRS"))
								// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",							"X6_DESC2",					"X6_DSCSPA2",				"X6_DSCENG2",			"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",							"X6_CONTSPA",							"X6_CONTENG",							"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDDIRS",		"C",			"Diretorio onde serao gravados os arquivos com as c",	"Directorio donde se grabaran los archivos con ",		"Directory to save the files containing the ",		"haves privadas e publicas.",		"claves privadas y publicas.",		"private and public keys.",	"",				"",				"",				"GetSrvProfString('startpath','')+'\cfd\llaves\'",		"GetSrvProfString('startpath','')+'\cfd\llaves\'",		"GetSrvProfString('startpath','')+'\cfd\llaves\'",		"S",				"N"	})
				Endif

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Rango de proveedores a consultar")
				aAdd(aHelpEng, "Rango de proveedores a consultar")
				aAdd(aHelpSpa, "Rango de proveedores a consultar")
				PutSX1Help("P"+".FINA9251.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Mes inicial del período de la ")
				aAdd(aHelpPor, "retención e información de pagos")
				aAdd(aHelpEng, "Mes inicial del período de la ")
				aAdd(aHelpEng, "retención e información de pagos")
				aAdd(aHelpSpa, "Mes inicial del período de la ")
				aAdd(aHelpSpa, "retención e información de pagos")
				PutSX1Help("P"+".FINA9252.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Mes final del periodo de la ")
				aAdd(aHelpPor, "retención e información de pagos")
				aAdd(aHelpEng, "Mes final del periodo de la ")
				aAdd(aHelpEng, "retención e información de pagos")
				aAdd(aHelpSpa, "Mes final del periodo de la ")
				aAdd(aHelpSpa, "retención e información de pagos")
				PutSX1Help("P"+".FINA9253.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Atributo requerido para la ")
				aAdd(aHelpPor, "expresión del ejercicio fiscal")
				aAdd(aHelpEng, "Atributo requerido para la ")
				aAdd(aHelpEng, "expresión del ejercicio fiscal")
				aAdd(aHelpSpa, "Atributo requerido para la ")
				aAdd(aHelpSpa, "expresión del ejercicio fiscal")
				PutSX1Help("P"+".FINA9254.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Requerido para precisar si el monto")
				aAdd(aHelpPor, " de la retención es considerado ")
				aAdd(aHelpPor, "pago definitivo o pago provisional")
				aAdd(aHelpEng, "Requerido para precisar si el monto")
				aAdd(aHelpEng, " de la retención es considerado ")
				aAdd(aHelpEng, "pago definitivo o pago provisional")
				aAdd(aHelpSpa, "Requerido para precisar si el monto")
				aAdd(aHelpSpa, " de la retención es considerado ")
				aAdd(aHelpSpa, "pago definitivo o pago provisional")
				PutSX1Help("P"+".FINA9255.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Fecha de inicio para consultar")
				aAdd(aHelpPor, " las ordenes de pago")
				aAdd(aHelpEng, "Fecha de inicio para consultar")
				aAdd(aHelpEng, " las ordenes de pago")
				aAdd(aHelpSpa, "Fecha de inicio para consultar")
				aAdd(aHelpSpa, " las ordenes de pago")
				PutSX1Help("P"+".FINA9256.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Fecha final para consultar las")
				aAdd(aHelpPor, " ordenes de pago")
				aAdd(aHelpEng, "Fecha final para consultar las")
				aAdd(aHelpEng, " ordenes de pago")
				aAdd(aHelpSpa, "Fecha final para consultar las")
				aAdd(aHelpSpa, " ordenes de pago")
				PutSX1Help("P"+".FINA9257.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Enviar por correo electrónico")
				aAdd(aHelpPor, " las constancias de retención")
				aAdd(aHelpEng, "Enviar por correo electrónico")
				aAdd(aHelpEng, " las constancias de retención")
				aAdd(aHelpSpa, "Enviar por correo electrónico")
				aAdd(aHelpSpa, " las constancias de retención")
				PutSX1Help("P"+".FINA9258.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Generar timbre fiscal digital")
				aAdd(aHelpEng, "Generar timbre fiscal digital")
				aAdd(aHelpSpa, "Generar timbre fiscal digital")
				PutSX1Help("P"+".FINA9259.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Filtrar las ordenes de pago que ya ")
				aAdd(aHelpPor, "cuentan con constancia de retención")
				aAdd(aHelpEng, "Filtrar las ordenes de pago que ya ")
				aAdd(aHelpEng, "cuentan con constancia de retención")
				aAdd(aHelpSpa, "Filtrar las ordenes de pago que ya ")
				aAdd(aHelpSpa, "cuentan con constancia de retención")
				PutSX1Help("P"+".FINA92510.",aHelpPor,aHelpEng,aHelpSpa)

				//				"X1_GRUPO",		"X1_ORDEM",	"X1_PERGUNT",				"X1_PERSPA",				"X1_PERENG",				"X1_VARIAVL",		"X1_TIPO",		"X1_TAMANHO",		"X1_DECIMAL",		"X1_PRESEL",		"X1_GSC",		"X1_VALID",				"X1_VAR01",		"X1_DEF01",		"X1_DEFSPA1",		"X1_DEFENG1",		"X1_CNT01",		"X1_VAR02",		"X1_DEF02",		"X1_DEFSPA2",		"X1_DEFENG2",		"X1_CNT02",		"X1_VAR03",		"X1_DEF03",		"X1_DEFSPA3",		"X1_DEFENG3",		"X1_CNT03",		"X1_VAR04",		"X1_DEF04",		"X1_DEFSPA4",		"X1_DEFENG4",		"X1_CNT04",		"X1_VAR05",		"X1_DEF05",		"X1_DEFSPA5",		"X1_DEFENG5",		"X1_CNT05",		"X1_F3",		"X1_PYME",		"X1_GRPSXG",		"X1_HELP",			"X1_PICTURE"
				Aadd(aSX1Cpos,{"FINA925",		"01",			"¿Proveedor?",			"¿Proveedor?",			"¿Proveedor?",			"MV_CH1",			"C",			99,					0,					0,					"G",			"fVendor(,,)",			"MV_PAR01",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9251.",		""})
				Aadd(aSX1Cpos,{"FINA925",		"02",			"¿Mes Inicial?",			"¿Mes Inicial?",			"¿Mes Inicial?",			"MV_CH2",			"N",			2,					0,					0,					"G",			"ValidMes(MV_PAR02)",	"MV_PAR02",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9252.",		""})
				Aadd(aSX1Cpos,{"FINA925",		"03",			"¿Mes Final?",			"¿Mes Final?",			"¿Mes Final?",			"MV_CH3",			"N",			2,					0,					0,					"G",			"ValidMes(MV_PAR03)",	"MV_PAR03",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9253.",		""})
				Aadd(aSX1Cpos,{"FINA925",		"04",			"¿Año?",					"¿Año?",					"¿Año?",					"MV_CH4",			"N",			4,					0,					0,					"G",			"ValidAnio(MV_PAR04)",	"MV_PAR04",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9254.",		""})
				Aadd(aSX1Cpos,{"FINA925",		"05",			"¿Tipo de Pago?",			"¿Tipo de Pago?",			"¿Tipo de Pago?",			"MV_CH5",			"C",			20,					0,					0,					"C",			"",							"MV_PAR05",		"Definitivo",		"Definitivo",		"Definitivo",		"",					"",					"Provisional",	"Provisional",	"Provisional",	"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9255.",		""})
				//Aadd(aSX1Cpos,{"FINA925",		"06",			"¿Ruta?",					"¿Ruta?",					"¿Ruta?",					"MV_CH6",			"C",			99,					0,					0,					"G",			"ObtDirXML()",			"MV_PAR06",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9256.",		""})
				Aadd(aSX1Cpos,{"FINA925",		"06",			"¿Fecha Inicio?",			"¿Fecha Inicio?",			"¿Fecha Inicio?",			"MV_CH6",			"D",			8,					0,					0,					"G",			"",							"MV_PAR06",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9256.",		""})
				Aadd(aSX1Cpos,{"FINA925",		"07",			"¿Fecha Final?",			"¿Fecha Final?",			"¿Fecha Final?",			"MV_CH7",			"D",			8,					0,					0,					"G",			"",							"MV_PAR07",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9257.",		""})
				Aadd(aSX1Cpos,{"FINA925",		"08",			"¿Envia email?",			"¿Envia email?",			"¿Envia email?",			"MV_CH8",			"C",			1,					0,					0,					"C",			"",							"MV_PAR08",		"Si",				"Si",				"Si",				"",					"",					"No",				"No",				"No",				"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9258.",		""})
				Aadd(aSX1Cpos,{"FINA925",		"09",			"¿Envía Timbrar?",		"¿Envía Timbrar?",		"¿Envía Timbrar?",		"MV_CH9",			"C",			1,					0,					0,					"C",			"",							"MV_PAR09",		"Si",				"Si",				"Si",				"",					"",					"No",				"No",				"No",				"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9259.",	""})
				Aadd(aSX1Cpos,{"FINA925",		"10",			"¿Filtra generadas?",	"¿Filtra generadas?",	"¿Filtra generadas?",	"MV_CHA",			"C",			1,					0,					0,					"C",			"",							"MV_PAR10",		"Si",				"Si",				"Si",				"",					"",					"No",				"No",				"No",				"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA92510.",	""})

				TbTRet(cCatRet)
				TbTContr(cCatContr)
				TbCPais(cCatPais)
				TbTImp(cCatImp)

			ElseIf ( cAtu == "02" )

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Proveedores a consultar")
				aAdd(aHelpEng, "Proveedores a consultar")
				aAdd(aHelpSpa, "Proveedores a consultar")
				PutSX1Help("P"+".FINA9261.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Fecha de inicio para consultar")
				aAdd(aHelpPor, " los folios fiscales")
				aAdd(aHelpEng, "Fecha de inicio para consultar")
				aAdd(aHelpEng, " los folios fiscales")
				aAdd(aHelpSpa, "Fecha de inicio para consultar")
				aAdd(aHelpSpa, " los folios fiscales")
				PutSX1Help("P"+".FINA9262.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Fecha final para consultar los")
				aAdd(aHelpPor, " folios fiscales")
				aAdd(aHelpEng, "Fecha final para consultar los")
				aAdd(aHelpEng, " folios fiscales")
				aAdd(aHelpSpa, "Fecha final para consultar los")
				aAdd(aHelpSpa, " folios fiscales")
				PutSX1Help("P"+".FINA9263.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Filtrar los folios fiscales que ya")
				aAdd(aHelpPor, " fueron cancelados")
				aAdd(aHelpEng, "Filtrar los folios fiscales que ya")
				aAdd(aHelpEng, " fueron cancelados")
				aAdd(aHelpSpa, "Filtrar los folios fiscales que ya")
				aAdd(aHelpSpa, " fueron cancelados")
				PutSX1Help("P"+".FINA9264.",aHelpPor,aHelpEng,aHelpSpa)

				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Ruta de los archivos XML")
				aAdd(aHelpEng, "Ruta de los archivos XML")
				aAdd(aHelpSpa, "Ruta de los archivos XML")
				PutSX1Help("P"+".FINA9265.",aHelpPor,aHelpEng,aHelpSpa)

				cDirXML := &(SuperGetmv( "MV_CFDRETP" , .F. , "GetSrvProfString('startpath','')+'\cfd\retPagos\'" ))

				//				"X1_GRUPO",		"X1_ORDEM",	"X1_PERGUNT",				"X1_PERSPA",				"X1_PERENG",				"X1_VARIAVL",		"X1_TIPO",		"X1_TAMANHO",		"X1_DECIMAL",		"X1_PRESEL",		"X1_GSC",		"X1_VALID",				"X1_VAR01",		"X1_DEF01",		"X1_DEFSPA1",		"X1_DEFENG1",		"X1_CNT01",		"X1_VAR02",		"X1_DEF02",		"X1_DEFSPA2",		"X1_DEFENG2",		"X1_CNT02",		"X1_VAR03",		"X1_DEF03",		"X1_DEFSPA3",		"X1_DEFENG3",		"X1_CNT03",		"X1_VAR04",		"X1_DEF04",		"X1_DEFSPA4",		"X1_DEFENG4",		"X1_CNT04",		"X1_VAR05",		"X1_DEF05",		"X1_DEFSPA5",		"X1_DEFENG5",		"X1_CNT05",		"X1_F3",		"X1_PYME",		"X1_GRPSXG",		"X1_HELP",			"X1_PICTURE"
				Aadd(aSX1Cpos,{"FINA926",		"01",			"¿Proveedor?",			"¿Proveedor?",			"¿Proveedor?",			"MV_CH1",			"C",			99,					0,					0,					"G",			"fVendor(,,)",			"MV_PAR01",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9261.",		""})
				Aadd(aSX1Cpos,{"FINA926",		"02",			"¿Fecha Inicio?",			"¿Fecha Inicio?",			"¿Fecha Inicio?",			"MV_CH2",			"D",			8,					0,					0,					"G",			"",							"MV_PAR02",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9262.",		""})
				Aadd(aSX1Cpos,{"FINA926",		"03",			"¿Fecha Final?",			"¿Fecha Final?",			"¿Fecha Final?",			"MV_CH3",			"D",			8,					0,					0,					"G",			"",							"MV_PAR03",		"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9263.",		""})
				Aadd(aSX1Cpos,{"FINA926",		"04",			"¿Filtra Canceladas?",	"¿Filtra Canceladas?",	"¿Filtra Canceladas?",	"MV_CH4",			"C",			1,					0,					0,					"C",			"",							"MV_PAR04",		"Si",				"Si",				"Si",				"",					"",					"No",				"No",				"No",				"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9264.",		""})
				Aadd(aSX1Cpos,{"FINA926",		"05",			"¿Ruta Archivos XML?",	"¿Ruta Archivos XML?",	"¿Ruta Archivos XML?",	"MV_CH5",			"C",			99,					0,					0,					"G",			"NaoVazio()",				"MV_PAR05",		"",					"",					"",					cDirXML,			"",					"",					"",					"",					cDirXML,			"",					"",					"",					"",					cDirXML,			"",					"",					"",					"",					"",					"",					"",					"",					"",					"",					"",				"",				"",					".FINA9265.",		""})

				If RETORDEM("SEK","EK_FILIAL+EK_FORNECE+EK_LOJA+EK_UUID") <= 1

					nOrden		:= ProxOrdemSIX("SEK") //Buscar el siguiente consecutivo para agregar Indices
					aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))

					aadd(aSiXCpos,{"SEK",;                                  //"INDICE"
						   			aOrden[1,1],;                             //"ORDEM"
						   			"EK_FILIAL+EK_FORNECE+EK_LOJA+EK_UUID",;  //"CHAVE"
						   			"Filial + Proveedor + Tienda + UUID" ,;   //"DESCRICAO"
						   			"Filial + Proveedor + Tienda + UUID",;    //"DESCSPA"
						   			"Filial + Proveedor + Tienda + UUID",;    //"DESCENG"
						   			"U",;                                     //"PROPRI"
						   			"",;                                      //"F3"
						   			"",;                                      //"NICKNAME"
						   			"S"})                                     //"SHOWPESQ"
				EndIf
			EndIf

	End Case

	RestArea(aArea)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Laura Medina        º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SX3 para la creación de nue- º±±
±±º          ³vos campos.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxOrdem(cTabla,cOrden)

Local nProxOrdem:= 0
Local aAreaSX3  := SX3->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabla)
		Do While SX3->X3_ARQUIVO == cTabla  .And. !SX3->(Eof())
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
-----------------------------------------------------------------------------
-----------------------------------------------------------------------------
--+-----------+----------+-------+---------------------+-------+----------+--
--|Programa   | LoadEmp  | Autor | Laura Medina        | Fecha |25/10/2013|--
--+-----------+----------+-------+---------------------+-------+----------+--
--|Descripcion|Carga laa posibles empresas.                               |--
--+-----------+-----------------------------------------------------------+--
--|Uso        | LoadEmp                                                   |--
--+-----------+-----------------------------------------------------------+--
--|                        ACTUALIZACIONES                                |--
--+-------------+--------+------------------------------------------------+--
--| Programador | Fecha  | Comentario                                     |--
--+-------------+--------+------------------------------------------------+--
--|             |        |                                                |--
--+-------------+--------+------------------------------------------------+--
-----------------------------------------------------------------------------
-----------------------------------------------------------------------------
*/
Static Function LoadEmp(aCpySM0)
Local aSM0		:= FWLoadSM0()
Local nloop     := 0
Local nloop1    := 0
Local lNoExiste := .T.
Local lVarPais  := .F.
Default aCpySM0 := {}

For nloop:=1 to Len(aSM0)
	If  nloop==1
		aAdd(aCpySM0,{aSM0[nloop,1],aSM0[nloop,6],""})
	Else
		lNoExiste := .T.
		For nloop1:=1 to len(aCpySM0)
		    If  aSM0[nloop,1] == aCpySM0[nloop1,1]
		    	lNoExiste := .F.
		    Endif
		Next nloop1
		If  lNoExiste
			aAdd(aCpySM0,{aSM0[nloop,1],aSM0[nloop,6],""})
		Endif
	Endif
Next nloop

For nloop1:=1 to len(aCpySM0)
	RpcSetType(3) //3=Nao consome licenca de uso
	RpcSetEnv(aCpySM0[nloop1,1])

	aCpySM0[nloop1,3] :=  cPaisLoc

	RpcClearEnv()
	OpenSm0Excl()
Next nloop1

For nloop:=1 to Len(aCpySM0)
	For nloop1:=1 to len(aCpySM0)
	    If  aCpySM0[nloop,3] != aCpySM0[nloop1,3]
	    	lVarPais := .T.
	    	Exit
	    Endif
	Next nloop1
	If  lVarPais
		Exit
	Endif
Next nloop

Return (lVarPais)


/*
-----------------------------------------------------------------------------
-----------------------------------------------------------------------------
--+-----------+----------+-------+---------------------+-------+----------+--
--|Programa   | MontaEmp | Autor | Laura Medina        | Fecha |25/10/2013|--
--+-----------+----------+-------+---------------------+-------+----------+--
--|Descripcion| Funcion que monta las empresas-Pais (solo diferentes).    |--
--+-----------+-----------------------------------------------------------+--
--|Uso        | LoadEmp                                                   |--
--+-----------+-----------------------------------------------------------+--
--|                        ACTUALIZACIONES                                |--
--+-------------+--------+------------------------------------------------+--
--| Programador | Fecha  | Comentario                                     |--
--+-------------+--------+------------------------------------------------+--
--|             |        |                                                |--
--+-------------+--------+------------------------------------------------+--
-----------------------------------------------------------------------------
-----------------------------------------------------------------------------
*/
Static Function MontaEmp(nChoice,aCpySM0)
	Local lRet 		:= .F.
	Local cOrd 		:= "1"
	Local aModulo 	:= {}
	Local oDlg		:= Nil
	Local oCombo	:= Nil
	Local oBtnOk	:= Nil
	Local oBtnCl	:= Nil
	Local nloop     := 0
	Local aListSM0  := {}

	For nloop:=1 to len(aCpySM0)
		aAdd( aListSM0, aCpySM0[nloop,1]+" - "+aCpySM0[nloop,2] )
	Next nloop

	nChoice 		:= 1

	//Monta array com os modulos

	DEFINE MSDIALOG oDlg FROM 00,00 TO 120,440 PIXEL TITLE OemToAnsi(STR0004) //"Seleccion Empresa..."

	@ 20,05 BUTTON oBtnOk Prompt STR0005 SIZE 45 ,10   FONT oDlg:oFont ACTION (lRet := .T., oDlg:End()) OF oDlg PIXEL //"OK"
	@ 20,60 BUTTON oBtnCl Prompt STR0006 SIZE 45 ,10   FONT oDlg:oFont ACTION (oDlg:End()) OF oDlg PIXEL 				  //"Cancelar"

	@05,05 COMBOBOX oCombo VAR cOrd ITEMS aListSM0 SIZE 206,36 PIXEL OF oDlg FONT oDlg:oFont

	oCombo:bChange := {|| nChoice := oCombo:nAt }
	oDlg:lEscClose := .F.

	ACTIVATE MSDIALOG oDlg CENTERED

Return ( lRet )

/*
-----------------------------------------------------------------------------
-----------------------------------------------------------------------------
--+-----------+----------+-------+---------------------+-------+----------+--
--|Programa   | ObtCveTbl| Autor | Luis Samaniego      | Fecha |19/05/2015|--
--+-----------+----------+-------+---------------------+-------+----------+--
--|Descripcion| Funcion que monta las empresas-Pais (solo diferentes).    |--
--+-----------+-----------------------------------------------------------+--
--|Uso        | LoadEmp                                                   |--
--+-----------+-----------------------------------------------------------+--
--|                        ACTUALIZACIONES                                |--
--+-------------+--------+------------------------------------------------+--
--| Programador | Fecha  | Comentario                                     |--
--+-------------+--------+------------------------------------------------+--
--|             |        |                                                |--
--+-------------+--------+------------------------------------------------+--
-----------------------------------------------------------------------------
-----------------------------------------------------------------------------
*/
Static Function ObtCveTbl(cCatRet, cCatContr, cCatPais, cCatImp)
Local cTitulo := OemToAnsi(STR0008)
Local nOpcA   := 0
Local lOK     := .F.
Private oDlg

Define msDialog oDlg Title cTitulo From 00,00 To 250, 400 Pixel

@ 020,015 Say STR0009 Size 095,8 Pixel Of oDlg
@ 020,110 msGet cCatRet Picture "@!" Size 040,8 Pixel Of oDlg
@ 040,015 Say STR0010 Size 095,8 Pixel Of oDlg
@ 040,110 msGet cCatContr Picture "@!" Size 040,8 Pixel Of oDlg
@ 060,015 Say STR0011 Size 095,8 Pixel Of oDlg
@ 060,110 msGet cCatPais Picture "@!" Size 040,8 Pixel Of oDlg
@ 080,015 Say STR0012 Size 095,8 Pixel Of oDlg
@ 080,110 msGet cCatImp Picture "@!" Size 040,8 Pixel Of oDlg

Activate msDialog oDlg On Init EnchoiceBar(oDlg, {||nOpcA := 1, oDlg:End()}, {||oDlg:End()}) Centered

	If nOpcA == 1 .And. !Empty(cCatRet) .And. !Empty(cCatContr) .And. !Empty(cCatPais) .And. !Empty(cCatImp)
		lOk := .T.
	EndIf

Return lOK

Static Function TbTRet(cTabla)
Local aSX5     := {}

	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))
	If !dbSeek( Space(Len(SX5->X5_FILIAL)) + cTabla )

		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cTabla, "Retenciones", "Retenciones", "Retenciones" })
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "01", "Servicios profesionales", "Servicios profesionales", "Servicios profesionales"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "02", "Regalías por derechos de autor", "Regalías por derechos de autor", "Regalías por derechos de autor"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "03", "Autotransporte terrestre de carga", "Autotransporte terrestre de carga", "Autotransporte terrestre de carga"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "04", "Servicios prestados por comisionistas", "Servicios prestados por comisionistas", "Servicios prestados por comisionistas"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "05", "Arrendamiento", "Arrendamiento", "Arrendamiento"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "06", "Enajenación de acciones.", "Enajenación de acciones.", "Enajenación de acciones."})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "07", "Enajenación de bienes objeto de la LIEPS", "Enajenación de bienes objeto de la LIEPS", "Enajenación de bienes objeto de la LIEPS"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "08", "Enajenación de bienes inmuebles consignada en escritura", "Enajenación de bienes inmuebles consignada en escritura", "Enajenación de bienes inmuebles consignada en escritura"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "09", "Enajenación de otros bienes, no consignada en escritura", "Enajenación de otros bienes, no consignada en escritura", "Enajenación de otros bienes, no consignada en escritura"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "10", "Adquisición de desperdicios industriales", "Adquisición de desperdicios industriales", "Adquisición de desperdicios industriales"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "11", "Adquisición de bienes consignada en escritura pública", "Adquisición de bienes consignada en escritura pública", "Adquisición de bienes consignada en escritura pública"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "12", "Adquisición de otros bienes, no consignada en escritura", "Adquisición de otros bienes, no consignada en escritura", "Adquisición de otros bienes, no consignada en escritura"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "13", "Otros retiros de AFORE.", "Otros retiros de AFORE.", "Otros retiros de AFORE."})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "14", "Dividendos o utilidades distribuidas.", "Dividendos o utilidades distribuidas.", "Dividendos o utilidades distribuidas."})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "15", "Remanente distribuible.", "Remanente distribuible.", "Remanente distribuible."})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "16", "Intereses.", "Intereses.", "Intereses."})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "17", "Arrendamiento en fideicomiso.", "Arrendamiento en fideicomiso.", "Arrendamiento en fideicomiso."})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "18", "Pagos realizados a favor de residentes en el extranjero", "Pagos realizados a favor de residentes en el extranjero", "Pagos realizados a favor de residentes en el extranjero"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "19", "Enajenación de acciones u operaciones en bolsa de valor", "Enajenación de acciones u operaciones en bolsa de valor", "Enajenación de acciones u operaciones en bolsa de valor"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "20", "Obtención de premios.", "Obtención de premios.", "Obtención de premios."})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "21", "Fideicomisos que no realizan actividades empresariales", "Fideicomisos que no realizan actividades empresariales", "Fideicomisos que no realizan actividades empresariales"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "22", "Planes personales de retiro.", "Planes personales de retiro.", "Planes personales de retiro."})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "23", "Intereses reales deducibles por créditos hipotecarios.", "Intereses reales deducibles por créditos hipotecarios.", "Intereses reales deducibles por créditos hipotecarios."})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "24", "Operaciones Financieras Derivadas de Capital", "Operaciones Financieras Derivadas de Capital", "Operaciones Financieras Derivadas de Capital"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "25", "Otro tipo de retenciones", "Otro tipo de retenciones", "Otro tipo de retenciones"})

		CargaTabla(aSX5)

	EndIf

Return

Static function TbTContr(cTabla)
Local aSX5     := {}

	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))
	If !dbSeek( Space(Len(SX5->X5_FILIAL)) + cTabla )

		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cTabla, "Tipo de contribuyente sujeto a retención", "Tipo de contribuyente sujeto a retención", "Tipo de contribuyente sujeto a retención" })
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "1", "Artistas, deportistas y espectáculos públicos", "Artistas, deportistas y espectáculos públicos", "Artistas, deportistas y espectáculos públicos"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "2", "Otras personas físicas", "Otras personas físicas", "Otras personas físicas"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "3", "Persona moral", "Persona moral", "Persona moral"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "4", "Fideicomiso", "Fideicomiso", "Fideicomiso"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "5", "Asociación en participación", "Asociación en participación", "Asociación en participación"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "6", "Organizaciones Internacionales o de gobierno", "Organizaciones Internacionales o de gobierno", "Organizaciones Internacionales o de gobierno"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "7", "Organizaciones exentas", "Organizaciones exentas", "Organizaciones exentas"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "8", "Agentes pagadores", "Agentes pagadores", "Agentes pagadores"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "9", "Otros", "Otros", "Otros"})

		CargaTabla(aSX5)

	EndIf

Return

Static Function TbCPais(cTabla)
Local aSX5     := {}

	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))
	If !dbSeek( Space(Len(SX5->X5_FILIAL)) + cTabla )

		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cTabla, "Países", "Países", "Países" })
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AF", "AFGANISTAN (EMIRATO ISLAMICO DE)", "AFGANISTAN (EMIRATO ISLAMICO DE)", "AFGANISTAN (EMIRATO ISLAMICO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AL", "ALBANIA (REPUBLICA DE)", "ALBANIA (REPUBLICA DE)", "ALBANIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "DE", "ALEMANIA (REPUBLICA FEDERAL DE)", "ALEMANIA (REPUBLICA FEDERAL DE)", "ALEMANIA (REPUBLICA FEDERAL DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AD", "ANDORRA (PRINCIPADO DE)", "ANDORRA (PRINCIPADO DE)", "ANDORRA (PRINCIPADO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AO", "ANGOLA (REPUBLICA DE)", "ANGOLA (REPUBLICA DE)", "ANGOLA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AI", "ANGUILA", "ANGUILA", "ANGUILA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AQ", "ANTARTIDA", "ANTARTIDA", "ANTARTIDA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AG", "ANTIGUA Y BARBUDA (COMUNIDAD BRITANICA DE NACIONES)", "ANTIGUA Y BARBUDA (COMUNIDAD BRITANICA DE NACIONES)", "ANTIGUA Y BARBUDA (COMUNIDAD BRITANICA DE NACIONES)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AN", "ANTILLAS NEERLANDESAS (TERRITORIO HOLANDES DE ULTRAMAR)", "ANTILLAS NEERLANDESAS (TERRITORIO HOLANDES DE ULTRAMAR)", "ANTILLAS NEERLANDESAS (TERRITORIO HOLANDES DE ULTRAMAR)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SA", "ARABIA SAUDITA (REINO DE)", "ARABIA SAUDITA (REINO DE)", "ARABIA SAUDITA (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "DZ", "ARGELIA (REPUBLICA DEMOCRATICA Y POPULAR DE)", "ARGELIA (REPUBLICA DEMOCRATICA Y POPULAR DE)", "ARGELIA (REPUBLICA DEMOCRATICA Y POPULAR DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AR", "ARGENTINA (REPUBLICA)", "ARGENTINA (REPUBLICA)", "ARGENTINA (REPUBLICA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AM", "ARMENIA (REPUBLICA DE)", "ARMENIA (REPUBLICA DE)", "ARMENIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AW", "ARUBA (TERRITORIO HOLANDES DE ULTRAMAR)", "ARUBA (TERRITORIO HOLANDES DE ULTRAMAR)", "ARUBA (TERRITORIO HOLANDES DE ULTRAMAR)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AU", "AUSTRALIA (COMUNIDAD DE)", "AUSTRALIA (COMUNIDAD DE)", "AUSTRALIA (COMUNIDAD DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AT", "AUSTRIA (REPUBLICA DE)", "AUSTRIA (REPUBLICA DE)", "AUSTRIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AZ", "AZERBAIJAN (REPUBLICA AZERBAIJANI)", "AZERBAIJAN (REPUBLICA AZERBAIJANI)", "AZERBAIJAN (REPUBLICA AZERBAIJANI)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BS", "BAHAMAS (COMUNIDAD DE LAS)", "BAHAMAS (COMUNIDAD DE LAS)", "BAHAMAS (COMUNIDAD DE LAS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BH", "BAHREIN (ESTADO DE)", "BAHREIN (ESTADO DE)", "BAHREIN (ESTADO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BD", "BANGLADESH (REPUBLICA POPULAR DE)", "BANGLADESH (REPUBLICA POPULAR DE)", "BANGLADESH (REPUBLICA POPULAR DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BB", "BARBADOS (COMUNIDAD BRITANICA DE NACIONES)", "BARBADOS (COMUNIDAD BRITANICA DE NACIONES)", "BARBADOS (COMUNIDAD BRITANICA DE NACIONES)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BE", "BELGICA (REINO DE)", "BELGICA (REINO DE)", "BELGICA (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BZ", "BELICE", "BELICE", "BELICE"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BJ", "BENIN (REPUBLICA DE)", "BENIN (REPUBLICA DE)", "BENIN (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BM", "BERMUDAS", "BERMUDAS", "BERMUDAS"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BY", "BIELORRUSIA (REPUBLICA DE)", "BIELORRUSIA (REPUBLICA DE)", "BIELORRUSIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BO", "BOLIVIA (REPUBLICA DE)", "BOLIVIA (REPUBLICA DE)", "BOLIVIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BA", "BOSNIA Y HERZEGOVINA", "BOSNIA Y HERZEGOVINA", "BOSNIA Y HERZEGOVINA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BW", "BOTSWANA (REPUBLICA DE)", "BOTSWANA (REPUBLICA DE)", "BOTSWANA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BR", "BRASIL (REPUBLICA FEDERATIVA DE)", "BRASIL (REPUBLICA FEDERATIVA DE)", "BRASIL (REPUBLICA FEDERATIVA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BN", "BRUNEI (ESTADO DE) (RESIDENCIA DE PAZ)", "BRUNEI (ESTADO DE) (RESIDENCIA DE PAZ)", "BRUNEI (ESTADO DE) (RESIDENCIA DE PAZ)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BG", "BULGARIA (REPUBLICA DE)", "BULGARIA (REPUBLICA DE)", "BULGARIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BF", "BURKINA FASO", "BURKINA FASO", "BURKINA FASO"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BI", "BURUNDI (REPUBLICA DE)", "BURUNDI (REPUBLICA DE)", "BURUNDI (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BT", "BUTAN (REINO DE)", "BUTAN (REINO DE)", "BUTAN (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CV", "CABO VERDE (REPUBLICA DE)", "CABO VERDE (REPUBLICA DE)", "CABO VERDE (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TD", "CHAD (REPUBLICA DEL)", "CHAD (REPUBLICA DEL)", "CHAD (REPUBLICA DEL)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "KY", "CAIMAN (ISLAS)", "CAIMAN (ISLAS)", "CAIMAN (ISLAS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "KH", "CAMBOYA (REINO DE)", "CAMBOYA (REINO DE)", "CAMBOYA (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CM", "CAMERUN (REPUBLICA DEL)", "CAMERUN (REPUBLICA DEL)", "CAMERUN (REPUBLICA DEL)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CA", "CANADA", "CANADA", "CANADA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CL", "CHILE (REPUBLICA DE)", "CHILE (REPUBLICA DE)", "CHILE (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CN", "CHINA (REPUBLICA POPULAR)", "CHINA (REPUBLICA POPULAR)", "CHINA (REPUBLICA POPULAR)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CY", "CHIPRE (REPUBLICA DE)", "CHIPRE (REPUBLICA DE)", "CHIPRE (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "VA", "CIUDAD DEL VATICANO (ESTADO DE LA)", "CIUDAD DEL VATICANO (ESTADO DE LA)", "CIUDAD DEL VATICANO (ESTADO DE LA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CC", "COCOS (KEELING, ISLAS AUSTRALIANAS)", "COCOS (KEELING, ISLAS AUSTRALIANAS)", "COCOS (KEELING, ISLAS AUSTRALIANAS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CO", "COLOMBIA (REPUBLICA DE)", "COLOMBIA (REPUBLICA DE)", "COLOMBIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "KM", "COMORAS (ISLAS)", "COMORAS (ISLAS)", "COMORAS (ISLAS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CG", "CONGO (REPUBLICA DEL)", "CONGO (REPUBLICA DEL)", "CONGO (REPUBLICA DEL)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CK", "COOK (ISLAS)", "COOK (ISLAS)", "COOK (ISLAS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "KP", "COREA (REPUBLICA DEMOCRATICA DE COREA DEL NORTE)", "COREA (REPUBLICA DEMOCRATICA DE COREA DEL NORTE)", "COREA (REPUBLICA DEMOCRATICA DE COREA DEL NORTE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "KR", "COREA (REPUBLICA DE) (COREA DEL SUR)", "COREA (REPUBLICA DE) (COREA DEL SUR)", "COREA (REPUBLICA DE) (COREA DEL SUR)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CI", "COSTA DE MARFIL (REPUBLICA DE LA)", "COSTA DE MARFIL (REPUBLICA DE LA)", "COSTA DE MARFIL (REPUBLICA DE LA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CR", "COSTA RICA (REPUBLICA DE)", "COSTA RICA (REPUBLICA DE)", "COSTA RICA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "HR", "CROACIA (REPUBLICA DE)", "CROACIA (REPUBLICA DE)", "CROACIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CU", "CUBA (REPUBLICA DE)", "CUBA (REPUBLICA DE)", "CUBA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "DK", "DINAMARCA (REINO DE)", "DINAMARCA (REINO DE)", "DINAMARCA (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "DJ", "DJIBOUTI (REPUBLICA DE)", "DJIBOUTI (REPUBLICA DE)", "DJIBOUTI (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "DM", "DOMINICA (COMUNIDAD DE)", "DOMINICA (COMUNIDAD DE)", "DOMINICA (COMUNIDAD DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "EC", "ECUADOR (REPUBLICA DEL)", "ECUADOR (REPUBLICA DEL)", "ECUADOR (REPUBLICA DEL)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "EG", "EGIPTO (REPUBLICA ARABE DE)", "EGIPTO (REPUBLICA ARABE DE)", "EGIPTO (REPUBLICA ARABE DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SV", "EL SALVADOR (REPUBLICA DE)", "EL SALVADOR (REPUBLICA DE)", "EL SALVADOR (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AE", "EMIRATOS ARABES UNIDOS", "EMIRATOS ARABES UNIDOS", "EMIRATOS ARABES UNIDOS"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "ER", "ERITREA (ESTADO DE)", "ERITREA (ESTADO DE)", "ERITREA (ESTADO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SI", "ESLOVENIA (REPUBLICA DE)", "ESLOVENIA (REPUBLICA DE)", "ESLOVENIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "ES", "ESPAÑA (REINO DE)", "ESPAÑA (REINO DE)", "ESPAÑA (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "FM", "ESTADO FEDERADO DE MICRONESIA", "ESTADO FEDERADO DE MICRONESIA", "ESTADO FEDERADO DE MICRONESIA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "US", "ESTADOS UNIDOS DE AMERICA", "ESTADOS UNIDOS DE AMERICA", "ESTADOS UNIDOS DE AMERICA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "EE", "ESTONIA (REPUBLICA DE)", "ESTONIA (REPUBLICA DE)", "ESTONIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "ET", "ETIOPIA (REPUBLICA DEMOCRATICA FEDERAL)", "ETIOPIA (REPUBLICA DEMOCRATICA FEDERAL)", "ETIOPIA (REPUBLICA DEMOCRATICA FEDERAL)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "FJ", "FIDJI (REPUBLICA DE)", "FIDJI (REPUBLICA DE)", "FIDJI (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PH", "FILIPINAS (REPUBLICA DE LAS)", "FILIPINAS (REPUBLICA DE LAS)", "FILIPINAS (REPUBLICA DE LAS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "FI", "FINLANDIA (REPUBLICA DE)", "FINLANDIA (REPUBLICA DE)", "FINLANDIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "FR", "FRANCIA (REPUBLICA FRANCESA)", "FRANCIA (REPUBLICA FRANCESA)", "FRANCIA (REPUBLICA FRANCESA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GA", "GABONESA (REPUBLICA)", "GABONESA (REPUBLICA)", "GABONESA (REPUBLICA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GM", "GAMBIA (REPUBLICA DE LA)", "GAMBIA (REPUBLICA DE LA)", "GAMBIA (REPUBLICA DE LA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GE", "GEORGIA (REPUBLICA DE)", "GEORGIA (REPUBLICA DE)", "GEORGIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GH", "GHANA (REPUBLICA DE)", "GHANA (REPUBLICA DE)", "GHANA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GI", "GIBRALTAR (R.U.)", "GIBRALTAR (R.U.)", "GIBRALTAR (R.U.)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GD", "GRANADA", "GRANADA", "GRANADA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GR", "GRECIA (REPUBLICA HELENICA)", "GRECIA (REPUBLICA HELENICA)", "GRECIA (REPUBLICA HELENICA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GL", "GROENLANDIA (DINAMARCA)", "GROENLANDIA (DINAMARCA)", "GROENLANDIA (DINAMARCA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GP", "GUADALUPE (DEPARTAMENTO DE)", "GUADALUPE (DEPARTAMENTO DE)", "GUADALUPE (DEPARTAMENTO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GU", "GUAM (E.U.A.)", "GUAM (E.U.A.)", "GUAM (E.U.A.)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GT", "GUATEMALA (REPUBLICA DE)", "GUATEMALA (REPUBLICA DE)", "GUATEMALA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GG", "GUERNSEY", "GUERNSEY", "GUERNSEY"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GW", "GUINEA-BISSAU (REPUBLICA DE)", "GUINEA-BISSAU (REPUBLICA DE)", "GUINEA-BISSAU (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GQ", "GUINEA ECUATORIAL (REPUBLICA DE)", "GUINEA ECUATORIAL (REPUBLICA DE)", "GUINEA ECUATORIAL (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GN", "GUINEA (REPUBLICA DE)", "GUINEA (REPUBLICA DE)", "GUINEA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GF", "GUYANA FRANCESA", "GUYANA FRANCESA", "GUYANA FRANCESA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GY", "GUYANA (REPUBLICA COOPERATIVA DE)", "GUYANA (REPUBLICA COOPERATIVA DE)", "GUYANA (REPUBLICA COOPERATIVA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "HT", "HAITI (REPUBLICA DE)", "HAITI (REPUBLICA DE)", "HAITI (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "HN", "HONDURAS (REPUBLICA DE)", "HONDURAS (REPUBLICA DE)", "HONDURAS (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "HK", "HONG KONG (REGION ADMINISTRATIVA DE LA REPUBLICA)", "HONG KONG (REGION ADMINISTRATIVA DE LA REPUBLICA)", "HONG KONG (REGION ADMINISTRATIVA DE LA REPUBLICA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "HU", "HUNGRIA (REPUBLICA DE)", "HUNGRIA (REPUBLICA DE)", "HUNGRIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "IN", "INDIA (REPUBLICA DE)", "INDIA (REPUBLICA DE)", "INDIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "ID", "INDONESIA (REPUBLICA DE)", "INDONESIA (REPUBLICA DE)", "INDONESIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "IQ", "IRAK (REPUBLICA DE)", "IRAK (REPUBLICA DE)", "IRAK (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "IR", "IRAN (REPUBLICA ISLAMICA DEL)", "IRAN (REPUBLICA ISLAMICA DEL)", "IRAN (REPUBLICA ISLAMICA DEL)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "IE", "IRLANDA (REPUBLICA DE)", "IRLANDA (REPUBLICA DE)", "IRLANDA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "IS", "ISLANDIA (REPUBLICA DE)", "ISLANDIA (REPUBLICA DE)", "ISLANDIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BV", "ISLA BOUVET", "ISLA BOUVET", "ISLA BOUVET"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "IM", "ISLA DE MAN", "ISLA DE MAN", "ISLA DE MAN"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AX", "ISLAS ALAND", "ISLAS ALAND", "ISLAS ALAND"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "FO", "ISLAS FEROE", "ISLAS FEROE", "ISLAS FEROE"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GS", "ISLAS GEORGIA Y SANDWICH DEL SUR", "ISLAS GEORGIA Y SANDWICH DEL SUR", "ISLAS GEORGIA Y SANDWICH DEL SUR"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "HM", "ISLAS HEARD Y MCDONALD", "ISLAS HEARD Y MCDONALD", "ISLAS HEARD Y MCDONALD"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "FK", "ISLAS MALVINAS (R.U.)", "ISLAS MALVINAS (R.U.)", "ISLAS MALVINAS (R.U.)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MP", "ISLAS MARIANAS SEPTENTRIONALES", "ISLAS MARIANAS SEPTENTRIONALES", "ISLAS MARIANAS SEPTENTRIONALES"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MH", "ISLAS MARSHALL", "ISLAS MARSHALL", "ISLAS MARSHALL"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "UM", "ISLAS MENORES DE ULTRAMAR DE ESTADOS UNIDOS DE AMERICA", "ISLAS MENORES DE ULTRAMAR DE ESTADOS UNIDOS DE AMERICA", "ISLAS MENORES DE ULTRAMAR DE ESTADOS UNIDOS DE AMERICA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SB", "ISLAS SALOMON (COMUNIDAD BRITANICA DE NACIONES)", "ISLAS SALOMON (COMUNIDAD BRITANICA DE NACIONES)", "ISLAS SALOMON (COMUNIDAD BRITANICA DE NACIONES)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SJ", "ISLAS SVALBARD Y JAN MAYEN (NORUEGA)", "ISLAS SVALBARD Y JAN MAYEN (NORUEGA)", "ISLAS SVALBARD Y JAN MAYEN (NORUEGA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TK", "ISLAS TOKELAU", "ISLAS TOKELAU", "ISLAS TOKELAU"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "WF", "ISLAS WALLIS Y FUTUNA", "ISLAS WALLIS Y FUTUNA", "ISLAS WALLIS Y FUTUNA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "IL", "ISRAEL (ESTADO DE)", "ISRAEL (ESTADO DE)", "ISRAEL (ESTADO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "IT", "ITALIA (REPUBLICA ITALIANA)", "ITALIA (REPUBLICA ITALIANA)", "ITALIA (REPUBLICA ITALIANA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "JM", "JAMAICA", "JAMAICA", "JAMAICA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "JP", "JAPON", "JAPON", "JAPON"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "JE", "JERSEY", "JERSEY", "JERSEY"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "JO", "JORDANIA (REINO HACHEMITA DE)", "JORDANIA (REINO HACHEMITA DE)", "JORDANIA (REINO HACHEMITA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "KZ", "KAZAKHSTAN (REPUBLICA DE)", "KAZAKHSTAN (REPUBLICA DE)", "KAZAKHSTAN (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "KE", "KENYA (REPUBLICA DE)", "KENYA (REPUBLICA DE)", "KENYA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "KI", "KIRIBATI (REPUBLICA DE)", "KIRIBATI (REPUBLICA DE)", "KIRIBATI (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "KW", "KUWAIT (ESTADO DE)", "KUWAIT (ESTADO DE)", "KUWAIT (ESTADO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "KG", "KYRGYZSTAN (REPUBLICA KIRGYZIA)", "KYRGYZSTAN (REPUBLICA KIRGYZIA)", "KYRGYZSTAN (REPUBLICA KIRGYZIA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "LS", "LESOTHO (REINO DE)", "LESOTHO (REINO DE)", "LESOTHO (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "LV", "LETONIA (REPUBLICA DE)", "LETONIA (REPUBLICA DE)", "LETONIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "LB", "LIBANO (REPUBLICA DE)", "LIBANO (REPUBLICA DE)", "LIBANO (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "LR", "LIBERIA (REPUBLICA DE)", "LIBERIA (REPUBLICA DE)", "LIBERIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "LY", "LIBIA (JAMAHIRIYA LIBIA ARABE POPULAR SOCIALISTA)", "LIBIA (JAMAHIRIYA LIBIA ARABE POPULAR SOCIALISTA)", "LIBIA (JAMAHIRIYA LIBIA ARABE POPULAR SOCIALISTA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "LI", "LIECHTENSTEIN (PRINCIPADO DE)", "LIECHTENSTEIN (PRINCIPADO DE)", "LIECHTENSTEIN (PRINCIPADO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "LT", "LITUANIA (REPUBLICA DE)", "LITUANIA (REPUBLICA DE)", "LITUANIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "LU", "LUXEMBURGO (GRAN DUCADO DE)", "LUXEMBURGO (GRAN DUCADO DE)", "LUXEMBURGO (GRAN DUCADO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MO", "MACAO", "MACAO", "MACAO"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MK", "MACEDONIA (ANTIGUA REPUBLICA YUGOSLAVA DE)", "MACEDONIA (ANTIGUA REPUBLICA YUGOSLAVA DE)", "MACEDONIA (ANTIGUA REPUBLICA YUGOSLAVA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MG", "MADAGASCAR (REPUBLICA DE)", "MADAGASCAR (REPUBLICA DE)", "MADAGASCAR (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MY", "MALASIA", "MALASIA", "MALASIA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MW", "MALAWI (REPUBLICA DE)", "MALAWI (REPUBLICA DE)", "MALAWI (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MV", "MALDIVAS (REPUBLICA DE)", "MALDIVAS (REPUBLICA DE)", "MALDIVAS (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "ML", "MALI (REPUBLICA DE)", "MALI (REPUBLICA DE)", "MALI (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MT", "MALTA (REPUBLICA DE)", "MALTA (REPUBLICA DE)", "MALTA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MA", "MARRUECOS (REINO DE)", "MARRUECOS (REINO DE)", "MARRUECOS (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MQ", "MARTINICA (DEPARTAMENTO DE) (FRANCIA)", "MARTINICA (DEPARTAMENTO DE) (FRANCIA)", "MARTINICA (DEPARTAMENTO DE) (FRANCIA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MU", "MAURICIO (REPUBLICA DE)", "MAURICIO (REPUBLICA DE)", "MAURICIO (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MR", "MAURITANIA (REPUBLICA ISLAMICA DE)", "MAURITANIA (REPUBLICA ISLAMICA DE)", "MAURITANIA (REPUBLICA ISLAMICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "YT", "MAYOTTE", "MAYOTTE", "MAYOTTE"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MX", "MEXICO (ESTADOS UNIDOS MEXICANOS)", "MEXICO (ESTADOS UNIDOS MEXICANOS)", "MEXICO (ESTADOS UNIDOS MEXICANOS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MD", "MOLDAVIA (REPUBLICA DE)", "MOLDAVIA (REPUBLICA DE)", "MOLDAVIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MC", "MONACO (PRINCIPADO DE)", "MONACO (PRINCIPADO DE)", "MONACO (PRINCIPADO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MN", "MONGOLIA", "MONGOLIA", "MONGOLIA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MS", "MONSERRAT (ISLA)", "MONSERRAT (ISLA)", "MONSERRAT (ISLA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "ME", "MONTENEGRO", "MONTENEGRO", "MONTENEGRO"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MZ", "MOZAMBIQUE (REPUBLICA DE)", "MOZAMBIQUE (REPUBLICA DE)", "MOZAMBIQUE (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MM", "MYANMAR (UNION DE)", "MYANMAR (UNION DE)", "MYANMAR (UNION DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NA", "NAMIBIA (REPUBLICA DE)", "NAMIBIA (REPUBLICA DE)", "NAMIBIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NR", "NAURU", "NAURU", "NAURU"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CX", "NAVIDAD (CHRISTMAS) (ISLAS)", "NAVIDAD (CHRISTMAS) (ISLAS)", "NAVIDAD (CHRISTMAS) (ISLAS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NP", "NEPAL (REINO DE)", "NEPAL (REINO DE)", "NEPAL (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NI", "NICARAGUA (REPUBLICA DE)", "NICARAGUA (REPUBLICA DE)", "NICARAGUA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NE", "NIGER (REPUBLICA DE)", "NIGER (REPUBLICA DE)", "NIGER (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NG", "NIGERIA (REPUBLICA FEDERAL DE)", "NIGERIA (REPUBLICA FEDERAL DE)", "NIGERIA (REPUBLICA FEDERAL DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NU", "NIVE (ISLA)", "NIVE (ISLA)", "NIVE (ISLA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NF", "NORFOLK (ISLA)", "NORFOLK (ISLA)", "NORFOLK (ISLA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NO", "NORUEGA (REINO DE)", "NORUEGA (REINO DE)", "NORUEGA (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NC", "NUEVA CALEDONIA (TERRITORIO FRANCES DE ULTRAMAR)", "NUEVA CALEDONIA (TERRITORIO FRANCES DE ULTRAMAR)", "NUEVA CALEDONIA (TERRITORIO FRANCES DE ULTRAMAR)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NZ", "NUEVA ZELANDIA", "NUEVA ZELANDIA", "NUEVA ZELANDIA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "OM", "OMAN (SULTANATO DE)", "OMAN (SULTANATO DE)", "OMAN (SULTANATO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PIK", "PACIFICO, ISLAS DEL (ADMON. E.U.A.)", "PACIFICO, ISLAS DEL (ADMON. E.U.A.)", "PACIFICO, ISLAS DEL (ADMON. E.U.A.)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "NL", "PAISES BAJOS (REINO DE LOS) (HOLANDA)", "PAISES BAJOS (REINO DE LOS) (HOLANDA)", "PAISES BAJOS (REINO DE LOS) (HOLANDA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PK", "PAKISTAN (REPUBLICA ISLAMICA DE)", "PAKISTAN (REPUBLICA ISLAMICA DE)", "PAKISTAN (REPUBLICA ISLAMICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PW", "PALAU (REPUBLICA DE)", "PALAU (REPUBLICA DE)", "PALAU (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PS", "PALESTINA", "PALESTINA", "PALESTINA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PA", "PANAMA (REPUBLICA DE)", "PANAMA (REPUBLICA DE)", "PANAMA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PG", "PAPUA NUEVA GUINEA (ESTADO INDEPENDIENTE DE)", "PAPUA NUEVA GUINEA (ESTADO INDEPENDIENTE DE)", "PAPUA NUEVA GUINEA (ESTADO INDEPENDIENTE DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PY", "PARAGUAY (REPUBLICA DEL)", "PARAGUAY (REPUBLICA DEL)", "PARAGUAY (REPUBLICA DEL)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PE", "PERU (REPUBLICA DEL)", "PERU (REPUBLICA DEL)", "PERU (REPUBLICA DEL)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PN", "PITCAIRNS (ISLAS DEPENDENCIA BRITANICA)", "PITCAIRNS (ISLAS DEPENDENCIA BRITANICA)", "PITCAIRNS (ISLAS DEPENDENCIA BRITANICA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PF", "POLINESIA FRANCESA", "POLINESIA FRANCESA", "POLINESIA FRANCESA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PL", "POLONIA (REPUBLICA DE)", "POLONIA (REPUBLICA DE)", "POLONIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PT", "PORTUGAL (REPUBLICA PORTUGUESA)", "PORTUGAL (REPUBLICA PORTUGUESA)", "PORTUGAL (REPUBLICA PORTUGUESA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PR", "PUERTO RICO (ESTADO LIBRE ASOCIADO DE LA COMUNIDAD DE)", "PUERTO RICO (ESTADO LIBRE ASOCIADO DE LA COMUNIDAD DE)", "PUERTO RICO (ESTADO LIBRE ASOCIADO DE LA COMUNIDAD DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "QA", "QATAR (ESTADO DE)", "QATAR (ESTADO DE)", "QATAR (ESTADO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "GB", "REINO UNIDO DE LA GRAN BRETAÑA E IRLANDA DEL NORTE", "REINO UNIDO DE LA GRAN BRETAÑA E IRLANDA DEL NORTE", "REINO UNIDO DE LA GRAN BRETAÑA E IRLANDA DEL NORTE"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CZ", "REPUBLICA CHECA", "REPUBLICA CHECA", "REPUBLICA CHECA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CF", "REPUBLICA CENTROAFRICANA", "REPUBLICA CENTROAFRICANA", "REPUBLICA CENTROAFRICANA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "LA", "REPUBLICA DEMOCRATICA POPULAR LAOS", "REPUBLICA DEMOCRATICA POPULAR LAOS", "REPUBLICA DEMOCRATICA POPULAR LAOS"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "RS", "REPUBLICA DE SERBIA", "REPUBLICA DE SERBIA", "REPUBLICA DE SERBIA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "DO", "REPUBLICA DOMINICANA", "REPUBLICA DOMINICANA", "REPUBLICA DOMINICANA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SK", "REPUBLICA ESLOVACA", "REPUBLICA ESLOVACA", "REPUBLICA ESLOVACA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CD", "REPUBLICA POPULAR DEL CONGO", "REPUBLICA POPULAR DEL CONGO", "REPUBLICA POPULAR DEL CONGO"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "RW", "REPUBLICA RUANDESA", "REPUBLICA RUANDESA", "REPUBLICA RUANDESA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "RE", "REUNION (DEPARTAMENTO DE LA) (FRANCIA)", "REUNION (DEPARTAMENTO DE LA) (FRANCIA)", "REUNION (DEPARTAMENTO DE LA) (FRANCIA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "RO", "RUMANIA", "RUMANIA", "RUMANIA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "RU", "RUSIA (FEDERACION RUSA)", "RUSIA (FEDERACION RUSA)", "RUSIA (FEDERACION RUSA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "EH", "SAHARA OCCIDENTAL (REPUBLICA ARABE SAHARAVI)", "SAHARA OCCIDENTAL (REPUBLICA ARABE SAHARAVI)", "SAHARA OCCIDENTAL (REPUBLICA ARABE SAHARAVI)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "WS", "SAMOA (ESTADO INDEPENDIENTE DE)", "SAMOA (ESTADO INDEPENDIENTE DE)", "SAMOA (ESTADO INDEPENDIENTE DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "AS", "SAMOA AMERICANA", "SAMOA AMERICANA", "SAMOA AMERICANA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "BL", "SAN BARTOLOME", "SAN BARTOLOME", "SAN BARTOLOME"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "KN", "SAN CRISTOBAL Y NIEVES (FEDERACION DE SAN KITTS-NEVIS)", "SAN CRISTOBAL Y NIEVES (FEDERACION DE SAN KITTS-NEVIS)", "SAN CRISTOBAL Y NIEVES (FEDERACION DE SAN KITTS-NEVIS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SM", "SAN MARINO (SERENISIMA REPUBLICA DE)", "SAN MARINO (SERENISIMA REPUBLICA DE)", "SAN MARINO (SERENISIMA REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "MF", "SAN MARTIN", "SAN MARTIN", "SAN MARTIN"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "PM", "SAN PEDRO Y MIQUELON", "SAN PEDRO Y MIQUELON", "SAN PEDRO Y MIQUELON"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "VC", "SAN VICENTE Y LAS GRANADINAS", "SAN VICENTE Y LAS GRANADINAS", "SAN VICENTE Y LAS GRANADINAS"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SH", "SANTA ELENA", "SANTA ELENA", "SANTA ELENA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "LC", "SANTA LUCIA", "SANTA LUCIA", "SANTA LUCIA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "ST", "SANTO TOME Y PRINCIPE (REPUBLICA DEMOCRATICA DE)", "SANTO TOME Y PRINCIPE (REPUBLICA DEMOCRATICA DE)", "SANTO TOME Y PRINCIPE (REPUBLICA DEMOCRATICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SN", "SENEGAL (REPUBLICA DEL)", "SENEGAL (REPUBLICA DEL)", "SENEGAL (REPUBLICA DEL)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SC", "SEYCHELLES (REPUBLICA DE LAS)", "SEYCHELLES (REPUBLICA DE LAS)", "SEYCHELLES (REPUBLICA DE LAS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SL", "SIERRA LEONA (REPUBLICA DE)", "SIERRA LEONA (REPUBLICA DE)", "SIERRA LEONA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SG", "SINGAPUR (REPUBLICA DE)", "SINGAPUR (REPUBLICA DE)", "SINGAPUR (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SY", "SIRIA (REPUBLICA ARABE)", "SIRIA (REPUBLICA ARABE)", "SIRIA (REPUBLICA ARABE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SO", "SOMALIA", "SOMALIA", "SOMALIA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "LK", "SRI LANKA (REPUBLICA DEMOCRATICA SOCIALISTA DE)", "SRI LANKA (REPUBLICA DEMOCRATICA SOCIALISTA DE)", "SRI LANKA (REPUBLICA DEMOCRATICA SOCIALISTA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "ZA", "SUDAFRICA (REPUBLICA DE)", "SUDAFRICA (REPUBLICA DE)", "SUDAFRICA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SD", "SUDAN (REPUBLICA DEL)", "SUDAN (REPUBLICA DEL)", "SUDAN (REPUBLICA DEL)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SE", "SUECIA (REINO DE)", "SUECIA (REINO DE)", "SUECIA (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "CH", "SUIZA (CONFEDERACION)", "SUIZA (CONFEDERACION)", "SUIZA (CONFEDERACION)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SR", "SURINAME (REPUBLICA DE)", "SURINAME (REPUBLICA DE)", "SURINAME (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "SZ", "SWAZILANDIA (REINO DE)", "SWAZILANDIA (REINO DE)", "SWAZILANDIA (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TJ", "TADJIKISTAN (REPUBLICA DE)", "TADJIKISTAN (REPUBLICA DE)", "TADJIKISTAN (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TH", "TAILANDIA (REINO DE)", "TAILANDIA (REINO DE)", "TAILANDIA (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TW", "TAIWAN (REPUBLICA DE CHINA)", "TAIWAN (REPUBLICA DE CHINA)", "TAIWAN (REPUBLICA DE CHINA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TZ", "TANZANIA (REPUBLICA UNIDA DE)", "TANZANIA (REPUBLICA UNIDA DE)", "TANZANIA (REPUBLICA UNIDA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "IO", "TERRITORIOS BRITANICOS DEL OCEANO INDICO", "TERRITORIOS BRITANICOS DEL OCEANO INDICO", "TERRITORIOS BRITANICOS DEL OCEANO INDICO"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TF", "TERRITORIOS FRANCESES, AUSTRALES Y ANTARTICOS", "TERRITORIOS FRANCESES, AUSTRALES Y ANTARTICOS", "TERRITORIOS FRANCESES, AUSTRALES Y ANTARTICOS"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TL", "TIMOR ORIENTAL", "TIMOR ORIENTAL", "TIMOR ORIENTAL"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TG", "TOGO (REPUBLICA TOGOLESA)", "TOGO (REPUBLICA TOGOLESA)", "TOGO (REPUBLICA TOGOLESA)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TO", "TONGA (REINO DE)", "TONGA (REINO DE)", "TONGA (REINO DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TT", "TRINIDAD Y TOBAGO (REPUBLICA DE)", "TRINIDAD Y TOBAGO (REPUBLICA DE)", "TRINIDAD Y TOBAGO (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TN", "TUNEZ (REPUBLICA DE)", "TUNEZ (REPUBLICA DE)", "TUNEZ (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TC", "TURCAS Y CAICOS (ISLAS)", "TURCAS Y CAICOS (ISLAS)", "TURCAS Y CAICOS (ISLAS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TM", "TURKMENISTAN (REPUBLICA DE)", "TURKMENISTAN (REPUBLICA DE)", "TURKMENISTAN (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TR", "TURQUIA (REPUBLICA DE)", "TURQUIA (REPUBLICA DE)", "TURQUIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "TV", "TUVALU (COMUNIDAD BRITANICA DE NACIONES)", "TUVALU (COMUNIDAD BRITANICA DE NACIONES)", "TUVALU (COMUNIDAD BRITANICA DE NACIONES)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "UA", "UCRANIA", "UCRANIA", "UCRANIA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "UG", "UGANDA (REPUBLICA DE)", "UGANDA (REPUBLICA DE)", "UGANDA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "UY", "URUGUAY (REPUBLICA ORIENTAL DEL)", "URUGUAY (REPUBLICA ORIENTAL DEL)", "URUGUAY (REPUBLICA ORIENTAL DEL)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "UZ", "UZBEJISTAN (REPUBLICA DE)", "UZBEJISTAN (REPUBLICA DE)", "UZBEJISTAN (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "VU", "VANUATU", "VANUATU", "VANUATU"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "VE", "VENEZUELA (REPUBLICA DE)", "VENEZUELA (REPUBLICA DE)", "VENEZUELA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "VN", "VIETNAM (REPUBLICA SOCIALISTA DE)", "VIETNAM (REPUBLICA SOCIALISTA DE)", "VIETNAM (REPUBLICA SOCIALISTA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "VG", "VIRGENES. ISLAS (BRITANICAS)", "VIRGENES. ISLAS (BRITANICAS)", "VIRGENES. ISLAS (BRITANICAS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "VI", "VIRGENES. ISLAS (NORTEAMERICANAS)", "VIRGENES. ISLAS (NORTEAMERICANAS)", "VIRGENES. ISLAS (NORTEAMERICANAS)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "YE", "YEMEN (REPUBLICA DE)", "YEMEN (REPUBLICA DE)", "YEMEN (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "ZM", "ZAMBIA (REPUBLICA DE)", "ZAMBIA (REPUBLICA DE)", "ZAMBIA (REPUBLICA DE)"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "ZW", "ZIMBABWE (REPUBLICA DE)", "ZIMBABWE (REPUBLICA DE)", "ZIMBABWE (REPUBLICA DE)"})

		CargaTabla(aSX5)

	EndIf
Return

Static function TbTImp(cTabla)
Local aSX5     := {}

	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))
	If !dbSeek( Space(Len(SX5->X5_FILIAL)) + cTabla )

		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cTabla, "Tipo de Impuesto", "Tipo de Impuesto", "Tipo de Impuesto" })
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "01", "ISR", "ISR", "ISR"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "02", "IVA", "IVA", "IVA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "03", "IEPS", "IEPS", "IEPS"})

		CargaTabla(aSX5)

	EndIf

Return

Static Function CargaTabla(aSX5)
Local nI       := 0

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

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³FSAtuSX3  ³ Autor ³ Jonathan Gonzalez     ³ Data ³10.05.2016³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Generacion de los campos en SX3 para TRM pactada Colomboia ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ FSAtuSX3()                                                 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ LdUpFINMI                                                  ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Static Function FSAtuSX3()

//TABLA SC5
//CAMPO C5_TRMPAC
aAdd( aSX3Cpos, { 'SC5',; //X3_ARQUIVO
	 'A0'									,; //X3_ORDEM
	 'C5_TRMPAC'							,; //X3_CAMPO
	 'C'									,; //X3_TIPO
	 1										,; //X3_TAMANHO
	 0										,; //X3_DECIMAL
	 'TRM Pactada?'						,; //X3_TITULO
	 'TRM Pactada?'						,; //X3_TITSPA
	 'TRM Pactada?'						,; //X3_TITENG
	 '¿TRM Pactada?'						,; //X3_DESCRIC
	 '¿TRM Pactada?'						,; //X3_DESCSPA
	 '¿TRM Pactada?'						,; //X3_DESCENG
	 '@!'									,; //X3_PICTURE
	 ''										,; //X3_VALID
	 '€€€€€€€€€€€€€€ '					,; //X3_USADO
	 '"2"'									,; //X3_RELACAO
	 ''										,; //X3_F3
	 0										,; //X3_NIVEL
	 'þA'									,; //X3_RESERV
	 ''										,; //X3_CHECK
	 ''										,; //X3_TRIGGER
	 ''										,; //X3_PROPRI
	 'N'									,; //X3_BROWSE
	 'A'									,; //X3_VISUAL
	 'R'									,; //X3_CONTEXT
	 ''										,; //X3_OBRIGAT
	 ''										,; //X3_VLDUSER
	 '1=Si;2=No '							,; //X3_CBOX
	 '1=Si;2=No '							,; //X3_CBOXSPA
	 '1=Si;2=No '							,; //X3_CBOXENG
	 ''										,; //X3_PICTVAR
	 ''										,; //X3_WHEN
	 ''										,; //X3_INIBRW
	 ''										,; //X3_GRPSXG
	 ''										,; //X3_FOLDER
	 'S'									,; //X3_PYME
	 ''										} ) //X3_AGRUP

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	//portugues
	AADD(aHelpPor,"Indica si la TRM está pactada para la ")
	AADD(aHelpPor,"transacción en caso de que esta sea en")
	AADD(aHelpPor," una moneda distinta a la local.      ")
	//español
	AADD(aHelpSpa,"Indica si la TRM está pactada para la ")
	AADD(aHelpSpa,"transacción en caso de que esta sea en")
	AADD(aHelpSpa," una moneda distinta a la local.      ")
	//Ingles
	AADD(aHelpEng,"Indica si la TRM está pactada para la ")
	AADD(aHelpEng,"transacción en caso de que esta sea en")
	AADD(aHelpEng," una moneda distinta a la local.      ")

	PutSX1Help("P"+"C5_TRMPAC", aHelpPor,aHelpEng,aHelpSpa)

//TABLA SC7
//CAMPO C7_TRMPAC
aAdd( aSX3Cpos, { 'SC7',; //X3_ARQUIVO
	 'H6'									,; //X3_ORDEM
	 'C7_TRMPAC'							,; //X3_CAMPO
	 'C'									,; //X3_TIPO
	 1										,; //X3_TAMANHO
	 0										,; //X3_DECIMAL
	 'TRM Pactada?'						,; //X3_TITULO
	 'TRM Pactada?'						,; //X3_TITSPA
	 'TRM Pactada?'						,; //X3_TITENG
	 '¿TRM Pactada?'						,; //X3_DESCRIC
	 '¿TRM Pactada?'						,; //X3_DESCSPA
	 '¿TRM Pactada?'						,; //X3_DESCENG
	 '@!'									,; //X3_PICTURE
	 ''										,; //X3_VALID
	 '€€€€€€€€€€€€€€ '					,; //X3_USADO
	 '"2"'									,; //X3_RELACAO
	 ''										,; //X3_F3
	 0										,; //X3_NIVEL
	 'þA'									,; //X3_RESERV
	 ''										,; //X3_CHECK
	 ''										,; //X3_TRIGGER
	 ''										,; //X3_PROPRI
	 'N'									,; //X3_BROWSE
	 'A'									,; //X3_VISUAL
	 'R'									,; //X3_CONTEXT
	 ''										,; //X3_OBRIGAT
	 ''										,; //X3_VLDUSER
	 '1=Si;2=No '							,; //X3_CBOX
	 '1=Si;2=No '							,; //X3_CBOXSPA
	 '1=Si;2=No '							,; //X3_CBOXENG
	 ''										,; //X3_PICTVAR
	 ''										,; //X3_WHEN
	 ''										,; //X3_INIBRW
	 ''										,; //X3_GRPSXG
	 ''										,; //X3_FOLDER
	 'S'									,; //X3_PYME
	 ''										} ) //X3_AGRUP

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	//portugues
	AADD(aHelpPor,"Indica si la TRM está pactada para la ")
	AADD(aHelpPor,"transacción en caso de que esta sea en")
	AADD(aHelpPor," una moneda distinta a la local.      ")
	//español
	AADD(aHelpSpa,"Indica si la TRM está pactada para la ")
	AADD(aHelpSpa,"transacción en caso de que esta sea en")
	AADD(aHelpSpa," una moneda distinta a la local.      ")
	//Ingles
	AADD(aHelpEng,"Indica si la TRM está pactada para la ")
	AADD(aHelpEng,"transacción en caso de que esta sea en")
	AADD(aHelpEng," una moneda distinta a la local.      ")

	PutSX1Help("P"+"C7_TRMPAC", aHelpPor,aHelpEng,aHelpSpa)

//TABLA SF2
//CAMPO F2_TRMPAC
aAdd( aSX3Cpos, { 'SF2',; //X3_ARQUIVO
	 'E7'									,; //X3_ORDEM
	 'F2_TRMPAC'							,; //X3_CAMPO
	 'C'									,; //X3_TIPO
	 1										,; //X3_TAMANHO
	 0										,; //X3_DECIMAL
	 'TRM Pactada?'						,; //X3_TITULO
	 'TRM Pactada?'						,; //X3_TITSPA
	 'TRM Pactada?'						,; //X3_TITENG
	 '¿TRM Pactada?'						,; //X3_DESCRIC
	 '¿TRM Pactada?'						,; //X3_DESCSPA
	 '¿TRM Pactada?'						,; //X3_DESCENG
	 '@!'									,; //X3_PICTURE
	 ''										,; //X3_VALID
	 '€€€€€€€€€€€€€€ '					,; //X3_USADO
	 '"2"'									,; //X3_RELACAO
	 ''										,; //X3_F3
	 0										,; //X3_NIVEL
	 'þA'									,; //X3_RESERV
	 ''										,; //X3_CHECK
	 ''										,; //X3_TRIGGER
	 ''										,; //X3_PROPRI
	 'N'									,; //X3_BROWSE
	 'A'									,; //X3_VISUAL
	 'R'									,; //X3_CONTEXT
	 ''										,; //X3_OBRIGAT
	 ''										,; //X3_VLDUSER
	 '1=Si;2=No '							,; //X3_CBOX
	 '1=Si;2=No '							,; //X3_CBOXSPA
	 '1=Si;2=No '							,; //X3_CBOXENG
	 ''										,; //X3_PICTVAR
	 ''										,; //X3_WHEN
	 ''										,; //X3_INIBRW
	 ''										,; //X3_GRPSXG
	 ''										,; //X3_FOLDER
	 'S'									,; //X3_PYME
	 ''										} ) //X3_AGRUP

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	//portugues
	AADD(aHelpPor,"Indica si la TRM está pactada para la ")
	AADD(aHelpPor,"transacción en caso de que esta sea en")
	AADD(aHelpPor," una moneda distinta a la local.      ")
	//español
	AADD(aHelpSpa,"Indica si la TRM está pactada para la ")
	AADD(aHelpSpa,"transacción en caso de que esta sea en")
	AADD(aHelpSpa," una moneda distinta a la local.      ")
	//Ingles
	AADD(aHelpEng,"Indica si la TRM está pactada para la ")
	AADD(aHelpEng,"transacción en caso de que esta sea en")
	AADD(aHelpEng," una moneda distinta a la local.      ")

	PutSX1Help("P"+"F2_TRMPAC", aHelpPor,aHelpEng,aHelpSpa)

//TABLA SF1
//CAMPO F1_TRMPAC
aAdd( aSX3Cpos, { 'SF1',; //X3_ARQUIVO
	 'C9'									,; //X3_ORDEM
	 'F1_TRMPAC'							,; //X3_CAMPO
	 'C'									,; //X3_TIPO
	 1										,; //X3_TAMANHO
	 0										,; //X3_DECIMAL
	 'TRM Pactada?'						,; //X3_TITULO
	 'TRM Pactada?'						,; //X3_TITSPA
	 'TRM Pactada?'						,; //X3_TITENG
	 '¿TRM Pactada?'						,; //X3_DESCRIC
	 '¿TRM Pactada?'						,; //X3_DESCSPA
	 '¿TRM Pactada?'						,; //X3_DESCENG
	 '@!'									,; //X3_PICTURE
	 ''										,; //X3_VALID
	 '€€€€€€€€€€€€€€ '					,; //X3_USADO
	 '"2"'									,; //X3_RELACAO
	 ''										,; //X3_F3
	 0										,; //X3_NIVEL
	 'þA'									,; //X3_RESERV
	 ''										,; //X3_CHECK
	 ''										,; //X3_TRIGGER
	 ''										,; //X3_PROPRI
	 'N'									,; //X3_BROWSE
	 'A'									,; //X3_VISUAL
	 'R'									,; //X3_CONTEXT
	 ''										,; //X3_OBRIGAT
	 ''										,; //X3_VLDUSER
	 '1=Si;2=No '							,; //X3_CBOX
	 '1=Si;2=No '							,; //X3_CBOXSPA
	 '1=Si;2=No '							,; //X3_CBOXENG
	 ''										,; //X3_PICTVAR
	 ''										,; //X3_WHEN
	 ''										,; //X3_INIBRW
	 ''										,; //X3_GRPSXG
	 ''										,; //X3_FOLDER
	 'S'									,; //X3_PYME
	 ''										} ) //X3_AGRUP

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	//portugues
	AADD(aHelpPor,"Indica si la TRM está pactada para la ")
	AADD(aHelpPor,"transacción en caso de que esta sea en")
	AADD(aHelpPor," una moneda distinta a la local.      ")
	//español
	AADD(aHelpSpa,"Indica si la TRM está pactada para la ")
	AADD(aHelpSpa,"transacción en caso de que esta sea en")
	AADD(aHelpSpa," una moneda distinta a la local.      ")
	//Ingles
	AADD(aHelpEng,"Indica si la TRM está pactada para la ")
	AADD(aHelpEng,"transacción en caso de que esta sea en")
	AADD(aHelpEng," una moneda distinta a la local.      ")

	PutSX1Help("P"+"F1_TRMPAC", aHelpPor,aHelpEng,aHelpSpa)

//TABLA SE2
//CAMPO E2_TRMPAC
aAdd( aSX3Cpos, { 'SE2',; //X3_ARQUIVO
	 'N0'									,; //X3_ORDEM
	 'E2_TRMPAC'							,; //X3_CAMPO
	 'C'									,; //X3_TIPO
	 1										,; //X3_TAMANHO
	 0										,; //X3_DECIMAL
	 'TRM Pactada?'						,; //X3_TITULO
	 'TRM Pactada?'						,; //X3_TITSPA
	 'TRM Pactada?'						,; //X3_TITENG
	 '¿TRM Pactada?'						,; //X3_DESCRIC
	 '¿TRM Pactada?'						,; //X3_DESCSPA
	 '¿TRM Pactada?'						,; //X3_DESCENG
	 '@!'									,; //X3_PICTURE
	 ''										,; //X3_VALID
	 '€€€€€€€€€€€€€€ '					,; //X3_USADO
	 '"2"'									,; //X3_RELACAO
	 ''										,; //X3_F3
	 0										,; //X3_NIVEL
	 'þA'									,; //X3_RESERV
	 ''										,; //X3_CHECK
	 ''										,; //X3_TRIGGER
	 ''										,; //X3_PROPRI
	 'N'									,; //X3_BROWSE
	 'A'									,; //X3_VISUAL
	 'R'									,; //X3_CONTEXT
	 ''										,; //X3_OBRIGAT
	 ''										,; //X3_VLDUSER
	 '1=Si;2=No '							,; //X3_CBOX
	 '1=Si;2=No '							,; //X3_CBOXSPA
	 '1=Si;2=No '							,; //X3_CBOXENG
	 ''										,; //X3_PICTVAR
	 ''										,; //X3_WHEN
	 ''										,; //X3_INIBRW
	 ''										,; //X3_GRPSXG
	 ''										,; //X3_FOLDER
	 'S'									,; //X3_PYME
	 ''										} ) //X3_AGRUP

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	//portugues
	AADD(aHelpPor,"Indica si la TRM está pactada para la ")
	AADD(aHelpPor,"transacción en caso de que esta sea en")
	AADD(aHelpPor," una moneda distinta a la local.      ")
	//español
	AADD(aHelpSpa,"Indica si la TRM está pactada para la ")
	AADD(aHelpSpa,"transacción en caso de que esta sea en")
	AADD(aHelpSpa," una moneda distinta a la local.      ")
	//Ingles
	AADD(aHelpEng,"Indica si la TRM está pactada para la ")
	AADD(aHelpEng,"transacción en caso de que esta sea en")
	AADD(aHelpEng," una moneda distinta a la local.      ")

	PutSX1Help("P"+"E2_TRMPAC", aHelpPor,aHelpEng,aHelpSpa)

//TABLA SE1
//CAMPO E1_TRMPAC
aAdd( aSX3Cpos, { 'SE1',; //X3_ARQUIVO
	 'P3'									,; //X3_ORDEM
	 'E1_TRMPAC'							,; //X3_CAMPO
	 'C'									,; //X3_TIPO
	 1										,; //X3_TAMANHO
	 0										,; //X3_DECIMAL
	 'TRM Pactada?'						,; //X3_TITULO
	 'TRM Pactada?'						,; //X3_TITSPA
	 'TRM Pactada?'						,; //X3_TITENG
	 '¿TRM Pactada?'						,; //X3_DESCRIC
	 '¿TRM Pactada?'						,; //X3_DESCSPA
	 '¿TRM Pactada?'						,; //X3_DESCENG
	 '@!'									,; //X3_PICTURE
	 ''										,; //X3_VALID
	 '€€€€€€€€€€€€€€ '					,; //X3_USADO
	 '"2"'									,; //X3_RELACAO
	 ''										,; //X3_F3
	 0										,; //X3_NIVEL
	 'þA'									,; //X3_RESERV
	 ''										,; //X3_CHECK
	 ''										,; //X3_TRIGGER
	 ''										,; //X3_PROPRI
	 'N'									,; //X3_BROWSE
	 'A'									,; //X3_VISUAL
	 'R'									,; //X3_CONTEXT
	 ''										,; //X3_OBRIGAT
	 ''										,; //X3_VLDUSER
	 '1=Si;2=No '							,; //X3_CBOX
	 '1=Si;2=No '							,; //X3_CBOXSPA
	 '1=Si;2=No '							,; //X3_CBOXENG
	 ''										,; //X3_PICTVAR
	 ''										,; //X3_WHEN
	 ''										,; //X3_INIBRW
	 ''										,; //X3_GRPSXG
	 ''										,; //X3_FOLDER
	 'S'									,; //X3_PYME
	 ''										} ) //X3_AGRUP

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	//portugues
	AADD(aHelpPor,"Indica si la TRM está pactada para la ")
	AADD(aHelpPor,"transacción en caso de que esta sea en")
	AADD(aHelpPor," una moneda distinta a la local.      ")
	//español
	AADD(aHelpSpa,"Indica si la TRM está pactada para la ")
	AADD(aHelpSpa,"transacción en caso de que esta sea en")
	AADD(aHelpSpa," una moneda distinta a la local.      ")
	//Ingles
	AADD(aHelpEng,"Indica si la TRM está pactada para la ")
	AADD(aHelpEng,"transacción en caso de que esta sea en")
	AADD(aHelpEng," una moneda distinta a la local.      ")

	PutSX1Help("P"+"E1_TRMPAC", aHelpPor,aHelpEng,aHelpSpa)

Return NIL