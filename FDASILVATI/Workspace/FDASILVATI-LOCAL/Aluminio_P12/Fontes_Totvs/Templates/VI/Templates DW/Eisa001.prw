#include "FiveWin.ch"
#include "topconn.ch"
#include "eisa001.ch
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEISA001   บ Autor ณ AP5 IDE            บ Data ณ  01/06/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP5 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function EISA001()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
LOCAL   nOpc := 0,lNivel1 := .F.,  lAlteraNivel := .F., lAlteraValor := .F.,nInd
PRIVATE cNivel1 := cNivel2 := cNivel3 := cNivel4 := cValor := ""
PRIVATE cCodNivel1 := cCodNivel2 := cCodNivel3 := cCodNivel4 := cCodValor := ""
PRIVATE oDlg, oCmbNivel1, oCmbNivel2, oCmbNivel3, oCmbNivel4, oCmbValor, oFolder, oFolder2
PRIVATE aCampoNivel := aCampoValor := aCmbNivel1 := aCmbNivel2 := aCmbNivel3 := aCmbNivel4 := aCmbValor := {}
PRIVATE aEISNIV1 := aEISNIV2 := aEISNIV3 := aEISNIV4 := aEISVLR  := {}

//--------- DEFINE INICIO DE VARIAVEIS

//ChkTemplate("VIMETAS")

aCampoNivel := {}
AADD(aCampoNivel,{"01",STR0020}) // Periodo
AADD(aCampoNivel,{"02",STR0021}) // Vendedor
AADD(aCampoNivel,{"03",STR0022}) // Produto
AADD(aCampoNivel,{"04",STR0023}) // Grupo
AADD(aCampoNivel,{"05",STR0024}) // Estado
AADD(aCampoNivel,{"06",STR0025}) // RegiAo
AADD(aCampoNivel,{"07",STR0026}) // ClientE
AADD(aCampoNivel,{"08",STR0027}) // CGC clientE

aCampoValor := {}
AADD(aCampoValor,{"01",STR0030})
AADD(aCampoValor,{"02",STR0031})
AADD(aCampoValor,{"03",STR0032})
AADD(aCampoValor,{"04",STR0033})

aCmbValor := {}
For nInd := 1 TO Len(aCampoValor)
	AADD(aCmbValor,aCampoValor[nInd][2])
NEXT
 
CheckMV()  // Verifica se existem os parametros necessarios

cCodNivel1  := SUBST(GetMv("MV_EISNIV1"),1,2)
cCodNivel2 	:= SUBST(GetMv("MV_EISNIV2"),1,2)
cCodNivel3 	:= SUBST(GetMv("MV_EISNIV3"),1,2)
cCodNivel4 	:= SUBST(GetMv("MV_EISNIV4"),1,2)
cNivel1     := IIF(Empty(cCodNivel1),aCampoNivel[1][2],aCampoNivel[Val(cCodNivel1)][2])
cNivel2     := IIF(Empty(cCodNivel2),"",aCampoNivel[Val(cCodNivel2)][2])
cNivel3     := IIF(Empty(cCodNivel3),"",aCampoNivel[Val(cCodNivel3)][2])
cNivel4     := IIF(Empty(cCodNivel4),"",aCampoNivel[Val(cCodNivel4)][2])

cCodValor  	:= SUBST(GetMv("MV_EISVLR"),1,2)
cValor      := IIF(Empty(cCodValor) ,aCampoValor[1][2],aCampoValor[Val(cCodValor)][2])

aCmbNivel1  := {aCampoNivel[1,2]}
aCmbNivel2  := {"          "}
aCmbNivel3  := {"          "}
aCmbNivel4  := {"          "}

FOR nInd := 1 TO LEN(aCampoNivel)
    IF aCampoNivel[nInd][1] <> cCodNivel1
      AADD(aCmbNivel2, aCampoNivel[nInd][2])
    ENDIF    

    IF !Empty(trim(cNivel2))  // VERIFICA SE A COMBO 2 ESTA PREENCHIDA E ALIMENTA A 3
      IF aCampoNivel[nInd][1] <> cCodNivel1 .AND. aCampoNivel[nInd][1] <> cCodNivel2
	      AADD(aCmbNivel3, aCampoNivel[nInd][2])
	  ENDIF
	ENDIF	  
	
    IF !Empty(trim(cNivel3)) // VERIFICA SE A COMBO 3 ESTA PREENCHIDA E ALIMENTA A 4
      IF aCampoNivel[nInd][1] <> cCodNivel1 .AND. aCampoNivel[nInd][1] <> cCodNivel2 .AND. aCampoNivel[nInd][1] <> cCodNivel3
	      AADD(aCmbNivel4, aCampoNivel[nInd][2])
	  ENDIF
	ENDIF
NEXT

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Criacao da Interface                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlg TITLE STR0001 From 9,0 To 22,58 OF oMainWnd // "Configura็ใo - Meta de Vendas"
@ 05,02 	Folder oFolder of oDlg Prompt STR0002 Pixel Size 224,45 // "Dimensใo :"
@ 04,10 	SAY STR0003 Size 25,8 PIXEL OF oFOLDER:aDialogs[1] // "Nํvel 1 :"
@ 04,64 	SAY STR0004 Size 25,8 PIXEL OF oFOLDER:aDialogs[1] // "Nํvel 2 :"
@ 04,118 	SAY STR0005 Size 25,8 PIXEL OF oFOLDER:aDialogs[1] // "Nํvel 3 :"
@ 04,172 	SAY STR0006 Size 25,8 PIXEL OF oFOLDER:aDialogs[1] // "Nํvel 4 :"
@ 30,10 	ComboBox oCmbNivel1 Var cNivel1 Items aCmbNivel1 Size 50,21 OF oDlg PIXEL WHEN lNivel1
@ 30,64 	ComboBox oCmbNivel2 Var cNivel2 Items aCmbNivel2 Size 50,21 OF oDlg PIXEL ON CHANGE ChkCombo(2) 
@ 30,118 	ComboBox oCmbNivel3 Var cNivel3 Items aCmbNivel3 Size 50,21 OF oDlg PIXEL ON CHANGE ChkCombo(3)
@ 30,172 	ComboBox oCmbNivel4 Var cNivel4 Items aCmbNivel4 Size 50,21 OF oDlg PIXEL 

@ 55,02 	Folder oFolder2 of oDlg Prompt STR0007 PIXEL Size 103,40 // "Indicador :"
@ 75,10 	ComboBox oCmbValor  Var cValor  Items aCmbValor Size 90,21 OF oDlg PIXEL  

DEFINE SBUTTON FROM 80,158 TYPE 1 ENABLE OF oDlg ACTION (nOpc := 1,oDlg:End()) 
DEFINE SBUTTON FROM 80,193 TYPE 2 ENABLE OF oDlg ACTION (nOpc := 0, oDlg:End()) 

ACTIVATE MSDIALOG oDlg CENTERED 

IF nOPC == 1            
 	
	cCodNivel1  := TRIM(GETMV("MV_EISNIV1"))
	cCodNivel2 	:= TRIM(GetMV("MV_EISNIV2"))
	cCodNivel3 	:= TRIM(GetMV("MV_EISNIV3"))
	cCodNivel4 	:= TRIM(GetMV("MV_EISNIV4"))

	cCodNivel1  := IIF(!Empty(cCodNivel1),SUBST(cCodNivel1,4,Len(cCodNivel1)-3), cCodNivel1)
	cCodNivel2 	:= IIF(!Empty(cCodNivel2),SUBST(cCodNivel2,4,Len(cCodNivel2)-3), cCodNivel2)
	cCodNivel3 	:= IIF(!Empty(cCodNivel3),SUBST(cCodNivel3,4,Len(cCodNivel3)-3), cCodNivel3)
	cCodNivel4 	:= IIF(!Empty(cCodNivel4),SUBST(cCodNivel4,4,Len(cCodNivel4)-3), cCodNivel4)

	cNivel1  	:= TRIM(cNivel1)
	cNivel2 	:= TRIM(cNivel2)
	cNivel3 	:= TRIM(cNivel3)
	cNivel4 	:= TRIM(cNivel4)
	
	lAlteraValor 	:=  !cValor $ GETMV("MV_EISVLR") 
	lAlteraNivel    :=  (!cCodNivel1 == cNivel1) .OR.;	
						(!cCodNivel2 == cNivel2) .OR.;
						(!cCodNivel3 == cNivel3) .OR.;
						(!cCodNivel4 == cNivel4) 

   	IF  lAlteraValor .OR. lAlteraNivel
	   nOpcOk := 0
	   DEFINE MSDIALOG oDlgOk FROM  96,9 TO 310,592 TITLE STR0008 PIXEL //"Altera็ใo de dados"
	   @ 18, 6 TO 66, 287 LABEL "" OF oDlgOk  PIXEL
	   @ 29, 15 SAY STR0009 SIZE 268, 8 OF oDlgOk PIXEL           //"Este programa ira remover os dados existentes no arquivo Meta de Vendas."
	   @ 38, 15 SAY STR0010 SIZE 268, 8 OF oDlgOk PIXEL           //"Devido a altera็ใo na estrutura de nํveis, faz-se necessแrio este "
	   @ 45, 15 SAY STR0011 SIZE 268, 8 OF oDlgOk PIXEL           //"processo. Caso seja de valor, somente sera zerado o campo de movimento."
	   DEFINE SBUTTON FROM 80,223 TYPE 1 ENABLE OF oDlgOk ACTION (nOpcOk:=1,oDlgOk:End()) 
	   DEFINE SBUTTON FROM 80,253 TYPE 2 ENABLE OF oDlgOk ACTION (nOpcOk:=0,oDlgOk:End()) 
	   ACTIVATE MSDIALOG oDlgOk
		
	   If nOpcOk == 1           
	      	A001Proc(lAlteraNivel,lAlteraValor)
	   EndIf
   ENDIF
ENDIF
RETURN
   

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA001Proc  บAutor  ณMicrosiga           บ Data ณ  06/05/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/

Static Function A001Proc(lNivel,lValor)
local _cQuery := "", cMens := ""

   DO CASE
      CASE lNivel
		  #IFNDEF TOP
	          cMens := OemToAnsi(STR0040)+chr(13)  //"Esta  rotina  exige  que  o   arquivo"
	          cMens += OemToAnsi(STR0041)+chr(13)  //"associado a ela no estejam em uso por"
	          cMens += OemToAnsi(STR0042)+chr(13)  //"outras esta”es."
	          cMens += OemToAnsi(STR0043)+chr(13)  //"Faa com que os outros usu rios saiam do"
	          cMens += OemToAnsi(STR0044)+chr(13)  //"sistema."
	          IF !MsgYesNo(cMens,OemToAnsi(STR0045))  //"ATEN€O"
	             Return
	          Endif
	
	          LG1->(DBCloseArea())
	
	          IF AbreExcl("LG1")
	             DBSelectArea("LG1")
	             Zap
	
	             DBCloseAll()
	             OpenFile(Substr(cNumEmp,1,2))
	          ENDIF

		   #ELSE
		      _cQuery += " DELETE FROM " + RetSqlName("LG1")
		      TcSQLExec(_cQuery)
		   #ENDIF
		   
 	  CASE lValor
		   #IFNDEF TOP
		      DBSelectArea("LG1")
		      Replace All LG1_REALIZ With 0
		      
		   #ELSE
		      _cQuery += " UPDATE " + RetSqlName("LG1")
		      _cQuery += " SET  	LG1_REALIZ = 0 "
		      _cQuery += " WHERE	D_E_L_E_T_ <> '*'"
	      
		      TcSQLExec(_cQuery)
		   #ENDIF
	ENDCASE

    
	// Salva Titulo nos campos Nivel 2, Nivel 3, Nivel 4
	SaveX3('2',STR0004,'N')
	SaveX3('3',STR0005,'N')
	SaveX3('4',STR0006,'N')

   nPos 	:= aScan(aCampoNivel, { |X| X[2] == cNivel1}) 
   IF nPos > 0
     	cNivel1 := aCampoNivel[nPos][1] + '-' + aCampoNivel[nPos][2]
   ENDIF               
   
   nPos 	:= aScan(aCampoNivel, { |X| X[2] == cNivel2})
   IF nPos > 0
     	cNivel2 := aCampoNivel[nPos][1] + '-' + aCampoNivel[nPos][2]
   	SaveX3('2',aCampoNivel[nPos][2],'S')
   ENDIF                                           
   
   nPos 	:= aScan(aCampoNivel, { |X| X[2] == cNivel3})
   IF nPos > 0
     	cNivel3 := aCampoNivel[nPos][1] + '-' + aCampoNivel[nPos][2]
    	SaveX3('3',aCampoNivel[nPos][2],'S')
   ENDIF              
   
   nPos 	:= aScan(aCampoNivel, { |X| X[2] == cNivel4})
   IF nPos > 0
     	cNivel4 := aCampoNivel[nPos][1] + '-' + aCampoNivel[nPos][2]
    	SaveX3('4',aCampoNivel[nPos][2],'S')
   ENDIF                    
   
   nPos 	:= aScan(aCampoValor, { |X| X[2] == cValor})
   IF nPos > 0
     	cValor := aCampoValor[nPos][1] + '-' + aCampoValor[nPos][2]
   ENDIF

   SETMV("MV_EISNIV1",cNivel1)
   SETMV("MV_EISNIV2",cNivel2)
   SETMV("MV_EISNIV3",cNivel3)
   SETMV("MV_EISNIV4",cNivel4)
   SETMV("MV_EISVLR",cValor)
   RETURN Nil 


/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณChKCombo  บAutor  ณMicrosiga           บ Data ณ  06/05/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/

Static Function ChkCombo(nCombo) 
Local nInd

DO Case
   Case nCombo == 2
        aCmbNivel3 	:= {}
		aCmbNivel3 	:= {"          "}
		cNivel3		:= ''
		
        aCmbNivel4 	:= {}
		aCmbNivel4 	:= {"          "}
		cNivel4		:= ''
				
        IF !EMPTY(TRIM(cNivel2))
			FOR nInd := 1 TO LEN(aCampoNivel)
	   	       IF aCampoNivel[nInd][2] <> cNivel1 .and. aCampoNivel[nInd][2] <> cNivel2 
			      AADD(aCmbNivel3, aCampoNivel[nInd][2])
			   ENDIF
	    	NEXT    
		ENDIF
		
        oCmbNivel3:SetItems(aCmbNivel3)
        oCmbNivel4:SetItems(aCmbNivel4)
        
        oCmbNivel3:Enable()
        
        IF EMPTY(TRIM(cNivel2))
           oCmbNivel2:SetFocus()
        ELSE
           oCmbNivel3:SetFocus()
        ENDIF
    	
   Case nCombo == 3
        aCmbNivel4 	:= {}
		aCmbNivel4 	:= {"          "}
		cNivel4		:= ''
				
        IF !EMPTY(TRIM(cNivel3))
			FOR nInd := 1 TO LEN(aCampoNivel)
	   	       IF aCampoNivel[nInd][2] <> cNivel1 .and. aCampoNivel[nInd][2] <> cNivel2 .and. aCampoNivel[nInd][2] <> cNivel3 
			      AADD(aCmbNivel4, aCampoNivel[nInd][2])
			   ENDIF
	    	NEXT    
		ENDIF
		
        oCmbNivel4:SetItems(aCmbNivel4)        
        oCmbNivel4:Enable()
        
        IF EMPTY(TRIM(cNivel3))
           oCmbNivel3:SetFocus()
        ELSE
           oCmbNivel4:SetFocus()
        ENDIF
ENDCASE
RETURN

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณChkMv  v  บAutor  ณMicrosiga           บ Data ณ  06/05/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function CheckMV()

aEISNIV1 := {"MV_EISNIV1","C","Especifico EIS","Contem campo que sera definido meta de vendas","Nivel 1",aCampoNivel[1][1]+'-'+aCampoNivel[1][2]}
aEISNIV2 := {"MV_EISNIV2","C","Especifico EIS","Contem campo que sera definido meta de vendas","Nivel 2",""}
aEISNIV3 := {"MV_EISNIV3","C","Especifico EIS","Contem campo que sera definido meta de vendas","Nivel 3",""}
aEISNIV4 := {"MV_EISNIV4","C","Especifico EIS","Contem campo que sera definido meta de vendas","Nivel 4",""}
aEISVLR  := {"MV_EISVLR" ,"C","Especifico EIS","Contem campo que sera definido meta de vendas","Criterio a ser utilizado na meta",""}
           
If !ExisteSX6("MV_EISNIV1") 
    T_EisSaveMv(aEisNiv1)
Endif

If !ExisteSX6("MV_EISNIV2") 
    T_EisSaveMv(aEisNiv2)
Endif

if !ExisteSX6("MV_EISNIV3") 
    T_EisSaveMv(aEisNiv3)
Endif

If !ExisteSX6("MV_EISNIV4") 
    T_EisSaveMv(aEisNiv4)
Endif

If !ExisteSX6("MV_EISVLR") 
    T_EisSaveMv(aEisVlr)
Endif

Return

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSaveX3    บAutor  ณMicrosiga           บ Data ณ  06/05/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/

Static FUNCTION SaveX3(cInd,cTitulo,cBrowse)
    
IF !Empty(cInd) .AND. !Empty(cBrowse) .AND. !Empty(cTitulo)
	DBSelectArea("SX3")
	DBSetOrder(2)
	IF DBSeek("LG1_NIVEL" + cInd)
		RecLock("SX3",.F.)
		Replace X3_TITULO  With OemToAnsi(cTitulo)
		Replace X3_BROWSE  With cBrowse
		Unlock
	ENDIF
ENDIF
RETURN Nil
