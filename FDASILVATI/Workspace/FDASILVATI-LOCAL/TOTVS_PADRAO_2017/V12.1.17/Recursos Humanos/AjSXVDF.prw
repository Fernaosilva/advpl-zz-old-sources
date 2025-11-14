/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±                 
±±ºPrograma    ³AjSXVDF    ºAutor    ³Inovação - RH       º Data ³  29/06/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.       ³ Fonte responsávels pelos ajustas na versão p12.               º±±
±±º            ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ DATA      ³ Chamado     ³  MOTIVO DA ALTERACAO                ³±±
±±º            ³           ³             ³                                     ³±±
±±º            ³           ³             ³                                     ³±±
±±³            ³           ³             ³                                     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍ±±ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Main Function VDFLoad()

Local aCampos 	:= {}
Local aTab		:= {}
Local aAreaSX3	:= SX3->(getarea())
Local nPos, nNewPos, cOrdem, nX, cControle

If !fUsaGFP() //Nao executa se nao estiver habilitado o MV_SIGAGFP
	Return()
EndIf
cControle	:= SuperGetMv("MV_AJSXVDF", NIL, "000") //Controle de inicialização do módulo SIGAVDF       

//--------------
// Controle 001  
//--------------
If cControle < '001' 	// Reordenacao de campos da SRA

	SX3->(dbsetorder(1))
	SX3->(dbseek("SRA"))
	While SX3->(!eof()) .and. SX3->X3_ARQUIVO == 'SRA'
		aadd(aCampos,{SX3->X3_ORDEM,alltrim(SX3->X3_CAMPO),SX3->X3_ORDEM})
		SX3->(dbskip())
	EndDo
	
	//Busca o posicionamento do campo RA_HRSDIA 
	nPos  := aScan( aCampos , { |x| x[2] == "RA_HRSDIA" } )
	//Se o campo seguinte na ordem padrao nao for RA_CATFUN, devera executar a reorganizacao da ordem
	If nPos > 0 .and. nPos+1 <= len(aCampos)
		If aCampos[nPos+1,2] != 'RA_CATFUNC'
			cOrdem := aCampos[nPos,1] //Guarda a ordem do RA_HRSDIA para usar como ponto de partida
			//          Campo        Subordem provisoria
			aadd(aTab,{'RA_CATFUNC','01'})
			aadd(aTab,{'RA_CODFUNC','02'})
			aadd(aTab,{'RA_DESCFUN','03'})
			aadd(aTab,{'RA_CARGO'  ,'04'})
			aadd(aTab,{'RA_DCARGO' ,'05'})
			aadd(aTab,{'RA_SALARIO','06'})
			aadd(aTab,{'RA_ANTEAUM','07'})
			aadd(aTab,{'RA_TIPOALT','08'})
			aadd(aTab,{'RA_DATAALT','09'})
			For nX := 1 to len(aTab)
				If (nPos  := aScan( aCampos , { |x| x[2] == aTab[nX,1] } )) > 0
					aCampos[nPos,3] := cOrdem + aTab[nX,2] //Acrescenta a subordem na ordem de ponto de partida
				EndIf
			Next nX

			Reordena(aCampos,"SRA")
			
		EndIf
	EndIf
	PUTMV("MV_AJSXVDF", "001") //Atualiza o controle de inicializacao do SIGAVDF
EndIf
	
	
//--------------
// Controle 002
//--------------
If cControle < '002'	// Reordenacao de campos da SRF

	//Verifica se existe o campo RF_DIREMAN e executa somente se encontrá-lo
	SX3->(dbsetorder(2))
	If SX3->(dbseek("RF_DIREMAN"))
		
		SX3->(dbsetorder(1))
		SX3->(dbseek("SRF"))
		While SX3->(!eof()) .and. SX3->X3_ARQUIVO == 'SRF'
			aadd(aCampos,{SX3->X3_ORDEM,alltrim(SX3->X3_CAMPO),SX3->X3_ORDEM})
			SX3->(dbskip())
		EndDo
		
		//Busca o posicionamento do campo RF_ADMISSA
		nPos  := aScan( aCampos , { |x| x[2] == "RF_ADMISSA" } )
		//Se o campo seguinte na ordem padrao nao for RF_STATUS, devera executar a reorganizacao da ordem
		If nPos > 0 .and. nPos+1 <= len(aCampos)
			If aCampos[nPos+1,2] != 'RF_STATUS'
				cOrdem := aCampos[nPos,1] //Guarda a ordem do RF_ADMISSA para usar como ponto de partida
				//          Campo        Subordem provisoria
				aadd(aTab,{'RF_STATUS' ,'01'})
				aadd(aTab,{'RF_PD'	   ,'02'})
				aadd(aTab,{'RF_DESCPD' ,'03'})
				aadd(aTab,{'RF_DATABAS','04'})
				aadd(aTab,{'RF_DATAFIM','05'})
				aadd(aTab,{'RF_DIASDIR','06'})
				aadd(aTab,{'RF_DIASPRG','07'})
				aadd(aTab,{'RF_DIREMAN','08'})
				For nX := 1 to len(aTab)
					If (nPos  := aScan( aCampos , { |x| x[2] == aTab[nX,1] } )) > 0
						aCampos[nPos,3] := cOrdem + aTab[nX,2] //Acrescenta a subordem na ordem de ponto de partida
					EndIf
				Next nX
	
				Reordena(aCampos,"SRF")
				
			EndIf
		EndIf
		PUTMV("MV_AJSXVDF", "002") //Atualiza o controle de inicializacao do SIGAVDF
	EndIf
	
EndIf

RestArea(aAreaSX3)
	
Return()
		
//-------------------------------//
// Funcao para reordernar no SX3 //
//-------------------------------//
Static Function Reordena(aCampos,cTab)

Local nX, cOrdem
Local aDados := {}

//Reordena aCampos pela nova ordem/subordem
aSort(aCampos,,,{ | x,y | x[3] < y[3] } )
cOrdem := '00'
For nX := 1 to len(aCampos)
	aCampos[nX,1] := soma1(cOrdem)
	cOrdem := aCampos[nX,1]
Next nX

//Atualiza SX3 com a nova ordem
SX3->(dbgotop())
SX3->(dbseek(cTab))
While SX3->(!eof()) .and. SX3->X3_ARQUIVO == cTab
	If (nPos  := aScan( aCampos , { |x| x[2] == alltrim(SX3->X3_CAMPO) } )) > 0
		Aadd ( aDados, { { cTab }, { { 'X3_ORDEM', aCampos[nPos,1] } } } )
	EndIf
	SX3->(dbskip())
EndDo

If FindFUnction("ENGSX3117")
	EngSX3117(aDados)
Endif

Return()
