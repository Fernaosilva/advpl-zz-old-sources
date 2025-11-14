#include "rwmake.ch"
#include "protheus.ch"
#include "UPDLOJMI.ch"

//Fecha de la ultima actualizacion realizada
#define CMP_LAST_UPDATED "05/05/2015"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdLtLOJMI ³ Autor ³ Luis Samaniego        Fecha ³05/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las actualizaciones del SIGALOJA para mercado Inter- ³±±
±±³           ³nacional (P11).                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDLOJMI                                                  ³±±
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

Function LdLtLOJMI()

		Do Case
			Case cPaisLoc== "ARG"
				aAdd(aLista,{.F.,"01",OemToAnsi(STR0002) + " ",Ctod("05/05/2015"),Ctod('/ /') }) // Campos RG 3668
		EndCase

Return (Nil)

Function LdUpLOJMI( cAtu ) 

Local aArea		:= GetArea()
Local cOrd			:= ""	
Local aOrden		:= {{0,""}}
Local nOrden		:= 0       
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local aHelpPor	:= {}
Local cTblTOp		:= "ZV"
Local cTblSus		:= "ZW"
Local lAddSX7		:= .T.

DEFAULT cAtu 	:= ""
	
	Do Case 
	
	Case cPaisLoc == "ARG"
			
		If ( cAtu == "01" )
		
			LdUpFISMI("23", @cTblTOp, @cTblSus)
			LdUpFISMI("24")
			
			If Empty(cTblTOp) .Or. Empty(cTblSus)
				Return
			EndIf
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Campo en SL1 - Presupuesto                                                                     ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			  
			nOrden		:= ProxOrdem("SL1") 
			aOrden[1,1] := Alltrim(Str(nOrden))
			aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

			SX3->(dbselectarea("SX3"))
			SX3->(DbSetOrder(2))
			
			If  !SX3->(dbseek(PADR("L1_ADIC5",10))) 

				aAdd(aSX3Cpos,{	"SL1",;			// X3_ARQUIVO
								aOrden[1,2],;			// X3_ORDEM
								"L1_ADIC5",;			// X3_CAMPO 
								"C",;					// X3_TIPO 
								5,;						// X3_TAMANHO
								0,;						// X3_DECIMAL
								"Dato Operación",;	// X3_TITULO 
								"Dato Operación",;	// X3_TITSPA
								"Dato Operación",;	// X3_TITENG 
								"Dato Operación",;	// X3_DESCRIC 
								"Dato Operación",;	// X3_DESCSPA
								"Dato Operación",;	// X3_DESCENG 
								"@!",;					// X3_PICTURE
								"Vazio() .Or. EXISTCPO('SX5','"+cTblTOp+"'+M->L1_ADIC5)",;	// X3_VALID
								"€€€€€€€€€€€€€€ ",;	// X3_USADO
								"",;					// X3_RELACAO
								cTblTOp,;				// X3_F3
								1,;						// X3_NIVEL
								"þA",;					// X3_RESERV
								"",;					// X3_CHECK
								"",;					// X3_TRIGGER
								"",;					// X3_PROPRI
								"S",;					// X3_BROWSE
								"A",;					// X3_VISUAL
								"R",;					// X3_CONTEXT
								"",;					// X3_OBRIGAT
								"",;					// X3_VLDUSER
								"",;					// X3_CBOX
								"",;					// X3_CBOXSPA
								"",;					// X3_CBOXENG
								"",;					// X3_PICTVAR
								"",;					// X3_WHEN
								"",;					// X3_INIBRW
								"",;					// X3_GRPSXG
								"",;					// X3_FOLDER
								""})					// X3_PYME
										
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Código del tipo de operación.")   
				AADD(aHelpPor,"RG 3668/14")  
				AADD(aHelpSpa,"Código del tipo de operación.") 
				AADD(aHelpSpa,"RG 3668/14")                    	
				AADD(aHelpEng,"Código del tipo de operación.")
				AADD(aHelpEng,"RG 3668/14")          
																																	
				PutSX1Help("P"+"L1_ADIC5", aHelpPor,aHelpEng,aHelpSpa)
				nOrden ++ 	
			Endif
			
			aOrden[1,1] := Alltrim(Str(nOrden))
			aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
			
			If  !SX3->(dbseek(PADR("L1_ADIC61",10))) 

				aAdd(aSX3Cpos,{	"SL1",;				// X3_ARQUIVO
								aOrden[1,2],;				// X3_ORDEM
								"L1_ADIC61",;				// X3_CAMPO 
								"C",;						// X3_TIPO 
								5,;							// X3_TAMANHO
								0,;							// X3_DECIMAL
								"Dato ID documento",;	// X3_TITULO 
								"Dato ID documento",;	// X3_TITSPA
								"Dato ID documento",;	// X3_TITENG 
								"Dato ID documento",;	// X3_DESCRIC 
								"Dato ID documento",;	// X3_DESCSPA
								"Dato ID documento",;	// X3_DESCENG 
								"@!",;						// X3_PICTURE
								"Vazio() .Or. EXISTCPO('SX5','OC'+M->L1_ADIC61)",;	// X3_VALID
								"€€€€€€€€€€€€€€ ",;		// X3_USADO
								"",;						// X3_RELACAO
								"OC",;						// X3_F3
								1,;							// X3_NIVEL
								"þA",;						// X3_RESERV
								"",;						// X3_CHECK
								"",;						// X3_TRIGGER
								"",;						// X3_PROPRI
								"S",;						// X3_BROWSE
								"A",;						// X3_VISUAL
								"R",;						// X3_CONTEXT
								"",;						// X3_OBRIGAT
								"",;						// X3_VLDUSER
								"",;						// X3_CBOX
								"",;						// X3_CBOXSPA
								"",;						// X3_CBOXENG
								"",;						// X3_PICTVAR
								"",;						// X3_WHEN
								"",;						// X3_INIBRW
								"",;						// X3_GRPSXG
								"",;						// X3_FOLDER
								""})						// X3_PYME
										
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Código del ID del documento.")   
				AADD(aHelpPor,"RG 3668/14")  
				AADD(aHelpSpa,"Código del ID del documento.") 
				AADD(aHelpSpa,"RG 3668/14")                    	
				AADD(aHelpEng,"Código del ID del documento.")
				AADD(aHelpEng,"RG 3668/14")      
																																	
				PutSX1Help("P"+"L1_ADIC61", aHelpPor,aHelpEng,aHelpSpa)
				nOrden ++ 	
			Endif 
			
			aOrden[1,1] := Alltrim(Str(nOrden))
			aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
			
			If  !SX3->(dbseek(PADR("L1_ADIC62",10))) 

				aAdd(aSX3Cpos,{	"SL1",;				// X3_ARQUIVO
								aOrden[1,2],;				// X3_ORDEM
								"L1_ADIC62",;				// X3_CAMPO 
								"C",;						// X3_TIPO 
								20,;						// X3_TAMANHO
								0,;							// X3_DECIMAL
								"Numero de documento",;	// X3_TITULO 
								"Numero de documento",;	// X3_TITSPA
								"Numero de documento",;	// X3_TITENG 
								"Numero de documento",;	// X3_DESCRIC 
								"Numero de documento",;	// X3_DESCSPA
								"Numero de documento",;	// X3_DESCENG 
								"@!",;						// X3_PICTURE
								"",;						// X3_VALID
								"€€€€€€€€€€€€€€ ",;		// X3_USADO
								"",;						// X3_RELACAO
								"",;						// X3_F3
								1,;							// X3_NIVEL
								"þA",;						// X3_RESERV
								"",;						// X3_CHECK
								"",;						// X3_TRIGGER
								"",;						// X3_PROPRI
								"S",;						// X3_BROWSE
								"A",;						// X3_VISUAL
								"R",;						// X3_CONTEXT
								"",;						// X3_OBRIGAT
								"",;						// X3_VLDUSER
								"",;						// X3_CBOX
								"",;						// X3_CBOXSPA
								"",;						// X3_CBOXENG
								"",;						// X3_PICTVAR
								"",;						// X3_WHEN
								"",;						// X3_INIBRW
								"",;						// X3_GRPSXG
								"",;						// X3_FOLDER
								""})						// X3_PYME
										
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Numero de documento.")   
				AADD(aHelpPor,"RG 3668/14")  
				AADD(aHelpSpa,"Numero de documento.") 
				AADD(aHelpSpa,"RG 3668/14")                    	
				AADD(aHelpEng,"Numero de documento.")
				AADD(aHelpEng,"RG 3668/14")      
																																	
				PutSX1Help("P"+"L1_ADIC62", aHelpPor,aHelpEng,aHelpSpa)
				nOrden ++ 	
			Endif
			
			aOrden[1,1] := Alltrim(Str(nOrden))
			aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
			
			If  !SX3->(dbseek(PADR("L1_ADIC7",10))) 

				aAdd(aSX3Cpos,{	"SL1",;			// X3_ARQUIVO
								aOrden[1,2],;			// X3_ORDEM
								"L1_ADIC7",;			// X3_CAMPO 
								"C",;					// X3_TIPO 
								5,;						// X3_TAMANHO
								0,;						// X3_DECIMAL
								"Suscriptor",;		// X3_TITULO 
								"Suscriptor",;		// X3_TITSPA
								"Suscriptor",;		// X3_TITENG 
								"Suscriptor",;		// X3_DESCRIC 
								"Suscriptor",;		// X3_DESCSPA
								"Suscriptor",;		// X3_DESCENG 
								"@!",;					// X3_PICTURE
								"Vazio() .Or. EXISTCPO('SX5','"+cTblSus+"'+M->L1_ADIC7)",;	// X3_VALID
								"€€€€€€€€€€€€€€ ",;	// X3_USADO
								"",;					// X3_RELACAO
								cTblSus,;				// X3_F3
								1,;						// X3_NIVEL
								"þA",;					// X3_RESERV
								"",;					// X3_CHECK
								"",;					// X3_TRIGGER
								"",;					// X3_PROPRI
								"S",;					// X3_BROWSE
								"A",;					// X3_VISUAL
								"R",;					// X3_CONTEXT
								"",;					// X3_OBRIGAT
								"",;					// X3_VLDUSER
								"",;					// X3_CBOX
								"",;					// X3_CBOXSPA
								"",;					// X3_CBOXENG
								"",;					// X3_PICTVAR
								"",;					// X3_WHEN
								"",;					// X3_INIBRW
								"",;					// X3_GRPSXG
								"",;					// X3_FOLDER
								""})					// X3_PYME
										
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Código del suscriptor.")   
				AADD(aHelpPor,"RG 3668/14")  
				AADD(aHelpSpa,"Código del suscriptor.") 
				AADD(aHelpSpa,"RG 3668/14")                    	
				AADD(aHelpEng,"Código del suscriptor.")
				AADD(aHelpEng,"RG 3668/14")      
																																	
				PutSX1Help("P"+"L1_ADIC7", aHelpPor,aHelpEng,aHelpSpa)
				nOrden ++ 	
			Endif
			
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³Campo en SLQ - Presupuesto                                                                     ³
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			  
			nOrden		:= ProxOrdem("SLQ") 
			aOrden[1,1] := Alltrim(Str(nOrden))
			aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

			SX3->(dbselectarea("SX3"))
			SX3->(DbSetOrder(2))
			
			If  !SX3->(dbseek(PADR("LQ_ADIC5",10))) 

				aAdd(aSX3Cpos,{	"SLQ",;			// X3_ARQUIVO
								aOrden[1,2],;			// X3_ORDEM
								"LQ_ADIC5",;			// X3_CAMPO 
								"C",;					// X3_TIPO 
								5,;						// X3_TAMANHO
								0,;						// X3_DECIMAL
								"Dato Operación",;	// X3_TITULO 
								"Dato Operación",;	// X3_TITSPA
								"Dato Operación",;	// X3_TITENG 
								"Dato Operación",;	// X3_DESCRIC 
								"Dato Operación",;	// X3_DESCSPA
								"Dato Operación",;	// X3_DESCENG 
								"@!",;					// X3_PICTURE
								"Vazio() .Or. EXISTCPO('SX5','"+cTblTOp+"'+M->LQ_ADIC5)",;	// X3_VALID
								"€€€€€€€€€€€€€€ ",;	// X3_USADO
								"",;					// X3_RELACAO
								cTblTOp,;				// X3_F3
								1,;						// X3_NIVEL
								"þA",;					// X3_RESERV
								"",;					// X3_CHECK
								"",;					// X3_TRIGGER
								"",;					// X3_PROPRI
								"S",;					// X3_BROWSE
								"A",;					// X3_VISUAL
								"R",;					// X3_CONTEXT
								"",;					// X3_OBRIGAT
								"",;					// X3_VLDUSER
								"",;					// X3_CBOX
								"",;					// X3_CBOXSPA
								"",;					// X3_CBOXENG
								"",;					// X3_PICTVAR
								"",;					// X3_WHEN
								"",;					// X3_INIBRW
								"",;					// X3_GRPSXG
								"",;					// X3_FOLDER
								""})					// X3_PYME
										
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Código del tipo de operación.")   
				AADD(aHelpPor,"RG 3668/14")  
				AADD(aHelpSpa,"Código del tipo de operación.") 
				AADD(aHelpSpa,"RG 3668/14")                    	
				AADD(aHelpEng,"Código del tipo de operación.")
				AADD(aHelpEng,"RG 3668/14")          
																																	
				PutSX1Help("P"+"LQ_ADIC5", aHelpPor,aHelpEng,aHelpSpa)
				nOrden ++ 	
			Endif
			
			aOrden[1,1] := Alltrim(Str(nOrden))
			aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
			
			If  !SX3->(dbseek(PADR("LQ_ADIC61",10))) 

				aAdd(aSX3Cpos,{	"SLQ",;				// X3_ARQUIVO
								aOrden[1,2],;				// X3_ORDEM
								"LQ_ADIC61",;				// X3_CAMPO 
								"C",;						// X3_TIPO 
								5,;							// X3_TAMANHO
								0,;							// X3_DECIMAL
								"Dato ID documento",;	// X3_TITULO 
								"Dato ID documento",;	// X3_TITSPA
								"Dato ID documento",;	// X3_TITENG 
								"Dato ID documento",;	// X3_DESCRIC 
								"Dato ID documento",;	// X3_DESCSPA
								"Dato ID documento",;	// X3_DESCENG 
								"@!",;						// X3_PICTURE
								"Vazio() .Or. EXISTCPO('SX5','OC'+M->LQ_ADIC61)",;	// X3_VALID
								"€€€€€€€€€€€€€€ ",;		// X3_USADO
								"",;						// X3_RELACAO
								"OC",;						// X3_F3
								1,;							// X3_NIVEL
								"þA",;						// X3_RESERV
								"",;						// X3_CHECK
								"",;						// X3_TRIGGER
								"",;						// X3_PROPRI
								"S",;						// X3_BROWSE
								"A",;						// X3_VISUAL
								"R",;						// X3_CONTEXT
								"",;						// X3_OBRIGAT
								"",;						// X3_VLDUSER
								"",;						// X3_CBOX
								"",;						// X3_CBOXSPA
								"",;						// X3_CBOXENG
								"",;						// X3_PICTVAR
								"",;						// X3_WHEN
								"",;						// X3_INIBRW
								"",;						// X3_GRPSXG
								"",;						// X3_FOLDER
								""})						// X3_PYME
										
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Código del ID del documento.")   
				AADD(aHelpPor,"RG 3668/14")  
				AADD(aHelpSpa,"Código del ID del documento.") 
				AADD(aHelpSpa,"RG 3668/14")                    	
				AADD(aHelpEng,"Código del ID del documento.")
				AADD(aHelpEng,"RG 3668/14")      
																																	
				PutSX1Help("P"+"LQ_ADIC61", aHelpPor,aHelpEng,aHelpSpa)
				nOrden ++ 	
			Endif 
			
			aOrden[1,1] := Alltrim(Str(nOrden))
			aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
			
			If  !SX3->(dbseek(PADR("LQ_ADIC62",10))) 

				aAdd(aSX3Cpos,{	"SLQ",;				// X3_ARQUIVO
								aOrden[1,2],;				// X3_ORDEM
								"LQ_ADIC62",;				// X3_CAMPO 
								"C",;						// X3_TIPO 
								20,;						// X3_TAMANHO
								0,;							// X3_DECIMAL
								"Numero de documento",;	// X3_TITULO 
								"Numero de documento",;	// X3_TITSPA
								"Numero de documento",;	// X3_TITENG 
								"Numero de documento",;	// X3_DESCRIC 
								"Numero de documento",;	// X3_DESCSPA
								"Numero de documento",;	// X3_DESCENG 
								"@!",;						// X3_PICTURE
								"",;						// X3_VALID
								"€€€€€€€€€€€€€€ ",;		// X3_USADO
								"",;						// X3_RELACAO
								"",;						// X3_F3
								1,;							// X3_NIVEL
								"þA",;						// X3_RESERV
								"",;						// X3_CHECK
								"",;						// X3_TRIGGER
								"",;						// X3_PROPRI
								"S",;						// X3_BROWSE
								"A",;						// X3_VISUAL
								"R",;						// X3_CONTEXT
								"",;						// X3_OBRIGAT
								"",;						// X3_VLDUSER
								"",;						// X3_CBOX
								"",;						// X3_CBOXSPA
								"",;						// X3_CBOXENG
								"",;						// X3_PICTVAR
								"",;						// X3_WHEN
								"",;						// X3_INIBRW
								"",;						// X3_GRPSXG
								"",;						// X3_FOLDER
								""})						// X3_PYME
										
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Numero de documento.")   
				AADD(aHelpPor,"RG 3668/14")  
				AADD(aHelpSpa,"Numero de documento.") 
				AADD(aHelpSpa,"RG 3668/14")                    	
				AADD(aHelpEng,"Numero de documento.")
				AADD(aHelpEng,"RG 3668/14")      
																																	
				PutSX1Help("P"+"LQ_ADIC62", aHelpPor,aHelpEng,aHelpSpa)
				nOrden ++ 	
			Endif
			
			aOrden[1,1] := Alltrim(Str(nOrden))
			aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
			
			If  !SX3->(dbseek(PADR("LQ_ADIC7",10))) 

				aAdd(aSX3Cpos,{	"SLQ",;			// X3_ARQUIVO
								aOrden[1,2],;			// X3_ORDEM
								"LQ_ADIC7",;			// X3_CAMPO 
								"C",;					// X3_TIPO 
								5,;						// X3_TAMANHO
								0,;						// X3_DECIMAL
								"Suscriptor",;		// X3_TITULO 
								"Suscriptor",;		// X3_TITSPA
								"Suscriptor",;		// X3_TITENG 
								"Suscriptor",;		// X3_DESCRIC 
								"Suscriptor",;		// X3_DESCSPA
								"Suscriptor",;		// X3_DESCENG 
								"@!",;					// X3_PICTURE
								"Vazio() .Or. EXISTCPO('SX5','"+cTblSus+"'+M->LQ_ADIC7)",;	// X3_VALID
								"€€€€€€€€€€€€€€ ",;	// X3_USADO
								"",;					// X3_RELACAO
								cTblSus,;				// X3_F3
								1,;						// X3_NIVEL
								"þA",;					// X3_RESERV
								"",;					// X3_CHECK
								"",;					// X3_TRIGGER
								"",;					// X3_PROPRI
								"S",;					// X3_BROWSE
								"A",;					// X3_VISUAL
								"R",;					// X3_CONTEXT
								"",;					// X3_OBRIGAT
								"",;					// X3_VLDUSER
								"",;					// X3_CBOX
								"",;					// X3_CBOXSPA
								"",;					// X3_CBOXENG
								"",;					// X3_PICTVAR
								"",;					// X3_WHEN
								"",;					// X3_INIBRW
								"",;					// X3_GRPSXG
								"",;					// X3_FOLDER
								""})					// X3_PYME
										
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				AADD(aHelpPor,"Código del suscriptor.")   
				AADD(aHelpPor,"RG 3668/14")  
				AADD(aHelpSpa,"Código del suscriptor.") 
				AADD(aHelpSpa,"RG 3668/14")                    	
				AADD(aHelpEng,"Código del suscriptor.")
				AADD(aHelpEng,"RG 3668/14")      
																																	
				PutSX1Help("P"+"LQ_ADIC7", aHelpPor,aHelpEng,aHelpSpa)
				nOrden ++ 	
			Endif
			
			nOrden		:= ProxSeq("LQ_CLIENTE") //Buscar el siguiente consecutivo para agregar Indices
			aOrden[1,1] := Alltrim(Str(nOrden))
			aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
				
			SX7->(dbselectarea("SX7"))
			SX7->(DbSetOrder(1))
			SX7->(DbGoTop())
			If	SX7->(dbSeek(PADR("LQ_CLIENTE",10))) 
				Do While Alltrim(SX7->X7_CAMPO) == "LQ_CLIENTE"  .And. !SX7->(Eof())
					If Alltrim(SX7->X7_REGRA) == "ObtCpoRG3668()" .And. Alltrim(SX7->X7_CDOMIN) == "LQ_ADIC5"  	
						lAddSX7 := .F.
					EndIf
					SX7->(dbSkip())	
				EndDo
			EndIf
			
			If lAddSX7 	
				aAdd(aSX7Cpos,{"LQ_CLIENTE" ,;			// X7_CAMPO
					Strzero(Val(aOrden[1,1]), 3) ,;		// X7_SEQUENC
					"ObtCpoRG3668()" ,;					// X7_REGRA
					"LQ_ADIC5" ,;							// X7_CDOMIN 
					"P" ,;									// X7_TIPO
					"N" ,;									// X7_SEEK
					"" ,;									// X7_ALIAS
					0 ,;									// X7_ORDEM
					"",;									// X7_CHAVE 
					"" ,;									// X7_CONDIC 
					"U"} )									// X7_PROPRI
			EndIf
			
			lAddSX7 := .T.
			nOrden		:= ProxSeq("LQ_LOJA") //Buscar el siguiente consecutivo para agregar Indices
			aOrden[1,1] := Alltrim(Str(nOrden))
			aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
				
			SX7->(dbselectarea("SX7"))
			SX7->(DbSetOrder(1))
			SX7->(DbGoTop())
			If SX7->(dbSeek(PADR("LQ_LOJA",10))) 
				Do While Alltrim(SX7->X7_CAMPO) == "LQ_LOJA"  .And. !SX7->(Eof())
					If Alltrim(SX7->X7_REGRA) == "ObtCpoRG3668()" .And. Alltrim(SX7->X7_CDOMIN) == "LQ_ADIC5"  	
						lAddSX7 := .F.
					EndIf
					SX7->(dbSkip())	
				EndDo
			EndIf
			
			If lAddSX7 	
				aAdd(aSX7Cpos,{"LQ_LOJA" ,;				// X7_CAMPO
					Strzero(Val(aOrden[1,1]), 3) ,;		// X7_SEQUENC
					"ObtCpoRG3668()" ,;					// X7_REGRA
					"LQ_ADIC5" ,;							// X7_CDOMIN 
					"P" ,;									// X7_TIPO
					"N" ,;									// X7_SEEK
					"" ,;									// X7_ALIAS
					0 ,;									// X7_ORDEM
					"",;									// X7_CHAVE 
					"" ,;									// X7_CONDIC 
					"U"} )									// X7_PROPRI
			EndIf
			
		EndIf
		
	EndCase
	
	RestArea(aArea)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³L Samaniego         º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SX3 para la creación de nue- º±±
±±º          ³vos campos.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGACTB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxOrdem(cTabSA2,cOrden)

Local nProxOrdem:= 0
Local aAreaSX3  := SX3->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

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
	
	nOrden    := RetAsc(cOrden,3,.F.)	//A0 -> 100
	nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Luis Samaniego      º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SX3 para la creación de nue- º±±
±±º          ³vos campos.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGACTB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSeq(cCampo,cOrden)
Local nProxOrdem:= 0
Local aAreaSX7  := SX7->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

	If  Empty(cOrden)
		dbSelectArea("SX7")
		dbSetOrder(1)
		If MsSeek(cCampo)
			Do While Alltrim(SX7->X7_CAMPO) == cCampo  .And. !SX7->(Eof())
				cOrden := SX7->X7_SEQUENC
				SX7->(dbSkip())
			Enddo
		Else
			cOrden := "00"
		EndIf
	Endif
	
	SX7->(RestArea(aAreaSX7))
	
	nOrden    := RetAsc(cOrden,3,.F.)	//A0 -> 100
	nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem