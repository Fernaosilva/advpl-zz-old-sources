#include "protheus.ch"
#include "updmdtch2.ch"

/*---------------------------------------------------------------------
{Protheus.doc} UPDMDT93
Update de criação da tabela TIK - Relacionamento EPI x Tarefa

@author Guilherme Benkendorf
@since 08/01/14
@version MP11
@return Nil

---------------------------------------------------------------------*/
User Function UPDMDT93()

	Local cModulo := "MDT"
	Local nVersao := 1
	Local bPrepar := {|| IniUpMDT93() }
	Local bFinish := {|| }
	
	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return Nil
/*---------------------------------------------------------------------
{Protheus.doc} IniUpMDT93
Função de inicialização do U_UPDMDT93. Carrega arrays para a função
NGCriaUpd construir campos ao dicionário.

@author Guilherme Benkendorf
@since 08/01/14
@version MP11
@return Nil

---------------------------------------------------------------------*/
Static Function IniUpMDT93()
	Local nTamCodB1 := TamSX3("B1_COD")[1]
	//Inicializa variaveis de NGCriaUpd
	aSX2      	:= {}
	aSix      	:= {}
	aSX3      	:= {}
	aSx7      	:= {}
	aSX9      	:= {}
	aHelp     	:= {}
	
	aAdd( aSX2, {"SB1"} )
	aAdd( aSX2, {"TN5"} )
	
	aAdd( aSX2,{"TIK",NIL,STR0084+" x "+STR0085 , STR0084+" x "+STR0085 , STR0084+" x "+STR0085 , "C","TIK_FILIAL+TIK_TAREFA+TIK_EPI","C","C"})//"EPI x Tarefa"
	
	aAdd(aSix,{"TIK","1","TIK_FILIAL+TIK_TAREFA+TIK_EPI",;
								STR0008+" + "+STR0085+" + "+STR0084,; //"Filial + Tarefa + EPI"
								STR0008+" + "+STR0085+" + "+STR0084,; //"Filial + Tarefa + EPI"
								STR0008+" + "+STR0085+" + "+STR0084,"S","   "," "}) //"Filial + Tarefa + EPI"

	aAdd(aSix,{"TIK","2","TIK_FILIAL+TIK_EPI+TIK_TAREFA",;
									STR0008+" + "+STR0084+" + "+STR0085,; //"Filial + EPI + Tarefa"
									STR0008+" + "+STR0084+" + "+STR0085,; //"Filial + EPI + Tarefa"
									STR0008+" + "+STR0084+" + "+STR0085,"S","   "," "}) //"Filial + EPI + Tarefa"
	
	//-------------------------------
	// Preparando SX3 - Campos
	//-------------------------------
	aAdd(aSX3, {"TIK", "01" , "TIK_FILIAL", "C", 2, 0,; // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0008, STR0008, STR0008,;         // Tit. Port., Tit.Esp., Tit.Ing.    | ## "Filial"
					STR0008, STR0008, STR0008,;         // Desc. Port., Desc.Esp., Desc.Ing. | ## "Filial Sistema"
					"@!",;                                 // Picture
					"",;                                   // Valid
					X3_NAOUSADO_USADO,;								// Usado
					"",;                                   // Relacao
					"", 1, X3_USADO_RESERV, "", "",;       // F3, Nivel, Reserv, Check, Trigger
					"S", "N", "V", "R", "",;               // Propri, Browse, Visual, Context, Obrigat
					"",;                                   // VldUser
					"", "", "",;                           // Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;                   // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""})              // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, {"TIK", "02" , "TIK_TAREFA", "C", 6, 0,; // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0085, STR0085, STR0085,;         // Tit. Port., Tit.Esp., Tit.Ing.    | ## "Tarefa"
					STR0086, STR0086, STR0086,;         // Desc. Port., Desc.Esp., Desc.Ing. | ## "Código da Tarefa"
					"@!",;                                 // Picture
					"",;                                   // Valid
					X3_EMUSO_USADO,;                       // Usado
					"",;                                   // Relacao
					"TN5", 1, X3_USADO_RESERV, "", "S",;       // F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;               // Propri, Browse, Visual, Context, Obrigat
					"",;                                   // VldUser
					"", "", "",;                           // Box Port., Box Esp., Box Ing.
					"", "", "", "", "",;                   // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""})              // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, {"TIK", "03" , "TIK_EPI", "C", nTamCodB1, 0,; // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0084, STR0084, STR0084,;         // Tit. Port., Tit.Esp., Tit.Ing.    | ## "EPI"
					STR0087, STR0087, STR0087,;         // Desc. Port., Desc.Esp., Desc.Ing. | ## "Código do EPI"
					"@!",;                                 // Picture
					"MDT626EPI( M->TIK_EPI )",;            // Valid
					X3_EMUSO_USADO,;                       // Usado
					"",;                                   // Relacao
					"MDTSB1", 1, X3_USADO_RESERV, "", "S",;// F3, Nivel, Reserv, Check, Trigger
					"S", "S", "A", "R", "",;               // Propri, Browse, Visual, Context, Obrigat
					"",;                                   // VldUser
					"", "", "",;                           // Box Port., Box Esp., Box Ing.
					"", "", "", "030", "",;                // PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""})              // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	aAdd(aSX3, {"TIK", "04" , "TIK_DESEPI", "C", 30, 0,; // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
					STR0088, STR0088, STR0088,;         // Tit. Port., Tit.Esp., Tit.Ing.    | ## "Descr. EPI"
					STR0089, STR0089, STR0089,;         // Desc. Port., Desc.Esp., Desc.Ing. | ## "Descrição do EPI"
					"@!",;                                 // Picture
					"",;                                   // Valid
					X3_EMUSO_USADO,;                       // Usado
					"If(!INCLUI,Posicione('SB1',1,xFilial('SB1')+TIK->TIK_EPI,'B1_DESC'),'' )",;// Relacao					                                                   
					"", 1, X3_USADO_RESERV, "", "",;       // F3, Nivel, Reserv, Check, Trigger
					"S", "S", "V", "V", "",;               // Propri, Browse, Visual, Context, Obrigat
					"",;                                   // VldUser
					"", "", "",;                           // Box Port., Box Esp., Box Ing.
					"", "", "Posicione('SB1',1,xFilial('SB1')+TIK->TIK_EPI,'B1_DESC')", "", "",;// PictVar, When,Ini BRW, GRP SXG, Folder
					"N", "", "", "", "", ""})              // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
					
	aAdd( aSx7, { "TIK_EPI"	, "001", "SB1->B1_DESC", "TIK_DESEPI"	, "P", "S", "SB1", 1, "xFilial('SB1')+M->TIK_EPI"	, "", "S" }	)
	
	aAdd( aSX9, { "TN5" , NIL , "TIK" , "TN5_CODTAR" , "TIK_TAREFA" , "S" , "1" , "N" , " " , "S" , "S" } )
	aAdd( aSX9, { "SB1" , NIL , "TIK" , "B1_COD"	    , "TIK_EPI"    , "S" , "1" , "N" , " " , "S" , "S" } )
	
	aAdd(aHelp,{"TIK_FILIAL"  , STR0090 } )	//"Deve representar neste campo o código da filial."
	aAdd(aHelp,{"TIK_TAREFA"  , STR0091 } )	//"Informar o Código da Tarefa."
	aAdd(aHelp,{"TIK_EPI"     , STR0092 } )	//"Informar o Código do EPI Necessário."
	aAdd(aHelp,{"TIK_DESEPI"  , STR0093 } )	//"Indica a descrição do EPI."

Return .T.