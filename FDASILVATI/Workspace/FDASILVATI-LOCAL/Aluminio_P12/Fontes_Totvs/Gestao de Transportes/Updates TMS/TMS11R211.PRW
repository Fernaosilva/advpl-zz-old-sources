#Include "Protheus.ch"

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R211
Inclusão dos campos DVH_NUMAWB e DY8_NUMAWB no grupo de campos 018

@author Israel Alcantara Possoli
@since  02/11/2016
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R211()
	Local aRet := {{},{},{},{},{},{},{}}

	//----------------------------------
	//  ESTRUTURA DO ARRAY aRET
	//----------------------------------
	// aRet[01] - Array com os dados SX2
	// aRet[02] - Array com os dados SIX
	// aRet[03] - Array com os dados SX3
	// aRet[04] - Array com os dados SX5
	// aRet[05] - Array com os dados SX7
	// aRet[06] - Array com os dados SXA
	// aRet[07] - Array com os dados SXB
	// aRet[09] - Array com os dados SX6
	//---------------------------------- 
	
	TMS11R211Des()
	
	aRet[2] := TMS211SX1()
	aRet[3] := TMS211SX3()
Return( aRet )


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS211SX1
Retorna os dados para atualizacao do SX1

@author Israel Alcantara Possoli
@since  02/11/2016
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS211SX1()
	Local aSX1      := {}
	Local nTamanho  := 0
	
	dbSelectArea("SXG")
	SXG->(DbSetOrder(1))
	SXG->(MsSeek("018"))
	nTamanho := SXG->XG_SIZE
	
	dbSelectArea("SX1")
	SX1->(DbSetOrder(1))
	
	If dbSeek(PadR("RTMR08", 10) + "01") .And. SX1->X1_GRPSXG <> "018"
		RecLock("SX1", .F.)
		SX1->X1_GRPSXG := "018"
		MsUnlock()
	EndIf
	
	If dbSeek(PadR("RTMR08", 10) + "02") .And. SX1->X1_GRPSXG <> "018"
		RecLock("SX1", .F.)
		SX1->X1_GRPSXG := "018"
		MsUnlock()
	EndIf
Return(aSX1)


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS211SX3
Retorna os dados para atualizacao do SX3

@author Israel Alcantara Possoli
@since  02/11/2016
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS211SX3()
	Local aSX3      := {}
	Local nTamanho  := 0
	
	dbSelectArea("SXG")
	SXG->(DbSetOrder(1))
	SXG->(MsSeek("018"))
	nTamanho := SXG->XG_SIZE
	
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	
	If MsSeek("DVH_NUMAWB") .And. SX3->X3_GRPSXG <> "018"
	
		Aadd(aSX3,{	X3_ARQUIVO,;				//Arquivo
					X3_ORDEM,;					//Ordem
					X3_CAMPO,;					//Campo
					X3_TIPO,;					//Tipo
					nTamanho,;					//Tamanho
					X3_DECIMAL,;		   		//Decimal
					X3_TITULO,;					//Titulo
					X3_TITSPA,;					//Titulo SPA
					X3_TITENG,;					//Titulo ENG
					X3_DESCRIC,;				//Descricao
					X3_DESCSPA,;				//Descricao SPA
					X3_DESCENG,;				//Descricao ENG
					X3_PICTURE,;				//Picture
					X3_VALID,;					//VALID
					X3_USADO,;					//USADO
					X3_RELACAO,;				//RELACAO
					X3_F3,;	   					//F3
					X3_NIVEL,;					//NIVEL
					X3_RESERV,;					//RESERV
					X3_CHECK,;					//CHECK
					X3_TRIGGER,;				//TRIGGER
					X3_PROPRI,;					//PROPRI
					X3_BROWSE,;					//BROWSE
					X3_VISUAL,;					//VISUAL
					X3_CONTEXT,;				//CONTEXT
					X3_OBRIGAT,;				//OBRIGAT
					X3_VLDUSER,;				//VLDUSER
					X3_CBOX,;					//CBOX
					X3_CBOXSPA,;				//CBOX SPA
					X3_CBOXENG0,;				//CBOX ENG
					X3_PICTVAR,;				//PICTVAR
					X3_WHEN,;					//WHEN
					X3_INIBRW,;					//INIBRW
					"018",;						//SXG
					X3_FOLDER,;					//FOLDER
					X3_PYME})					//PYME
	EndIf
	
	If MsSeek("DY8_NUMAWB") .And. SX3->X3_GRPSXG <> "018"     
	
		Aadd(aSX3,{	X3_ARQUIVO,;				//Arquivo
					X3_ORDEM,;					//Ordem
					X3_CAMPO,;					//Campo
					X3_TIPO,;					//Tipo
					nTamanho,;					//Tamanho
					X3_DECIMAL,;		   		//Decimal
					X3_TITULO,;					//Titulo
					X3_TITSPA,;					//Titulo SPA
					X3_TITENG,;					//Titulo ENG
					X3_DESCRIC,;				//Descricao
					X3_DESCSPA,;				//Descricao SPA
					X3_DESCENG,;				//Descricao ENG
					X3_PICTURE,;				//Picture
					X3_VALID,;					//VALID
					X3_USADO,;					//USADO
					X3_RELACAO,;				//RELACAO
					X3_F3,;	   					//F3
					X3_NIVEL,;					//NIVEL
					X3_RESERV,;					//RESERV
					X3_CHECK,;					//CHECK
					X3_TRIGGER,;				//TRIGGER
					X3_PROPRI,;					//PROPRI
					X3_BROWSE,;					//BROWSE
					X3_VISUAL,;					//VISUAL
					X3_CONTEXT,;				//CONTEXT
					X3_OBRIGAT,;				//OBRIGAT
					X3_VLDUSER,;				//VLDUSER
					X3_CBOX,;					//CBOX
					X3_CBOXSPA,;				//CBOX SPA
					X3_CBOXENG0,;				//CBOX ENG
					X3_PICTVAR,;				//PICTVAR
					X3_WHEN,;					//WHEN
					X3_INIBRW,;					//INIBRW
					"018",;						//SXG
					X3_FOLDER,;					//FOLDER
					X3_PYME})					//PYME
	EndIf     	  


Return(aSX3)


//------------------------------------------------------------------
/*/{Protheus.doc} TMSR211Aut
Verifica se o update foi executado

@author Israel Alcantara Possoli
@since  02/11/2016
@version 1.0
/*/
//--------------------------------------------------------------------
User Function TMSR211Aut()
	Local lRet     := .F. 
	Local aArea    := GetArea()
	Local aAreaSX3 := SX3->(GetArea())
	Local aAreaSX1 := SX1->(GetArea())
	
	If Select("SX3") > 0
		dbSelectArea(aAreaSX3)
		SX3->(DbSetOrder(2))
		If SX3->(DbSeek("DVH_NUMAWB"))
			If SX3->X3_GRPSXG == "018"
				lRet := .T.
			EndIf
		EndIf
		
		If lRet .AND. SX3->(DbSeek("DY8_NUMAWB"))
			If SX3->X3_GRPSXG == "018"
				lRet := .T.
			Else
				lRet := .F.
			EndIf
		Else
			lRet := .F.
		EndIf
	EndIf
	
	If lRet
		dbSelectArea("SX1")
		dbSetOrder(1)
		
		If dbSeek(PadR("RTMR08", 10) + "01")
			If SX1->X1_GRPSXG == "018"
				lRet := .T.
			Else
				lRet := .F.
			EndIf			
		EndIf

		If lRet .AND. dbSeek(PadR("RTMR08", 10) + "02")
			If SX1->X1_GRPSXG == "018"
				lRet := .T.
			Else
				lRet := .F.
			EndIf			
		EndIf
	EndIf
	
	RestArea(aAreaSX3)
	RestArea(aAreaSX1)
	RestArea(aArea)
Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R211Des
Retorna a Descricao do Update 

@author Israel Alcantara Possoli
@since  02/11/2016
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R211Des()
	Local aRet := {}
	
	//------------------------------------------------------------------------
	//  ESTRUTURA DO ARRAY aRET
	//------------------------------------------------------------------------
	// aRet[01] - (C) Nome da Function
	// aRet[02] - (C) Descritivo do Update
	// aRet[03] - (L) Situação para determinar se o Update ja foi executado
	// aRet[04] - (C) Numero do Chamado
	// aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo) 
	//------------------------------------------------------------------------	
	AAdd( aRet, 'TMS11R211' )
	AAdd( aRet, 'Inclusão dos campos DVH_NUMAWB e DY8_NUMAWB no grupo de campos 018' )
	AAdd( aRet, U_TMSR211Aut() )
	AAdd( aRet, 'TWBHJU' )
	AAdd( aRet, 'Inclusão dos campos DVH_NUMAWB e DY8_NUMAWB no grupo de campos 018' )

Return( aRet )