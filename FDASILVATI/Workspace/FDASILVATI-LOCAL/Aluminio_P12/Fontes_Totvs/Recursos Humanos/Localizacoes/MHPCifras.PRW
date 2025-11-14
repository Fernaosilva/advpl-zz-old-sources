#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch" 
#DEFINE newLine Chr(10)+Chr(13)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ LoadCifCrtl ³Autor  ³ Román Díaz       ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pestaña que de cifras de control                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function LoadCifCrtl(oWzdFld,nPestana)     
Local oFont1 := TFont():New( "Courier New"    ,,14,,.F.,,,,   ,.F.)
Local oCifCtl             
Local oBtnTmp               

   //Agrega algunos labels para instrucciones                                                        
   	@004,002 SAY "Paso 6. Cifras de control. En esta sección se indica el número de tablas así como el número de registros migrados"         SIZE  304, 8 PIXEL OF oWzdFld:aDialogs[nPestana]
	@020,005 TO 200,386 LABEL "Información de la migración " OF oWzdFld:aDialogs[nPestana] PIXEL
	
	DEFINE FONT oFont NAME "Courier New" SIZE 5,0   
//	@040,020 GET oCifCtl VAR cCifCtl MEMO SIZE 360,134 OF oWzdFld:aDialogs[nPestana] PIXEL 
                                      
    oCifCtl:= tMultiget():New(040,010,{|u|if(Pcount()>0,cCifCtl:=u,cCifCtl)},oWzdFld:aDialogs[nPestana],370,155,,,,,,.T.)
    oCifCtl:lWordWrap:=.F.
	oCifCtl:oFont:=oFont1           
	oCifCtl:lReadOnly := .T.
	oCifCtl:EnableVScroll(.T.) 
	oCifCtl:EnableHScroll(.T.)
                                   
	oBtnTmp :=   SButton():New( 210,350,6,{||u_MHPImpCifras()},oWzdFld:aDialogs[nPestana],.T.,,)
	
Return .T.                                                                                                          
                            
        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPSetCifras ³Autor  ³ Román Díaz       ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Especifia el texto para las cifras de control a mostrar     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/        
User Function MHPSetCifras(oWzdFld,nPestana)
Local cMemo := ""
Local _i := 0
                                          



 
                                       
	cMemo:= "Tabla HRP                                 Tabla GPE       Total Reg.      Reg.Migrados       No Migra." + ;
			 newLine + ;                                                                                                   
			 "--------------------------------         ---------       ----------      -------------      ---------" + ;
			 newLine + ;                                                                                                   
			 newLine			 
			 
	For _i := 2 To Len(_TabLog)        
		cMemo+=  _TabLog[_i] + newLine
	Next      
	
	cCifCtl := cMemo   
//CifCtl:Text :=  cMemo                     


Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Función   ³ MHPImpCifras ³Autor  ³ Román Díaz       ³ Data ³	10-03-07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Genera el reporte de cifras de control                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MHPImpCifras(oDlg)
Local nRegs 	 := 0
Local oPrn 
Local oPag
Local oFont1 := TFont():New( "Arial"          ,,16,,.T.,,,,   ,.F.)
Local oFont2 := TFont():New( "Arial"          ,,12,,.T.,,,,   ,.F.)
Local oFont3 := TFont():New( "Courier New"    ,,10,,.F.,,,,   ,.F.)
Local _i     := 0
Default oDlg := Nil
                    
	IF Len(_TabLog)<=0
		Return
	EndIF

 	oPrn := tMsPrinter():New("Reporte del proceso de migración")        
	oPrn:Say(080, 800, "Cifras de control de migración " ,	oFont1,300)
	oPrn:Say(160, 800, "    de HRP a Protheus (GPE)    " ,	oFont1,300)

	oBrush := TBrush():New("",0)//238*238)
	
	oPrn:StartPage()	                    
	
	oPrn:FillRect({300,80,308,2360},oBrush)
	oPrn:Say(330, 100,_TabLog[1],oFont2,500)
	oPrn:FillRect({390,80,393,2360},oBrush)
	
	nRow := 440

	For _i := 2 To Len(_TabLog)        
                                           
//		conOut(_TabLog[_i])
		oPrn:Say(nRow, 100,_TabLog[_i],oFont3,500)
		nRow += 70
		
		IF nRow > (70*20)
			oPrn:EndPage()
			oPrn:StartPage()
			oPrn:Say(200, 1000,_TabLog[1],oFont2,500)
			nRow := 440
		EndIF
	Next
	
	oPrn:EndPage()
	oPrn:Preview()
	oPrn:End()
	
	
// 	__RelDir := WSPLRelDir()
// 	oPag := tPageView():New(0,0,800,600,oPrn,oDlg,1200,800)
//  oPag:Reset(400,400)
//  oPag:PrintPage(1)
//	oPag:nZoom := 100
//	oPag:Show()	
Return .T.          
