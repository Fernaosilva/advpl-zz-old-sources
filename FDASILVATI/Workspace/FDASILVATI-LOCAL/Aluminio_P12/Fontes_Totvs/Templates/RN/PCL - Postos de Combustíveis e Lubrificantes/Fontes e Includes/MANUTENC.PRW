#INCLUDE "MANUTENC.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณMANUTENC  บ Autor ณ Nelson Junior      บ Data ณ  11/09/02    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออออนฑฑ
ฑฑบDescricao ณ ESPECIFICO PARA REALIZAR A ABERTURA E O FECHAMENTO DOS ENCERบฑฑ
ฑฑบ          ณ RANTES ESTA ROTINA IMPEDE QUE O CAIXA ABRA OU FECHE O SEU   บฑฑ
ฑฑบ          ณ MOVIMENTO SEM QUE OS ENCERRANTES TENHAM SIDO CONFERIDOS.    บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA                                                    บฑฑ
ฑฑฬออออออออออุออออออออัออออออัอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data   ณBops  ณManutencao Efetuada                     	   บฑฑ
ฑฑฬออออออออออุออออออออุออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบThiago H. ณ18/07/07ณ129390ณRetirada a validacao do usuario pois ja foi  บฑฑ
ฑฑบ          ณ        ณ      ณchecada sua permissao anteriormente.         บฑฑ
ฑฑบ          ณ        ณ      ณAlterado o Layout da tela                    บฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function MANUTENC()

Local cAbeFech   := SPACE(01)		// Indica de eh Abertura/ Fechamento
Local cTurno     := SPACE(01)		// Indica o turno a ser utilizado para Abertura / Fechamento
Local cCaixa     := SPACE(06)		// Codigo do caixa
//Objetos
Local oDlg
Local oAbeFech   
Local oTurno     
Local oCaixa

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

CHKTEMPLATE("PCL")
DEFINE MSDIALOG oDlg TITLE STR0002 FROM Coord(355),Coord(313) TO Coord(534),Coord(697) PIXEL
	// Cria Componentes Padroes do Sistema
	@ Coord(011),Coord(123) MsGet oTurno Var cTurno Size Coord(020),Coord(009) COLOR CLR_BLACK Picture "@! 9" PIXEL OF oDlg
	@ Coord(014),Coord(007) Say STR0003 Size Coord(100),Coord(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ Coord(023),Coord(123) MsGet oAbeFech Var cAbeFech Size Coord(021),Coord(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ Coord(028),Coord(008) Say STR0004 Size Coord(100),Coord(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ Coord(036),Coord(123) MsGet oCaixa Var cCaixa F3 "23" Size Coord(028),Coord(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ Coord(040),Coord(008) Say STR0014 Size Coord(100),Coord(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ Coord(072),Coord(055) BUTTON "Ok" 		Size Coord(037),Coord(012) PIXEL OF oDlg ACTION If(VldBtn(cAbeFech, cCaixa, cTurno ),oDlg:End(),)
	@ Coord(072),Coord(101) BUTTON "Cancelar" 	Size Coord(037),Coord(012) PIXEL OF oDlg ACTION oDlg:End()
ACTIVATE MSDIALOG oDlg CENTERED 

MBRCHGLOOP(.F.)

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณCoord()  ณ Autores ณ Norbert/Ernani/Mansano ณ Data ณ10/05/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Funcao responsavel por manter o Layout independente da       ณฑฑ
ฑฑณ           ณ resolucao horizontal do Monitor do Usuario.                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Coord(nTam)                                                         
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor     

If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)  
	nTam *= 0.8                                                                
ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600                
	nTam *= 1                                                                  
Else	// Resolucao 1024x768 e acima                                           
	nTam *= 1.28                                                               
EndIf                                                                         
                                                                                
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                               
//ณTratamento para tema "Flat"ณ                                               
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                                               
If "MP8" $ oApp:cVersion                                                      
	If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()                      
		nTam *= 0.90                                                            
	EndIf                                                                      
EndIf                                                                         

Return Int(nTam) 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldBtn	บAutor  ณMicrosiga           บ Data ณ  18/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida os dados informados                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template PCL                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VldBtn(cAbeFech, cCaixa, cTurno)
Local cMV_TURNOP := SuperGetMv("MV_TURNOP",,"2")
Local lRet := .F.		// Retorno da funcao

If Empty(cTurno)
	MsgAlert(STR0017) //" Turno Invแlido. Preencha com um turno !"
	Return .F.
EndIf

If IIf(Empty(AllTrim(cMV_TURNOP)),2,Val(cMV_TURNOP)) < Val(cTurno)
	MsgAlert(STR0018) //" Turno Invแlido. Verifique o parโmetro MV_TURNOP!"
	Return .F.
EndIf

If cAbeFech <> "A" .AND. cAbeFech <> "F"
	MsgAlert(STR0005) //"Opcao escolhida invalida digite A para Abertura ou F para Fechamento"
	Return .F.
EndIf

If Empty(cCaixa) .OR. !ExistCpo("SX5","23"+cCaixa)
	MsgAlert(STR0015) //"Digite um caixa vแlido"
	Return .F.
EndIf

If cAbeFech = "A"
	lRet := MsgYesNo(STR0006, STR0007) //" A Rotina escolhida foi de Abertura dos encerrantes.  Confirma Escolha..."###"ATENCAO"
Else
	lRet := MsgYesNo(STR0008, STR0007) //" A Rotina escolhida foi de Fechamento dos encerrantes.  Confirma Escolha..."###"ATENCAO"
EndIf

If lRet
	GravaInfo(cAbeFech, cCaixa, cTurno)
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaInfo บAutor  ณMicrosiga           บ Data ณ  18/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava as informacoes refernte a Abertura e Fechamento de    บฑฑ
ฑฑบ          ณENCERRANTES                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template PCL                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravaInfo(cAbeFech, cCaixa, cTurno)
Local aRet	  := {}      
Local cIndex  := ""
Local cChave  := ""
Local cTurnoP := SuperGetMv("MV_TURNOP",,"2")
Local cSpace  := Space(1)
Local cQuery  := ""
Local cLEF    := ""
Local lRet    := .T.						// Variavel de controle
Local lMsg	  := .F.
Local nI	  := 0
Local nIndex  := 0
Local nRecnoLEF := 0
	

DbSelectArea("LEF")
LEF->(DbsetOrder(3))
If !LEF->(DbSeek(xFilial("LEF")+ cCaixa))
	MsgAlert(STR0016)//"Nใo exite ENCERRANTE cadastrado para esse caixa !!!"	
Else
	
	aRet :=	VerifTurno(cTurno , cCaixa , cAbeFech)
    nI 	 := 1
	While nI <= Len(aRet) .AND. lRet
		If ValType(aRet[nI][3]) == "C" .AND. !aRet[nI][3] == ""
			MsgAlert(aRet[nI][3])
			lRet := .F.         //Sai da rotina assim que achar um unico registro com problema
		EndIf
		nI += 1
	EndDo	

	If lRet		
		#IFDEF TOP
			cLEF   := "LEFTMP"
			cQuery := "SELECT * FROM " + RetSqlName("LEF") + ;
			          " WHERE LEF_CAIXA = '" + cCaixa + "' AND LEF_TURNO = " + cTurno + " AND D_E_L_E_T_ = ''"
			
			If Select(cLEF) > 0
				(cLEF)->(DbCloseArea())
			EndIf
			
			cQuery := ChangeQuery( cQuery )
			DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cLEF, .F., .T.)
			DbSelectArea("LEF")
			nRecnoLEF := (cLEF)->R_E_C_N_O_
		#ELSE   
		
			cLEF   := "LEF"		
			DbSelectArea("LEF")
			cIndex	:= CriaTrab(Nil,.F.)
			cChave	:= "LEF_FILIAL+LEF_CAIXA+LEF_TURNO"
			IndRegua("LEF",cIndex,cChave,,,STR0019) //"Selecionando Registros..."
			DbSelectArea("LEF")
			nIndex  := RetIndex("LEF") 
		    LEF->(DbSetIndex( cIndex + OrdBagExt() ))
			LEF->(DbSetOrder( nIndex + 1 ))
			LEF->(DbSeek(xFilial("LEF")+ cCaixa + cTurno))
			nRecnoLEF := LEF->(RecNo())
		#ENDIF 
		
		If Empty(AllTrim((cLEF)->LEF_CAIXA))
			MsgAlert(STR0020 + cTurno + STR0021  + cCaixa) // " Nใo existe o turno " + #### + " para o caixa "
			lRet := .F.			
		EndIf
	    
 		While !(cLEF)->(Eof()) .AND. (xFilial("LEF")+cCaixa+cTurno == (cLEF)->LEF_FILIAL+(cLEF)->LEF_CAIXA+(cLEF)->LEF_TURNO)
			lMsg	:= .T.
			
			LEF->(DbGoTo(nRecnoLEF))
			RecLock("LEF",.F.)
			REPLACE LEF->LEF_ENCANT WITH LEF->LEF_ENCFEC
			REPLACE LEF->LEF_ABEVAL WITH LEF->LEF_FECVAL
			REPLACE LEF->LEF_STATUS WITH aRet[aScan(aRet, {|x| x[1] == cTurno})][2]
			REPLACE LEF->LEF_TURNO  WITH aRet[aScan(aRet, {|x| x[1] == cTurno})][1]
			LEF->(MsUnlock())
			
			If aRet[aScan(aRet, {|x| x[1] == cTurno})][4] == "C" // Cria tabela LK4 para este turno
				DbSelectArea("LK4")
				LK4->(DbSetOrder(1))
				If !LK4->(DbSeek(xFilial("LK4")+Dtos(dDataBase)+LEF->LEF_BICO))
					Reclock("LK4",.T.)				
					REPLACE LK4->LK4_FILIAL WITH xFilial("LK4")
					REPLACE LK4->LK4_DATA   WITH dDataBase
					REPLACE LK4->LK4_BICO   WITH LEF->LEF_BICO
					REPLACE LK4->LK4_CODPRO WITH LEF->LEF_CODPRO
					REPLACE LK4->LK4_ENCANT WITH LEF->LEF_ENCFEC
					REPLACE	LK4->LK4_ABEVAL WITH LEF->LEF_FECVAL
					LK4->(MsUnlock())
				EndIf
			ElseIf aRet[aScan(aRet, {|x| x[1] == cTurno})][4] == "A"
				DbSelectArea("LK4")
				LK4->(DbSetOrder(1))
				If LK4->(DbSeek(xFilial("LK4")+Dtos(dDataBase)+LEF->LEF_BICO))
					Reclock("LK4",.F.)				
					REPLACE LK4->LK4_ENCFEC WITH LEF->LEF_ENCER
					REPLACE LK4->LK4_FECVAL WITH LEF->LEF_CORVALL
					LK4->(MsUnlock())
				EndIf
			EndIf

			DbSelectArea("LEF")
			(cLEF)->(DbSkip())
			#IFDEF TOP
				nRecnoLEF := (cLEF)->R_E_C_N_O_
			#ELSE
				nRecnoLEF := LEF->(Recno())
			#ENDIF
		EndDo	
		
		If lMsg
			If lRet
				If cAbeFech == "A"
					MsgInfo(STR0010) //" A Rotina de Abertura foi executada com Sucesso"
				Else
					MsgInfo(STR0011) //" A Rotina de Fechamento foi executada com Sucesso"
				EndIf
			Else
				If cAbeFech == "A"
					MsgAlert(STR0012) //" A Rotina de Abertura nao foi executada. Verifique parametro MV_TURNOP!!!!"
				Else
					MsgAlert(STR0013) //" A Rotina de Fechamento nao foi executada. Verifique parametro MV_TURNOP!!!!"
				EndIf
			EndIf
		EndIf	
	
		#IFDEF TOP
			(cLEF)->(DbCloseArea())
		#ELSE
			If !Empty(cIndex)
				FErase(cIndex+OrdBagExt())
			EndIf
		#ENDIF
	EndIf
Endif

Return .T.        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVerifTurnoบAutor  ณ Vendas & CRM       บ Data ณ  10/07/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica o estado dos turnos								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template PCL                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerifTurno(cTurno ,cCaixa , cAbreFecha)
Local aArea  	 := GetArea()
Local aRetorno	 := {} //{0,"","",""} - Retorno da fun็ao : pos 1 - Turno ; pos 2 - Status ; pos 3 - mensagem  ; pos 4 - verifica se (A)ltera ou (C)ria a LK4
Local cTurnoP    := IIf(AllTrim(SuperGetMv("MV_TURNOP",,"2")) == "","2",AllTrim(SuperGetMv("MV_TURNOP",,"2")))
Local lRet		 := .T.
Local nLEF_TURNO := 0

While !LEF->(Eof()) .AND. (xFilial("LEF")+cCaixa == LEF->LEF_FILIAL+LEF->LEF_CAIXA)
	nLEF_TURNO := IIf( !Empty(Alltrim(LEF_TURNO)) , Val(LEF_TURNO) , 0 )
	If	LEF_STATUS == "A" .AND. !LEF_TURNO == cTurno .AND. ; 
		(Val(cTurno) <= Val(cTurnoP))  .AND. (nLEF_TURNO <= Val(cTurnoP)) //Verifica se existe algum turno aberto
		
		AAdd(aRetorno , { LEF_TURNO, LEF_STATUS , STR0022 + LEF_TURNO + STR0023, ""} ) //"O Turno " + #### + " estแ  Aberto"
		lRet := .F.
	EndIf
	
	LEF->(DbSkip())
EndDo

If lRet
	LEF->(DbSeek(xFilial("LEF")+ cCaixa))	
EndIf

While lRet .AND. !LEF->(Eof()) .AND. (xFilial("LEF")+cCaixa == LEF->LEF_FILIAL+LEF->LEF_CAIXA)
	
	nLEF_TURNO := IIf( !Empty(Alltrim(LEF_TURNO)) , Val(LEF_TURNO) , 0 )
	
	If nLEF_TURNO > Val(cTurnoP) // Nใo deve considerar o registro caso seja maior que o parโmetro
	    If LEF_STATUS == "A"
	   	    RecLock("LEF",.F.)
			REPLACE LEF_STATUS WITH "F"	//Encerra os turnos caso tenha alterado o parametro e nao tenha encerrado os turnos acima
			LEF->(MsUnlock())
		EndIf	
		LEF->(DbSkip())
		Loop
	EndIf
	
	If LEF_TURNO = Space(1) .OR. LEF_STATUS = Space(1)
        
        If LEF_TURNO = Space(1) .AND. !LEF_STATUS = Space(1)
			AAdd(aRetorno , { cTurno, LEF_STATUS , "", "C"} )
			
		ElseIf !LEF_TURNO = Space(1) .AND. LEF_STATUS = Space(1)
			AAdd(aRetorno , { LEF_TURNO, cAbreFecha , "", "C"} )
			
		ElseIf LEF_TURNO = Space(1) .AND. LEF_STATUS = Space(1)
			AAdd(aRetorno , { cTurno, cAbreFecha , "", "C"} )
			
		EndIf
						
		LEF->(DbSkip())
		Loop
	EndIf
	
	If Val(cTurno) < nLEF_TURNO .AND. nLEF_TURNO <= Val(cTurnoP)
		If	(LEF_STATUS == "A" .AND. cAbreFecha == "A" )			
			AAdd(aRetorno , {LEF_TURNO, LEF_STATUS , STR0022 + LEF_TURNO + STR0023 , ""} ) // "O Turno " + ###### + " estแ Aberto"
		
		ElseIf LEF_STATUS == "A" 
			AAdd(aRetorno , {LEF_TURNO, LEF_STATUS , STR0024 + LEF_TURNO, ""} ) // "Encerre o Turno "
		
		ElseIf (LEF_STATUS == "F" .OR. Empty(LEF_STATUS)).AND. !LEF_STATUS == cAbreFecha
			AAdd(aRetorno , {cTurno, cAbreFecha , "", IIf(cAbreFecha == "F","A","C")} )
			
		EndIf          
		
		LEF->(DbSkip())
		Loop
	EndIf
	
	If Val(cTurno) == nLEF_TURNO
				
		If	Val(cTurno) <= Val(cTurnoP) .AND. !(LEF_STATUS == cAbreFecha )	//Esta abrindo ou fechando um mesmo turno
			AAdd(aRetorno , {LEF_TURNO, cAbreFecha , "" , IIf(cAbreFecha == "F","A","C")} )
		Else 
			AAdd(aRetorno , {LEF_TURNO, cAbreFecha , STR0022 + LEF_TURNO + STR0025 + IIf(cAbreFecha == "F", STR0026 , STR0027) ,""} ) //"O Turno " + ### + " estแ " + " fechado " + " aberto "
		EndIf
		
		LEF->(DbSkip())
		Loop
	EndIf
	
	If Val(cTurno) > nLEF_TURNO .AND. nLEF_TURNO <= Val(cTurnoP)
		If	(LEF_STATUS == "A" .AND. cAbreFecha == "A" )
			AAdd(aRetorno , {LEF_TURNO, LEF_STATUS , STR0022 + LEF_TURNO + STR0023 , ""} ) // "O Turno " + ###### + " estแ Aberto"
			
		ElseIf LEF_STATUS == "A" .AND. cAbreFecha == "F"			
			AAdd(aRetorno , {cTurno, "F" , "", "A"} )

		ElseIf LEF_STATUS == "F" .AND. cAbreFecha == "A"
			AAdd(aRetorno , {cTurno, "A" , "", "C"} )			
			
		EndIf

		LEF->(DbSkip())
		Loop		
	EndIf
		
	LEF->(DbSkip())
EndDo 

RestArea(aArea)

Return aRetorno