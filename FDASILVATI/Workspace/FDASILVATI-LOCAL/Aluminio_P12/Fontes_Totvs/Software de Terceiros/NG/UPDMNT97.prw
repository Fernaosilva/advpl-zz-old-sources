#INCLUDE "UPDMNTCH.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT97
Update de implementação da tabela TZZ(Lubrificantes) conforme item 17 
(RoadMap 2013/14) para utilização na rotina MNTA030 - Lubrificantes

@author Pedro Henrique Soares de Souza
@since 24/06/2014
@version 1.0
@return Nil Nulo
/*/
//---------------------------------------------------------------------
User Function UPDMNT97()
    
    Local cModulo := "MNT"
    Local bPrepar := {|| UPDMNT97INI()}
    Local nVersao := UPDVERSAO
    Local bFinish := {|| UPDMNT97FIM()}
    
    NGCRIAUPD( cModulo, bPrepar, nVersao, bFinish )    
    
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT97INI
Funcao que carrega variaveis para alteracao do dicionario.

@author Pedro Henrique Soares de Souza
@since 24/06/2014
@version 1.0
@return Nil Nulo
/*/
//---------------------------------------------------------------------
Static Function UPDMNT97INI()

    Local aArea := GetArea()
    
    Local nTamFil := If( FindFunction('FWSizeFilial'), FWSizeFilial(), TAMSX3('B1_FILIAL')[1])
    Local nTamPro := If( TAMSX3('B1_COD')[1] < 1, 15, TAMSX3('B1_COD')[1])
    Local nTamFab := If( TAMSX3('T7_FABRICA')[1] < 1, 6, TAMSX3('T7_FABRICA')[1])
    
    aSX3        := {}
    aSX3Alter   := {}
    aSX2        := {}
    aSX7        := {}
    aSX9        := {}
    aSIX        := {}
    aSXB        := {}
    aHelp       := {}
    
    /*---------------------------------------------------------------------
    PREPARANDO SX2 
    ---------------------------------------------------------------------*/ 
    aAdd( aSX2, { "TZZ", Nil, STR0461, STR0461, STR0461, "E", "TZZ_FILIAL+TZZ_PRODUT" } ) // "Lubrificantes"
    
    /*---------------------------------------------------------------------
    PREPARANDO SIX
    ---------------------------------------------------------------------*/
    aAdd( aSIX, { "TZZ", "1", "TZZ_FILIAL+TZZ_PRODUT", STR0462, STR0462, STR0462, "S", "S" } ) // "Produto"
    aAdd( aSIX, { "TZZ", "2", "TZZ_FILIAL+TZZ_TIPLUB+TZZ_METAPL+TZZ_TOXICO", STR0463, STR0463, STR0463, "S", "S" } ) // "Tipo Lubrif. + Método Apl. + Toxidade"
    
    /*---------------------------------------------------------------------
    PREPARANDO SX3
    ---------------------------------------------------------------------*/     
    aAdd( aSX3, { "TZZ", Nil , "TZZ_FILIAL", "C", nTamFil, 0,;      // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0464, STR0464, STR0464,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Filial"
                    STR0465, STR0465, STR0465,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Filial do Sistema"
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_NAOUSADO_USADO,;                         // Usado
                    "",;                                        // Relacao
                    "", 1, X3_NAOUSADO_RESERV, "", "",;      // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "V", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "033", "",;                     // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
    
    aAdd( aSX3, { "TZZ", Nil , "TZZ_PRODUT", "C", nTamPro, 0,;         // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0466, STR0466, STR0466,;           // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Produto"
                    STR0467, STR0467, STR0467,; // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Fórmula do Item"
                    "@!",;                                      // Picture
                    "ExistCpo('SB1') .And. ExistChav('TZZ', M->TZZ_PRODUT)",;                         // Valid
                    X3_NAOALTERA_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "SB1", 1, X3_OBRIGAT_RESERV, "", "S",;      // F3, Nivel, Reserv, Check, Trigger
                    "S", "S", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "030", "",;                     // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_DESCRI", "C", 30, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0468, STR0468, STR0468,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Descrição"
                    STR0469, STR0469, STR0469,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Descrição do Lubrificante"
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_OBRIGAT_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "S", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
    
    aAdd( aSx3, { "TZZ", Nil , "TZZ_FORNEC", "C", nTamFab, 0,;  // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0470, STR0470, STR0470,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Fornecedor"
                    STR0471, STR0471, STR0471,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Fornecedor do Lubrif."
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "NGSEEK( 'SB1', M->TZZ_PRODUT, 1, 'B1_PROC' )",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "S", "V", "V", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "NGSEEK( 'SB1', TZZ->TZZ_PRODUT, 1, 'B1_PROC' )", "001", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_TIPLUB", "C", 1, 0,;        // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0472, STR0472, STR0472,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Tipo Lubrif."
                    STR0473, STR0473, STR0473,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Tipo de Lubrificante"
                    "@!",;                                      // Picture
                    "Pertence('123456')",;                      // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_OBRIGAT_RESERV, "", "",;          // F3, Nivel, Reserv, Check, Trigger
                    "S", "S", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    STR0474, STR0474, STR0474,;                 // Box Port., Box Esp., Box Ing. | ## "1=Óleo;2=Graxa;3=Pasta;4=Pó;5=Gás;6=Outros"
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_METAPL", "C", 1, 0,;        // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0475, STR0475, STR0475,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Método Apl."
                    STR0476, STR0476, STR0476,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Método de Aplicação"
                    "@!",;                                      // Picture
                    "Pertence('1234567')",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_OBRIGAT_RESERV, "", "",;          // F3, Nivel, Reserv, Check, Trigger
                    "S", "S", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    STR0477, STR0477, STR0477,;                 // Box Port., Box Esp., Box Ing. | ## "1=Gravidade;2=Capilaridade;3=Salpico;4=Imersão;5=Sis. Forçado;6=Automático;7=Outros"
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_TOXICO", "C", 1, 0,;        // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0478, STR0478, STR0478,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Toxidade"
                    STR0479, STR0479, STR0479,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Toxidade do Lubrificante"
                    "@!",;                                      // Picture
                    "Pertence('12')",;                          // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_OBRIGAT_RESERV, "", "",;          // F3, Nivel, Reserv, Check, Trigger
                    "S", "S", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    STR0480, STR0480, STR0480,;                 // Box Port., Box Esp., Box Ing. | ## "1=Tóxico;2=Atóxico"
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_VISCO", "C", 10, 0,;        // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0481, STR0481, STR0481,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Viscosidade"
                    STR0482, STR0482, STR0482,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Viscosidade do Lubrif."
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_INDVIS", "C", 10, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0483, STR0483, STR0483,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Índice Visc."
                    STR0484, STR0484, STR0484,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Índice de Viscosidade"
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_DENSID", "C", 10, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0485, STR0485, STR0485,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Densidade"
                    STR0486, STR0486, STR0486,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Densidade do Lubrificante"
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_FULGOR", "C", 10, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0487, STR0487, STR0487,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Pto. Fulgor"
                    STR0488, STR0488, STR0488,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Ponto de Fulgor"
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_COMBUS", "C", 10, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0489, STR0489, STR0489,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Pto. Combus."
                    STR0490, STR0490, STR0490,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Ponto de Combustão"
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra                        
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_FLUIDE", "C", 10, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0491, STR0491, STR0491,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Pto. Fluidez"
                    STR0492, STR0492, STR0492,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Ponto de Fluidez"
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_RESIDU", "C", 10, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0493, STR0493, STR0493,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Resíduos"
                    STR0494, STR0494, STR0494,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Resíduos do Lubrificante"
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_CONSIS", "C", 10, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0495, STR0495, STR0495,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Consistência"
                    STR0496, STR0496, STR0496,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Consistência do Lubrif."
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_ESTRUT", "C", 40, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0497, STR0497, STR0497,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Estrutura"
                    STR0498, STR0498, STR0498,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Característica do Lubrif."
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_FILAME", "C", 40, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0499, STR0499, STR0499,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Filamentação"
                    STR0500, STR0500, STR0500,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Filamentação do Lubrif."
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_ADEREN", "C", 10, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0501, STR0501, STR0501,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Densidade"
                    STR0502, STR0502, STR0502,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Densidade do Lubrificante"
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_GOTEJA", "C", 10, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0503, STR0503, STR0503,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Pto. Gotej."
                    STR0504, STR0504, STR0504,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Ponto de Gotejamento"
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_OBSERV", "M", 10, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0505, STR0505, STR0505,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Observação"
                    STR0506, STR0506, STR0506,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Observação"
                    "@!",;                                      // Picture
                    "",;                                        // Valid
                    X3_EMUSO_USADO,;                            // Usado
                    "",;                                        // Relacao
                    "", 1, X3_USADO_RESERV, "", "",;            // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
                        
    aAdd( aSX3, { "TZZ", Nil , "TZZ_BITMAP", "C", 20, 0,;       // Alias, Ordem, Campo, Tipo,Tamanho, Decimais
                    STR0507, STR0507, STR0507,;                 // Tit. Port., Tit.Esp., Tit.Ing.       | ## "Imagem Prod."
                    STR0508, STR0508, STR0508,;                 // Desc. Port., Desc.Esp., Desc.Ing.    | ## "Imagem do Produto"
                    "",;                                        // Picture
                    "",;                                        // Valid
                    X3_BITMAP_USADO,;                           // Usado
                    "",;                                        // Relacao
                    "", 1, X3_BITMAP_RESERV, "", "",;           // F3, Nivel, Reserv, Check, Trigger
                    "S", "N", "A", "R", "",;                    // Propri, Browse, Visual, Context, Obrigat
                    "",;                                        // VldUser
                    "", "", "",;                                // Box Port., Box Esp., Box Ing.
                    "", "", "", "", "",;                        // PictVar, When,Ini BRW, GRP SXG, Folder
                    "N", "", "", "", "", ""})                   // Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
    
    /*---------------------------------------------------------------------
    PREPARANDO SX7
    ---------------------------------------------------------------------*/
    aAdd( aSX7 , { "TZZ_PRODUT", "001",;                                    // X7_CAMPO ## X7_SEQUENC
                    "SubStr( SB1->B1_DESC, 1, TAMSX3('TZZ_DESCRI')[1] )",;  // X7_REGRA ## X7_CDOMIN
                    "TZZ_DESCRI", "P", "S", "SB1", 1,;                      // X7_TIPO  ## X7_SEEK
                    "xFilial('SB1') + M->TZZ_PRODUT", "", "S" } )           // X7_CHAVE ## X7_CONDIC  ## X7_PROPRI
                    
    aAdd( aSX7 , { "TZZ_PRODUT", "002",;                                    // X7_CAMPO ## X7_SEQUENC
                    "SubStr( SB1->B1_PROC, 1, TAMSX3('TZZ_FORNEC')[1] )",;   // X7_REGRA ## X7_CDOMIN
                    "TZZ_FORNEC", "P", "S", "SB1", 1,;                       // X7_TIPO  ## X7_SEEK
                    "xFilial('SB1') + M->TZZ_PRODUT", "", "S" } )           // X7_CHAVE ## X7_CONDIC  ## X7_PROPRI
    
    /*---------------------------------------------------------------------
    PREPARANDO SXB
    ---------------------------------------------------------------------*/
    aAdd(aSXB, { "TZZ", "1", "01", "DB", STR0509, STR0509, STR0509, "TZZ"             }) // "Lubrificantes"
    aAdd(aSXB, { "TZZ", "2", "01", "01", STR0510, STR0510, STR0510, ""                }) // "Produto"
    aAdd(aSXB, { "TZZ", "3", "01", "01", STR0511, STR0511, STR0511, "01"              }) // "Incluir"
    aAdd(aSXB, { "TZZ", "4", "01", "01", STR0512, STR0512, STR0512, "TZZ_PRODUT"      }) // "Produto"
    aAdd(aSXB, { "TZZ", "4", "01", "02", STR0513, STR0513, STR0513, "TZZ_DESCRI"      }) // "Descrição"
    aAdd(aSXB, { "TZZ", "5", "01", ""  , ""     , ""     , ""     , "TZZ->TZZ_PRODUT" })
    
    /*---------------------------------------------------------------------
    PREPARANDO SX9
    ---------------------------------------------------------------------*/          
    aAdd( aSX9 , { "SB1", "", "TZZ", "B1_COD",;     // X9_DOM     # X9_IDENT  # X9_CDOM   # X9_EXPDOM
                    "TZZ_PRODUT", "S", "1", "N" ,;  // X9_EXPCDOM # X9_PROPRI # X9_LIGDOM # X9_LIGCDOM
                    "" , "S" , "S"  } )             // X9_CONDSQL # X9_USEFIL # X9_ENABLE #

    /*---------------------------------------------------------------------
    PREPARANDO HELP
    ---------------------------------------------------------------------*/
    aAdd( aHelp, { "TZZ_FILIAL", STR0514, Nil, Nil } ) // "Indica a filial do sistema."
    aAdd( aHelp, { "TZZ_PRODUT", STR0515, Nil, Nil } ) // "Indica o código do lubrificante."
    aAdd( aHelp, { "TZZ_DESCRI", STR0516, Nil, Nil } ) // "Indica a descrição do lubrificante."
    aAdd( aHelp, { "TZZ_FORNEC", STR0517, Nil, Nil } ) // "Indica o fornecedor do lubrificante."
    aAdd( aHelp, { "TZZ_TIPLUB", STR0518, Nil, Nil } ) // "Indica o tipo de lubrificante a ser empregado."
    aAdd( aHelp, { "TZZ_METAPL", STR0519, Nil, Nil } ) // "Indica o método de aplicação a ser empregado."
    aAdd( aHelp, { "TZZ_TOXICO", STR0520, Nil, Nil } ) // "Indica se o lubrificante é tóxico ou não."
    aAdd( aHelp, { "TZZ_VISCO" , STR0521, Nil, Nil } ) // "Indica a viscosidade do lubrificante."
    aAdd( aHelp, { "TZZ_INDVIS", STR0522, Nil, Nil } ) // "Indica o índice de viscosidade do lubrificante."
    aAdd( aHelp, { "TZZ_DENSID", STR0523, Nil, Nil } ) // "Indica a densidade do lubrificante."
    aAdd( aHelp, { "TZZ_FULGOR", STR0524, Nil, Nil } ) // "Indica a temperatura mínima à qual pode inflamar-se."
    aAdd( aHelp, { "TZZ_COMBUS", STR0525, Nil, Nil } ) // "Indica a temperatura mínima à qual pode inflamar-se e manter a queima."
    aAdd( aHelp, { "TZZ_FLUIDE", STR0526, Nil, Nil } ) // "Indica a menor temperatura em que o lubrificante ainda flui."
    aAdd( aHelp, { "TZZ_RESIDU", STR0527, Nil, Nil } ) // "Indica os resíduos sólidos que permanecem."
    aAdd( aHelp, { "TZZ_CONSIS", STR0528, Nil, Nil } ) // "Indica a consistência do lubrificante."
    aAdd( aHelp, { "TZZ_ESTRUT", STR0529, Nil, Nil } ) // "Indica as características físicas do lubrificante."
    aAdd( aHelp, { "TZZ_FILAME", STR0530, Nil, Nil } ) // "Indica a capacidade de formar fios ou filamentos."
    aAdd( aHelp, { "TZZ_ADEREN", STR0531, Nil, Nil } ) // "Indica a capacidade de aderência do lubrificante."
    aAdd( aHelp, { "TZZ_GOTEJA", STR0532, Nil, Nil } ) // "Indica a temperatura na qual o lubrificante  passa a fluir excessivamente."
    aAdd( aHelp, { "TZZ_OBSERV", STR0533, Nil, Nil } ) // "Indica as observações sobre o lubrificante."
    aAdd( aHelp, { "TZZ_BITMAP", STR0534, Nil, Nil } ) // "Indica a imagem do produto."
    
    RestArea(aArea)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT97FIM
Efetua atualização na base de acordo com alterações efetuadas no início
do update.

@author Pedro Henrique Soares de Souza
@since 24/06/2014
@version 1.0
@return Nil Nulo
/*/
//---------------------------------------------------------------------
Static Function UPDMNT97FIM()

Return