#INCLUDE "UPDMNTCH.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT92
Update de melhoria na rotina de Etapas Genéricas conforme item 36 
(RoadMap 2013/14), além de alterações para o funcionamento da rotina
de etapas em MVC (MNTA016)

@author Pedro Henrique Soares de Souza
@since 14/05/2014
@version 1.0
@return Nil Nulo
/*/
//---------------------------------------------------------------------
User Function UPDMNT92()
    
	Local cModulo := "MNT"
	Local bPrepar := {|| UPDMNT92IN()}
	Local nVersao := UPDVERSAO
	Local bFinish := {|| UPDMNT92FM()}
    
	NGCRIAUPD( cModulo, bPrepar, nVersao, bFinish )
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT92IN
Funcao que carrega variáveis para alteracao do dicionario.

@author Pedro Henrique Soares de Souza
@since 14/05/2014
@version 1.0
@return Nil Nulo
/*/
//---------------------------------------------------------------------
Static Function UPDMNT92IN()

	Local aArea := GetArea()
    
	aSX3        := {}
	aSX3Alter   := {}
	aSX2        := {}
	aSX9        := {}
	aSXB        := {}
	aHelp       := {}
    
    /*---------------------------------------------------------------------
    PREPARANDO SX2 
    ---------------------------------------------------------------------*/
	aAdd( aSX2,{ "STH" })
	aAdd( aSX2,{ "STQ" })
	aAdd( aSX2,{ "STX" })
	aAdd( aSX2,{ "TP1" })
	aAdd( aSX2,{ "TP2" })
	aAdd( aSX2,{ "TPA" })
	aAdd( aSX2,{ "TPC" })
	aAdd( aSX2,{ "TPH" })
    
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPCAM", "X3_CBOX"    , STR0558 }) //"C=Caractere;D=Data;L=Lógico;N=Numérico"
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPCAM", "X3_CBOXSPA" , STR0558 }) //"C=Caractere;D=Data;L=Lógico;N=Numérico"
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPCAM", "X3_CBOXENG" , STR0558 }) //"C=Caractere;D=Data;L=Lógico;N=Numérico"
	
	aAdd( aSX3Alter,{ "TP1", "TP1_TIPCAM", "X3_CBOX"    , STR0558 }) //"C=Caractere;D=Data;L=Lógico;N=Numérico"
	aAdd( aSX3Alter,{ "TP1", "TP1_TIPCAM", "X3_CBOXSPA" , STR0558 }) //"C=Caractere;D=Data;L=Lógico;N=Numérico"
	aAdd( aSX3Alter,{ "TP1", "TP1_TIPCAM", "X3_CBOXENG" , STR0558 }) //"C=Caractere;D=Data;L=Lógico;N=Numérico"
    
	aAdd( aSX3Alter,{ "TPA", "TPA_ETAPA" , "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPA", "TPA_DESCRI", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPA", "TPA_DOCTO" , "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPA", "TPA_CDAREA", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPA", "TPA_OPCOES", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPA", "TPA_TEMPOM", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPA", "TPA_BLOQPT", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_DESCRI", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_PERCEN", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_ETAPA" , "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_OPCAO" , "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPRES", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPCAM", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_TPMANU", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_SERVIC", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_PORBEM", "X3_VALID"   , "MNTA016VAL()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_CONDOP", "X3_VALID"   , "" })
	aAdd( aSX3Alter,{ "TPC", "TPC_CONDIN", "X3_VALID"   , "" })
    
	aAdd( aSX3Alter,{ "STH", "TH_OPCOES" , "X3_VALID"   , "Pertence('012') .And. IIf(M->TH_OPCOES <> '0', MNTA145( M->TH_OPCOES ), .T.)" })
	aAdd( aSX3Alter,{ "TPH", "TPH_OPCOES", "X3_VALID"   , "Pertence('012') .And. IIf(M->TPH_OPCOES <> '0', MNTA210( M->TPH_OPCOES ), .T.)" })
	aAdd( aSX3Alter,{ "STQ", "TQ_OPCOES" , "X3_VALID"   , "Pertence('012')" })
	aAdd( aSX3Alter,{ "STX", "TX_OPCOES" , "X3_VALID"   , "Pertence('012')" })
    
	aAdd( aSX3Alter,{ "TP1", "TP1_TIPRES", "X3_VALID"   , "Pertence('12') .And. TIPRESTP1()" })
	aAdd( aSX3Alter,{ "TP1", "TP1_TPMANU", "X3_VALID"   , "Pertence('012') .AND. TPMANUTP1()" })

	aAdd( aSX3Alter,{ "TP2", "TP2_TIPRES", "X3_VALID"   , "Pertence('12') .And. TIPRESTP2()" })
	aAdd( aSX3Alter,{ "TP2", "TP2_TPMANU", "X3_VALID"   , "Pertence('012') .And. TPMANUTP2()" })
	aAdd( aSX3Alter,{ "TP2", "TP2_PORBEM", "X3_VALID"   , "Pertence('12') .And. PARABEMTP2()" })
    
	aAdd( aSX3Alter,{ "TPA", "TPA_BLOQPT", "X3_RELACAO" , "'2'" })
	aAdd( aSX3Alter,{ "TPA", "TPA_OPCOES", "X3_RELACAO" , "'0'" })
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPRES", "X3_RELACAO" , "'1'" })
	aAdd( aSX3Alter,{ "TPC", "TPC_PORBEM", "X3_RELACAO" , "'1'" })
	aAdd( aSX3Alter,{ "TPC", "TPC_TPMANU", "X3_RELACAO" , "'0'" })
	aAdd( aSX3Alter,{ "TPC", "TPC_CONDOP", "X3_RELACAO" , "Space( TAMSX3( 'TPC_CONDOP' )[1] )" })
    
	aAdd( aSX3Alter,{ "TP1", "TP1_TIPRES", "X3_RELACAO" , "'1'" })
	aAdd( aSX3Alter,{ "TP1", "TP1_TPMANU", "X3_RELACAO" , "'0'" })
	aAdd( aSX3Alter,{ "TP1", "TP1_CONDOP", "X3_RELACAO" , "Space( TAMSX3( 'TP1_CONDOP' )[1] )" })
    
	aAdd( aSX3Alter,{ "TP2", "TP2_TIPRES", "X3_RELACAO" , "'1'" })
	aAdd( aSX3Alter,{ "TP2", "TP2_PORBEM", "X3_RELACAO" , "'1'" })
	aAdd( aSX3Alter,{ "TP2", "TP2_TPMANU", "X3_RELACAO" , "'0'" })
	aAdd( aSX3Alter,{ "TP2", "TP2_CONDOP", "X3_RELACAO" , "Space( TAMSX3( 'TP2_CONDOP' )[1] )" })

	aAdd( aSX3Alter,{ "TPC", "TPC_CONDOP", "X3_WHEN"    , "" })
	aAdd( aSX3Alter,{ "TPC", "TPC_CONDIN", "X3_WHEN"    , "" })
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPCAM", "X3_WHEN"    , "MNTA016WHN()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_SERVIC", "X3_WHEN"    , "MNTA016WHN()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_PORBEM", "X3_WHEN"    , "MNTA016WHN()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_DESCRI", "X3_WHEN"    , "MNTA016WHN()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_PERCEN", "X3_WHEN"    , "MNTA016WHN()" })
	aAdd( aSX3Alter,{ "TPC", "TPC_OBSERV", "X3_WHEN"    , "MNTA016WHN()" })
    
	aAdd( aSX3Alter,{ "TPH", "TPH_OPCOES", "X3_WHEN"    , ".F." })
	aAdd( aSX3Alter,{ "STH", "TH_OPCOES" , "X3_WHEN"    , ".F." })
    
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPRES", "X3_CBOX"   , STR0559 }) // "1=Marcar;2=Informar"
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPRES", "X3_CBOXSPA", STR0559 }) // "1=Marcar;2=Informar"
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPRES", "X3_CBOXENG", STR0559 }) // "1=Marcar;2=Informar"
	aAdd( aSX3Alter,{ "TP1", "TP1_TIPRES", "X3_CBOX"   , STR0559 }) // "1=Marcar;2=Informar"
	aAdd( aSX3Alter,{ "TP1", "TP1_TIPRES", "X3_CBOXSPA", STR0559 }) // "1=Marcar;2=Informar"
	aAdd( aSX3Alter,{ "TP1", "TP1_TIPRES", "X3_CBOXENG", STR0559 }) // "1=Marcar;2=Informar"
	aAdd( aSX3Alter,{ "TP2", "TP2_TIPRES", "X3_CBOX"   , STR0559 }) // "1=Marcar;2=Informar"
	aAdd( aSX3Alter,{ "TP2", "TP2_TIPRES", "X3_CBOXSPA", STR0559 }) // "1=Marcar;2=Informar"
	aAdd( aSX3Alter,{ "TP2", "TP2_TIPRES", "X3_CBOXENG", STR0559 }) // "1=Marcar;2=Informar"
    
	aAdd( aSX3Alter,{ "TPC", "TPC_TPMANU", "X3_CBOX"   , STR0560 }) // "0=Sem Ação;1=Gera OS;2=Gera SS"
	aAdd( aSX3Alter,{ "TPC", "TPC_TPMANU", "X3_CBOXSPA", STR0560 }) // "0=Sem Ação;1=Gera OS;2=Gera SS"
	aAdd( aSX3Alter,{ "TPC", "TPC_TPMANU", "X3_CBOXENG", STR0560 }) // "0=Sem Ação;1=Gera OS;2=Gera SS"
	aAdd( aSX3Alter,{ "TP1", "TP1_TPMANU", "X3_CBOX"   , STR0560 }) // "0=Sem Ação;1=Gera OS;2=Gera SS"
	aAdd( aSX3Alter,{ "TP1", "TP1_TPMANU", "X3_CBOXSPA", STR0560 }) // "0=Sem Ação;1=Gera OS;2=Gera SS"
	aAdd( aSX3Alter,{ "TP1", "TP1_TPMANU", "X3_CBOXENG", STR0560 }) // "0=Sem Ação;1=Gera OS;2=Gera SS"
	aAdd( aSX3Alter,{ "TP2", "TP2_TPMANU", "X3_CBOX"   , STR0560 }) // "0=Sem Ação;1=Gera OS;2=Gera SS"
	aAdd( aSX3Alter,{ "TP2", "TP2_TPMANU", "X3_CBOXSPA", STR0560 }) // "0=Sem Ação;1=Gera OS;2=Gera SS"
	aAdd( aSX3Alter,{ "TP2", "TP2_TPMANU", "X3_CBOXENG", STR0560 }) // "0=Sem Ação;1=Gera OS;2=Gera SS"
    
	aAdd( aSX3Alter,{ "TPC", "TPC_PORBEM", "X3_CBOX"   , STR0561 }) // "1=Próprio Bem;2=Outro Bem"
	aAdd( aSX3Alter,{ "TPC", "TPC_PORBEM", "X3_CBOXSPA", STR0561 }) // "1=Próprio Bem;2=Outro Bem"
	aAdd( aSX3Alter,{ "TPC", "TPC_PORBEM", "X3_CBOXENG", STR0561 }) // "1=Próprio Bem;2=Outro Bem"
	aAdd( aSX3Alter,{ "TP2", "TP2_PORBEM", "X3_CBOX"   , STR0561 }) // "1=Próprio Bem;2=Outro Bem"
	aAdd( aSX3Alter,{ "TP2", "TP2_PORBEM", "X3_CBOXSPA", STR0561 }) // "1=Próprio Bem;2=Outro Bem"
	aAdd( aSX3Alter,{ "TP2", "TP2_PORBEM", "X3_CBOXENG", STR0561 }) // "1=Próprio Bem;2=Outro Bem"
    
	aAdd( aSX3Alter,{ "TPA", "TPA_OPCOES", "X3_CBOX"   , STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
	aAdd( aSX3Alter,{ "TPA", "TPA_OPCOES", "X3_CBOXSPA", STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
	aAdd( aSX3Alter,{ "TPA", "TPA_OPCOES", "X3_CBOXENG", STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
    
	aAdd( aSX3Alter,{ "STH", "TH_OPCOES" , "X3_CBOX"   , STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
	aAdd( aSX3Alter,{ "STH", "TH_OPCOES" , "X3_CBOXSPA", STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
	aAdd( aSX3Alter,{ "STH", "TH_OPCOES" , "X3_CBOXENG", STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
    
	aAdd( aSX3Alter,{ "STQ", "TQ_OPCOES" , "X3_CBOX"   , STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
	aAdd( aSX3Alter,{ "STQ", "TQ_OPCOES" , "X3_CBOXSPA", STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
	aAdd( aSX3Alter,{ "STQ", "TQ_OPCOES" , "X3_CBOXENG", STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
    
	aAdd( aSX3Alter,{ "STX", "TX_OPCOES" , "X3_CBOX"   , STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
	aAdd( aSX3Alter,{ "STX", "TX_OPCOES" , "X3_CBOXSPA", STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
	aAdd( aSX3Alter,{ "STX", "TX_OPCOES" , "X3_CBOXENG", STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
    
	aAdd( aSX3Alter,{ "TPH", "TPH_OPCOES", "X3_CBOX"   , STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
	aAdd( aSX3Alter,{ "TPH", "TPH_OPCOES", "X3_CBOXSPA", STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
	aAdd( aSX3Alter,{ "TPH", "TPH_OPCOES", "X3_CBOXENG", STR0562 }) // "0=Nenhuma;1=Exclusiva;2=Múltiplas"
    
	aAdd( aSX3Alter,{ "TPH", "TPH_OPCOES", "X3_RELACAO", "IIf( INCLUI, '0', TPH->TPH_OPCOES )" })
	aAdd( aSX3Alter,{ "STH", "TH_OPCOES" , "X3_RELACAO", "IIf( INCLUI, '0', STH->TH_OPCOES )" })
    
	aAdd( aSX3Alter,{ "TPC", "TPC_OPCAO" , "X3_TITULO", STR0563 }) // "Item"
	aAdd( aSX3Alter,{ "TPC", "TPC_TPMANU", "X3_TITULO", STR0564 }) // "Ação"
	aAdd( aSX3Alter,{ "TPC", "TPC_PORBEM", "X3_TITULO", STR0565 }) // "Gera Para"
	aAdd( aSX3Alter,{ "TPC", "TPC_DESCRI", "X3_TITULO", STR0566 }) // "Código do Bem"
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPCAM", "X3_TITULO", STR0567 }) // "Tipo Resp."
	aAdd( aSX3Alter,{ "TPA", "TPA_OPCOES", "X3_TITULO", STR0568 }) // "Opção"
    
	aAdd(aSx3, {    "TPC", Nil , "TPC_FORMUL", "C", 80, 0,;		// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0569, STR0569, STR0569,;					// Tit. Port., Tit.Esp., Tit.Ing.       | ## "Fórmula"
						STR0570, STR0570, STR0570,;					// Desc. Port., Desc.Esp., Desc.Ing.    | ## "Fórmula do Item"
						"",;											// Picture
						"MNTA016VAL()",;								// Valid
						X3_EMUSO_USADO,;								// Usado
						"",;											// Relacao
						"TPCFOR", 1, X3_USADO_RESERV, "", "",;		// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;						// Propri, Browse, Visual, Context, Obrigat
						"",;											// VldUser
						"", "", "",;									// Box Port., Box Esp., Box Ing.
						"", "MNTA016WHN()", "", "", "",;			// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					                        
	aAdd( aSx3, {    "TPC", Nil , "TPC_DESOPC", "C", 20, 0,;	// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0571, STR0571, STR0571,;					// Tit. Port., Tit.Esp., Tit.Ing.       | ## "Descrição"
						STR0572, STR0572, STR0572,;					// Desc. Port., Desc.Esp., Desc.Ing.    | ## "Descrição do Item"
						"@!",;											// Picture
						"",;											// Valid
						X3_EMUSO_USADO,;								// Usado
						"",;											// Relacao
						"", 1, X3_USADO_RESERV, "", "",;			// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;						// Propri, Browse, Visual, Context, Obrigat
						"",;											// VldUser
						"", "", "",;									// Box Port., Box Esp., Box Ing.
						"", "", "", "", "",;							// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
    
	aAdd(aSx3, {    "TP1", Nil , "TP1_FORMUL", "C", 80, 0,;		// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0569, STR0569, STR0569,;					// Tit. Port., Tit.Esp., Tit.Ing.       | ## "Fórmula"
						STR0570, STR0570, STR0570,;					// Desc. Port., Desc.Esp., Desc.Ing.    | ## "Fórmula do Item"
						"",;											// Picture
						"",;											// Valid
						X3_EMUSO_USADO,;								// Usado
						"",;											// Relacao
						"TPCFOR", 1, X3_USADO_RESERV, "", "",;		// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;						// Propri, Browse, Visual, Context, Obrigat
						"",;											// VldUser
						"", "", "",;									// Box Port., Box Esp., Box Ing.
						"", "", "", "", "",;							// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
	aAdd( aSx3, {    "TP1", Nil , "TP1_DESOPC", "C", 20, 0,;	// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0571, STR0571, STR0571,;					// Tit. Port., Tit.Esp., Tit.Ing.       | ## "Descrição"
						STR0572, STR0572, STR0572,;					// Desc. Port., Desc.Esp., Desc.Ing.    | ## "Descrição do Item"
						"@!",;											// Picture
						"",;											// Valid
						X3_EMUSO_USADO,;								// Usado
						"",;											// Relacao
						"", 1, X3_USADO_RESERV, "", "",;			// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;						// Propri, Browse, Visual, Context, Obrigat
						"",;											// VldUser
						"", "", "",;									// Box Port., Box Esp., Box Ing.
						"", "", "", "", "",;							// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
	aAdd(aSx3, {    "TP2", Nil , "TP2_FORMUL", "C", 80, 0,;		// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0569, STR0569, STR0569,;					// Tit. Port., Tit.Esp., Tit.Ing.       | ## "Fórmula"
						STR0570, STR0570, STR0570,;					// Desc. Port., Desc.Esp., Desc.Ing.    | ## "Fórmula do Item"
						"",;											// Picture
						"",;											// Valid
						X3_EMUSO_USADO,;								// Usado
						"",;											// Relacao
						"TPCFOR", 1, X3_USADO_RESERV, "", "",;		// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;						// Propri, Browse, Visual, Context, Obrigat
						"",;											// VldUser
						"", "", "",;									// Box Port., Box Esp., Box Ing.
						"", "", "", "", "",;							// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
	aAdd( aSx3, {    "TP2", Nil , "TP2_DESOPC", "C", 20, 0,;	// Alias, Ordem, Campo, Tipo,Tamanho, Decimais
						STR0571, STR0571, STR0571,;					// Tit. Port., Tit.Esp., Tit.Ing.       | ## "Descrição"
						STR0572, STR0572, STR0572,;					// Desc. Port., Desc.Esp., Desc.Ing.    | ## "Descrição do Item"
						"@!",;											// Picture
						"",;											// Valid
						X3_EMUSO_USADO,;								// Usado
						"",;											// Relacao
						"", 1, X3_USADO_RESERV, "", "",;			// F3, Nivel, Reserv, Check, Trigger
						"S", "N", "A", "R", "",;						// Propri, Browse, Visual, Context, Obrigat
						"",;											// VldUser
						"", "", "",;									// Box Port., Box Esp., Box Ing.
						"", "", "", "", "",;							// PictVar, When,Ini BRW, GRP SXG, Folder
						"N", "", "", "", "", ""})					// Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
	aAdd( aSX3Alter,{ "TPC", "TPC_DESCRI", "X3_F3" , "ST9" })
                        
    /*---------------------------------------------------------------------
    Ordena os campos.
    ---------------------------------------------------------------------*/ 
	aAdd( aSX3Alter,{ "TPC", "TPC_ETAPA" , "X3_ORDEM" , '02' })
	aAdd( aSX3Alter,{ "TPC", "TPC_OPCAO" , "X3_ORDEM" , '03' })
	aAdd( aSX3Alter,{ "TPC", "TPC_DESOPC", "X3_ORDEM" , '04' })
	aAdd( aSX3Alter,{ "TPC", "TPC_CONDOP", "X3_ORDEM" , '05' })
	aAdd( aSX3Alter,{ "TPC", "TPC_CONDIN", "X3_ORDEM" , '06' })
	aAdd( aSX3Alter,{ "TPC", "TPC_TIPRES", "X3_ORDEM" , '07' })
	aAdd( aSX3Alter,{ "TPC", "TPC_TPMANU", "X3_ORDEM" , '08' })
	aAdd( aSX3Alter,{ "TPC", "TPC_SERVIC", "X3_ORDEM" , '09' })
	aAdd( aSX3Alter,{ "TPC", "TPC_PORBEM", "X3_ORDEM" , '10' })
	aAdd( aSX3Alter,{ "TPC", "TPC_DESCRI", "X3_ORDEM" , '11' })
	aadd( aSX3Alter,{ "TPC", "TPC_TIPCAM", "X3_ORDEM" , '12' })
	aAdd( aSX3Alter,{ "TPC", "TPC_FORMUL", "X3_ORDEM" , '13' })
	aAdd( aSX3Alter,{ "TPC", "TPC_PERCEN", "X3_ORDEM" , '14' })
	aAdd( aSX3Alter,{ "TPC", "TPC_OBSERV", "X3_ORDEM" , '15' })

	aAdd( aSX3Alter,{ "TPC", "TPC_PERCEN", "X3_USADO" , X3_NAOUSADO_USADO })
	aAdd( aSX3Alter,{ "TPC", "TPC_OBSERV", "X3_USADO" , X3_NAOUSADO_USADO })
	aAdd( aSX3Alter,{ "TPC", "TPC_CONDOP", "X3_USADO" , X3_NAOUSADO_USADO })
	aAdd( aSX3Alter,{ "TPC", "TPC_CONDIN", "X3_USADO" , X3_NAOUSADO_USADO })
	aAdd( aSX3Alter,{ "TP1", "TP1_CONDOP", "X3_USADO" , X3_NAOUSADO_USADO })
	aAdd( aSX3Alter,{ "TP1", "TP1_CONDIN", "X3_USADO" , X3_NAOUSADO_USADO })
	aAdd( aSX3Alter,{ "TP2", "TP2_CONDOP", "X3_USADO" , X3_NAOUSADO_USADO })
	aAdd( aSX3Alter,{ "TP2", "TP2_CONDIN", "X3_USADO" , X3_NAOUSADO_USADO })
	aAdd( aSX3Alter,{ "TPH", "TPH_DOCFIL", "X3_USADO" , X3_NAOUSADO_USADO })
	aAdd( aSX3Alter,{ "TPH", "TPH_DOCTO" , "X3_USADO" , X3_NAOUSADO_USADO })
	aAdd( aSX3Alter,{ "STH", "TH_DOCFIL" , "X3_USADO" , X3_NAOUSADO_USADO })
	aAdd( aSX3Alter,{ "STH", "TH_DOCTO"  , "X3_USADO" , X3_NAOUSADO_USADO })
    
    /*---------------------------------------------------------------------
    PREPARANDO HELP
    ---------------------------------------------------------------------*/
	aAdd( aHelp,{ "TPC_FORMUL", STR0573, Nil, Nil } ) //"Indica a fórmula utilizada no item da etapa."
	aAdd( aHelp,{ "TPC_DESOPC", STR0574, Nil, Nil } ) //"Indica a descrição do item da etapa."
	aAdd( aHelp,{ "TPC_OPCAO" , STR0575, Nil, Nil } ) //"Indica o Código do item da etapa, apresentado ao operador no retorno da etapa da OS/SS."
	aAdd( aHelp,{ "TPC_TIPRES", STR0576, Nil, Nil } ) //"Indica o Tipo de Resposta aceita pelo item, onde '1' permite marcar ou não o item, e '2' permite informar o resultado da observação."
	aAdd( aHelp,{ "TPC_TPMANU", STR0577, Nil, Nil } ) //"Indica a Ação a ser executada a partir da resposta do item. 0 - Sem Ação. 1 - Gera OS. 2 - Gera SS."
	aAdd( aHelp,{ "TPC_SERVIC", STR0578, Nil, Nil } ) //"Indica o Código do Serviço da OS/SS que será gerada a partir do resultado da resposta ao item da etapa."
	aAdd( aHelp,{ "TPC_DESCRI", STR0579, Nil, Nil } ) //"Indica para que bem a OS/SS será aberta no caso do campo 'Gera Para' conter 'Outro Bem'."
	aAdd( aHelp,{ "TPC_TIPCAM", STR0580, Nil, Nil } ) //"Indica o tipo de campo que será apresentado ao usuário para a resposta do item. N - Numérico. C - Caracter. L - Lógico. D - Data."
	aAdd( aHelp,{ "TPC_PORBEM", STR0581, Nil, Nil } ) //"Indica se a OS/SS resultante da resposta do item da etapa será gerada para 1 - Própio Bem, ou 2 - Outro Bem."
	
	aAdd( aHelp,{ "TP1_FORMUL", STR0582, Nil, Nil } ) //"Indica a fórmula utilizada no item da etapa."
	aAdd( aHelp,{ "TP1_DESOPC", STR0583, Nil, Nil } ) //"Indica a descrição do item da etapa."
	aAdd( aHelp,{ "TP1_TIPRES", STR0584, Nil, Nil } ) //"Indica o Tipo de Resposta aceita pelo item, onde '1' permite marcar ou não o item, e '2' permite informar o resultado da observação."
	aAdd( aHelp,{ "TP1_TPMANU", STR0585, Nil, Nil } ) //"Indica a Ação a ser executada a partir da resposta do item. 0 - Sem Ação. 1 - Gera OS. 2 - Gera SS."
	
	aAdd( aHelp,{ "TP2_FORMUL", STR0586, Nil, Nil } ) //"Indica a fórmula utilizada no item da etapa."
	aAdd( aHelp,{ "TP2_DESOPC", STR0587, Nil, Nil } ) //"Indica a descrição do item da etapa."
	aAdd( aHelp,{ "TP2_TIPRES", STR0588, Nil, Nil } ) //"Indica o Tipo de Resposta aceita pelo item, onde '1' permite marcar ou não o item, e '2' permite informar o resultado da observação."
	aAdd( aHelp,{ "TP2_TPMANU", STR0589, Nil, Nil } ) //"Indica a Ação a ser executada a partir da resposta do item. 0 - Sem Ação. 1 - Gera OS. 2 - Gera SS."
	aAdd( aHelp,{ "TP2_PORBEM", STR0590, Nil, Nil } ) //"Indica se a OS/SS resultante da resposta do item da etapa será gerada para 1 - Própio Bem, ou 2 - Outro Bem."

	aAdd( aHelp,{ "TPA_OPCOES", STR0591, Nil, Nil } ) //"Indica o número de opções na Etapa. Utilizar '0' - Nenhuma, '1' - Exclusiva ou '2' - Múltiplas"
	aAdd( aHelp,{ "TH_OPCOES" , STR0591, Nil, Nil } ) //"Indica o número de opções na Etapa. Utilizar '0' - Nenhuma, '1' - Exclusiva ou '2' - Múltiplas"
	aAdd( aHelp,{ "TQ_OPCOES" , STR0591, Nil, Nil } ) //"Indica o número de opções na Etapa. Utilizar '0' - Nenhuma, '1' - Exclusiva ou '2' - Múltiplas"
	aAdd( aHelp,{ "TX_OPCOES" , STR0591, Nil, Nil } ) //"Indica o número de opções na Etapa. Utilizar '0' - Nenhuma, '1' - Exclusiva ou '2' - Múltiplas"
	aAdd( aHelp,{ "TPH_OPCOES", STR0591, Nil, Nil } ) //"Indica o número de opções na Etapa. Utilizar '0' - Nenhuma, '1' - Exclusiva ou '2' - Múltiplas"

    /*---------------------------------------------------------------------
    PREPARANDO SXB
    ---------------------------------------------------------------------*/
	aAdd( aSX3Alter,{ "TPC", "TPC_SERVIC", "X3_F3", "MNTGEN" })
    
	aAdd( aSxb,{ "TPCFOR", "1", "01", "RE", STR0592, STR0592, STR0592, "SX5" } ) // #"Fórmula do Item"
	aAdd( aSxb,{ "TPCFOR", "2", "01", "01", "", "", "", "MNTFORTPC()" } )
	aAdd( aSxb,{ "TPCFOR", "5", "01", ""  , "", "", "", "MNTRETFOR()" } )
    
    /*---------------------------------------------------------------------
    PREPARANDO SX9
    ---------------------------------------------------------------------*/
	aAdd( aSX9 , { "ST9", "", "TPC", "T9_CODBEM", "TPC_DESCRI", "S", "1", "N" , "" , "S" , "S"  } )
	
	RestArea(aArea)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT92FM
Efetua atualização na base de acordo com alterações efetuadas no inicio
do update.

@author Pedro Henrique Soares de Souza
@since 14/05/2014
@version 1.0
@return Nil Nulo
/*/
//---------------------------------------------------------------------
Static Function UPDMNT92FM()
    
	Local lTipCam
	Local nI, nX, nY
	Local cCondOp, cCondIn, cOpcao, cChaveTPC
	
	//Array com tabelas que devem ter seu campo de opção alterados 
	Local aTablesOpc := { 'TPA', 'STH', 'STQ', 'STX', 'TPH' }
	
	//Array com campos que deverão ter seu conteúdo convertido (quando numérico)
	//Funcionará apenas para substituir vírgulas por pontos.
	Local aFieldsPnt := { {'TP1','TP1_CONDIN'}, {'TP2', 'TP2_CONDIN'}, {'TPC', 'TPC_CONDIN'}, {'TPQ','TPQ_RESPOS'} }
    
	/*---------------------------------------------------------------
	| Recebe .T. quando o campo 'Gera Para' conter outro bem e este |
	| outro bem não existir na ST9                                  |
	---------------------------------------------------------------*/
	Local lPorBem
    
	/*----------------------------------------------------------------
	| Aualiza campo de opções das tabelas TPA, STH, STQ, STX E TPH  |
	----------------------------------------------------------------*/
	For nI := 1 To Len( aTablesOpc )
        
		cTab    := aTablesOpc[nI]
		cPre    := PrefixoCpo( aTablesOpc[nI] )

		dbSelectArea( cTab )
		dbSetOrder( 1 )
		dbGoTop()
		While !EoF()
            
			If &( (cTab) + '->' +  cPre + '_OPCOES' ) == 'S'
				cOpcao := '0'
			ElseIf &( (cTab) + '->' +  cPre + '_OPCOES' ) == 'E'
				cOpcao := '1'
			ElseIf &( (cTab) + '->' +  cPre + '_OPCOES' ) == 'V'
				cOpcao := '2'
			Else
				cOpcao := &( (cTab) + '->' +  cPre + '_OPCOES' )
			EndIf
                 
			RecLock( cTab, .F. )
			&( (cTab) + '->' +  cPre + '_OPCOES' ) := cOpcao
			MsUnlock( cTab )
            
			dbSelectArea( cTab )
			dbSkip()
		EndDo
	Next nI
	
	For nX := 1 To Len(aFieldsPnt)

		dbSelectArea( aFieldsPnt[nX][1] )
		dbSetOrder(1)
		dbGoTop()
		While !EoF()
            
			cCpoDetalhe := aFieldsPnt[nX][2]
			
			If aFieldsPnt[nX][1] == 'TPQ'
				cChaveTPC	:= TPQ->TPQ_FILIAL + TPQ->TPQ_ETAPA + TPQ->TPQ_OPCAO
				lTipCam	:= ( Posicione('TPC', 1, cChaveTPC, "TPC_TIPCAM") == 'N' ) 
			Else
				lTipCam	:= ( &(aFieldsPnt[nX][1] + "->" + aFieldsPnt[nX][1] + "_TIPCAM") == 'N' )
			EndIf
			
			If lTipCam
				/*------------------------------------------------------------------------
				Procura por possíveis registros de características cadastrados com ","
				(por exemplo: "4,25" ou "1,50").
				------------------------------------------------------------------------*/
				If !Empty( &(aFieldsPnt[nX][1] + "->" + cCpoDetalhe) )
					lChangeVal	:= .F.
					cDetalhe	:= AllTrim( &(aFieldsPnt[nX][1] + "->" + cCpoDetalhe) )
						
					/*------------------------------------------------------------------------
					Verifica caracter por caracter e caso haja alguma letra, não altera. Caso
					haja apenas números e vírgula, utiliza apenas o val() do valor antigo.
					------------------------------------------------------------------------*/
					For nY := 1 To Len(cDetalhe)
	                
						cVar := SubStr( cDetalhe, nY, 1 )
	                    
						If cVar == ',' .Or. cVar == '.' .Or. cVar == '-'
							lChangeVal	:= .T.
						ElseIf isAlpha( cVar ) .Or. !(IsDigit( cVar ))
							lChangeVal := .F.
							Exit
						EndIf
					Next nY
					
					If lChangeVal
						RecLock( aFieldsPnt[nX][1], .F. )
						&cCpoDetalhe := cValToChar( Val( &(aFieldsPnt[nX][1] + "->" + cCpoDetalhe) ) )
						MsUnlock( aFieldsPnt[nX][1] )
					EndIf
					
				EndIf
			EndIf
            
			dbSelectArea( aFieldsPnt[nX][1] )
			dbSkip()
		EndDo
	Next nX
    
	/*-----------------------------------------------------------------
	| Aualiza base de acordo com alterações de combo realizadas neste |
	| update.                                                         |
	-----------------------------------------------------------------*/
	dbSelectArea( "TPC" )
	dbSetOrder( 1 )
	dbGoTop()
	While !EoF()
    
		lPorBem := ( TPC->TPC_PORBEM == 'O' .And. !NGIFDBSEEK( "ST9", AllTrim( TPC->TPC_DESCRI ), 16, .F. ) )
        
		dbSelectArea( "TPC" )
        
		TPC->( RecLock( "TPC", .F. ) )
        
		If !Empty( TPC->TPC_TPMANU )
        
			If !( TPC->TPC_PORBEM $ '1/2' )
				TPC->TPC_PORBEM := IIf( TPC->TPC_PORBEM == 'P', '1', '2' )
			EndIf
            
			If !( TPC->TPC_TIPRES $ '1/2' )
				TPC->TPC_TIPRES := IIf( TPC->TPC_TIPRES == 'M', '1', '2' )
			EndIf
            
			If !( TPC->TPC_TPMANU $ '0/1/2' )
				TPC->TPC_TPMANU := IIf( TPC->TPC_TPMANU == 'N', '0', '1' )
			EndIf
		EndIf
        
		If !Empty( TPC->TPC_CONDOP ) .And. !Empty( TPC->TPC_CONDIN )
        
			cCondOp := fRetCondOp( TPC->TPC_CONDOP )
			
			If TPC->TPC_TIPCAM == 'D'
				cCondIn := IIf( TPC->TPC_TIPCAM $ 'N/L', AllTrim( TPC->TPC_CONDIN ), "'" + DToS( CToD( AllTrim( TPC->TPC_CONDIN ) ) ) + "'" )
			Else
				cCondIn := IIf( TPC->TPC_TIPCAM $ 'N/L', AllTrim( TPC->TPC_CONDIN ), "'" + AllTrim( TPC->TPC_CONDIN ) + "'" )
			EndIf
            
			If !Empty( cCondOp ) .And. !Empty( cCondIn )
				TPC->TPC_FORMUL := '#RESP#' + cCondOp + cCondIn
				TPC->TPC_CONDOP := Space( TAMSX3('TPC_CONDOP')[1] )
				TPC->TPC_CONDIN := Space( TAMSX3('TPC_CONDIN')[1] )
			EndIf
		EndIf
        
		If lPorBem
			TPC->TPC_DESCRI := Space( TAMSX3('TPC_DESCRI')[1] )
			TPC->TPC_PORBEM := '1'
		EndIf
        
		TPC->TPC_DESOPC := TPC->TPC_OPCAO
        
		TPC->(MsUnlock())
        
		dbSelectArea( "TPC" )
		dbSkip()
	EndDo
    
	dbSelectArea( "TP2" )
	dbSetOrder( 1 )
	dbGoTop()
	While !EoF()
        
		lPorBem := ( TP2->TP2_PORBEM == 'O' .And. !NGIFDBSEEK( "ST9", AllTrim( TP2->TP2_DESCRI ), 16, .F. ) )
        
		dbSelectArea( "TP2" )
        
		RecLock( "TP2", .F. )
        
		If !Empty( TP2->TP2_TPMANU )
        
			If !( TP2->TP2_PORBEM $ '1/2' )
				TP2->TP2_PORBEM := IIf( TP2->TP2_PORBEM $ 'P', '1', '2' )
			EndIf
            
			If !( TP2->TP2_TIPRES $ '1/2' )
				TP2->TP2_TIPRES := IIf( TP2->TP2_TIPRES $ 'M', '1', '2' )
			EndIf
            
			If !( TPC->TPC_TPMANU $ '0/1/2' )
				TP2->TP2_TPMANU := IIf( TP2->TP2_TPMANU $ 'N', '0', '1' )
			EndIf
		EndIf
        
		If !Empty( TP2->TP2_CONDOP ) .And. !Empty( TP2->TP2_CONDIN )
            
			cCondOp := fRetCondOp( TP2->TP2_CONDOP )
			
			If TP2->TP2_TIPCAM == 'D'
				cCondIn := IIf(TP2->TP2_TIPCAM == 'N', AllTrim( TP2->TP2_CONDIN ), "'" + DToS( CToD( AllTrim( TP2->TP2_CONDIN ) )) + "'" )
			Else
				cCondIn := IIf(TP2->TP2_TIPCAM == 'N', AllTrim( TP2->TP2_CONDIN ), "'" + AllTrim( TP2->TP2_CONDIN ) + "'" )
			EndIf
            
			If !Empty( cCondOp ) .And. !Empty( cCondIn )
				TP2->TP2_FORMUL := '#RESP#' + cCondOp + cCondIn
				TP2->TP2_CONDOP := Space( TAMSX3('TP2_CONDOP')[1] )
				TP2->TP2_CONDIN := Space( TAMSX3('TP2_CONDIN')[1] )
			EndIf
		EndIf
        
		If lPorBem
			TP2->TP2_DESCRI :=  Space( TAMSX3('TP2_DESCRI')[1] )
			TP2->TP2_PORBEM := '1'
		EndIf
        
		TP2->TP2_DESOPC := TP2->TP2_OPCAO
        
		TP2->(MsUnlock())
        
		dbSelectArea( "TP2" )
		dbSkip()
	EndDo
    
	dbSelectArea( "TP1" )
	dbSetOrder( 1 )
	dbGoTop()
	While !EoF()
    
		lPorBem := ( TP1->TP1_CODBEM != TP1->TP1_BEMIMN .And. !NGIFDBSEEK( "ST9", AllTrim( TP1->TP1_BEMIMN ), 16, .F. ) )
        
		dbSelectArea( "TP1" )
        
		RecLock( "TP1", .F. )
        
		If !Empty( TP1->TP1_TPMANU )
        
			If !( TP1->TP1_TIPRES $ '1/2' )
				TP1->TP1_TIPRES := IIf( TP1->TP1_TIPRES $ 'M', '1', '2' )
			EndIf
            
			If !( TP1->TP1_TPMANU $ '0/1/2' )
				TP1->TP1_TPMANU := IIf( TP1->TP1_TPMANU $ 'N', '0', '1' )
			EndIf
		EndIf
        
		If !Empty( TP1->TP1_CONDOP ) .And. !Empty( TP1->TP1_CONDIN )
            
			cCondOp := fRetCondOp( TP1->TP1_CONDOP )
			
			If TP1->TP1_TIPCAM == 'D'
				cCondIn := IIf(TP1->TP1_TIPCAM == 'N', AllTrim( TP1->TP1_CONDIN ), "'" + DToS( CToD( AllTrim( TP1->TP1_CONDIN ) )) + "'" )
			Else
				cCondIn := IIf(TP1->TP1_TIPCAM == 'N', AllTrim( TP1->TP1_CONDIN ), "'" + AllTrim( TP1->TP1_CONDIN ) + "'" )
			EndIf
            
			If !Empty( cCondOp ) .And. !Empty( cCondIn )
				TP1->TP1_FORMUL := '#RESP#' + cCondOp + cCondIn
				TP1->TP1_CONDOP := Space( TAMSX3('TP1_CONDOP')[1] )
				TP1->TP1_CONDIN := Space( TAMSX3('TP1_CONDIN')[1] )
			EndIf
		EndIf
        
		If lPorBem
			TP1->TP1_BEMIMN :=  Space( TAMSX3('TP2_DESCRI')[1] )
		EndIf
        
		TP1->TP1_DESOPC := TP1->TP1_OPCAO
        
		TP1->(MsUnlock())
        
		dbSelectArea( "TP1" )
		dbSkip()
	EndDo
    
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fRetCondOp
Verifica a operação a partir do código do Operador.

@author Pedro Henrique Soares de Souza
@since 26/08/2014
@version 1.0

@param cCondOp Opção do Operador 

@return cRet Operação
/*/
//---------------------------------------------------------------------
Static Function fRetCondOp( cCondOp )

	Local cRet := Space(TAMSX3('TPC_CONDOP')[1])

	Do Case
		Case cCondOp == "I "
			cRet := ' == '
			
		Case cCondOp == "< "
			cRet := ' < '
			
		Case cCondOp == "> "
			cRet := ' > '
			
		Case cCondOp == "<I"
			cRet := ' <= '
			
		Case cCondOp == ">I"
			cRet := ' >= '
			
		Case cCondOp == "<>"
			cRet := ' <> '
	EndCase
    
Return cRet