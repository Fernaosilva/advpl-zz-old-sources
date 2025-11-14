#INCLUDE "PROTHEUS.CH"          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ AJUSTAFRMM ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³26/08/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajusta referencia de Impostos para o AFRMM                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       
±±³Retorno   ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AjAFRMM()

Local aCbx			:= {} 

Local cCpoBaseD2	:= ""
Local cCpoAliqD2	:= ""
Local cCpoValD2		:= ""
Local cVldBaseD2	:= ""
Local cVldAliqD2	:= ""
Local cVldValD2		:= ""
Local cCpoBaseF2	:= ""
Local cCpoValF2		:= ""
Local cVldBaseF2	:= ""
Local cVldValF2		:= ""

Local cModelo    	:= ""
Local cCbx       	:= ""

Local lOk1       	:= .F. 
Local lOk2       	:= .F. 
Local lOk3       	:= .F. 
Local lOk4       	:= .F. 

Local lContinua 	:= .T. 

Local nModelo    	:= 1
Local nOpca      	:= 0

Local oDlg
Local oCombo 
Local oBold
Local oBmp          
Local oCbx

SX3->( dbSetOrder( 1 ) ) 

If SX3->( dbSeek( "SD2" ) ) 
	While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == "SD2" 
		If '"IT_BASEAFRMM"' $ SX3->X3_VALID .Or. '"IT_ALIQAFRMM"' $ SX3->X3_VALID .Or. '"IT_VALAFRMM"' $ SX3->X3_VALID
			lContinua := .F.
		EndIf 
		SX3->( dbskip() ) 
	EndDo
EndIf 		          
If lContinua 
	If SX3->( dbSeek( "SF2" ) ) 
		While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == "SF2" 
			If '"NF_BASEAFRMM"' $ SX3->X3_VALID .Or. '"NF_VALAFRMM"' $ SX3->X3_VALID
				lContinua := .F.
			EndIf 
			SX3->( dbskip() ) 
		EndDo
	EndIf 		          
EndIf 	

If lContinua

	AAdd( aCbx, "Grupo 1" )  
	AAdd( aCbx, "Grupo 2" )  
	AAdd( aCbx, "Grupo 3" )  
	AAdd( aCbx, "Grupo 4 - Recomendado" )  

	DEFINE MSDIALOG oDlg TITLE "AFRMM - Ajuste do Dicionario" FROM 09,0 TO 20,40 OF oMainWnd 
	
	DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
	
	@  0, 0 BITMAP oBmp RESNAME "LOGIN" oF oDlg SIZE 40, 1000 NOBORDER WHEN .F. PIXEL 
	
	@ 03, 50 SAY "Selecione o Grupo" FONT oBold PIXEL
	
	@ 14, 40 TO 16 ,400 LABEL '' OF oDlg   PIXEL
	
	@ 030, 50 SAY "Grupo" of oDlg PIXEL 
	
	@ 039, 50 MSCOMBOBOX oCbx VAR cCbx ITEMS aCbx SIZE 075, 65 OF oDlg PIXEL ON CHANGE nModelo := oCbx:nAt
	
	DEFINE SBUTTON oBut2 FROM 062, 095 TYPE 1 ACTION ( nOpca := 1, oDlg:End() )  ENABLE of oDlg
	DEFINE SBUTTON oBut1 FROM 062, 124 TYPE 2 ACTION ( nOpca := 0, oDlg:End() )  ENABLE of oDlg
	
	ACTIVATE MSDIALOG oDlg CENTERED  
	
	If nOpca == 1                     
	
		cGrupo := Str( nModelo, 1 ) 
	
		cCpoBaseD2 := "D2_BASIMP" + cGrupo
		cCpoAliqD2 := "D2_ALQIMP" + cGrupo
		cCpoValD2  := "D2_VALIMP" + cGrupo
		
		cVldBaseD2 := 'MaFisRef("IT_BASEAFRMM","MT100",M->'+ cCpoBaseD2 + ')' 
		cVldAliqD2 := 'MaFisRef("IT_ALIQAFRMM","MT100",M->'+ cCpoAliqD2 + ')' 
		cVldValD2  := 'MaFisRef("IT_VALAFRMM","MT100",M->'+ cCpoValD2  + ')' 
		
		SX3->( dbSetOrder( 2 ) ) 
		If SX3->( dbSeek( cCpoBaseD2 ) ) 
			RecLock( "SX3" ) 
			SX3->X3_VALID := cVldBaseD2
			SX3->( MsUnLock() ) 		
			lOk1 := .T. 
		EndIf 		
		
		SX3->( dbSetOrder( 2 ) ) 
		If SX3->( dbSeek( cCpoAliqD2 ) ) 
			RecLock( "SX3" ) 
			SX3->X3_VALID := cVldAliqD2
			SX3->( MsUnLock() ) 		
		EndIf 		
			
		SX3->( dbSetOrder( 2 ) ) 
		If SX3->( dbSeek( cCpoValD2 ) ) 
			RecLock( "SX3" ) 
			SX3->X3_VALID := cVldValD2 
			SX3->( MsUnLock() ) 		
			lOk2 := .T. 		
		EndIf  
		
		cCpoBaseF2 := "F2_BASIMP" + cGrupo
		cCpoValF2  := "F2_VALIMP" + cGrupo
		
		cVldBaseF2 := 'MaFisRef("NF_BASEAFRMM","MT100",M->'+ cCpoBaseF2 + ')' 
		cVldValF2  := 'MaFisRef("NF_VALAFRMM","MT100",M->'+ cCpoValF2  + ')' 
		
		SX3->( dbSetOrder( 2 ) ) 
		If SX3->( dbSeek( cCpoBaseF2 ) ) 
			RecLock( "SX3" ) 
			SX3->X3_VALID := cVldBaseF2
			SX3->( MsUnLock() ) 		
			lOk3 := .T. 
		EndIf 		
		
		SX3->( dbSetOrder( 2 ) ) 
		If SX3->( dbSeek( cCpoValF2 ) ) 
			RecLock( "SX3" ) 
			SX3->X3_VALID := cVldValF2 
			SX3->( MsUnLock() ) 		
			lOk4 := .T. 		
		EndIf  

		If lOk1 .And. lOk2 .And. lOk3 .And. lOk4
			Aviso( "Atencao", "Referencias atualizadas com sucesso !", { "Ok" }, 2 ) 
		Else
			Aviso( "Atencao", "Nao foi possivel atualizar as referencias !", { "Ok" }, 2 ) 	
		EndIf 		
	
	EndIf 
	
Else

	Aviso( "Atencao !", "Ja existem referencias de AFRMM registradas na base ! Impossivel continuar !", { "Ok" }, 2 )

EndIf 
	
Return Nil

