#Include "Protheus.ch"
#Include 'updmdtch2.ch' 

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTB8
Rotina para criação de campo

@author Jean Pytter da Costa
@since 10/08/2015
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDTB8()
    Local cModulo := "MDT"
    Local bPrepar := {|| UPDMDTIN() }
    Local bFinish := {|| fMDTFIMB8() }
    Local nVersao := 2
	Local bVerEmp := {|| fMDTB8PRE()}
	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish, bVerEmp )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTIN
Função que carrega variáveis para alteração do dicionário.

@author Jean Pytter da Costa
@since 10/08/2015
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMDTIN()

	aSX2		:= {}
	aSX3		:= {}
	aSX3Alter	:= {}
		
	//-------------------------------------------------
	//PREPARANDO SX2 
	//------------------------------------------------- 
	aAdd(aSX2,{"TMY"})
	
	//-------------------------------------------------
	//PREPARANDO SX3
	//-------------------------------------------------
	 aAdd( aSX3 , {	"TMY" , Nil , "TMY_FILFUT" , "C" , FwSizeFilial() , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0190 , STR0190 , STR0190 , ; //"Fil. Futura"//Tit. Port.,Tit.Esp.,Tit.Ing. 
						STR0191 , STR0191 , STR0191 , ; //"Filial Futura"//Desc. Port.,Desc.Esp.,Desc.Ing.
						"@!" , ;//Picture
						"If(!Empty(M->TMY_FILFUT),EXISTCPO('SM0',SM0->M0_CODIGO+M->TMY_FILFUT),.T.)" , ;//Valid
						X3_EMUSO_USADO , ;//Usado
						"" , ;//Relacao
						"NGXM0" , 1 , X3_USADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"" , "S" , "A" , "R" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "MDT200NVF(7)" , "" , "033" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd( aSX3 , {	"TMY" , Nil , "TMY_EMPFUT" , "C" , 2 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0272 , STR0272 , STR0272 , ; //"Emp. Futura"//Tit. Port.,Tit.Esp.,Tit.Ing. 
						STR0273 , STR0273 , STR0273 , ; //"Empresa Futura"//Desc. Port.,Desc.Esp.,Desc.Ing.
						"@!" , ;//Picture
						"EXISTCPO('SM0',M->TMY_EMPFUT)" , ;//Valid
						X3_EMUSO_USADO , ;//Usado
						"" , ;//Relacao
						"YM0" , 1 , X3_USADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"" , "S" , "A" , "R" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "MDT200NVF(8)" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//-------------------------------------------------
	//-  Alteração de SX3                             -
	//-------------------------------------------------    
	aAdd(aSx3Alter,{"TMY","TMY_NOVCC" ,"X3_F3","MDTGEN"})
	aAdd(aSx3Alter,{"TMY","TMY_NOVFUN","X3_F3","MDTGEN"})	
	aAdd(aSx3Alter,{"TMY","TMY_NOVTAR","X3_F3","MDTGEN"})
	
	
	aAdd( aHelp,{ "TMY_FILFUT"	, STR0192 } ) //"Deverá ser selecionado neste campo a filial futura do funcionário"
	aAdd( aHelp,{ "TMY_EMPFUT"	, STR0274 } ) //"Deverá ser selecionado neste campo a empresa futura do funcionário"

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTB8PRE
Verifica se possui os campos criados.

@author Jean Pytter da Costa
@since 11/12/2015
@version P11
@return lRet
/*/
//---------------------------------------------------------------------
Static Function fMDTB8PRE()

	Local lRet := If( NGCADICBASE("TMY_NOVCC","A","TMY",.F.) , NGCADICBASE("TMY_NOVTAR","A","TMY",.F.), .F. )
	
	If IsInCallStack("NGCRIAUPD")
		If !lRet
			NGUpdObserv( STR0275 +" UPDMDT80.",.F.) //"É necessário executar primeiramente o update"
		EndIf
	EndIf
	
Return lRet
//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTFIMB8
Função de final do UPDATE, ordena os campos.

@author Jean Pytter da Costa
@since 10/08/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fMDTFIMB8()
	
	Local cFilTMY := ""
	Local lCand := .F.
	
	NGSX3ORDER("TMY_NATEXA","TMY","TMY_DESCRI")
	NGSX3ORDER("TMY_EMPFUT","TMY","TMY_NATEXA")
	NGSX3ORDER("TMY_FILFUT","TMY","TMY_EMPFUT")
	NGSX3ORDER("TMY_NOVCC","TMY","TMY_FILFUT")
	NGSX3ORDER("TMY_NOVFUN","TMY","TMY_NOVCC")
	NGSX3ORDER("TMY_NOVTAR","TMY","TMY_NOVFUN")
	
	NGUpdObserv( STR0310 ,.F.) //"Atualiza os campos de Empresa Futura e Filial Futura."
		
	dbSelectArea("TMY")
	dbSetOrder(1)
	dbGoTop()
	While TMY->( !Eof() )
		If TMY->TMY_NATEXA == "3"
			//Verifica se tabela é compartilhada
			cFilTMY := If( FWModeAccess("TMY") == "E", TMY->TMY_FILIAL, Space(8) )
		
			If Empty( cFilTMY )
				DbSelectArea( "TM0" )
				DbSetOrder(1)
				DbGoTop()
				If dbSeek( xFilial( "TM0" ) + TMY->TMY_NUMFIC )
					If !Empty( TM0->TM0_CANDID )
						cFilTMY := cFilAnt
					Else
						cFilTMY := TM0->TM0_FILFUN
					EndIf
				EndIf
			EndIf
			
			RecLock("TMY",.F.)
				TMY->TMY_EMPFUT := cEmpAnt
				TMY->TMY_FILFUT := If( lCand, cFilAnt, cFilTMY)
			TMY->(MsUnlock())
		EndIf
		dbSelectArea("TMY")
		TMY->( dbSkip()	)
	End
		
Return .T.