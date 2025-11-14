#Include "Protheus.ch"
#Include "UpdMdtCh2.ch"

/*---------------------------------------------------------------------
{Protheus.doc} UPDMDT95
Unificação do Plano de Ação

@author Bruno Lobo de Souza
@since 24/02/2014
@version MP11
@return Nil

---------------------------------------------------------------------*/
User Function UPDMDT95()

	Local cModulo := "MDT"
	Local nVersao := 1
	Local bPrepar := {|| MDT95INI() }
	Local bFinish := {|| MDT95FIM() }
	
	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return

/*---------------------------------------------------------------------
{Protheus.doc} MDT95INI
Função que carrega variáveis para alteração do dicionário.

@author Bruno Lobo de Souza
@since 24/02/2014
@version MP11
@return Nil

---------------------------------------------------------------------*/
Static Function MDT95INI()
	
	aSX2      	:= {}
	aSX3      	:= {}
	aSX9      	:= {}
	aHelp     	:= {}
	aTamSRA	:= TAMSX3("RA_MAT")
	
	//-------------------------------
	// Preparando SX2 - Tabelas
	//-------------------------------

	aAdd( aSX2, {	"TLX" } ) // "Programação Entrega de EPI"
	
	//-------------------------------
	// Preparando SX3 - Campos
	//-------------------------------
	
	
	// ---------------------------------------------------------------------------------------------------------------
	//                                      [ TLX - Programação Entrega de EPI ]
	// ---------------------------------------------------------------------------------------------------------------

	// TLX_FUNINI - Unidade de Medida

	aAdd(aSX3, {"TLX", Nil, "TLX_FUNINI", "C", aTamSRA[1], aTamSRA[2],;						// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0098, STR0098, STR0098,;													// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Func. Inic."
					STR0098, STR0098, STR0099,;													// Desc. Port., Desc.Esp., Desc.Ing. | ## "Funcionário Inicio"
					"@!",;																			// Picture
					"IF(vazio(),.T.,Existcpo('SRA',M->TLX_FUNINI))",;						// Valid
					X3_EMUSO_USADO,;											  					// Usado
					"If(Inclui,Space(6),TLX->TLX_FUNINI)",;									// Relacao
					"SRA", 1, X3_USADO_RESERV, "", "",;						  					// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;								  						// Propri, Browse, Visual, Context, Obrigat
					"",;													 		  				// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",; 										 					// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 							 						// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	// TLX_FUNFIM - Ordem de Serviço

	aAdd(aSX3, {"TLX", Nil, "TLX_FUNFIM", "C", aTamSRA[1], aTamSRA[2],;            			// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0100, STR0100, STR0100,;													// Tit. Port., Tit.Esp., Tit.Ing.    | ## "Func. Fim"
					STR0101, STR0101, STR0101,;													// Desc. Port., Desc.Esp., Desc.Ing. | ## "Funcionário Fim"
					"@!",;																			// Picture
					"If(M->TLX_FUNFIM == 'ZZZZZZ',.T.,Existcpo('SRA',M->TLX_FUNFIM))",;	// Valid
					X3_EMUSO_USADO,;												  				// Usado
					"If(Inclui,'ZZZZZZ',TLX->TLX_FUNFIM)",;									// Relacao
					"SRA", 1, X3_USADO_RESERV, "", "",;											// F3, Nivel, Reserv, Check, Trigger
					"S", "N", "A", "R", "",;									  					// Propri, Browse, Visual, Context, Obrigat
					"",;																			// VldUser
					"", "", "",;						 											// Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;											 				// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""}) 									 				// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
		
	//----------------------------------
	// Preparando SX9 - Relacionamentos
	//----------------------------------
	
	aAdd(aSX9, {"SRA","   ","TLX","RA_MAT","TLX_FUNINI","S","1","N"," ","S","S"})
	aAdd(aSX9, {"SRA","   ","TLX","RA_MAT","TLX_FUNFIM","S","1","N"," ","S","S"})
	
	//-------------------------------
	// Preparando Help
	//-------------------------------

	// TLX - Programação Entrega de EPI
	aAdd(aHelp,{ "TLX_FUNINI" , STR0102 + "." }) // "Informe o código inicial de filtro do funcionário."
	aAdd(aHelp,{ "TLX_FUNFIM" , STR0103 + "." }) // "Iforme o código final de filtro do funcionário. Deixe o campo Func. Inic. (TLX_FININI) em branco e este contendo o valor 'ZZZZZZ' para considerar todos os funcionários."
	
Return

/*---------------------------------------------------------------------
{Protheus.doc} MDT95FIM
Define as mudancas a serem feitas na base de dados

@author Bruno Lobo de Souza
@since 25/02/2014
@version MP11

---------------------------------------------------------------------*/
Static Function MDT95FIM()
 
dbSelectArea("TLX")
dbSetOrder(1)
dbGoTop()
While !Eof() .And. xFilial("TLX") == TLX->TLX_FILIAL
	If Empty(TLX->TLX_FUNFIM)
		RecLock("TLX",.F.)
		TLX->TLX_FUNFIM := "ZZZZZZ"
		MsUnlock("TLX")
	EndIf
	TLX->(dbSkip())
End
	
Return