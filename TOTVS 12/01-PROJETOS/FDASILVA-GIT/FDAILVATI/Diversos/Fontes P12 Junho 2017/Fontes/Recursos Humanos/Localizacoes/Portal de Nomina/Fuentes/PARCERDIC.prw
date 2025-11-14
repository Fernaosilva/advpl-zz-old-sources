
#INCLUDE 'PROTHEUS.CH'
#INCLUDE "FILEIO.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |PARCERDIC ³ Autor ³GPE SANTACRUZ          ³ Data ³ 19/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Genera el codigo para los UPDATES                          ³±±
±±³			 ³ actual           				 		  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para complementar los fuentes de UPDATE
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
//1.Antes de ejecutar este proceso haga pack en sx5 y tenga bien actualizdas las tablas sx's unicamente con los campos que necesitara el update
//2.Cambie el contenido de los arreglos que e mencionan al inicio de la rutina  por la informacion con la que necesita generar el update
//3.compile y ejecute
//4.El codigo generado peguelo a su nuevo programa de update, compilelo y ejecutelo.

USER FUNCTION  PARCERDIC  

//Todas las Nueva tablas que contengan nuevos campos
Local aTablas:={"ZZA","ZZB","ZZC"}
//Tablas que ya existe y tienen campos uevos
Local aTabCampos:={"SRA"}

//Coloque aqui solo los campos de tablas que ya existan en el sistema
Local aCampos:={"RA_SUPERVI"}


//Coloque aqui todas las nuevas tablas 
Local aNewTablas:={"ZZA","ZZB","ZZC"}
//Coloque aqui todas las tablas que contengan nuevos indices, solo de nuevas tablas 
Local aTabIndex:={"ZZA","ZZB","ZZC"} 

//SE COLOCAN LOS NUEVOS INDICES DE TABLAS YA EXISTENTES

Local aTabInd2:={}



//Coloque en este arreglo todas las nueva consultas std que va a generar
Local aAliasStd:={}
//Coloque en este arreglo todas las nueva tablas genericas a generar ojo:LA TABLA SX5 DEBERA ESTAR CON PACK ANTES DE GENERAR ESTE PROCESO
Local aTabSx5:={"W1"}
//Coloque en este arreglo todas las nueva PREGUNTAS a generar 
Local aTabSx1:={}

//Coloque en este arreglo los nuevos parametros               
Local aTabSx6:={"PT_MAILAN","PT_SOLVAC","PT_SOLPRE","PT_SOLDOC","PT_CONVAC","PT_LISVAC","PT_ENVAUT","PT_NOTPOR"}

Private nHTodo:=0
cursorwait()

	nHTodo := FCREATE("UPDSXSS.PRW")
	If nHTodo == -1
		MsgStop('Error en la creacion del archivo. Ferror = '+str(ferror(),4),'Erro')
		Return .F. 
	Endif
	PARCERSX2(aNewTablas)
	PARCERSX3(aTablas,aNewTablas,aCampos,aTabCampos)
	PARCERSIX(aTabIndex,aTabInd2)
	PARCERSX6(aTabSx6) //genera los parametros que solo sean de usuario
	PARCERSX7()
	PARCERSXB(aAliasStd)
	PARCERSX5(aTabSx5)
	PARCERSX1(aTabSx1)
	
	FCLOSE(nHTodo)
cursorarrow()
mSGiNFO("Codigo generando, revise en la carpeta System!..."	)
RETURN
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |PARCERSX3 ³ Autor ³GPE SANTACRUZ          ³ Data ³ 06/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Genera el codigo de Rutina UPDSX3                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para complementar los fuentes de UPDATE
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
static Function PARCERSX3(aTablas,aSX2TAB,aCampos,aTabcampos)

Local aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}
Local cString:='aAdd(aSx3,{'
Local nx,ny:=0
Local cCodigo:=''
Local _cFinLin	:= Chr(13)+Chr(10)
Local lPasa:= .t.

nHDestino := FCREATE("UPDSX3.PRW")
If nHDestino == -1
	MsgStop('Error en la creacion del archivo. Ferror = '+str(ferror(),4),'Erro')

	Return .F. 
Endif
cCodigo:='Static Function UPDSX3()'+_cFinLin
cCodigo+='Local aSX3   	 := {}'+_cFinLin
cCodigo+='Local aEstrut	 := {}'+_cFinLin
cCodigo+='Local i      	 := 0 '+_cFinLin   
cCodigo+='Local j      	 := 0'+_cFinLin
cCodigo+='Local cAlias 	 := "" '+_cFinLin  
cCodigo+='Local cOrdem     := "01"'+_cFinLin
cCodigo+='Local cTexto     := ""'+_cFinLin



cCodigo+='aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)


FOR NX:= 1 TO LEN (aTablas)
	cTabela:=aTablas[nx]
	cCodigo:='' 
	
	SX3->(dbSetOrder(1))
	SX3->(dbSeek(cTabela))
    
	IF !sx3->(eof())
	    IF (aScan(aSX2TAB, {|x| ALLTRIM(x) == ALLTRIM(CTABELA)}) )<>0
		    cCodigo+='cOrdem := "01"'+_cFinLin
	    ELSE              
		    cCodigo+='SX3->(dbSetOrder(1))'+_cFinLin
			cCodigo+='SX3->(dbSeek("'+ctabela+'"))'+_cFinLin
			cCodigo+='While !SX3->(EOF()) .AND. SX3->X3_ARQUIVO =="'+ctabela+'" '+_cFinLin
			cCodigo+='       cOrdem := SX3->X3_ORDEM'+_cFinLin
			cCodigo+='       SX3->(DBSKIP())'+_cFinLin
			cCodigo+='Enddo'+_cFinLin
			cCodigo+='cOrdem := Soma1(cOrdem)'+_cFinLin  
		ENDIF	
		cCodigo+='SX3->(dbSetOrder(2))'+_cFinLin
    endif
	While !SX3->(EOF()) .AND. SX3->X3_ARQUIVO == cTabela             
	    lPasa:= .t.
	    IF (aScan(aTabCampos, {|x| ALLTRIM(x) == ALLTRIM(SX3->X3_ARQUIVO)}) )<>0
	        lPasa:= .f.
	        if (aScan(aCampos, {|x| ALLTRIM(x) == ALLTRIM(SX3->X3_CAMPO)}) )<>0
		        lPasa:= .t.
		    endif    
	    ENDIF
	    IF lpasa    
//		If SX3->X3_PROPRI == "U" .OR. SX3->X3_PROPRI == "B"
		   
		   for ny:=1 to len(aEstrut) 
		       if aEstrut[NY]=="X3_ORDEM"
		          cString+='cOrdem ,'    
		       else
			       if aEstrut[NY]=="X3_PROPRI"    
				       cString+='"" ,'   
			       else   
				       cContenido:=&("SX3->"+aEstrut[NY]) 
				       if VALTYPE(cContenido)=='C'
				           cContenido:=alltrim(cContenido)
				           cContenido:=StrTran (cContenido,"'",'"' )
					       cString+="'"+cContenido+"',"
					   else                            
						   cString+=alltrim(str(cContenido))+","
					   endif    
				   endif
			   ENDIF	   
		   next
		   cString:=substr(cString,1,len(cString)-1)
		   cString+="})" 
		   
		   cCodigo+='If !SX3->(dbSeek("'+SX3->X3_CAMPO+'"))'+_cFinLin
		   cCodigo+='     '+cString+_cFinLin
		   cCodigo+='     cOrdem := Soma1(cOrdem)'+_cFinLin   
		   cCodigo+='EndIf' +_cFinLin
		   
		   FWRITE(nHDestino, cCodigo+_cFinLin)
		   FWRITE(nHTodo, cCodigo+_cFinLin)
		   
		   cString:='aAdd(aSx3,{'   
		   cCodigo:='' 
		ENDIF
		SX3->(DBSKIP())
	EndDo
NEXT		                              




cCodigo:='nAtuParci := 0'+_cFinLin
cCodigo+='oMtParci:nTotal := Len(aSX3)'+_cFinLin
cCodigo+='For i:= 1 To Len(aSX3)'+_cFinLin
//cCodigo+='	oAtuParc1:cCaption := "Actualizando la estructura del archivo " + aSX3[i,1]'+_cFinLin
cCodigo+='		cAlias+= "Tabla "+aSX3[i,1] + " Campo " + aSX3[i,3] + PULALINHA'+_cFinLin
cCodigo+='	dbSelectArea("SX3")'+_cFinLin
cCodigo+='	dbSetOrder(2)'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

cCodigo:='	RecLock("SX3",.T.)'+_cFinLin
cCodigo+='	For j:=1 To Len(aSX3[i])'+_cFinLin		
cCodigo+='		If FieldPos(aEstrut[j])>0 '+_cFinLin
cCodigo+='			FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])'+_cFinLin
cCodigo+='		EndIf'+_cFinLin
cCodigo+='	Next j'+_cFinLin
cCodigo+='	dbCommit() '+_cFinLin       
cCodigo+='	MsUnLock()'             

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

cCodigo:='		If Ascan(aArqUpd,{|x| ALLTRIM(x) == ALLTRIM(aSX3[i,1])}) == 0  '+_cFinLin
cCodigo+='			aAdd(aArqUpd,aSX3[i,1])'+_cFinLin
cCodigo+='		EndIf'+_cFinLin

cCodigo+='	oMtParci:Set(++nAtuParci); SysRefresh()'+_cFinLin
cCodigo+='Next i'+_cFinLin
cCodigo+='IF !EMPTY(calias) '+_cFinLin
cCodigo+='  cTexto:= OemToAnsi(STR0054) + PULALINHA+ calias + PULALINHA'+_cFinLin //Actualizada la estructura del archivo: 
cCodigo+='endif '+_cFinLin
cCodigo+='Return cTexto'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

FCLOSE(nHDestino)
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |PARCERSX2 ³ Autor ³GPE SANTACRUZ          ³ Data ³ 06/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Genera el codigo de Rutina UPDSX2                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para complementar los fuentes de UPDATE
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PARCERSX2(aTablas)

Local aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_PYME"}
Local cString:='aAdd(aSx2,{'
Local nx,ny:=0
Local cCodigo:=''
Local _cFinLin	:= Chr(13)+Chr(10)


nHDestino := FCREATE("UPDSX2.PRW")
If nHDestino == -1
	MsgStop('Error en la creacion del archivo. Ferror = '+str(ferror(),4),'Erro')

	Return .F. 
Endif               

cCodigo:='Static Function UPDSX2()'+_cFinLin
cCodigo+='Local aSX2   	 := {}'+_cFinLin
cCodigo+='Local aEstrut	 := {}'+_cFinLin
cCodigo+='Local i      	 := 0 '+_cFinLin   
cCodigo+='Local j      	 := 0'+_cFinLin
cCodigo+='Local cTexto     := ""'+_cFinLin    
cCodigo+='Local lSX2	 := .F.'+_cFinLin    
cCodigo+='Local cAlias := ""'+_cFinLin    
cCodigo+='Local cPath	 := ""'+_cFinLin    
cCodigo+='Local cNome	 := ""'+_cFinLin    
cCodigo+='SX2->(dbSetOrder(1))'+_cFinLin
cCodigo+='SX2->(dbSeek("SA1"))'+_cFinLin
cCodigo+='cPath := SX2->X2_PATH'+_cFinLin
cCodigo+='cNome := Substr(SX2->X2_ARQUIVO,4,5)'+_cFinLin

cCodigo+='aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_PYME"}'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)


FOR NX:= 1 TO LEN (aTablas)
	cTabela:=aTablas[nx]
	cCodigo:='' 
	
	SX2->(dbSetOrder(1))
	SX2->(dbSeek(cTabela))
	IF !sx2->(eof())
		   for ny:=1 to len(aEstrut) 
			       cContenido:=&("SX2->"+aEstrut[NY]) 
			       if VALTYPE(cContenido)=='C'
			           cContenido:=alltrim(cContenido)   
			           cContenido:=StrTran (cContenido,"'",'"' )
				       cString+="'"+cContenido+"',"
				   else                            
					   cString+=alltrim(str(cContenido))+","
				   endif    
		   next
		   cString:=substr(cString,1,len(cString)-1)
		   cString+="})" 
		   
		   cCodigo+='If !SX2->(dbSeek("'+ctabela+'"))'+_cFinLin
		   cCodigo+='     '+cString+_cFinLin
		   cCodigo+='EndIf' +_cFinLin
		   
		   FWRITE(nHDestino, cCodigo+_cFinLin)
		   FWRITE(nHTodo, cCodigo+_cFinLin)
		   
		   cString:='aAdd(aSx2,{'   
		   cCodigo:='' 
	 ENDIF
NEXT		                              
cCodigo:='nAtuParci := 0'+_cFinLin
cCodigo+='oMtParci:nTotal := Len(aSX2)'+_cFinLin
cCodigo+='sx2->(dbgotop())'+_cFinLin
cCodigo+='For i:= 1 To Len(aSX2)'+_cFinLin
cCodigo+='	If !Empty(aSX2[i][1])'+_cFinLin
cCodigo+='		If !sx2->(dbSeek(aSX2[i,1]))'+_cFinLin
cCodigo+='			lSX2	:= .T.'+_cFinLin    
cCodigo+='			If Ascan(aArqUpd,{|x| ALLTRIM(x) == ALLTRIM(aSX2[i,1])}) == 0 '+_cFinLin     
cCodigo+='				aAdd(aArqUpd,aSX2[i,1])'+_cFinLin    
cCodigo+='			EndIf'+_cFinLin    
cCodigo+='			If !(aSX2[i,1]$cAlias)'+_cFinLin
cCodigo+='				cAlias += aSX2[i,1]+"-"+aSX2[i,4]+Chr(13)+Chr(10) '+_cFinLin
cCodigo+='			EndIf  '        
FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='			RecLock("SX2",.T.)'+_cFinLin
cCodigo+='			For j:=1 To Len(aSX2[i])'+_cFinLin
cCodigo+='				If FieldPos(aEstrut[j]) > 0'+_cFinLin
cCodigo+='					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])'+_cFinLin
cCodigo+='				EndIf'+_cFinLin
cCodigo+='			Next j'+_cFinLin
cCodigo+='			SX2->X2_PATH 	:= cPath'+_cFinLin
cCodigo+='			SX2->X2_ARQUIVO	:= aSX2[i,1]+cNome'+_cFinLin
cCodigo+='			dbCommit()   '  
FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='			MsUnLock()'+_cFinLin
cCodigo+='		EndIf'+_cFinLin
cCodigo+='	EndIf'+_cFinLin 
cCodigo+='	oMtParci:Set(++nAtuParci); SysRefresh()'+_cFinLin
cCodigo+='Next i'+_cFinLin

cCodigo+='If lSX2'+_cFinLin
cCodigo+='	cTexto += OemToAnsi(STR0055)+CRLF+cAlias+CHR(13)+CHR(10)'+_cFinLin //"Fué incluido en SX2 las siguientes tablas: "
cCodigo+='EndIf'+_cFinLin

cCodigo+='Return cTexto'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

FCLOSE(nHDestino)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |PARCERSIX ³ Autor ³GPE SANTACRUZ          ³ Data ³ 06/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Genera el codigo de Rutina UPDSIX                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para complementar los fuentes de UPDATE
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
static Function PARCERSIX(aTablas,aTabInd2)

Local aEstrut := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","SHOWPESQ"}
Local cString:='aAdd(aSIX,{'
Local nx,ny:=0
Local cCodigo:=''
Local _cFinLin	:= Chr(13)+Chr(10)


nHDestino := FCREATE("UPDSIX.PRW")
If nHDestino == -1
	MsgStop('Error en la creacion del archivo. Ferror = '+str(ferror(),4),'Erro')

	Return .F. 
Endif
cCodigo:='Static Function UPDSIX()'+_cFinLin
cCodigo+='Local cTexto := ""'+_cFinLin
cCodigo+='Local lSIX	 := .F.'+_cFinLin
cCodigo+='Local lNew	 := .F.'+_cFinLin
cCodigo+='Local aSIX   := {}'+_cFinLin
cCodigo+='Local aEstrut:= {}'+_cFinLin
cCodigo+='Local i      := 0'+_cFinLin
cCodigo+='Local j      := 0'+_cFinLin
cCodigo+='Local cAlias := ""'+_cFinLin
cCodigo+='aEstrut :={"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","SHOWPESQ"}'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

SIX->(dbSetOrder(1))
FOR NX:= 1 TO LEN (aTablas)
	cTabela:=aTablas[nx]
	cCodigo:='' 

	SIX->(dbSeek(cTabela))
	IF !SIX->(eof())
		While !SIX->(EOF()) .AND. SIX->INDICE == cTabela
	   	    
//			If SIX->PROPRI == "U"


	   	    
			   for ny:=1 to len(aEstrut) 
			       IF ALLTRIM(aEstrut[NY])=="PROPRI"
				       cString+='"",'
			       ELSE
				       cContenido:=&("SIX->"+aEstrut[NY]) 
				       if VALTYPE(cContenido)=='C'
				           cContenido:=alltrim(cContenido)     
				           cContenido:=StrTran (cContenido,"'",'"' )
					       cString+="'"+cContenido+"',"
					   else                            
						   cString+=alltrim(str(cContenido))+","
					   endif    
	
				   ENDIF
			    next
			    cString:=substr(cString,1,len(cString)-1)
			    cString+="})" 
 	   
			    FWRITE(nHDestino, cString+_cFinLin)
			    FWRITE(nHTodo, cString+_cFinLin)
			    cString:='aAdd(aSIX,{'   

// 			 ENDIF
			 
		     SIX->(DBSKIP())
   		  ENDDO
		  
	ENDIF	
NEXT		                              
//TABLAS QUE YA EXISTEN Y TIENEN NUEVOS INDICES
SIX->(dbSetOrder(1))
FOR NX:= 1 TO LEN (aTabInd2)
	cTabela:=aTabInd2[nx,1]
	cCodigo:='' 

	SIX->(dbSeek(cTabela))
	IF !SIX->(eof())
		While !SIX->(EOF()) .AND. SIX->INDICE == cTabela
	   	    IF ALLTRIM(aTabInd2[nx,2]) == ALLTRIM(SIX->CHAVE)
	   	    
			   for ny:=1 to len(aEstrut) 
			       IF ALLTRIM(aEstrut[NY])=="PROPRI"
				       cString+='"",'
			       ELSE
				       cContenido:=&("SIX->"+aEstrut[NY]) 
				       if VALTYPE(cContenido)=='C'
				           cContenido:=alltrim(cContenido)     
				           cContenido:=StrTran (cContenido,"'",'"' )
					       cString+="'"+cContenido+"',"
					   else                            
						   cString+=alltrim(str(cContenido))+","
					   endif    
	
				   ENDIF
			    next
			    cString:=substr(cString,1,len(cString)-1)
			    cString+="})" 
 	   
			    FWRITE(nHDestino, cString+_cFinLin)
			    FWRITE(nHTodo, cString+_cFinLin)
			    cString:='aAdd(aSIX,{'   

 			 ENDIF
		     SIX->(DBSKIP())
   		  ENDDO
		  
	ENDIF	
NEXT		                              


cCodigo:='nAtuParci := 0'+_cFinLin
cCodigo+='oMtParci:nTotal := Len(aSIX)'+_cFinLin

cCodigo+='dbSelectArea("SIX")'+_cFinLin
cCodigo+='dbSetOrder(1)'+_cFinLin

cCodigo+='For i:= 1 To Len(aSIX)'+_cFinLin
cCodigo+='	If !Empty(aSIX[i,1])'+_cFinLin
cCodigo+='		If !dbSeek(aSIX[i,1]+aSIX[i,2])'+_cFinLin
cCodigo+='			lNew:= .T.'+_cFinLin
cCodigo+='		Else'+_cFinLin
cCodigo+='			lNew:= .F.'+_cFinLin
cCodigo+='		EndIf'+_cFinLin
cCodigo+='	    if lNew '+_cFinLin
cCodigo+='			lSIX := .T.'+_cFinLin
cCodigo+='			If !(aSIX[i,1]$cAlias)'+_cFinLin
cCodigo+='				cAlias += aSIX[i,1]+"-"+aSIX[i,4]+Chr(13)+Chr(10)'+_cFinLin
cCodigo+='			EndIf'+_cFinLin
cCodigo+='		EndIf'
FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='		RecLock("SIX",lNew)'+_cFinLin
cCodigo+='		For j:=1 To Len(aSIX[i])'+_cFinLin
cCodigo+='			If FieldPos(aEstrut[j])>0'+_cFinLin
cCodigo+='				FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])'+_cFinLin
cCodigo+='			EndIf'+_cFinLin
cCodigo+='		Next j'+_cFinLin
cCodigo+='		dbCommit()'+_cFinLin
cCodigo+='		MsUnLock()'+_cFinLin

cCodigo+='	EndIf'+_cFinLin                                  
cCodigo+='	oMtParci:Set(++nAtuParci); SysRefresh()'+_cFinLin
cCodigo+='Next i'+_cFinLin

cCodigo+='If lSIX'+_cFinLin
cCodigo+='	cTexto += OemToAnsi(STR0056)+CRLF+cAlias + CHR(13)+CHR(10)'+_cFinLin // "Nuevos indices generados : "
cCodigo+='EndIf '+_cFinLin

cCodigo+='Return cTexto'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

FCLOSE(nHDestino)
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |PARCERSX6 ³ Autor ³GPE SANTACRUZ          ³ Data ³ 06/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Genera el codigo de Rutina UPDSX6                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para complementar los fuentes de UPDATE
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
static Function PARCERSX6 (aTabsx6)

Local aEstrut := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
Local cString:='aAdd(aSX6,{'
Local nx,ny:=0
Local cCodigo:=''
Local _cFinLin	:= Chr(13)+Chr(10)


nHDestino := FCREATE("UPDSX6.PRW")
If nHDestino == -1
	MsgStop('Error en la creacion del archivo. Ferror = '+str(ferror(),4),'Erro')

	Return .F. 
Endif

cCodigo:='Static Function UPDSX6()'+_cFinLin
cCodigo+='Local aSX6   := {} '+_cFinLin                                      
cCodigo+='Local aEstrut:= {}'+_cFinLin
cCodigo+='Local i      := 0'+_cFinLin
cCodigo+='Local j      := 0'+_cFinLin
cCodigo+='Local lSX6	 := .F.'+_cFinLin
cCodigo+='Local cTexto := ""'+_cFinLin
cCodigo+='Local cAlias := ""'+_cFinLin
              
cCodigo+='aEstrut := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

SX6->(dbSetOrder(1))
SX6->(DBGOTOP())

While !SX6->(EOF())

 //	If SX6->x6_PROPRI == "U"
    IF (aScan(atabsx6, {|x| ALLTRIM(x) == ALLTRIM(SX6->X6_VAR)}) )<>0			   
			   for ny:=1 to len(aEstrut) 
			       IF ALLTRIM(aEstrut[NY])=="X6_PROPRI"
				       cString+='"",'
			       ELSE
				       cContenido:=&("SX6->"+aEstrut[NY]) 
				       if VALTYPE(cContenido)=='C'
				           cContenido:=alltrim(cContenido)         
				           cContenido:=StrTran (cContenido,"'",'"' )
					       cString+="'"+cContenido+"',"
					   else                            
						   cString+=alltrim(str(cContenido))+","
					   endif    
	
				   ENDIF
			    next
			    cString:=substr(cString,1,len(cString)-1)
			    cString+="})" 
 	   
			    FWRITE(nHDestino, cString+_cFinLin)
			    FWRITE(nHTodo, cString+_cFinLin)
			    cString:='aAdd(aSX6,{'   
		endif	    
			    
   //	 ENDIF
	SX6->(DBSKIP())	 
enddo
cCodigo:='nAtuParci := 0'+_cFinLin
cCodigo+='oMtParci:nTotal := Len(aSX6)'+_cFinLin
cCodigo+='dbSelectArea("SX6")'+_cFinLin
cCodigo+='dbSetOrder(1)'+_cFinLin
cCodigo+='For i:= 1 To Len(aSX6)'+_cFinLin
cCodigo+='	If !Empty(aSX6[i][2])'+_cFinLin
cCodigo+='		If !dbSeek("  "+aSX6[i,2]) .And. !dbSeek(cFilAnt+aSX6[i,2])'+_cFinLin
cCodigo+='			lSX6	:= .T.'+_cFinLin
cCodigo+='			If !(aSX6[i,2]$cAlias)'+_cFinLin
cCodigo+='				cAlias += aSX6[i,2] '+_cFinLin
cCodigo+='			EndIf'+_cFinLin
cCodigo+='			RecLock("SX6",.T.)'
FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='			For j:=1 To Len(aSX6[i])'+_cFinLin
cCodigo+='				If !Empty(FieldName(FieldPos(aEstrut[j])))'+_cFinLin
cCodigo+='					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])'+_cFinLin
cCodigo+='				EndIf'+_cFinLin
cCodigo+='			Next j'+_cFinLin
	  
cCodigo+='			dbCommit()  '+_cFinLin      
cCodigo+='			MsUnLock()'+_cFinLin
cCodigo+='			cTexto += OemToAnsi(STR0057) + aSX6[i,2] + Chr(13) + Chr(10)'+_cFinLin			//"Incluido el parametro "
cCodigo+='		Else'+_cFinLin
cCodigo+='			cTexto += "El parametro " + aSX6[i,2] + " ya existe y no fué alterado." + Chr(13) + Chr(10)'+_cFinLin
cCodigo+='		EndIf'+_cFinLin
		
cCodigo+='	EndIf'+_cFinLin                                  
cCodigo+='	oMtParci:Set(++nAtuParci); SysRefresh()'+_cFinLin
cCodigo+='Next i'+_cFinLin


cCodigo+='Return cTexto'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

FCLOSE(nHDestino)
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |PARCERSX7 ³ Autor ³GPE SANTACRUZ          ³ Data ³ 06/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Genera el codigo de Rutina UPDSX7                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para complementar los fuentes de UPDATE
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
static Function PARCERSX7

Local aEstrut := aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
Local cString:='aAdd(aSX7,{'
Local nx,ny:=0
Local cCodigo:=''
Local _cFinLin	:= Chr(13)+Chr(10)


nHDestino := FCREATE("UPDSX7.PRW")
If nHDestino == -1
	MsgStop('Error en la creacion del archivo. Ferror = '+str(ferror(),4),'Erro')

	Return .F. 
Endif

cCodigo:='Static Function UPDSX7()'+_cFinLin
cCodigo+='Local aSX7   := {}'+_cFinLin    
cCodigo+='Local aEstrut:= {}'+_cFinLin    
cCodigo+='Local i      := 0'+_cFinLin    
cCodigo+='Local j      := 0'+_cFinLin    
cCodigo+='Local cTexto := ""'+_cFinLin    
cCodigo+='Local cAlias := ""'+_cFinLin    
cCodigo+='Local lSX7	 := .F.'+_cFinLin    
              
cCodigo+='aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

SX7->(dbSetOrder(1))
SX7->(DBGOTOP())

While !SX7->(EOF())

	If SX7->x7_PROPRI == "U"
			   
			   for ny:=1 to len(aEstrut) 
			       IF ALLTRIM(aEstrut[NY])=="X7_PROPRI"
				       cString+='"",'
			       ELSE
				       cContenido:=&("SX7->"+aEstrut[NY]) 
				       if VALTYPE(cContenido)=='C'
				           cContenido:=alltrim(cContenido)         
				           cContenido:=StrTran (cContenido,"'",'"' )
					       cString+="'"+cContenido+"',"
					   else                            
						   cString+=alltrim(str(cContenido))+","
					   endif    
	
				   ENDIF
			    next
			    cString:=substr(cString,1,len(cString)-1)
			    cString+="})" 
 	   
			    FWRITE(nHDestino, cString+_cFinLin)
			    FWRITE(nHTodo, cString+_cFinLin)
			    cString:='aAdd(aSX7,{'   
			    
	 ENDIF
	SX7->(DBSKIP())	 
enddo
cCodigo:='nAtuParci := 0'+_cFinLin
cCodigo+='oMtParci:nTotal := Len(aSX7)'+_cFinLin
cCodigo+='dbSelectArea("SX7")'+_cFinLin   
cCodigo+='dbSetOrder(1)'+_cFinLin 
cCodigo+='For i:= 1 To Len(aSX7)'+_cFinLin 
cCodigo+='	If !Empty(aSX7[i][1])'+_cFinLin 
cCodigo+='		If !dbSeek(padr(aSX7[i,1],10)+aSX7[i,2])'+_cFinLin 
cCodigo+='			lSX7 := .T.'+_cFinLin 
cCodigo+='			If !(aSX7[i,1]$cAlias)'+_cFinLin 
cCodigo+='				cAlias += aSX7[i,1]+CHR(13)+CHR(10) '+_cFinLin 
cCodigo+='			EndIf'+_cFinLin 
cCodigo+='			RecLock("SX7",.T.)'
FWRITE(nHDestino, cCodigo+_cFinLin)			
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='			For j:=1 To Len(aSX7[i])'+_cFinLin 
cCodigo+='				If !Empty(FieldName(FieldPos(aEstrut[j])))'+_cFinLin 
cCodigo+='					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])'+_cFinLin 
cCodigo+='				EndIf'+_cFinLin 
cCodigo+='			Next j'
FWRITE(nHDestino, cCodigo+_cFinLin)			
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='			dbCommit()'+_cFinLin 
cCodigo+='			MsUnLock()'+_cFinLin 

cCodigo+='		EndIf'+_cFinLin 
cCodigo+='	EndIf'+_cFinLin 
cCodigo+='	oMtParci:Set(++nAtuParci); SysRefresh()'+_cFinLin
cCodigo+='Next i'+_cFinLin 

cCodigo+='If lSX7'+_cFinLin 
cCodigo+='	cTexto := OemToAnsi(STR0058)+CRLF+calias+CRLF'+_cFinLin //"Gatillos actualizados : "
cCodigo+='EndIf'+_cFinLin

cCodigo+='Return cTexto'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

FCLOSE(nHDestino)
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |PARCERSXB ³ Autor ³GPE SANTACRUZ          ³ Data ³ 06/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Genera el codigo de Rutina UPDSXB                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para complementar los fuentes de UPDATE
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
static Function PARCERSXB(aTablas)

Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Local cString:='aAdd(aSXB,{'
Local nx,ny:=0
Local cCodigo:=''
Local _cFinLin	:= Chr(13)+Chr(10)


nHDestino := FCREATE("UPDSXB.PRW")
If nHDestino == -1
	MsgStop('Error en la creacion del archivo. Ferror = '+str(ferror(),4),'Erro')

	Return .F. 
Endif
cCodigo:='Static Function UPDSXB()'+_cFinLin
cCodigo+='Local aSXB   := {}'+_cFinLin

cCodigo+='Local aEstrut:= {}'+_cFinLin
cCodigo+='Local i      := 0'+_cFinLin
cCodigo+='Local j      := 0'+_cFinLin
cCodigo+='Local cTexto := ""'+_cFinLin
cCodigo+='Local cAlias := ""'+_cFinLin
cCodigo+='Local lSXB   := .F.'+_cFinLin

cCodigo+='aEstrut :={"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

SXB->(dbSetOrder(1))
FOR NX:= 1 TO LEN (aTablas)
	cTabela:=aTablas[nx]
	cCodigo:='' 

	SXB->(dbSeek(cTabela))
	IF !SXB->(eof())
		While !SXB->(EOF()) .AND. ALLTRIM(SXB->XB_ALIAS) == ALLTRIM(cTabela)
			   for ny:=1 to len(aEstrut) 
				       cContenido:=&("SXB->"+aEstrut[NY]) 
				       if VALTYPE(cContenido)=='C'
				           cContenido:=alltrim(cContenido)
				           cContenido:=StrTran (cContenido,"'",'"' )
					       cString+="'"+cContenido+"',"
					   else                            
						   cString+=alltrim(str(cContenido))+","
					   endif    
	
			    next
			    cString:=substr(cString,1,len(cString)-1)
			    cString+="})" 
 	   
			    FWRITE(nHDestino, cString+_cFinLin)
			    FWRITE(nHTodo, cString+_cFinLin)
			    cString:='aAdd(aSXB,{'   			    
		     SXB->(DBSKIP())
   		  ENDDO
	ENDIF	
NEXT		                              
cCodigo:='nAtuParci := 0'+_cFinLin
cCodigo+='oMtParci:nTotal := Len(aSXB)'+_cFinLin

cCodigo+='dbSelectArea("SXB")'+_cFinLin
cCodigo+='dbSetOrder(1)'+_cFinLin
cCodigo+='For i:= 1 To Len(aSXB)'+_cFinLin
cCodigo+='	If !Empty(aSXB[i][1])'+_cFinLin
cCodigo+='		If !dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])'+_cFinLin	
cCodigo+='			lSXB := .T.'+_cFinLin
cCodigo+='			If !(aSXB[i,1]$cAlias)'+_cFinLin
cCodigo+='				cAlias += aSXB[i,1]+"-"+aSXB[i,5]+chr(13)+chr(10)'+_cFinLin
cCodigo+='			EndIf'
FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='			RecLock("SXB",.T.)'+_cFinLin
	   
cCodigo+='			For j:=1 To Len(aSXB[i])	'+_cFinLin	
cCodigo+='				If !Empty(FieldName(FieldPos(aEstrut[j])))'+_cFinLin
cCodigo+='					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])'+_cFinLin
cCodigo+='				EndIf'+_cFinLin
cCodigo+='			Next j'
FWRITE(nHDestino, cCodigo+_cFinLin)	  
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='			dbCommit() '+_cFinLin       
cCodigo+='			MsUnLock()'+_cFinLin

cCodigo+='		EndIf'+_cFinLin
cCodigo+='	EndIf'+_cFinLin                                  
cCodigo+='	oMtParci:Set(++nAtuParci); SysRefresh()'+_cFinLin
cCodigo+='Next i'+_cFinLin


cCodigo+='If lSXB'+_cFinLin
cCodigo+='	cTexto := OemToAnsi(STR0059)+CRLF+cAlias+CRLF '+_cFinLin //"Consultas Std Actualizadas :"
cCodigo+='EndIf'+_cFinLin

cCodigo+='Return cTexto'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

FCLOSE(nHDestino)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |PARCERSX5 ³ Autor ³GPE SANTACRUZ          ³ Data ³ 06/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Genera el codigo de Rutina UPDSX5                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para complementar los fuentes de UPDATE
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
static Function PARCERSX5(aTablas)

Local aEstrut :=  { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
Local cString:='aAdd(aSX5,{'
Local nx,ny:=0
Local cCodigo:=''
Local _cFinLin	:= Chr(13)+Chr(10)
Local cFilsx5:=XFILIAL("SX5")


nHDestino := FCREATE("UPDSX5.PRW")
If nHDestino == -1
	MsgStop('Error en la creacion del archivo. Ferror = '+str(ferror(),4),'Erro')

	Return .F. 
Endif

cCodigo:='Static Function UPDSX5()'+_cFinLin
cCodigo+='Local aSX5   := {}  '+_cFinLin                                     
cCodigo+='Local aEstrut:= {}'+_cFinLin
cCodigo+='Local i      := 0'+_cFinLin
cCodigo+='Local j      := 0'+_cFinLin
cCodigo+='Local	cTexto := ""'+_cFinLin
cCodigo+='aEstrut := { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

SX5->(dbSetOrder(1))
FOR NX:= 1 TO LEN (aTablas)
	cTabela:=aTablas[nx]
	cCodigo:='' 
	//ENCABEZADO DE LA TABLA GENERICA
	IF SX5->(dbSeek(cFilsx5+'00'+cTabela))		 
		  for ny:=1 to len(aEstrut) 
				       cContenido:=&("SX5->"+aEstrut[NY]) 
				       if VALTYPE(cContenido)=='C'
				           cContenido:=alltrim(cContenido) 
				           cContenido:=StrTran (cContenido,"'",'"' )
					       cString+="'"+cContenido+"',"
					   else                            
						   cString+=alltrim(str(cContenido))+","
					   endif    
	
			next
		    cString:=substr(cString,1,len(cString)-1)
		    cString+="})" 
 	   
		    FWRITE(nHDestino, cString+_cFinLin)
		    FWRITE(nHTodo, cString+_cFinLin)
		    cString:='aAdd(aSX5,{'   	   		
	ENDIF	                         
	//DETALLE DE LA TABLA GENERICA
	SX5->(dbSeek(cFilsx5+cTabela))
	IF !SX5->(eof())                          
		 
		 
		While !SX5->(EOF()) .AND. ALLTRIM(SX5->X5_TABELA) == ALLTRIM(cTabela) .AND. cFilsx5==SX5->X5_FILIAL
			   for ny:=1 to len(aEstrut) 
				       cContenido:=&("SX5->"+aEstrut[NY]) 
				       if VALTYPE(cContenido)=='C'
				           cContenido:=alltrim(cContenido) 
				           cContenido:=StrTran (cContenido,"'",'"' )
					       cString+="'"+cContenido+"',"
					   else                            
						   cString+=alltrim(str(cContenido))+","
					   endif    
	
			    next
			    cString:=substr(cString,1,len(cString)-1)
			    cString+="})" 
 	   
			    FWRITE(nHDestino, cString+_cFinLin)
			    FWRITE(nHTodo, cString+_cFinLin)
			    cString:='aAdd(aSX5,{'   			    
		     SX5->(DBSKIP())
   		  ENDDO
	ENDIF	
NEXT		                              

cCodigo:='nAtuParci := 0'+_cFinLin
cCodigo+='oMtParci:nTotal := Len(aSX5)'+_cFinLin

cCodigo+='dbSelectArea("SX5")'+_cFinLin
cCodigo+='dbSetOrder(1)'+_cFinLin
cCodigo+='lSX5:=.f.'+_cFinLin
cCodigo+='cAlias:=""'+_cFinLin
cCodigo+='For i:= 1 To Len(aSX5)'+_cFinLin
cCodigo+='	If !Empty(aSX5[i][2])'+_cFinLin
cCodigo+='		If !dbSeek(PADR(aSX5[i,1],2)+aSX5[i,2]+aSX5[i,3])'+_cFinLin	
cCodigo+='          lSX5:=.t.'+_cFinLin                     
cCodigo+='          cAlias+= "Tabla "+aSX5[i,2]+" Item "+aSX5[i,3]+chr(13)+chr(10)'+_cFinLin                     
                    
cCodigo+='			RecLock("SX5",.T.)
FWRITE(nHDestino, cCodigo+_cFinLin)	   
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='			For j:=1 To Len(aSX5[i])'+_cFinLin		
cCodigo+='				If !Empty(FieldName(FieldPos(aEstrut[j])))'+_cFinLin
cCodigo+='					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])'+_cFinLin
cCodigo+='				EndIf'+_cFinLin
cCodigo+='			Next j'
FWRITE(nHDestino, cCodigo+_cFinLin)	  
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='			dbCommit()  '+_cFinLin      
cCodigo+='			MsUnLock()'+_cFinLin

cCodigo+='		EndIf'+_cFinLin
cCodigo+='	EndIf'+_cFinLin                                  
cCodigo+='	oMtParci:Set(++nAtuParci); SysRefresh()'+_cFinLin
cCodigo+='Next i'+_cFinLin
cCodigo+='If lSX5'+_cFinLin
cCodigo+='	cTexto := OemToAnsi(STR0060)+CRLF+cAlias+CRLF '+_cFinLin //"Incluidas nuevas tablas genericas SX5 :"
cCodigo+='EndIf'+_cFinLin

cCodigo+='Return(cTexto)'
FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

FCLOSE(nHDestino)
Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |PARCERSX1 ³ Autor ³GPE SANTACRUZ          ³ Data ³ 06/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Genera el codigo de Rutina UPDSX1                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Para complementar los fuentes de UPDATE
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
static Function PARCERSX1(aTablas)

Local aEstrut :=  { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
	"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;
	"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
	"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}
Local cString:='aAdd(aSX1,{'
Local nx,ny:=0
Local cCodigo:=''
Local _cFinLin	:= Chr(13)+Chr(10)


nHDestino := FCREATE("UPDSX1.PRW")
If nHDestino == -1
	MsgStop('Error en la creacion del archivo. Ferror = '+str(ferror(),4),'Erro')

	Return .F. 
Endif

cCodigo:='Static Function UPDSX1()'+_cFinLin
cCodigo+='Local aSX1   := {}'+_cFinLin
cCodigo+='Local aEstrut:= {}'+_cFinLin
cCodigo+='Local i      := 0'+_cFinLin
cCodigo+='Local j      := 0'+_cFinLin
cCodigo+='Local lSX1	 := .F.'+_cFinLin
cCodigo+='Local cTexto := ""'+_cFinLin
cCodigo+='Local cAlias := ""'+_cFinLin
cCodigo+='aEstrut := { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;'+_cFinLin
cCodigo+='"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;'+_cFinLin
cCodigo+='"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;'+_cFinLin
cCodigo+='"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

SX1->(dbSetOrder(1))
FOR NX:= 1 TO LEN (aTablas)
	cTabela:=aTablas[nx]
	cCodigo:='' 

	SX1->(dbSeek(cTabela))
	IF !SX1->(eof())
		While !SX1->(EOF()) .AND. ALLTRIM(SX1->X1_GRUPO) == ALLTRIM(cTabela)
			   for ny:=1 to len(aEstrut) 
				       cContenido:=&("SX1->"+aEstrut[NY]) 
				       if VALTYPE(cContenido)=='C'
				           cContenido:=alltrim(cContenido)
				           cContenido:=StrTran (cContenido,"'",'"' )
					       cString+="'"+cContenido+"',"
					   else                            
						   cString+=alltrim(str(cContenido))+","
					   endif    
	
			    next
			    cString:=substr(cString,1,len(cString)-1)
			    cString+="})" 
 	   
			    FWRITE(nHDestino, cString+_cFinLin)
			    FWRITE(nHTodo, cString+_cFinLin)
			    cString:='aAdd(aSX1,{'   			    
		     SX1->(DBSKIP())
   		  ENDDO
	ENDIF	
NEXT		                           

cCodigo:='nAtuParci := 0'+_cFinLin
cCodigo+='oMtParci:nTotal := Len(aSX1)'+_cFinLin
   
cCodigo+='dbSelectArea("SX1")'+_cFinLin
cCodigo+='dbSetOrder(1)'+_cFinLin
cCodigo+='For i:= 1 To Len(aSX1)'+_cFinLin
cCodigo+='	If !Empty(aSX1[i][1])'+_cFinLin
cCodigo+='		If !dbSeek(padr(aSX1[i,1],10)+aSX1[i,2])'+_cFinLin
cCodigo+='			lSX1 := .T.'+_cFinLin
cCodigo+='			cAlias+= aSX1[i,1]+" "+aSX1[i,2] +chr(13)+chr(10)'+_cFinLin

cCodigo+='			RecLock("SX1",.T.)'
FWRITE(nHDestino, cCodigo+_cFinLin)						
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='			For j:=1 To Len(aSX1[i])'+_cFinLin
cCodigo+='				If !Empty(FieldName(FieldPos(aEstrut[j])))'+_cFinLin
cCodigo+='					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])'+_cFinLin
cCodigo+='				EndIf'+_cFinLin
cCodigo+='			Next j'
FWRITE(nHDestino, cCodigo+_cFinLin)			
FWRITE(nHTodo, cCodigo+_cFinLin)
cCodigo:='			dbCommit()'+_cFinLin
cCodigo+='			MsUnLock()'+_cFinLin

cCodigo+='		EndIf'+_cFinLin
cCodigo+='	EndIf'+_cFinLin                                  
cCodigo+='	oMtParci:Set(++nAtuParci); SysRefresh()'+_cFinLin
cCodigo+='Next i'+_cFinLin

cCodigo+='If lSX1'+_cFinLin
cCodigo+='	cTexto += OemToAnsi(STR0061)+CRLF+ calias + CRLF '+_cFinLin //"Incluidas nuevas perguntas en SX1 : "
cCodigo+='EndIf'+_cFinLin

cCodigo+='Return cTexto'

FWRITE(nHDestino, cCodigo+_cFinLin)
FWRITE(nHTodo, cCodigo+_cFinLin)

FCLOSE(nHDestino)
Return


