#Include "Protheus.ch"    
#Include "UPDSGACH1.CH"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA43
Update para SS 017796.

@author Thiago Henrique dos Santos
@since 02/07/2013
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA34()

	Local cModulo := "SGA"
	Local bPrepar := {|| fUSGA34Ini() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fUSGA34Fim() }
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fUSGA34Ini
³Funcao que carrega variaveis para alteracao do dicionario.

@author Thiago Henrique dos Santos
@since 02/07/2013
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fUSGA34Ini()                    

aSX2 := {}    
aSX3 := {}   
aHelp := {}                                                          
    
/***************************************************
// --SX2
****************************************************/
                                                                                                   
//tabelas atualizadas
AADD(aSx2,{"TA6",Nil,Nil,Nil,Nil,Nil,Nil})
AADD(aSx2,{"TA7",Nil,Nil,Nil,Nil,Nil,Nil})
AADD(aSx2,{"TAD",Nil,Nil,Nil,Nil,Nil,Nil})
AADD(aSx2,{"TAP",Nil,Nil,Nil,Nil,Nil,Nil})
                                                                      
/***************************************************
// -- SX3
***************************************************/

	/**********************
	 *INCLUSÃO DE CAMPOS *
	 **********************/
	 
	//-------------------------------------------  
	//| TA6 - Criterios de Avaliação do Aspecto |               
	//-------------------------------------------
	aAdd(aSX3, {"TA6", Nil, "TA6_MSBLQL", "C", 1, 0,; 	// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0001, STR0001, STR0001,;				// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Bloqueado?"
					STR0002, STR0002, STR0002,;				// Desc. Port., Desc.Esp., Desc.Ing. | ## "Registro bloqueado"
					"",;										// Picture
					"",;										// Valid
					X3_EMUSO_USADO,;							// Usado
					"",;                                       // Relacao
					"", 1, X3_USADO_RESERV, "", "",;		// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;					// Propri, Browse, Visual, Context, Obrigat
					"",;										// VldUser
					STR0003, STR0003, STR0003,;				// Box Port., Box Esp., Box Ing.     | ## "1=Sim;2=Nao"
					"", "", "", "", "",;		                // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 				// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
	 
	//---------------------------------------  
	//| TA7 - Opção de Avaliação do Aspecto |               
	//---------------------------------------
	aAdd( aSX3 , { "TA7" , Nil , "TA7_PLANAC" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0004 , ;//X3_TITULO //"Plano Ação?"
						STR0004 , ;//X3_TITSPA //"Plano Ação?"
						STR0004 , ;//X3_TITENG //"Plano Ação?"
						STR0005 , ;//X3_DESCRIC //"Necessita Plano Ação?"
						STR0005 , ;//X3_DESCSPA //"Necessita Plano Ação?"
						STR0005 , ;//X3_DESCENG //"Necessita Plano Ação?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0003 , ;//X3_CBOX //"1=Sim;2=Não"
						STR0003 , ;//X3_CBOXSPA //"1=Sim;2=Não"
						STR0003 , ;//X3_CBOXENG //"1=Sim;2=Não"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	aAdd( aSX3 , { "TA7" , Nil , "TA7_PLANEM" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0006 , ;//X3_TITULO //"Plano Emerg?"
						STR0006 , ;//X3_TITSPA //"Plano Emerg?"
						STR0006 , ;//X3_TITENG //"Plano Emerg?"
						STR0007 , ;//X3_DESCRIC //"Necessita Plano Emerg?"
						STR0007 , ;//X3_DESCSPA //"Necessita Plano Emerg?"
						STR0007 , ;//X3_DESCENG //"Necessita Plano Emerg?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0003 , ;//X3_CBOX //"1=Sim;2=Não"
						STR0003 , ;//X3_CBOXSPA //"1=Sim;2=Não"
						STR0003 , ;//X3_CBOXENG //"1=Sim;2=Não"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
	aAdd( aSX3 , { "TA7" , Nil , "TA7_OBJETI" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0008 , ;//X3_TITULO //"Objetivo?"
						STR0008 , ;//X3_TITSPA //"Objetivo?"
						STR0008 , ;//X3_TITENG //"Objetivo?"
						STR0009 , ;//X3_DESCRIC //"Exibe Objetivo?"
						STR0009 , ;//X3_DESCSPA //"Exibe Objetivo?"
						STR0009 , ;//X3_DESCENG //"Exibe Objetivo?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0003 , ;//X3_CBOX //"1=Sim;2=Nao"
						STR0003 , ;//X3_CBOXSPA //"1=Sim;2=Nao"
						STR0003 , ;//X3_CBOXENG //"1=Sim;2=Nao"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL
						
/*	aAdd( aSX3 , { "TA7" , Nil , "TA7_MONITO" , "C" , 1 , 0 , ;//X3_ARQUIVO//X3_ORDEM//X3_CAMPO//X3_TIPO//X3_TAMANHO//X3_DECIMAL
						STR0010 , ;//X3_TITULO //"Monitoramento?"
						STR0010 , ;//X3_TITSPA //"Monitoramento?"
						STR0010 , ;//X3_TITENG //"Monitoramento?"
						STR0011 , ;//X3_DESCRIC //"Necessita Monitoramento?"
						STR0011 , ;//X3_DESCSPA //"Necessita Monitoramento?"
						STR0011 , ;//X3_DESCENG //"Necessita Monitoramento?"
						"@!" , "Pertence( '12' )" , X3_EMUSO_USADO , "'2'" , "" , 1 , X3_USADO_RESERV , ;//X3_PICTURE//X3_VALID//X3_USADO//X3_RELACAO//X3_F3//X3_NIVEL//X3_RESERV
						"" , "" , "S" , "N" , "A" , "R" , "" , "" , ;//X3_CHECK//X3_TRIGGER//X3_PROPRI//X3_BROWSE//X3_VISUAL//X3_CONTEXT//X3_OBRIGAT//X3_VLDUSER
						STR0003 , ;//X3_CBOX //"1=Sim;2=Nao"
						STR0003 , ;//X3_CBOXSPA //"1=Sim;2=Nao"
						STR0003 , ;//X3_CBOXENG //"1=Sim;2=Nao"
						"" , "" , ;//X3_PICTVAR//X3_WHEN
						"" , "" , "" , "" , "" , "" } )//X3_INIBRW//X3_GRPSXG//X3_FOLDER//X3_PYME//X3_CONDSQL//X3_CHKSQL*/
						
	aAdd(aSX3, {"TA7", Nil, "TA7_MSBLQL", "C", 1, 0,; 	// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0001, STR0001, STR0001,;				// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Bloqueado?"
					STR0002, STR0002, STR0002,;				// Desc. Port., Desc.Esp., Desc.Ing. | ## "Registro bloqueado"
					"",;										// Picture
					"",;										// Valid
					X3_EMUSO_USADO,;							// Usado
					"'2'",;		                            // Relacao
					"", 1, X3_USADO_RESERV, "", "",;		// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;					// Propri, Browse, Visual, Context, Obrigat
					"",;										// VldUser
					STR0003, STR0003, STR0003,;				// Box Port., Box Esp., Box Ing.     | ## "1=Sim;2=Nao"
					"", "", "", "", "",;		                // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 				// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
	
	//-----------------------------  
	//| TAD - Avaliação X Aspecto |               
	//-----------------------------
	aAdd(aSX3, {"TAD", Nil, "TAD_OK", "C", 1, 0,;      	// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0012, STR0012, STR0012,;				// Tit. Port., Tit.Esp., Tit.Ing.   | ## "Marcado?"
					STR0012, STR0013, STR0013,;             // Desc. Port., Desc.Esp., Desc.Ing. | ## "Registro Marcado"
					"",;										// Picture
					"",;										// Valid
					X3_EMUSO_USADO,;							// Usado
					"'2'",;		                            // Relacao
					"", 1, X3_USADO_RESERV, "", "",;		// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;					// Propri, Browse, Visual, Context, Obrigat
					"",;										// VldUser
					STR0003, STR0003, STR0003,;				// Box Port., Box Esp., Box Ing.     | ## "1=Sim;2=Nao"
					"", "", "", "", "",;		                // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 				// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
	//-----------------------------------  
	//| TAP - Hist. Avaliação X Aspecto |               
	//-----------------------------------
	aAdd(aSX3, {"TAP", Nil, "TAP_OK", "C", 1, 0,;      	// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0012, STR0012, STR0012,;				// Tit. Port., Tit.Esp., Tit.Ing.   | ## "Marcado?"
					STR0012, STR0013, STR0013,;             // Desc. Port., Desc.Esp., Desc.Ing. | ## "Registro Marcado"
					"",;										// Picture
					"",;										// Valid
					X3_EMUSO_USADO,;							// Usado
					"'2'",;		                            // Relacao
					"", 1, X3_USADO_RESERV, "", "",;		// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;					// Propri, Browse, Visual, Context, Obrigat
					"",;										// VldUser
					STR0003, STR0003, STR0003,;				// Box Port., Box Esp., Box Ing.     | ## "1=Sim;2=Nao"
					"", "", "", "", "",;		                // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 				// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

/***************************************************
// -- Help
***************************************************/

//------------TA6------------
aAdd( aHelp , { "TA6_MSBLQL" , STR0018 } )//Bloqueia critério de avaliação.

//------------TA7------------
aAdd( aHelp , { "TA7_PLANAC" , STR0014 } )//"Informe se o critério necessita de plano de ação."
aAdd( aHelp , { "TA7_PLANEM" , STR0015 } )//"Informe se o critério necessita de plano emergencial."
aAdd( aHelp , { "TA7_OBJETI" , STR0016 } )//"Indica se exige vincular um objetivo quando a análise possuir este critério."
//aAdd( aHelp , { "TA7_MONITO" , STR0017 } )//"Indica se exige vincular um monitoramento quando a análise possuir este critério."
aAdd( aHelp , { "TA7_MSBLQL" , STR0019 } )//"Bloqueia opção do critério de avaliação."
		
//------------TAD------------
aAdd( aHelp , { "TAD_OK" , STR0020 } )//"Marca o resgistro."

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fUSGA34Fim
Define as mudancas a serem apos o termino do update.

@author Thiago Henrique dos Santos
@since 07/02/2012
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fUSGA34Fim()
dbSelectArea("TAD")                         
dbGotop()
While !Eof()
	If Empty(TAD->TAD_OK)
	RecLock("TAD",.F.)
	TAD->TAD_OK := "1"
	TAD->(MsUnLock())
	EndIf
	dbSelectArea("TAD")
	dbSkip()
End

dbSelectArea("TAP")                         
dbGotop()
While !Eof()
	If Empty(TAP->TAP_OK)
		RecLock("TAP",.F.)
		TAP->TAP_OK := "1"
		TAP->(MsUnLock())
	EndIf
	dbSelectArea("TAP")
	dbSkip()
End

dbSelectArea("TAB")
dbGoTop()
While !Eof()
	dbSelectArea("TA7")
	dbGoTop()
	While !Eof()
		dbSelectArea("TAD")
		dbSetOrder(1)
		If !dbSeek( xFilial("TAD") + TAB->TAB_ORDEM + TA7->TA7_CODAVA + TA7->TA7_CODOPC )
			RecLock("TAD",.T.)
			TAD->TAD_FILIAL := xFilial("TAD")
			TAD->TAD_ORDEM  := TAB->TAB_ORDEM
			TAD->TAD_CODAVA := TA7->TA7_CODAVA
			TAD->TAD_CODOPC := TA7->TA7_CODOPC
			TAD->TAD_OK	  := "2"
			TAD->(MsUnLock())
		EndIf
		dbSelectArea("TA7")
		dbSkip()	
	End
	dbSelectArea("TAB")
	dbSkip()
End

dbSelectArea("TAO")
dbGoTop()
While !Eof()
	dbSelectArea("TA7")
	dbGoTop()
	While !Eof()
		dbSelectArea("TAP")
		dbSetOrder(1)
		If !dbSeek( xFilial("TAP") + TAO->TAO_CODHIS + TAO->TAO_ORDEM + TA7->TA7_CODAVA )
			RecLock("TAP",.T.)
			TAP->TAP_FILIAL := xFilial("TAP")
			TAP->TAP_CODHIS := TAO->TAO_CODHIS
			TAP->TAP_ORDEM  := TAO->TAO_ORDEM
			TAP->TAP_CODAVA := TA7->TA7_CODAVA
			TAP->TAP_CODOPC := TA7->TA7_CODOPC
			TAP->TAP_OK	  := "2"
			TAP->(MsUnLock())
		EndIf
		dbSelectArea("TA7")
		dbSkip()	
	End
	dbSelectArea("TAO")
	dbSkip()
End

Return .T.