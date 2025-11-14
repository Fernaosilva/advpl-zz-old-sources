#Include "UpdMnt86.ch"
#Include "Protheus.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNT86
Rotina que cria tabelas e campos para template de Cons. Civil

@author Julio Cesar Bertolucci
@since 14/02/2014
/*/
//---------------------------------------------------------------------
User Function UPDMNT86()

	Local cModulo := "MNT"

	Local nVersao := 007

	Local bPrepar := {|| fUpdStart() }
	Local bFinish := {|| fUpdFinish() }
	Local bVerEmp := {|| fUpdCheck() }

	NGCriaUpd(cModulo, bPrepar, nVersao, bFinish, bVerEmp)

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdStart
Cria novos campos do dicionario

@author Julio Cesar Bertolucci
@since 14/02/2014
/*/
//---------------------------------------------------------------------
Static Function fUpdStart()
	
	Local cModoST9	:= NGSX2MODO("ST9")
	
	Private nSizeFil := IIf(FindFunction("FWSizeFilial()"), FWSizeFilial(), NGMTamFil())
	
	aSX2		:= {}
	aSIX		:= {}
	aSX3		:= {}
	aSX6		:= {}
	aSX7		:= {}
	aSXB		:= {}
	aSx9		:= {}
	aHelp		:= {}
	aSx3Alter	:= {}
	
	//---------------------------------------------------------------------
	//Tabelas que sofreram alterações
	//---------------------------------------------------------------------
	aAdd(aSX2, {"ST6"})
	aAdd(aSX2, {"ST9"})
	aAdd(aSX2, {"TQF"})
	aAdd(aSX2, {"TQQ"})
	aAdd(aSX2, {"TQN"}) 
	aAdd(aSX2, {"TR6"})
	aAdd(aSX2, {"SB1"})  
	aAdd(aSX2, {"STL"})  
	aAdd(aSX2, {"TQR"})
	aAdd(aSX2, {"TQ2"})
	
	//---------------------------------------------------------------------
	//Preparando aSX2 para criação das tabelas 
	//---------------------------------------------------------------------
	aAdd(aSX2, {"TV4", Nil, STR0004, STR0004, STR0004, "E"	   , "TV4_FILIAL + TV4_COMBOI + TV4_LOJA"})
	aAdd(aSX2, {"TV5", Nil, STR0005, STR0005, STR0005, "E"	   , "TV5_FILIAL + TV5_CODBEM"})
	aAdd(aSX2, {"TVK", Nil, STR0006, STR0006, STR0006, "E"	   , "TVK_FILIAL + TVK_CODBEM + TVK_SERVIC + TVK_SEQREL"})
	aAdd(aSX2, {"TVL", Nil, STR0007, STR0007, STR0007, "C"	   , "TVL_FILIAL + TVL_CODBEM + TVL_ANOREF + TVL_MESREF + TVL_EMPOPE + TVL_FILOPE + TVL_CCUSTO"})
	aAdd(aSX2, {"TV8", Nil, STR0008, STR0008, STR0008, "C"	   , "TV8_FILIAL + TV8_CODBEM + DToS(TV8_DATALT) + TV8_HORALT"})
	aAdd(aSX2, {"TV9", Nil, STR0009, STR0009, STR0009, "E"	   , "TV9_FILIAL + TV9_CODBEM + TV9_ORDEM"})
	aAdd(aSX2, {"TVA", Nil, STR0010, STR0010, STR0010, "C"	   , "TVA_FILIAL + TVA_CODBEM + TVA_ANOREF + TVA_MESREF"})
	aAdd(aSX2, {"TVB", Nil, STR0011, STR0011, STR0011, "E"	   , "TVB_FILIAL + TVB_CODBEM + TVB_MOTIVO + DToS(TVB_DATINI)"})
	aAdd(aSX2, {"TVC", Nil, STR0012, STR0012, STR0012, "C"	   , "TVC_FILIAL + TVC_MOTIVO"})
	aAdd(aSX2, {"TVH", Nil, STR0017, STR0017, STR0017, "C"	   , "TVH_FILIAL + TVH_CODFAM + TVH_TIPMOD"})
	aAdd(aSX2, {"TVI", Nil, STR0018, STR0018, STR0018, "C"	   , "TVI_FILIAL + TVI_CODFAM + TVI_TIPMOD + TVI_SERVIC"})
	aAdd(aSX2, {"TVJ", Nil, STR0623, STR0623, STR0623, cModoST9, "TVJ_FILIAL + TVJ_FOLHA"})
	aAdd(aSX2, {"TVP", Nil, STR0624, STR0624, STR0624, cModoST9, "TVP_FILIAL + TVP_FOLHA + TVP_CODBEM"})
	aAdd(aSX2, {"TVY", Nil, STR0884, STR0884, STR0884, "E"	   , "TVY_FILIAL + TVY_ID"})
	aAdd(aSX2, {"TVX", Nil, "Hist. Linha de Base", "Hist. Linha de Base", "Hist. Linha de Base", "E"	   , "TVX_FILIAL + TVX_ID + TVX_SEQUEN"})
	aAdd(aSX2, {"TVZ", Nil, STR0885, STR0885, STR0885, cModoST9, "TVZ_FILIAL + TVZ_CODBEM + DToS(TVZ_DTALT) + TVZ_HRALT + DToS(TVZ_DTDES)"})
	aAdd(aSX2, {"TTM", Nil, STR0505, STR0505, STR0505, "C"	   , "TTM_CODBEM + TTM_PLACA","C", "C"})

	//---------------------------------------------------------------------
	//Preparando aSIX para criação dos índices 
	//---------------------------------------------------------------------
	aAdd(aSIX, {"TV4", "1", "TV4_FILIAL + TV4_COMBOI + TV4_LOJA", STR0025, STR0025, STR0025, "S", "N"})
	
	aAdd(aSIX, {"TV5", "1", "TV5_FILIAL + TV5_CODBEM", STR0026, STR0026, STR0026, "S", "S"})
	
	aAdd(aSIX, {"TVK", "1", "TVK_FILIAL + TVK_CODBEM + TVK_SERVIC + TVK_SEQREL", STR0027, STR0028, STR0028, "S", "S"})
	
	aAdd(aSIX, {"TVL", "1", "TVL_FILIAL + TVL_CODBEM + TVL_ANOREF + TVL_MESREF + TVL_EMPOPE + TVL_FILOPE + TVL_CCUSTO", STR0029, STR0029, STR0029, "S", "S"})
	aAdd(aSIX, {"TVL", "2", "TVL_FILIAL + TVL_EMPOPE + TVL_FILOPE + TVL_CCUSTO + TVL_CODBEM + TVL_ANOREF + TVL_MESREF", STR0030, STR0030, STR0030, "S", "S"})
	aAdd(aSIX, {"TVL", "3", "TVL_FILIAL + TVL_EMPOPE + TVL_FILOPE + TVL_CCUSTO + TVL_ANOREF + TVL_MESREF + TVL_CODBEM", STR0031, STR0031, STR0031, "S", "S"})
	
	aAdd(aSIX, {"TV8", "1", "TV8_FILIAL + TV8_CODBEM + DTOS(TV8_DATALT) + TV8_HORALT", STR0032, STR0032, STR0032, "S", "N"})
	
	aAdd(aSIX, {"TV9", "1", "TV9_FILIAL + TV9_CODBEM + TV9_ORDEM + TV9_PLANO", STR0033, STR0033, STR0033, "S", "S"})
	
	aAdd(aSIX, {"TVA", "1", "TVA_FILIAL + TVA_CODBEM + TVA_ANOREF + TVA_MESREF", STR0034, STR0034, STR0034, "S", "S"})
	
	aAdd(aSIX, {"TVB", "1", "TVB_FILIAL + TVB_CODBEM + TVB_MOTIVO + DTOS(TVB_DATINI)", STR0035, STR0035, STR0035, "S", "S"})
	aAdd(aSIX, {"TVB", "2", "TVB_FILIAL + TVB_MOTIVO", STR0036, STR0036, STR0036, "S", "S"})
	
	aAdd(aSIX, {"TVC", "1", "TVC_FILIAL + TVC_MOTIVO", STR0036, STR0036, STR0036, "S", "S"})
	
	aAdd(aSIX, {"TVH", "1", "TVH_FILIAL + TVH_CODFAM + TVH_TIPMOD", STR0042, STR0042, STR0042, "S", "S"})
	
	aAdd(aSIX, {"TVI", "1", "TVI_FILIAL + TVI_CODFAM + TVI_TIPMOD + TVI_SERVIC", STR0043, STR0043, STR0043, "S", "S"})
	
	aAdd(aSIX, {"TVJ", "1", "TVJ_FILIAL + TVJ_FOLHA"           , STR0625, STR0625, STR0625, "S", "S"})
	aAdd(aSIX, {"TVJ", "2", "TVJ_FILIAL + TVJ_POSTO + TVJ_LOJA", STR0626, STR0626, STR0626, "S", "S"})
	aAdd(aSIX, {"TVJ", "3", "TVJ_FILIAL + DTOS(TVJ_DTABAS)"    , STR0109, STR0109, STR0109, "S", "S"})
	
	aAdd(aSIX, {"TVP", "1", "TVP_FILIAL + TVP_FOLHA + TVP_CODBEM", STR0627, STR0627, STR0627, "S", "S"})
	
	aAdd(aSIX, {"TVZ", "1", "TVZ_FILIAL + TVZ_CODBEM + DTOS(TVZ_DTALT) + TVZ_HRALT + DTOS(TVZ_DTDES)", STR0892, STR0892, STR0892, "S", "N"})
	aAdd(aSIX, {"TVZ", "2", "TVZ_FILIAL + DTOS(TVZ_DTALT) + TVZ_HRALT + DTOS(TVZ_DTDES)"             , STR0893, STR0893, STR0893, "S", "N"})
	aAdd(aSIX, {"TVZ", "3", "TVZ_FILIAL + TVZ_CODUSU + TVZ_CODBEM + DTOS(TVZ_DTALT) + TVZ_HRALT"     , STR0894, STR0894, STR0894, "S", "N"})
	
	aAdd(aSIX, {"TTA", "4", "TTA_FILIAL + TTA_FOLHA + TTA_POSTO + TTA_LOJA", "Folha + Posto + Loja", "Folha + Posto + Loja", "Folha + Posto + Loja", "S", "S"})
	
	aAdd(aSIX, {"TTM", "1", "TTM_CODBEM + TTM_PLACA"             , STR0506, STR0506, STR0506, "S", "S"})
	aAdd(aSIX, {"TTM", "2", "TTM_PLACA"                          , STR0107, STR0107, STR0107, "S", "S"})
	aAdd(aSIX, {"TTM", "3", "TTM_EMPROP + TTM_FILPRO"            , STR0507, STR0507, STR0507, "S", "S"})
	aAdd(aSIX, {"TTM", "4", "TTM_FILIAL + TTM_CODBEM + TTM_PLACA", STR0506, STR0506, STR0506, "S", "S"})
	aAdd(aSIX, {"TTM", "5", "TTM_FILIAL + TTM_PLACA"             , STR0107, STR0107, STR0107, "S", "S"})
	
	aAdd(aSIX, {"TQ2", "3", "TQ2_FILIAL + TQ2_NUMME", STR0532, STR0532, STR0532, "S", "S"})
	aAdd(aSIX, {"TQ2", "4", "TQ2_FILIAL + TQ2_CODBEM + TQ2_STATUS + DTOS(TQ2_DATATR) + TQ2_HORATR", STR0533, STR0533, STR0533, "S", "S"})
	aAdd(aSIX, {"TQ2", "5", "TQ2_FILIAL + TQ2_CODBEM + TQ2_EMPDES + TQ2_FILDES + DTOS(TQ2_DATATR) + TQ2_HORATR", STR0534, STR0534, STR0534, "S", "S"})
	aAdd(aSIX, {"TQ2", "6", "TQ2_FILIAL + TQ2_EMPDES + TQ2_FILDES + DTOS(TQ2_DATATR) + TQ2_HORATR", STR0535, STR0535, STR0535, "S", "S"})
	aAdd(aSIX, {"TQ2", "7", "TQ2_FILIAL + TQ2_EMPORI + TQ2_FILORI + DTOS(TQ2_DATATR) + TQ2_HORATR", STR0536, STR0536, STR0536, "S", "S"})
	
	aAdd(aSIX, {"TVY", "1", "TVY_FILIAL + TVY_ID", "ID", "ID", "ID", "S", "N"})
	aAdd(aSIX, {"TVY", "2", "TVY_FILIAL + DTOS(TVY_DTPLAN) + DTOS(TVY_DTINIC) + TVY_CODFAM + TVY_TIPMOD",STR0886, STR0886, STR0886, "S", "S"})
	aAdd(aSIX, {"TVY", "3", "TVY_FILIAL + TVY_CODUSU + TVY_ID", STR0887, STR0887, STR0887, "S", "S"})
	aAdd(aSIX, {"TVY", "4", "TVY_FILIAL + TVY_CODFAM + TVY_TIPMOD + DTOS(TVY_DTPLAN) + DTOS(TVY_DTINIC)", STR0888, STR0888, STR0888, "S", "S"})
	aAdd(aSIX, {"TVY", "5", "TVY_FILIAL + TVY_TIPMOD + TVY_CODFAM + DTOS(TVY_DTPLAN) + DTOS(TVY_DTINIC)", STR0890, STR0890, STR0890, "S", "S"})
	aAdd(aSIX, {"TVY", "6", "TVY_FILIAL + DTOS(TVY_DTALT) + TVY_SEQUEN", STR0891, STR0891, STR0891, "S", "S"})
	
	aAdd(aSIX, {"TVX", "1", "TVX_FILIAL + TVX_ID + TVX_SEQUEN", "ID + Sequência", "ID + Sequência", "ID + Sequência", "S", "N"})

	//---------------------------------------------------------------------
	//Preparando aSX3Alter para alteração dos campos 
	//---------------------------------------------------------------------
	aAdd(aSx3Alter, {"ST9", "T9_SERIE", "X3_TAMANHO", 20}) 
	
	aAdd(aSx3Alter, {"TQF", "TQF_CODIGO", "X3_VALID"  , "Vazio() .Or. IIf(M->TQF_COMBOI $ '2', ExistCpo('SA2', M->TQF_CODIGO), .T.)"})
	aAdd(aSx3Alter, {"TQF", "TQF_LOJA"  , "X3_VALID"  , "ExistChav('TQF', M->TQF_CODIGO + M->TQF_LOJA)"})
	aAdd(aSx3Alter, {"TQF", "TQF_LOJA"  , "X3_VLDUSER", "Vazio() .Or. IIf(M->TQF_COMBOI $ '2', ExistCpo('SA2', M->TQF_CODIGO + M->TQF_LOJA), .T.)"})
	aAdd(aSx3Alter, {"TQF", "TQF_NREDUZ", "X3_VISUAL" , "A"})
	aAdd(aSx3Alter, {"TQF", "TQF_NREDUZ", "X3_WHEN"   , "M->TQF_COMBOI == '1'"})
	aAdd(aSx3Alter, {"TQF", "TQF_LOJA"  , "X3_WHEN"   , "M->TQF_COMBOI == '2'"})
	aAdd(aSx3Alter, {"TQF", "TQF_TIPPOS", "X3_WHEN"   , "M->TQF_COMBOI == '2'"})
	aAdd(aSx3Alter, {"TQF", "TQF_TIPPOS", "X3_RELACAO", "IIf( Inclui, '2', TQF->TQF_TIPPOS )"})
	aAdd(aSx3Alter, {"TQF", "TQF_CNPJ"  , "X3_USADO"  , X3_EMUSO_USADO})
	aAdd(aSx3Alter, {"TQF", "TQF_CNPJ"  , "X3_RESERV" , X3_USADO_RESERV})
	aAdd(aSx3Alter, {"TQF", "TQF_CNPJ"  , "X3_OBRIGAT", " "}) 	
	
	//Move o campo TQF_COMBOI para última ordem para que reordene utilizando a função NGSX3Order()
 	aAdd(aSx3Alter, {"TQF", "TQF_COMBOI", "X3_ORDEM"  , NGSX3ProxOrd( 'TQF' ) })
	
	aAdd(aSx3Alter, {"TQN", "TQN_CNPJ", "X3_USADO" , X3_EMUSO_USADO})
	aAdd(aSx3Alter, {"TQN", "TQN_CNPJ", "X3_RESERV", X3_USADO_RESERV})
	aAdd(aSx3Alter, {"TQN", "TQN_CNPJ", "X3_VALID" , "Vazio() .Or. (CGC(M->TQN_CNPJ) .And. MNA655BCNPJ())"})
	
	aAdd(aSx3Alter, {"TQ2", "TQ2_CODBEM", "X3_VALID"  , "ExistCpo('ST9', M->TQ2_CODBEM) .And. MNT693BEM()"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_CODBEM", "X3_TRIGGER", "S"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_NOMBEM", "X3_INIBRW" , "NGSEEK('ST9', TQ2->TQ2_CODBEM, 1, 'T9_NOME')"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_NOMBEM", "X3_RELACAO", "IIf(!inclui, NGSEEK('ST9', M->TQ2_CODBEM, 1, 'T9_NOME'), '')"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_DATATR", "X3_VALID"  , "MNT693DAT()"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_DATATR", "X3_DESCRIC", STR0989 })
	aAdd(aSx3Alter, {"TQ2", "TQ2_HORATR", "X3_VALID"  , "NGVALHORA(M->TQ2_HORATR, .T.) .And. !(M->TQ2_DATATR == dDataBase .And. M->TQ2_HORATR > Substr(Time(), 1, 5))"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_HORATR", "X3_DESCRIC", STR0990 })
	aAdd(aSx3Alter, {"TQ2", "TQ2_POSCON", "X3_VALID"  , "Positivo() .And. CHKPOSLIM(M->TQ2_CODBEM, M->TQ2_POSCON, 1)"})	
	aAdd(aSx3Alter, {"TQ2", "TQ2_POSCON", "X3_WHEN"   , "TIPOACOM"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_POSCON", "X3_PICTURE", "@E 999, 999, 999"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_POSCON", "X3_DESCRIC", STR0991 })
	
	aAdd(aSx3Alter, {"TQ2", "TQ2_POSCO2", "X3_VALID"  , "Positivo() .And. CHKPOSLIM(M->TQ2_CODBEM, M->TQ2_POSCO2, 2)"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_POSCO2", "X3_WHEN"   , "TIPOACOM2"})	
	aAdd(aSx3Alter, {"TQ2", "TQ2_POSCO2", "X3_PICTURE", "@E 999, 999, 999"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_POSCO2", "X3_DESCRIC", STR0992 })
	
	aAdd(aSx3Alter, {"TQ2", "TQ2_FILORI", "X3_TRIGGER", 'S'})
	aAdd(aSx3Alter, {"TQ2", "TQ2_FILORI", "X3_VALID"  , "ExistCpo('SM0', M->TQ2_EMPORI + M->TQ2_FILORI)"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_FILORI", "X3_WHEN"   , "MNT693WH()"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_FILORI", "X3_DESCRIC", STR0993 })
	
	aAdd(aSx3Alter, {"TQ2", "TQ2_CCORIG", "X3_TRIGGER", 'S'})
	aAdd(aSx3Alter, {"TQ2", "TQ2_CCORIG", "X3_F3"     , "CTT"}) 
	aAdd(aSx3Alter, {"TQ2", "TQ2_CCORIG", "X3_VALID"  , "ExistCpo('CTT', M->TQ2_CCORIG)"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_CCORIG", "X3_WHEN"   , ".F."})
	
	aAdd(aSx3Alter, {"TQ2", "TQ2_CTRAOR", "X3_F3"     , "SHB"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_CTRAOR", "X3_WHEN"   , "!Empty(M->TQ2_EMPORI)"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_CTRAOR", "X3_VALID"  , "ExistCpo('SHB', M->TQ2_CTRAOR)"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_CTRAOR", "X3_WHEN"   , ".F."})
	
	aAdd(aSx3Alter, {"TQ2", "TQ2_EMPDES", "X3_VALID"  , "MNT693DES()"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_FILDES", "X3_TRIGGER", 'S'})
	aAdd(aSx3Alter, {"TQ2", "TQ2_FILDES", "X3_VALID"  , "ExistCpo('SM0', M->TQ2_EMPDES + M->TQ2_FILDES)"})
	
	aAdd(aSx3Alter, {"TQ2", "TQ2_DEFIDE", "X3_DESCRIC", STR0994 })
	aAdd(aSx3Alter, {"TQ2", "TQ2_CCUSTO", "X3_F3"     , "CTT"}) 
	aAdd(aSx3Alter, {"TQ2", "TQ2_CCUSTO", "X3_VALID"  , "ExistCpo('CTT', M->TQ2_CCUSTO)"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_CCUSTO", "X3_WHEN"   , "!Empty(M->TQ2_EMPDES)"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_CCUSTO", "X3_TRIGGER", 'S'})
	aAdd(aSx3Alter, {"TQ2", "TQ2_CENTRA", "X3_VALID"  , "ExistCpo('SHB', M->TQ2_CENTRA) .And. CHKCENTRAB(M->TQ2_CENTRA, M->TQ2_CCUSTO)"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_CENTRA", "X3_WHEN"   , "!Empty(M->TQ2_EMPDES)"})
	aAdd(aSx3Alter, {"TQ2", "TQ2_CENTRA", "X3_F3"     , "SHBTQ2"})
	
	aAdd(aSx3Alter, {"TQ2", "TQ2_DESCC2", "X3_DESCRIC", STR0995 })
	aAdd(aSx3Alter, {"TQ2", "TQ2_DESCC1", "X3_DESCRIC", STR0996 })
	aAdd(aSx3Alter, {"TQ2", "TQ2_MOTTRA", "X3_DESCRIC", STR1000 })	
	//---------------------------------------------------------------------
	//Preparando aSX3 para criação de Campos
	//---------------------------------------------------------------------
	
	fUpdSX3Pad() //Tabelas padrões
	fUpdSX3PME() //PME
	fUpdSX3Loc() //Locação
	fUpdSX3Abs() //Abastecimento
	fUpdSX3MtR() //Material Rodante
	fUpdSX3Trs() //Transferência

	//---------------------------------------------------------------------
	//Preparando aSX6 para criação/alteração dos parâmetros
	//---------------------------------------------------------------------
	aAdd(aSX6, {"MV_NGDTINC", "C", STR0054, STR0054, STR0054, STR0055, STR0055, STR0055, STR0056, STR0056, STR0056, "", "", "", "S"})  
	aAdd(aSX6, {"MV_NGDTPLA", "N", STR0959, STR0766, ""     , ""     , ""     , ""     , "", "", "", "10", "10", "10", "S"})									
	aAdd(aSX6, {"MV_NGMNTCC", "C", STR0973, STR0973, STR0973, STR0974, STR0974, STR0974, "", "", "", "S" , "S" , "S" , "S"})
	
	//TODO Rever conteúdo dos parâmetros abaixo
	aAdd(aSX6, {"MV_NGMNTMM", "C", STR0057, STR0057, STR0057, STR0058, STR0058, STR0058, "", "", "", ""  , ""  , ""  , "S"})				
	aAdd(aSX6, {"MV_NGCONTC", "C", STR0975, STR0975, STR0975, STR0974, STR0974, STR0974, "", "", "", "S" , "S" , "S" , "S"})

	//---------------------------------------------------------------------
	//Preparando aSX7 para criação/alteração dos gatilhos
	//---------------------------------------------------------------------
	aAdd(aSX7, {'TQQ_CNPJ'  , "001", "TQF->TQF_CODIGO"            , "TQQ_POSTO" , "P", "S", "TQF", 2, 'xFilial("TQF") + M->TQQ_CNPJ', " ", "S"})
	aAdd(aSX7, {'TQQ_CNPJ'  , "002", "TQF->TQF_LOJA"              , "TQQ_LOJA"  , "P", "S", "TQF", 2, 'xFilial("TQF") + M->TQQ_CNPJ', " ", "S"})
		
	aAdd(aSX7, {"TQ2_CODBEM", "001", "ST9->T9_NOME"               , "TQ2_NOMBEM", "P", "S", "ST9", 1, 'xFilial("ST9") + M->TQ2_CODBEM', " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "002", "cEmpAnt"                    , "TQ2_EMPORI", "P", "N", ""   , 0, '', " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "003", "cFilAnt"                    , "TQ2_FILORI", "P", "N", ""   , 0, '', " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "006", "Space(Len(TQ2->TQ2_EMPDES))", "TQ2_EMPDES", "P", "N", ""   , 0, '', " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "007", "Space(Len(TQ2->TQ2_FILDES))", "TQ2_FILDES", "P", "N", ""   , 0, '', " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "008", "Space(Len(TQ2->TQ2_ORDEM))" , "TQ2_ORDEM" , "P", "N", ""   , 0, '', " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "009", "CToD('  /  /  ')"           , "TQ2_DATATR", "P", "N", ""   , 0, '', " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "010", "'  :  '"                    , "TQ2_HORATR", "P", "N", ""   , 0, '', " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "011", "TQR->TQR_DESMOD"            , "TQ2_DESMOD", "P", "S", "TQR", 1, 'xFilial("TQR") + NGSEEK("ST9", M->TQ2_CODBEM, 1, "T9_TIPMOD")', " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "012", "SM0->M0_NOME"               , "TQ2_DEFIOR", "P", "S", "SM0", 1, 'M->TQ2_EMPORI + M->TQ2_FILORI' , " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "013", "ST9->T9_CCUSTO"             , "TQ2_CCORIG", "P", "S", "ST9", 1, 'xFilial("ST9") + M->TQ2_CODBEM', " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "014", "CTT->CTT_DESC01"            , "TQ2_DESCC2", "P", "S", "CTT", 1, 'xFilial("CTT") + NGSEEK("ST9", M->TQ2_CODBEM, 1, "T9_CCUSTO")', " ", "S"})
	aAdd(aSX7, {"TQ2_CODBEM", "015", "ST9->T9_CENTRAB"            , "TQ2_CTRAOR", "P", "S", "ST9", 1, 'xFilial("ST9") + M->TQ2_CODBEM', " ", "S"})
	aAdd(aSX7, {"TQ2_EMPDES", "001", "Space(Len(TQ2->TQ2_CCUSTO))", "TQ2_CCUSTO", "P", "N", ""   , 0, '', " ", "S"})
	aAdd(aSX7, {"TQ2_EMPDES", "002", "Space(Len(TQ2->TQ2_CENTRA))", "TQ2_CENTRA", "P", "N", ""   , 0, '', " ", "S"})	
	aAdd(aSX7, {"TQ2_EMPDES", "003", "SM0->M0_NOME"               , "TQ2_DEFIDE", "P", "S", "SM0", 1, 'M->TQ2_EMPDES + M->TQ2_FILDES', " ", "S"})
	aAdd(aSX7, {"TQ2_CAUSA" , "001", "ST8->T8_NOME"               , "TQ2_DESCAU", "P", "S", "ST8", 1, 'xFilial("ST8") + M->TQ2_CAUSA + "C"', " ", "S"})
	aAdd(aSX7, {"TQ2_FILDES", "001", "SM0->M0_NOME"               , "TQ2_DEFIDE", "P", "S", "SM0", 1, 'M->TQ2_EMPDES + M->TQ2_FILDES', " ", "S"})

	aAdd(aSX7, {"TVB_CODBEM", "001", "ST9->T9_NOME"   , "TVB_NOME"  , "P", "S", "ST9", 1, 'xFilial("ST9") + M->TVB_CODBEM', " ", "S"})
	aAdd(aSX7, {"TVB_MOTIVO", "001", "TVC->TVC_DESMOT", "TVB_DESMOT", "P", "S", "TVC", 1, 'xFilial("TVC") + M->TVB_MOTIVO', " ", "S"})

	aAdd(aSX7, {"TVY_CODFAM", "001", "ST6->T6_NOME"   , "TVY_DESFAM", "P", "S", "ST6", 1, "xFilial('ST6') + M->TVY_CODFAM", " ", "S"})
	aAdd(aSX7, {"TVY_TIPMOD", "001", "TQR->TQR_DESMOD", "TVY_DESMOD", "P", "S", "TQR", 1, "xFilial('TQR') + M->TVY_TIPMOD", " ", "S"})

	//---------------------------------------------------------------------
	//Preparando aSX9 para criação/alteração dos relacionamentos
	//---------------------------------------------------------------------
	// aSX9 -> { DOM  | ID | CDOM |    EXPDOM   |   EXPCDOM   | PROP | LIGDOM | LIGCDOM | CONDSQL | USEFIL | ENABLE
	aAdd(aSX9, {"AF8" , "" , "TQB", "AF8_PROJET", "TQB_INTPRJ", "S"  ,  "1"   ,  "N"    ,   ""    ,   "S"  ,  "S"   })    
	aAdd(aSX9, {"TVC" , "" , "TVB", "TVC_MOTIVO", "TVB_MOTIVO", "S"  ,  "1"   ,  "N"    ,   ""    ,   "S"  ,  "S"   })

	//---------------------------------------------------------------------
	//Preparando aSXB para criação/alteração das consultas padrões 
	//---------------------------------------------------------------------
	aAdd(aSXB, {"TQR", "2", "02", "02", STR0045, STR0045, STR0045, " " })
	aAdd(aSXB, {"TQR", "2", "02", "03", STR0019, STR0019, STR0019, " " })
	aAdd(aSXB, {"TQR", "4", "02", "01", STR0046, STR0046, STR0046, "TQR_TIPMOD" })
	aAdd(aSXB, {"TQR", "4", "02", "02", STR0045, STR0045, STR0045, "TQR_DESMOD" })
	aAdd(aSXB, {"TQR", "4", "02", "03", STR0047, STR0047, STR0047, "NGSEEK('ST7', TQR->TQR_FABRIC, 1, 'T7_NOME')" })
	aAdd(aSXB, {"TQR", "4", "03", "01", STR0019, STR0019, STR0019, "TQR->TQR_FABRIC" })
	aAdd(aSXB, {"TQR", "4", "03", "02", STR0047, STR0047, STR0047, "NGSEEK('ST7', TQR->TQR_FABRIC, 1, 'T7_NOME')" })
	aAdd(aSXB, {"TQR", "4", "03", "03", STR0046, STR0046, STR0046, "TQR_TIPMOD" })
	aAdd(aSXB, {"TQR", "4", "03", "04", STR0045, STR0045, STR0045, "TQR_DESMOD" })
	
	aAdd(aSXB, {"ST9CC", "1", "01", "DB", STR0048, STR0048, STR0048, "ST9" })
	aAdd(aSXB, {"ST9CC", "2", "01", "01", STR0049, STR0049, STR0049, "" })
	aAdd(aSXB, {"ST9CC", "2", "02", "05", STR0047, STR0047, STR0047, "" })
	aAdd(aSXB, {"ST9CC", "2", "03", "04", STR0050, STR0050, STR0050, "" })
	aAdd(aSXB, {"ST9CC", "3", "01", "01", STR0051, STR0051, STR0051, "#MNTA080(, .T.)#MNTA080(, , RECNO(), 1)" })
	aAdd(aSXB, {"ST9CC", "4", "01", "01", STR0049, STR0049, STR0049, "T9_CODBEM" })
	aAdd(aSXB, {"ST9CC", "4", "01", "02", STR0047, STR0047, STR0047, "T9_NOME" })
	aAdd(aSXB, {"ST9CC", "4", "02", "01", STR0049, STR0049, STR0049, "T9_CODBEM" })
	aAdd(aSXB, {"ST9CC", "4", "02", "02", STR0047, STR0047, STR0047, "T9_NOME" })
	aAdd(aSXB, {"ST9CC", "4", "02", "03", STR0050, STR0050, STR0050, "T9_CODFAMI" })
	aAdd(aSXB, {"ST9CC", "4", "03", "02", STR0047, STR0047, STR0047, "T9_NOME" })
	aAdd(aSXB, {"ST9CC", "4", "03", "03", STR0052, STR0052, STR0052, "T9_CODFAMI" })
	aAdd(aSXB, {"ST9CC", "5", "01", ""  , ""     , ""     , ""     , "ST9->T9_CODBEM" })
	aAdd(aSXB, {"ST9CC", "6", "01", ""  , ""     , ""     , ""     , "ST9->T9_TEMCONT == 'S'" })
	
	aAdd(aSXB, {"TVC", "1", "01", "DB", STR0053, STR0053, STR0053, "TVC" })
	aAdd(aSXB, {"TVC", "2", "01", "01", STR0036, STR0036, STR0036, " " })
	aAdd(aSXB, {"TVC", "4", "01", "01", STR0036, STR0036, STR0036, "TVC_MOTIVO" })
	aAdd(aSXB, {"TVC", "4", "01", "02", STR0045, STR0045, STR0045, "TVC_DESMOT" })
	aAdd(aSXB, {"TVC", "5", "01", ""  , ""     , ""     , ""     , "TVC->TVC_MOTIVO" })

	aAdd(aSXB, { "TVJ", "1", "01", "DB", STR0982, STR0982, STR0982, "TVJ"						})
	aAdd(aSXB, { "TVJ", "2", "01", "01", STR0983, STR0983, STR0983, "" 						})
	aAdd(aSXB, { "TVJ", "2", "02", "02", STR0984, STR0984, STR0984, "" 						})
	aAdd(aSXB, { "TVJ", "4", "01", "01", STR0628, STR0628, STR0628, "TVJ_FILIAL" 				})
	aAdd(aSXB, { "TVJ", "4", "01", "02", STR0625, STR0625, STR0625, "TVJ_FOLHA"  				})
	aAdd(aSXB, { "TVJ", "4", "01", "03", STR0671, STR0671, STR0671, "TVJ_POSTO"				})
	aAdd(aSXB, { "TVJ", "4", "01", "04", STR0097, STR0097, STR0097, "TVJ_LOJA"					})
	aAdd(aSXB, { "TVJ", "4", "02", "01", STR0671, STR0671, STR0671, "TVJ_POSTO"				})
	aAdd(aSXB, { "TVJ", "4", "02", "02", STR0097, STR0097, STR0097, "TVJ_LOJA"					})
	aAdd(aSXB, { "TVJ", "4", "02", "03", STR0625, STR0625, STR0625, "TVJ_FOLHA"				})
	aAdd(aSXB, { "TVJ", "4", "02", "04", STR0628, STR0628, STR0628, "TVJ_FILIAL"				})
	aAdd(aSXB, { "TVJ", "5", "01", ""  , ""     , ""     , ""     , "TVJ->TVJ_FOLHA"			})
	aAdd(aSXB, { "TVJ", "6", "01", ""  , ""     , ""     , ""     , "TVJ->TVJ_STATUS == '1'"	})
	
	aAdd(aSXB, {"NGTQF", "1", "01", "DB", STR0738, STR0738, STR0738, "TQF"})
	aAdd(aSXB, {"NGTQF", "2", "01", "02", STR0739, STR0739, STR0739, ""})
	aAdd(aSXB, {"NGTQF", "2", "02", "01", STR0740, STR0740, STR0740, ""})
	aAdd(aSXB, {"NGTQF", "4", "01", "01", STR0671, STR0671, STR0671, "TQF_CODIGO"})
	aAdd(aSXB, {"NGTQF", "4", "01", "02", STR0097, STR0097, STR0097, "TQF_LOJA"})
	aAdd(aSXB, {"NGTQF", "4", "01", "03", STR0686, STR0686, STR0686, "TQF_NREDUZ"})
	aAdd(aSXB, {"NGTQF", "4", "01", "03", STR0739, STR0739, STR0739, "TQF_CNPJ"})
	aAdd(aSXB, {"NGTQF", "5", "01", ""  , ""     , ""     , ""     , "TQF->TQF_CNPJ"})
	aAdd(aSXB, {"NGTQF", "6", "01", ""  , ""     , ""     , ""     , "TQF->TQF_TIPPOS == '2'"})								
	
	aAdd(aSXB, {"TTMFIV", "1", "01", "DB", STR0520, STR0520, STR0520, "TTM"})
	aAdd(aSXB, {"TTMFIV", "2", "01", "04", STR0506, STR0506, STR0506, ""})
	aAdd(aSXB, {"TTMFIV", "4", "01", "01", STR0508, STR0508, STR0508, "TTM_CODBEM"})
	aAdd(aSXB, {"TTMFIV", "4", "01", "02", STR0107, STR0107, STR0107, "TTM_PLACA"})
	aAdd(aSXB, {"TTMFIV", "4", "01", "03", STR0045, STR0045, STR0045, "NGSeek('ST9', TTM->TTM_CODBEM, 1, 'ST9->T9_NOME', TTM->TTM_FILPRO, TTM->TTM_EMPROP)"})
	aAdd(aSXB, {"TTMFIV", "5", "01", ""  , ""     , ""     , ""     , "TTM->TTM_CODBEM"})
	aAdd(aSXB, {"TTMFIV", "6", "01", ""  , ""     , ""     , ""     , "TTM->TTM_ALUGUE == '1'"})
	
	aAdd(aSXB, {"TTMPLA", "1", "01", "DB", STR0520, STR0520, STR0520, "TTM"})
	aAdd(aSXB, {"TTMPLA", "2", "01", "02", STR0107, STR0107, STR0107, ""})
	aAdd(aSXB, {"TTMPLA", "4", "01", "01", STR0107, STR0107, STR0107, "TTM_PLACA"})
	aAdd(aSXB, {"TTMPLA", "4", "01", "02", STR0508, STR0508, STR0508, "TTM_CODBEM"})
	aAdd(aSXB, {"TTMPLA", "4", "01", "03", STR0045, STR0045, STR0045, "NGSeek('ST9', TTM->TTM_CODBEM, 1, 'ST9->T9_NOME', TTM->TTM_FILPRO, TTM->TTM_EMPROP)"})
	aAdd(aSXB, {"TTMPLA", "5", "01", ""  , ""     , ""     , ""     , "TTM->TTM_PLACA"})
	aAdd(aSXB, {"TTMPLA", "6", "01", ""  , ""     , ""     , ""     , "!Empty(TTM->TTM_PLACA)"})
	
	aAdd(aSXB, {"EMPMUL", "1", "01", "DB", STR0522, STR0522, STR0522, "SM0"})
	aAdd(aSXB, {"EMPMUL", "2", "01", "01", STR0522, STR0522, STR0522, "  "})
	aAdd(aSXB, {"EMPMUL", "4", "01", "01", STR0105, STR0105, STR0105, "M0_CODIGO"})
	aAdd(aSXB, {"EMPMUL", "4", "01", "02", STR0523, STR0523, STR0523, "M0_CODFIL"})
	aAdd(aSXB, {"EMPMUL", "4", "01", "03", STR0098, STR0098, STR0098, "M0_FILIAL"})
	aAdd(aSXB, {"EMPMUL", "4", "01", "04", STR0521, STR0521, STR0521, "M0_CIDENT"})
	aAdd(aSXB, {"EMPMUL", "5", "01", " ", " "     , " "    , " "    , "MNTA945RET()"})
	aAdd(aSXB, {"EMPMUL", "6", "01", " ", " "     , " "    , " "    , "MNTA945FIL()"	})
	
	aAdd(aSXB, {"TTMCC", "1", "01", "DB" , STR0048, STR0048, STR0048, "TTM"})
	aAdd(aSXB, {"TTMCC", "2", "01", "04" , STR0506, STR0506, STR0506, ""})
	aAdd(aSXB, {"TTMCC", "4", "01", "01" , STR0508, STR0508, STR0508, "TTM_CODBEM"})
	aAdd(aSXB, {"TTMCC", "4", "01", "02" , STR0045, STR0045, STR0045, "NGSeek('ST9', TTM->TTM_CODBEM, 1, 'ST9->T9_NOME', TTM->TTM_FILPRO, TTM->TTM_EMPROP)"})
	aAdd(aSXB, {"TTMCC", "5", "01", ""   , ""     , ""     , ""     , "TTM->TTM_CODBEM"})
	aAdd(aSXB, {"TTMCC", "6", "01", "", "", "", "", "TTM->TTM_EMPROP >= SubStr(MV_PAR01, 1, 2) .And. " +;
													"TTM->TTM_EMPROP <= SubStr(MV_PAR02, 1, 2) .And. " +;
													"TTM->TTM_FILPRO >= SubStr(MV_PAR01, 3, " + cValToChar(nSizeFil) + ") .And. "+;
													"TTM->TTM_FILPRO <= SubStr(MV_PAR02, 3, " + cValToChar(nSizeFil) + ") .And. "+;
													"TTM->TTM_ALUGUE == '1'"})
	
	aAdd(aSXB, {'EMPTQ2', '1', '01', 'DB', STR0522, STR0522, STR0522, 'SM0'})
	aAdd(aSXB, {'EMPTQ2', '2', '01', '01', STR0522, STR0522, STR0522, ''})
	aAdd(aSXB, {'EMPTQ2', '4', '01', '01', STR0105, STR0105, STR0105, 'M0_CODIGO'})
	aAdd(aSXB, {'EMPTQ2', '4', '01', '02', STR0523, STR0523, STR0523, 'M0_CODFIL'})
	aAdd(aSXB, {'EMPTQ2', '4', '01', '03', STR0098, STR0098, STR0098, 'M0_FILIAL'})
	aAdd(aSXB, {'EMPTQ2', '4', '01', '04', STR0521, STR0521, STR0521, 'M0_CIDENT'})
	aAdd(aSXB, {'EMPTQ2', '5', '01', '  ', ''     , ''     , ''     , 'SM0->M0_CODIGO'})
	aAdd(aSXB, {'EMPTQ2', '5', '02', '  ', ''     , ''     , ''     , 'SM0->M0_CODFIL'})	
	
	aAdd(aSXB, { "NGEMFI", "1", "01", "DB", "Empresa/Filial"  , "Empresa/Sucursal", "Company/Branch", "SM0"								} )
	aAdd(aSXB, { "NGEMFI", "2", "01", "01", "Empresa/Filial"  , "Empresa/Sucursal", "Company/Branch", ""									} )
	aAdd(aSXB, { "NGEMFI", "4", "01", "01", "Empresa"         , "Empresa"         , "Company"       , "M0_CODIGO"						} )
	aAdd(aSXB, { "NGEMFI", "4", "01", "02", "Cod.Filial"      , "Cod.Sucursal"    , "Branch code"   , "M0_CODFIL"						} )
	aAdd(aSXB, { "NGEMFI", "4", "01", "03", "Filial	Sucursal", "Branch"          , ""              , "M0_FILIAL"						} )
	aAdd(aSXB, { "NGEMFI", "4", "01", "04", "Municipio"       , "Municipio"       , "City"          , "M0_CIDENT"						} )
	aAdd(aSXB, { "NGEMFI", "5", "01", ""  , ""		         , ""		        	 ,""               , "SM0->M0_CODIGO+SM0->M0_CODFIL"	} )
	
	aAdd(aSXB, {'SHBTQ2', '1', '01', 'DB', STR0591, STR0591, STR0591, 'SHB'})
	aAdd(aSXB, {'SHBTQ2', '2', '01', '01', STR0592, STR0592, STR0592, ''})
	aAdd(aSXB, {'SHBTQ2', '2', '02', '02', STR0593, STR0593, STR0593, ''})
	aAdd(aSXB, {'SHBTQ2', '3', '01', '01', STR0051, STR0051, STR0051, '01'})
	aAdd(aSXB, {'SHBTQ2', '4', '01', '01', STR0592, STR0592, STR0592, 'HB_COD'})
	aAdd(aSXB, {'SHBTQ2', '4', '01', '02', STR0047, STR0047, STR0047, 'HB_NOME'})
	aAdd(aSXB, {'SHBTQ2', '4', '01', '03', STR0594, STR0594, STR0594, 'HB_CC'})
	aAdd(aSXB, {'SHBTQ2', '4', '02', '01', STR0592, STR0592, STR0592, 'HB_COD'})
	aAdd(aSXB, {'SHBTQ2', '4', '02', '02', STR0047, STR0047, STR0047, 'HB_NOME'})
	aAdd(aSXB, {'SHBTQ2', '4', '02', '03', STR0594, STR0594, STR0594, 'HB_CC'})
	aAdd(aSXB, {'SHBTQ2', '5', '01', '  ', ''     , ''     , ''     , 'SHB->HB_COD'})
	aAdd(aSXB, {'SHBTQ2', '6', '01', '  ', ''     , ''     , ''     , 'SHB->HB_CC == M->TQ2_CCUSTO'})
	
	//---------------------------------------------------------------------
	//Helps dos campos
	//---------------------------------------------------------------------
	
	aAdd(aHelp, {"T9_TPCONTA", STR0985, Nil,Nil})// "Informação do tipo de contador utilizadopelo Bem. Somente será aceito informaçãoneste campo quando T9_TEMCONT= "S". Ex: Odometro, horimetro, etc. Para bens do Contrução Civil deverá ser 'Horímetro'"
	aAdd(aHelp, {"T9_POSCONT", STR0986, Nil,Nil})	// "Posição do contador na ultima verificação. Este campo esta relacionadocom a data do último acompanhamento. Esta posição ocorreu naquela data. Para bens do Contrução Civil será referente à 'Horas Trabalhadas'"
	aAdd(aHelp, {"T9_VALODES", STR0980, Nil,Nil}) // "Valor de controle de vida útil. Indica o limite que estabelece a vida útil do bem. Para bens implicados em Projeções e Cálculos de Locação é necessário que seja definido em horas. Ex: 12.000 Horas"
	aAdd(aHelp, {"T9_UNIDDES", STR0981, Nil,Nil}) //"Unidade de medida de controle de vida útil do bem. Essa informação é associada a informação do campo Valor Vida (T9_VALODES).Para bens implicados em Projeções e Cálculos de Locação é necessário que seja definido em horas. Ex: 12.000 Horas"
		

	aAdd(aHelp, {"T9_LUBRIFI", STR0445, Nil, Nil}) //"Habilita a aplicação de produtos ao bem durante abastecimento nas rotinas Controle de Abastecimento(MNTA681) e Abastecimento em Lote(MNTA656)."
	aAdd(aHelp, {"T9_ALUGUEL", STR0446, Nil, Nil}) //"Bem participará ou não da projeção e cálculo de custos do Bem."
	aAdd(aHelp, {"T9_PERMANU", STR0447, Nil, Nil}) //"Percentual para manutenção, para a projeção e cálculo de custos do Bem."
	aAdd(aHelp, {"T9_SEGLICE", STR0448, Nil, Nil}) //"Seguro licenciamento. Percentual a ser aplicado no valor da aquisição,  para a projeção e cálculo de custos do Bem."
	aAdd(aHelp, {"T9_VALPRES", STR0449, Nil, Nil}) //"Valor presente."     
	aAdd(aHelp, {"T9_DTDESMO", STR0937, Nil, Nil}) //"Data Prevista de Desmobilazação do Bem."
	
	aAdd(aHelp, {"T6_BASHMIN", STR0443, Nil, Nil}) //"Quantidade de horas mínima trabalhadas no mês.."
	aAdd(aHelp, {"T6_PERESID", STR0444, Nil, Nil}) //"Percentual residual.Este percentual será calculado sobre o valor de compra. Residual é o valor restante ao final da vida útil.Exemplo: veículos= 12% e máquinas pesadas 24%" 
	
	aAdd(aHelp, {"TQR_CPPROD", "Capacidade produtiva para o Modelo de Bem.", Nil, Nil})
	aAdd(aHelp, {"TQR_UNPROD", "Unidade de Medida da Capacidade Produtiva do Bem.", Nil, Nil})
	aAdd(aHelp, {"TQR_VALALU", "Valor de aluguel aplicado ao modelo."})
	
	aAdd(aHelp, {"TVY_FILIAL", STR0839, Nil, Nil}) //"Filial do Sistema."
	aAdd(aHelp, {"TVY_ID"    , STR0940, Nil, Nil}) //"Código Identificador do Planejemento."
	aAdd(aHelp, {"TVY_DESCRI", STR0941, Nil, Nil}) //"Descrição do Planejemento."
	aAdd(aHelp, {"TVY_CODFAM", STR0942, Nil, Nil}) //"Código da Família de Bens."
	aAdd(aHelp, {"TVY_DESFAM", STR0943, Nil, Nil}) //"Nome/Descrição da Família de Bens."
	aAdd(aHelp, {"TVY_TIPMOD", STR0944, Nil, Nil}) //"Código do Tipo do Modelo."
	aAdd(aHelp, {"TVY_DESMOD", STR0945, Nil, Nil}) //"Nome/Descrição do Tipo do Modelo."
	aAdd(aHelp, {"TVY_DTPLAN", STR0946, Nil, Nil}) //"Data de inclusão do Planejamento."
	aAdd(aHelp, {"TVY_DTINIC", STR0947, Nil, Nil}) //"Data de Início do Planejamento."
	aAdd(aHelp, {"TVY_DTFIM" , STR0948, Nil, Nil}) //"Data de Término do Planejamento."
	aAdd(aHelp, {"TVY_QUANT" , STR0949, Nil, Nil}) //"Quantidade de Bens Previstos no Planejamento."
	aAdd(aHelp, {"TVY_CODUSU", STR0950, Nil, Nil}) //"Código do Responsável pelo Planejamento."
	aAdd(aHelp, {"TVY_NOMUSU", STR0951, Nil, Nil}) //"Nome do Responsável pelo Planejamento."
	aAdd(aHelp, {"TVY_SEQUEN", STR0952, Nil, Nil}) //"Sequencial de Alteração desde o Planejamento Original."
	aAdd(aHelp, {"TVY_DTALT" , STR0953, Nil, Nil}) //"Data da Última Alteração realizada no Planejamento."
	
	aAdd(aHelp, {"TVX_FILIAL", STR0839, Nil, Nil}) //"Filial do Sistema."
	aAdd(aHelp, {"TVX_ID"    , STR0940, Nil, Nil}) //"Código Identificador do Planejemento."
	aAdd(aHelp, {"TVX_SEQUEN", STR0952, Nil, Nil}) //"Sequencial de Alteração desde o Planejamento Original."
	aAdd(aHelp, {"TVX_DTINIC", STR0947, Nil, Nil}) //"Data de Início do Planejamento."
	aAdd(aHelp, {"TVX_DTFIM" , STR0948, Nil, Nil}) //"Data de Término do Planejamento."
	aAdd(aHelp, {"TVX_QUANT" , STR0949, Nil, Nil}) //"Quantidade de Bens Previstos no Planejamento."
	aAdd(aHelp, {"TVX_MOTIVO", STR1001, Nil, Nil}) //"Motivo da alteração do planejamento." 
	aAdd(aHelp, {"TVX_CODMOT", STR1001, Nil, Nil}) //"Motivo da alteração do planejamento." 
	aAdd(aHelp, {"TVX_DTALT" , STR1002, Nil, Nil}) //"Data de Início do Planejamento."
	aAdd(aHelp, {"TVX_CODUSU", STR1003, Nil, Nil}) //"Código do responsável pela alteração do planejamento."
	aAdd(aHelp, {"TVX_NOMUSU", STR1004, Nil, Nil}) //"Nome do responsável pelo alteração do planejamento."
	
	aAdd(aHelp, {"TVZ_FILIAL", STR0099, Nil, Nil}) //"Filial do Sistema."
	aAdd(aHelp, {"TVZ_CODBEM", STR0301, Nil, Nil}) //"Código do Bem."
	aAdd(aHelp, {"TVZ_NOMBEM", STR0954, Nil, Nil}) //"Nome do Bem."
	aAdd(aHelp, {"TVZ_DTALT" , STR0955, Nil, Nil}) //"Data da alteração do Cadastro."
	aAdd(aHelp, {"TVZ_HRALT" , STR0956, Nil, Nil}) //"Hora da alteração do Cadastro."
	aAdd(aHelp, {"TVZ_DTDES" , STR0957, Nil, Nil}) //"Data de Desmobilização."
	aAdd(aHelp, {"TVZ_CODUSU", STR0958, Nil, Nil}) //"Código do Usuário da alteração."
	aAdd(aHelp, {"TVZ_NOMUSU", STR0889, Nil, Nil}) //"Nome do Usuário da alteração."
	
	aAdd(aHelp, {'TTM_FILIAL', STR0524}) //'Filial de cadastro.'
	aAdd(aHelp, {'TTM_CODBEM', STR0525}) //'Código do bem.'
	aAdd(aHelp, {'TTM_NOMBEM', STR0509 + "."}) //'Nome do bem'
	aAdd(aHelp, {'TTM_PLACA' , STR0527}) //'Placa do bem.'
	aAdd(aHelp, {'TTM_EMPROP', STR0528}) //'Empresa proprietária do bem.'
	aAdd(aHelp, {'TTM_FILPRO', STR0529}) //'Filial proprietária do bem.'
	aAdd(aHelp, {'TTM_CATBEM', STR0530}) //'Categoria do bem.'
	aAdd(aHelp, {'TTM_PROPRI', 'Propriedade do Bem'})
	
	aAdd(aHelp, {'TQ2_NUMME' , STR0597}) //'Número sequencial de Movimentação de Bens.'
	aAdd(aHelp, {'TQ2_EMPORI', STR0601}) //'Empresa em que o Bem está localizado.'
	aAdd(aHelp, {'TQ2_EMPDES', STR0603}) //'Empresa em que o Bem será transferido.'
	aAdd(aHelp, {'TQ2_NOTFIS', STR0609}) //'Número da Nota Fiscal de Saída.'
	aAdd(aHelp, {'TQ2_EMAIL1', STR0610}) //'E-mail do responsável pela Nota Fiscal.'
	aAdd(aHelp, {'TQ2_EMAIL2', STR0611}) //'E-mail do responsável pela confirmação da solicitação de transferência.'
	aAdd(aHelp, {'TQ2_STATUS', STR0612 + CRLF + ; //'Status da solicitação de transferência.'
					STR0613 + CRLF + STR0614 + CRLF + STR0615}) //'1=Pendente NF' ## '2=Pendente Confirmação' ## '3=Confirmado'
					
	aAdd(aHelp, {'TQ2_USERIN', STR0616}) //'Usuário do sistema que fez a inclusão da solicitação de transferência.'
	aAdd(aHelp, {'TQ2_USERAL', STR0617}) //'Usuário do sistema que fez a alteração da solicitação de transferência.'
	aAdd(aHelp, {'TQ2_USERCO', STR0618}) //'Usuário do sistema que confirmou a solicitação de transferência.'
	aAdd(aHelp, {'TQ2_ORDEM' , STR0619}) //'Ordem de serviço responsável pela tranferência do Bem.'
	aAdd(aHelp, {'TQ2_CAUSA' , STR0620}) //'Causa da tranferência do Bem.'
	aAdd(aHelp, {'TQ2_SERIE' , "Serie da Nota Fiscal"}) //'E-mail do responsável pela Nota Fiscal.'
	aAdd(aHelp, {"TVB_FILIAL", STR0099}) //"Filial do sistema"
	aAdd(aHelp, {"TVB_CODBEM", "Código do Bem que teve suspensão de aluguel."})
	aAdd(aHelp, {"TVB_NOME"  , "Nome do Bem que teve suspensão de aluguel."})
	aAdd(aHelp, {"TVB_MOTIVO", "Motivo da Suspensao do Aluguel."})
	aAdd(aHelp, {"TVB_DESMOT", "Descrição do Motivo da Suspensão do Aluguel."})
	aAdd(aHelp, {"TVB_DATINI", "Data Inicial da Suspensão do Aluguel."})
	aAdd(aHelp, {"TVB_DATFIM", "Data Final da Suspensão do Aluguel."})
	
	aAdd(aHelp, {"TVC_MOTIVO", STR0966, Nil, Nil}) //"Código do motivo de suspensão de aluguel."
	aAdd(aHelp, {"TVC_DESMOT", STR0967, Nil, Nil}) //"Descrição do motivo de suspensão de aluguel."
	
	aAdd(aHelp, {"TVA_FILIAL", STR0099, Nil, Nil}) //"Filial do Sistema"
	aAdd(aHelp, {"TVA_CODBEM", STR0301, Nil, Nil}) //"Código do bem"
	aAdd(aHelp, {"TVA_ANOREF", STR0303, Nil, Nil}) //"Ano Referente ao cálculo."
	aAdd(aHelp, {"TVA_MESREF", STR0305, Nil, Nil}) //"Mês Referente ao cálculo."
	aAdd(aHelp, {"TVA_VALAQU", "Valor da Aquisicao. Valor de compra obtido do campo T9_VALCPA  da tabela de cadastro de bem."})
	aAdd(aHelp, {"TVA_VIDUTI", "Vida Útil. Quantidade total de horas produtivas de um bem, obtido do campo T9_VALODES  da tabela de cadastro de bens."})
	aAdd(aHelp, {"TVA_DEPREM", "Vida Útil Remanescente. Quantidade de vida útil restante do bem. Cálculo: T9_VALODES – T9_CONTACU."})
	aAdd(aHelp, {"TVA_VALRES", "Valor Residual. Valor restante para o bem ao final de sua vida útil. Cálculo: (T9_VALCPA * T6_PERESID)/100."})
	aAdd(aHelp, {"TVA_VALPRE", "Valor presente. Cálculo: Para o primeiro mês (T9_VALPRES-((T9_VALPRES/TVL_DEPREM) * TVL_CONTAD)). Para os seguintes é utilizado o valor do mês anterior."})
	aAdd(aHelp, {"TVA_PARDEP", "Parcela da Depreciacao/Hora. Cálculo: (TVL_VALAQU - TVL_VALRES) / TVL_VIDUTI"})
	aAdd(aHelp, {"TVA_FUNMNT", "Fundo de Manutenção Preventiva. Cálculo: (T9_PERMAN /100) * T9_VALCPA"})
	aAdd(aHelp, {"TVA_TAXCUS", "Taxa Custo Capital. Cálculo: (TVA_VALPRE – TVA_VALRES) * (( 1 + (%custo de capital/100) ) elevado a potência de ( 1 / 12) – 1 )) / T6_BASHMIN"})
	aAdd(aHelp, {"TVA_CLEVAR", "CLE Variável. Cálculo: TVA_PARDEP + TVA_FUNMNT  + TVA_TAXCUS."})
	aAdd(aHelp, {"TVA_SEGLIC", "Seguro Licenciamento. Percentual aplicado no valor de aquisição. Cálculo: (T9_VALCPA * T9_SEGLICEN)/100 "})
	aAdd(aHelp, {"TVA_TAXADM", "Taxa Administrativa. Cálculo: (Percentual informado na tela de parâmetros/100) *((TVA_CLEVAR * T6_BASHMIN)+ TVA_SEGLIC)"})
	aAdd(aHelp, {"TVA_INDOCI", "Índice de Ociosidade. Cálculo: (((TVA_CLEVAR * T6_BASHMIN) + TVA_SEGLIC + TVA_TAXADM)* Percentual Índice de Ociosidade) "})
	aAdd(aHelp, {"TVA_CLEFIX", "Custo de Locação de Equipamento Fixo. Cálculo: TVA_SEGLIC + TVA_TAXADM + TVA_INDOCI"})
	aAdd(aHelp, {"TVA_CLETOT", "Custo de Locação de Equipamento Total. Cálculo: (TVA_CLEVAR  * TVA_BASHOR) + TVA_CLEFIX"})
	aAdd(aHelp, {"TVA_CLEHOR", "Custo de Locação de Equipamento por Hora. Cálculo: (TVA_CLETOT/ TVA_BASHOR)"})
	aAdd(aHelp, {"TVA_MPAR09", STR0477, Nil, Nil}) //"Parâmetro do Custo de Capital que foi utilizado no cálculo do registro em questão."
	aAdd(aHelp, {"TVA_MPAR10", STR0478, Nil, Nil}) //"Parâmetro da Taxa Administrativa que foi utilizado no cálculo do registro em questão."
	aAdd(aHelp, {"TVA_MPAR11", STR0479, Nil, Nil}) //"Parâmetro do Índice de Ociosidade que foi utilizado no cálculo do registro em questão."  
	
	aAdd(aHelp, {"TVJ_FILIAL", STR0099}) //"Filial do sistema"
	aAdd(aHelp, {"TVJ_FOLHA" , "Número da folha de abastecimento."})
	aAdd(aHelp, {"TVJ_OBRA"  , "Filial ou obra onde o bem está operando."})
	aAdd(aHelp, {"TVJ_POSTO" , "Bem utilizado como comboio."})
	aAdd(aHelp, {"TVJ_LOJA"  , "Loja referente ao comboio."})
	aAdd(aHelp, {"TVJ_DTABAS", "Data que ocorreu o abastecimento/lubrificação."})
	aAdd(aHelp, {"TVJ_CCUSTO", "Centro de Custo referente ao abastecimento."})
	aAdd(aHelp, {"TVJ_PROD01", "Produto 1 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_PROD02", "Produto 2 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_PROD03", "Produto 3 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_PROD04", "Produto 4 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_PROD05", "Produto 5 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_PROD06", "Produto 6 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_PROD07", "Produto 7 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_DESC01", "Descrição do produto 1 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_DESC02", "Descrição do produto 2 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_DESC03", "Descrição do produto 3 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_DESC04", "Descrição do produto 4 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_DESC05", "Descrição do produto 5 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_DESC06", "Descrição do produto 6 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_DESC07", "Descrição do produto 7 utilizado no abastecimento/lubrificação"})
	aAdd(aHelp, {"TVJ_USUARI", "Usuário responsável pelo abastecimento/lubrificação."})
	
	aAdd(aHelp, {"T6_PTAXA"  , "Taxa base de locação da família."})
	  
	aAdd(aHelp, {"T9_VALPROR", "Valor de compra. Valor utilizado para o cálculo de aluguel."})  
	aAdd(aHelp, {"T9_VALFAT" , "Valor utilizado para o cáclculo de aluguel."}) 
	aAdd(aHelp, {"T9_PROPRIE", "Bem é proprio ou de terceiro."})
	
	aAdd(aHelp, {"TV4_FILIAL", STR0099}) //"Filial do sistema"
	aAdd(aHelp, {"TV4_COMBOI", "Bem utilizado como comboio."})
	aAdd(aHelp, {"TV4_LOJA"  , "Loja referente ao comboio."})
	aAdd(aHelp, {"TV4_BOMBA" , "Bomba utilizada para o abastecimento."})
	aAdd(aHelp, {"TV4_TANQUE", "Tanque utilizado para o abastecimento."})
	
	aAdd(aHelp, {"TV5_FILIAL", STR0099}) //"Filial do sistema"
	aAdd(aHelp, {"TV5_CODBEM", STR0301}) //"Código do Bem"
	aAdd(aHelp, {"TV5_LARSAP", "Largura Sapatas", Nil, Nil})
	aAdd(aHelp, {"TV5_NUMSEC", "Número de Seções", Nil, Nil})
	aAdd(aHelp, {"TV5_TIPEST", "Indica o tipo da esteira: 1=Selada; 2=Selada e Lubrificada"})
	aAdd(aHelp, {"TV5_ELOESQ", STR0160, Nil, Nil}) //"Medida Elo Esquerdo"
	aAdd(aHelp, {"TV5_ELODIR", STR0162, Nil, Nil}) //"Medida Elo Direito"
	aAdd(aHelp, {"TV5_UMELO" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_NUMPEC", STR0166, Nil, Nil}) //"Número Peças"
	aAdd(aHelp, {"TV5_BUCESQ", STR0168, Nil, Nil}) //"Bucha Esquerda"
	aAdd(aHelp, {"TV5_BUCDIR", STR0170, Nil, Nil}) //"Bucha Direito"
	aAdd(aHelp, {"TV5_UMBUC" , STR0170, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_GIRADA", STR0171, Nil, Nil}) //"Giradas"
	aAdd(aHelp, {"TV5_SAPESQ", STR0173, Nil, Nil}) //"Sapata Esquerda"
	aAdd(aHelp, {"TV5_SAPDIR", STR0175, Nil, Nil}) //"Sapata Direita"
	aAdd(aHelp, {"TV5_UMSAP" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_GARSIM", STR0177, Nil, Nil}) //"Garra Simples"
	aAdd(aHelp, {"TV5_RDDESQ", STR0179, Nil, Nil}) //"Roda Guia Diant.Esquerda"
	aAdd(aHelp, {"TV5_RDDDIR", STR0181, Nil, Nil}) //"Roda Guia Diant.Direita"
	aAdd(aHelp, {"TV5_UMRDD" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_RDTESQ", STR0183, Nil, Nil}) //"Roda Guia Tras.Esquerda"
	aAdd(aHelp, {"TV5_RDTDIR", STR0185, Nil, Nil}) //"Roda Guia Tras.Direita"
	aAdd(aHelp, {"TV5_UMRDT" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_RS1ESQ", STR0187, Nil, Nil}) //"Roletes Superior 1 Esq."
	aAdd(aHelp, {"TV5_RS1DIR", STR0189, Nil, Nil}) //"Roletes Superior 1 Dir."
	aAdd(aHelp, {"TV5_UMRS1" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_RS2ESQ", STR0191, Nil, Nil}) //"Roletes Superior 2 Esq."
	aAdd(aHelp, {"TV5_RS2DIR", STR0193, Nil, Nil}) //"Roletes Superior 2 Dir."
	aAdd(aHelp, {"TV5_UMRS2" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_RE1ESQ", STR0195, Nil, Nil}) //"Roletes Esteira 1 Esq."
	aAdd(aHelp, {"TV5_RE1DIR", STR0197, Nil, Nil}) //"Roletes Esteira 1 Dir."
	aAdd(aHelp, {"TV5_UMRE1" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_FLARE1", STR0199, Nil, Nil}) //"Flange RE1"
	aAdd(aHelp, {"TV5_RE2ESQ", STR0202, Nil, Nil}) //"Roletes Esteira 2 Esq."
	aAdd(aHelp, {"TV5_RE2DIR", STR0204, Nil, Nil}) //"Roletes Esteira 2 Dir."
	aAdd(aHelp, {"TV5_UMRE2" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_FLARE2", STR0205, Nil, Nil}) //"Flange RE2"
	aAdd(aHelp, {"TV5_RE3ESQ", STR0207, Nil, Nil}) //"Roletes Esteira 3 Esq."
	aAdd(aHelp, {"TV5_RE3DIR", STR0209, Nil, Nil}) //"Roletes Esteira 3 Dir."
	aAdd(aHelp, {"TV5_UMRE3" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_FLARE3", STR0210, Nil, Nil}) //"Flange RE3"
	aAdd(aHelp, {"TV5_RE4ESQ", STR0212, Nil, Nil}) //"Roletes Esteira 4 Esq."
	aAdd(aHelp, {"TV5_RE4DIR", STR0214, Nil, Nil}) //"Roletes Esteira 4 Dir."
	aAdd(aHelp, {"TV5_UMRE4" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_FLARE4", STR0215, Nil, Nil}) //"Flange RE4"
	aAdd(aHelp, {"TV5_RE5ESQ", STR0217, Nil, Nil}) //"Roletes Esteira 5 Esq."
	aAdd(aHelp, {"TV5_RE5DIR", STR0219, Nil, Nil}) //"Roletes Esteira 5 Dir."
	aAdd(aHelp, {"TV5_UMRE5" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_FLARE5", STR0220, Nil, Nil}) //"Flange RE5"
	aAdd(aHelp, {"TV5_RE6ESQ", STR0222, Nil, Nil}) //"Roletes Esteira 6 Esq."
	aAdd(aHelp, {"TV5_RE6DIR", STR0224, Nil, Nil}) //"Roletes Esteira 6 Dir."
	aAdd(aHelp, {"TV5_UMRE6" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_FLARE6", STR0225, Nil, Nil}) //"Flange RE6"
	aAdd(aHelp, {"TV5_RE7ESQ", STR0227, Nil, Nil}) //"Roletes Esteira 7 Esq."
	aAdd(aHelp, {"TV5_RE7DIR", STR0229, Nil, Nil}) //"Roletes Esteira 7 Dir."
	aAdd(aHelp, {"TV5_UMRE7" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_FLARE7", STR0230, Nil, Nil}) //"Flange RE7"
	aAdd(aHelp, {"TV5_RE8ESQ", STR0232, Nil, Nil}) //"Roletes Esteira 8 Esq."
	aAdd(aHelp, {"TV5_RE8DIR", STR0234, Nil, Nil}) //"Roletes Esteira 8 Dir."
	aAdd(aHelp, {"TV5_UMRE8" , STR0164, Nil, Nil}) //"Unidade de Medida"
	aAdd(aHelp, {"TV5_FLARE8", STR0235, Nil, Nil}) //"Flange RE8"
	aAdd(aHelp, {"TV5_RDMESQ", STR0237, Nil, Nil}) //"Rodas Motrizes Esquerda"
	aAdd(aHelp, {"TV5_RDMDIR", STR0239, Nil, Nil}) //"Rodas Motrizes Direita"
	aAdd(aHelp, {"TV5_UMRDM" , STR0164, Nil, Nil}) //"Unidade de Medida"

	aAdd(aHelp, {"TVK_FILIAL", STR0099, Nil, Nil}) //"Filial do Sistema"
	aAdd(aHelp, {"TVK_CODBEM", STR0026, Nil, Nil}) //"Bem"
	aAdd(aHelp, {"TVK_SERVIC", STR0240, Nil, Nil}) //"Serviço"
	aAdd(aHelp, {"TVK_SEQREL", STR0241, Nil, Nil}) //"Sequencia"
	aAdd(aHelp, {"TVK_ELOPAV", STR0242, Nil, Nil}) //"% Aviso Elo"
	aAdd(aHelp, {"TVK_ELOPOS", STR0244, Nil, Nil}) //"%Desgaste Elo GeraOS"
	aAdd(aHelp, {"TVK_SERELO", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_BUCPAV", STR0246, Nil, Nil}) //"%Bucha Aviso"
	aAdd(aHelp, {"TVK_BUCPOS", STR0250, Nil, Nil}) //"%Bucha Gera O.S."
	aAdd(aHelp, {"TVK_SERBUC", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_SAPPAV", STR0252, Nil, Nil}) //"%Sapata Aviso"
	aAdd(aHelp, {"TVK_SAPPOS", STR0254, Nil, Nil}) //"%Sapata Gera O.S."
	aAdd(aHelp, {"TVK_SERSAP", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RDDPAV", STR0256, Nil, Nil}) //"Roda Guia Diant.Aviso"
	aAdd(aHelp, {"TVK_RDDPOS", STR0258, Nil, Nil}) //"Roda Guia Diant. O.S."
	aAdd(aHelp, {"TVK_SERRDD", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RDTPAV", STR0260, Nil, Nil}) //"Roda Guia Tras.Aviso"
	aAdd(aHelp, {"TVK_RDTPOS", STR0262, Nil, Nil}) //"Roda Guia Tras. O.S."
	aAdd(aHelp, {"TVK_SERRDT", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RS1PAV", STR0264, Nil, Nil}) //"Roletes Superior 1 %Aviso"
	aAdd(aHelp, {"TVK_RS1POS", STR0266, Nil, Nil}) //"Rol.Sup1 %OS"
	aAdd(aHelp, {"TVK_SERRS1", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RS2PAV", STR0267, Nil, Nil}) //"Rol.Sup2 %AV"
	aAdd(aHelp, {"TVK_RS2POS", STR0269, Nil, Nil}) //"Rol.Sup2 %OS"
	aAdd(aHelp, {"TVK_SERRS2", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RE1PAV", STR0271, Nil, Nil}) //"Roletes Esteira 1 % Aviso"
	aAdd(aHelp, {"TVK_RE1POS", STR0272, Nil, Nil}) //"Rol.Est1 %OS"
	aAdd(aHelp, {"TVK_SERRE1", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RE2PAV", STR0274, Nil, Nil}) //"Roletes Esteira 2 % Aviso"
	aAdd(aHelp, {"TVK_RE2POS", STR0275, Nil, Nil}) //"Rol.Est2 %OS"
	aAdd(aHelp, {"TVK_SERRE2", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RE3PAV", STR0277, Nil, Nil}) //"Roletes Esteira 3 % Aviso"
	aAdd(aHelp, {"TVK_RE3POS", STR0278, Nil, Nil}) //"Rol.Est3 %OS"
	aAdd(aHelp, {"TVK_SERRE3", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RE4PAV", STR0279, Nil, Nil}) //"Rol.Est4 %AV"
	aAdd(aHelp, {"TVK_RE4POS", STR0281, Nil, Nil}) //"Rol.Est4 %OS"
	aAdd(aHelp, {"TVK_SERRE4", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RE5PAV", STR0283, Nil, Nil}) //"Roletes Esteira 5 % Aviso"
	aAdd(aHelp, {"TVK_RE5POS", STR0284, Nil, Nil}) //"Rol.Est5 %OS"
	aAdd(aHelp, {"TVK_SERRE5", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RE6PAV", STR0286, Nil, Nil}) //"Roletes Esteira 6 % Aviso"
	aAdd(aHelp, {"TVK_RE6POS", STR0287, Nil, Nil}) //"Rol.Est6 %OS"
	aAdd(aHelp, {"TVK_SERRE6", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RE7PAV", STR0289, Nil, Nil}) //"Roletes Esteira 7 % Aviso"
	aAdd(aHelp, {"TVK_RE7POS", STR0290, Nil, Nil}) //"Rol.Est 7 %OS"
	aAdd(aHelp, {"TVK_SERRE7", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RE8PAV", STR0291, Nil, Nil}) //"Roletes Esteira 8 % Aviso"
	aAdd(aHelp, {"TVK_RE8POS", STR0293, Nil, Nil}) //"Rol.Est 8 %OS"
	aAdd(aHelp, {"TVK_SERRE8", STR0245, Nil, Nil}) //"Serviço O.S."
	aAdd(aHelp, {"TVK_RDMPAV", STR0295, Nil, Nil}) //"Rodas Motrizes Aviso"
	aAdd(aHelp, {"TVK_RDMPOS", STR0297, Nil, Nil}) //"Rodas Motrizes %O.S."
	aAdd(aHelp, {"TVK_SERRDM", STR0245, Nil, Nil}) //"Serviço O.S."

	aAdd(aHelp, {"TV9_FILIAL", STR0099, Nil, Nil}) //"Filial do Sistema"
	aAdd(aHelp, {"TV9_CODBEM", STR0026, Nil, Nil}) //"Bem"
	aAdd(aHelp, {"TV9_ORDEM" , STR0359, Nil, Nil}) //"Ordem de Serviço"
	aAdd(aHelp, {"TV9_PLANO" , STR0360, Nil, Nil}) //"Plano" 
	aAdd(aHelp, {"TV9_DTMED" , STR0362, Nil, Nil}) //"Data Medicao"
	aAdd(aHelp, {"TV9_ELOESQ", STR0160, Nil, Nil}) //"Medida Elo Esquerdo"
	aAdd(aHelp, {"TV9_ELODIR", STR0162, Nil, Nil}) //"Medida Elo Direito"
	aAdd(aHelp, {"TV9_ELOEDG", STR0363, Nil, Nil}) //"Desgaste Elo Esquerdo"
	aAdd(aHelp, {"TV9_ELODDG", STR0364, Nil, Nil}) //"Desgaste Elo Direito"
	aAdd(aHelp, {"TV9_MEDELO", STR0366, Nil, Nil}) //"Responsavel Medida"
	aAdd(aHelp, {"TV9_OBSELO", STR0368, Nil, Nil}) //"Observacao Elo"
	aAdd(aHelp, {"TV9_BUCESQ", STR0168, Nil, Nil}) //"Bucha Esquerda"
	aAdd(aHelp, {"TV9_BUCDIR", STR0170, Nil, Nil}) //"Bucha Direita"
	aAdd(aHelp, {"TV9_BUCEDG", STR0369, Nil, Nil}) //"Desgaste Bucha Esq."
	aAdd(aHelp, {"TV9_BUCDDG", STR0370, Nil, Nil}) //"Desgaste Bucha Dir."
	aAdd(aHelp, {"TV9_MEDBUC", STR0366, Nil, Nil}) //"Responsavel Medida"
	aAdd(aHelp, {"TV9_OBSBUC", STR0371, Nil, Nil}) //"Observacao Buchas"
	aAdd(aHelp, {"TV9_SAPESQ", STR0173, Nil, Nil}) //"Sapata Esquerda"
	aAdd(aHelp, {"TV9_SAPDIR", STR0175, Nil, Nil}) //"Sapata Direita"
	aAdd(aHelp, {"TV9_SAPEDG", STR0372, Nil, Nil}) //"Desgaste Sapata Esq."
	aAdd(aHelp, {"TV9_SAPDDG", STR0373, Nil, Nil}) //"Desgaste Sapata Dir."
	aAdd(aHelp, {"TV9_MEDSAP", STR0366, Nil, Nil}) //"Responsavel Medida"
	aAdd(aHelp, {"TV9_OBSSAP", STR0374, Nil, Nil}) //"Observacao Sapata"
	aAdd(aHelp, {"TV9_RDDESQ", STR0179, Nil, Nil}) //"Roda Guia Diant.Esquerda"
	aAdd(aHelp, {"TV9_RDDDIR", STR0181, Nil, Nil}) //"Roda Guia Diant.Direita"
	aAdd(aHelp, {"TV9_RDDEDG", STR0375, Nil, Nil}) //"Desgaste Roda Dian.Esq."
	aAdd(aHelp, {"TV9_RDDDDG", STR0376, Nil, Nil}) //"Desgaste Roda Dian.Dir."
	aAdd(aHelp, {"TV9_MEDRDD", STR0366, Nil, Nil}) //"Responsavel Medida"
	aAdd(aHelp, {"TV9_OBSRDD", STR0377, Nil, Nil}) //"Observacao RDD"
	aAdd(aHelp, {"TV9_RDTESQ", STR0183, Nil, Nil}) //"Roda Guia Tras.Esquerda"
	aAdd(aHelp, {"TV9_RDTDIR", STR0185, Nil, Nil}) //"Roda Guia Tras.Direita"
	aAdd(aHelp, {"TV9_RDTEDG", STR0378, Nil, Nil}) //"Desgaste Roda Tras.Esq."
	aAdd(aHelp, {"TV9_RDTDDG", STR0379, Nil, Nil}) //"Desgaste Roda Tras.Dir."
	aAdd(aHelp, {"TV9_MEDRDT", STR0366, Nil, Nil}) //"Responsavel Medida"
	aAdd(aHelp, {"TV9_OBSRDT", STR0380, Nil, Nil}) //"Observacao RDT"
	aAdd(aHelp, {"TV9_RS1ESQ", STR0380, Nil, Nil}) //"Roletes Superior 1 Esq."
	aAdd(aHelp, {"TV9_RS1DIR", STR0189, Nil, Nil}) //"Roletes Superior 1 Dir."
	aAdd(aHelp, {"TV9_RS1EDG", STR0381, Nil, Nil}) //"Desgaste Rol.Sup.1 Esq."				
	aAdd(aHelp, {"TV9_RS1DDG", STR0382, Nil, Nil}) //"Desgaste Rol.Sup.1 Dir."
	aAdd(aHelp, {"TV9_MEDRS1", STR0366, Nil, Nil}) //"Responsavel Medida"				
	aAdd(aHelp, {"TV9_OBSRS1", STR0383, Nil, Nil}) //"Observacao RS1"								
	aAdd(aHelp, {"TV9_RS2ESQ", STR0191, Nil, Nil}) //"Roletes Superior 2 Esq."											
	aAdd(aHelp, {"TV9_RS2DIR", STR0193, Nil, Nil}) //"Roletes Superior 2 Dir."												
	aAdd(aHelp, {"TV9_RS2EDG", STR0384, Nil, Nil}) //"Desgaste Rol.Sup.2 Esq."							
	aAdd(aHelp, {"TV9_RS2DDG", STR0385, Nil, Nil}) //"Desgaste Rol.Sup.2 Dir."							
	aAdd(aHelp, {"TV9_MEDRS2", STR0366, Nil, Nil}) //"Responsavel Medida"										
	aAdd(aHelp, {"TV9_OBSRS2", STR0386, Nil, Nil}) //"Observacao RS2"					
	aAdd(aHelp, {"TV9_RE1ESQ", STR0195, Nil, Nil}) //"Roletes Esteira 1 Esq."	
	aAdd(aHelp, {"TV9_RE1DIR", STR0197, Nil, Nil}) //"Roletes Esteira 1 Dir."			
	aAdd(aHelp, {"TV9_RE1EDG", STR0387, Nil, Nil}) //"Desgaste Rol.Est.1 Esq."					
	aAdd(aHelp, {"TV9_RE1DDG", STR0388, Nil, Nil}) //"Desgaste Rol.Est.1 Dir."							
	aAdd(aHelp, {"TV9_MEDRE1", STR0366, Nil, Nil}) //"Responsavel Medida"							
	aAdd(aHelp, {"TV9_OBSRE1", STR0389, Nil, Nil}) //	"Observacao RE1"		
	aAdd(aHelp, {"TV9_FLARE1", STR0199, Nil, Nil}) //"Flange RE1"
	aAdd(aHelp, {"TV9_RE2ESQ", STR0202, Nil, Nil}) //"Roletes Esteira 2 Esq."				
	aAdd(aHelp, {"TV9_RE2DIR", STR0204, Nil, Nil}) //"Roletes Esteira 2 Dir."
	aAdd(aHelp, {"TV9_RE2EDG", STR0390, Nil, Nil}) //	"Desgaste Rol.Est.2 Esq."	
	aAdd(aHelp, {"TV9_RE2DDG", STR0391, Nil, Nil}) //"Desgaste Rol.Est.2 Dir."
	aAdd(aHelp, {"TV9_MEDRE2", STR0366, Nil, Nil}) //"Responsavel Medida" 
	aAdd(aHelp, {"TV9_OBSRE2", STR0392, Nil, Nil}) //"Observacao RE2"		
	aAdd(aHelp, {"TV9_FLARE2", STR0205, Nil, Nil}) //"Flange RE2"
	aAdd(aHelp, {"TV9_RE3ESQ", STR0207, Nil, Nil}) //"Roletes Esteira 3 Esq."
	aAdd(aHelp, {"TV9_RE3DIR", STR0209, Nil, Nil}) //"Roletes Esteira 3 Dir."		
	aAdd(aHelp, {"TV9_RE3EDG", STR0393, Nil, Nil}) //"Desgaste Rol.Est.3 Esq."
	aAdd(aHelp, {"TV9_RE3DDG", STR0394, Nil, Nil}) //"Desgaste Rol.Est.3 Dir."
	aAdd(aHelp, {"TV9_MEDRE3", STR0366, Nil, Nil}) //"Responsavel Medida"		
	aAdd(aHelp, {"TV9_OBSRE3", STR0395, Nil, Nil}) //"Observacao RE3"
	aAdd(aHelp, {"TV9_FLARE3", STR0210, Nil, Nil}) //"Flange RE3"		
	aAdd(aHelp, {"TV9_RE4ESQ", STR0212, Nil, Nil}) //"Roletes Esteira 4 Esq."
	aAdd(aHelp, {"TV9_RE4DIR", STR0214, Nil, Nil}) //"Roletes Esteira 4 Dir."		
	aAdd(aHelp, {"TV9_RE4EDG", STR0396, Nil, Nil}) // "Desgaste Rol.Est.4 Esq."
	aAdd(aHelp, {"TV9_RE4DDG", STR0397, Nil, Nil}) //"Desgaste Rol.Est.4 Dir."
	aAdd(aHelp, {"TV9_MEDRE4", STR0366, Nil, Nil}) //"Responsavel Medida"
	aAdd(aHelp, {"TV9_OBSRE4", STR0398, Nil, Nil}) //"Observacao RE4"
	aAdd(aHelp, {"TV9_FLARE4", STR0215, Nil, Nil}) //"Flange RE4"			
	aAdd(aHelp, {"TV9_RE5ESQ", STR0217, Nil, Nil}) //"Roletes Esteira 5 Esq."			
	aAdd(aHelp, {"TV9_RE5DIR", STR0219, Nil, Nil}) //"Roletes Esteira 5 Dir."			                                
	aAdd(aHelp, {"TV9_RE5EDG", STR0399, Nil, Nil}) //"Desgaste Rol.Est.5 Esq."			                                
	aAdd(aHelp, {"TV9_RE5DDG", STR0400, Nil, Nil}) //"Desgaste Rol.Est.5 Dir."		
	aAdd(aHelp, {"TV9_MEDRE5", STR0366, Nil, Nil}) //"Responsavel Medida"				
	aAdd(aHelp, {"TV9_OBSRE5", STR0401, Nil, Nil}) //"Observacao RE5"								
	aAdd(aHelp, {"TV9_FLARE5", STR0220, Nil, Nil}) //"Flange RE5"												
	aAdd(aHelp, {"TV9_RE6ESQ", STR0222, Nil, Nil}) //"Roletes Esteira 6 Esq."																
	aAdd(aHelp, {"TV9_RE6DIR", STR0224, Nil, Nil}) //"Roletes Esteira 6 Dir."																			
	aAdd(aHelp, {"TV9_RE6EDG", STR0402, Nil, Nil}) //"Desgaste Rol.Est.6 Esq."			                                
	aAdd(aHelp, {"TV9_RE6DDG", STR0403, Nil, Nil}) //"Desgaste Rol.Est.6 Dir."                           
	aAdd(aHelp, {"TV9_MEDRE6", STR0366, Nil, Nil}) //"Responsavel Medida"		
	aAdd(aHelp, {"TV9_OBSRE6", STR0404, Nil, Nil}) //"Observacao RE6"				
	aAdd(aHelp, {"TV9_FLARE6", STR0225, Nil, Nil}) //"Flange RE6"								
	aAdd(aHelp, {"TV9_RE7ESQ", STR0227, Nil, Nil}) //"Roletes Esteira 7 Esq."												
	aAdd(aHelp, {"TV9_RE7DIR", STR0229, Nil, Nil}) //"Roletes Esteira 7 Dir."																
	aAdd(aHelp, {"TV9_RE7EDG", STR0405, Nil, Nil}) //"Desgaste Rol.Est.7 Esq."
	aAdd(aHelp, {"TV9_RE7DDG", STR0406, Nil, Nil}) //"Desgaste Rol.Est.7 Dir."		                                
	aAdd(aHelp, {"TV9_MEDRE7", STR0366, Nil, Nil}) //"Responsavel Medida"			                                
	aAdd(aHelp, {"TV9_OBSRE7", STR0407, Nil, Nil}) //"Observacao RE7"				
	aAdd(aHelp, {"TV9_FLARE7", STR0230, Nil, Nil}) //"Flange RE7"			                                
	aAdd(aHelp, {"TV9_RE8ESQ", STR0232, Nil, Nil}) //"Roletes Esteira 8 Esq."			                                
	aAdd(aHelp, {"TV9_RE8DIR", STR0234, Nil, Nil}) //"Roletes Esteira 8 Dir."				
	aAdd(aHelp, {"TV9_RE8EDG", STR0408, Nil, Nil}) //"Desgaste Rol.Est.8 Esq."			                                
	aAdd(aHelp, {"TV9_RE8DDG", STR0409, Nil, Nil}) //"Desgaste Rol.Est.8 Dir."			                                
	aAdd(aHelp, {"TV9_MEDRE8", STR0366, Nil, Nil}) //"Responsavel Medida"				
	aAdd(aHelp, {"TV9_OBSRE8", STR0410, Nil, Nil}) //"Observacao RE8"			                                
	aAdd(aHelp, {"TV9_FLARE8", STR0235, Nil, Nil}) //"Flange RE8"			                                
	aAdd(aHelp, {"TV9_RDMESQ", STR0237, Nil, Nil}) //"Rodas Motrizes Esquerda"				
	aAdd(aHelp, {"TV9_RDMDIR", STR0239, Nil, Nil}) //"Rodas Motrizes Direita"		                                
	aAdd(aHelp, {"TV9_RDMEDG", STR0411, Nil, Nil}) //"Desgaste Rodas Mot.Esq."				
	aAdd(aHelp, {"TV9_RDMDDG", STR0412, Nil, Nil}) //"Desgaste Rodas Mot.Dir."			                                
	aAdd(aHelp, {"TV9_MEDRDM", STR0366, Nil, Nil}) //"Responsavel Medida"				
	aAdd(aHelp, {"TV9_OBSRDM", STR0413, Nil, Nil}) //"Observacao RDM"			                                
	aAdd(aHelp, {"TV9_OBSCOM", STR0414, Nil, Nil}) //"Comentarios"				

	aAdd(aHelp, {"TVL_EMPRES", "Grupo da Empresa Consolidadora."})
	aAdd(aHelp, {"TVL_CODBEM", "Código do bem."})
	aAdd(aHelp, {"TVL_ANOREF", "Ano Referente ao cálculo."})
	aAdd(aHelp, {"TVL_MESREF", "Mês Referente ao cálculo."})
	aAdd(aHelp, {"TVL_EMPOPE", "Grupo da Empresa de Operacão. Onde o bem está operando, ou onde operou, obtido da tabela de histórico de movimentação do bem."})
	aAdd(aHelp, {"TVL_FILOPE", "Filial de Operacao. Onde o bem está operando, ou onde operou, obtido da tabela de histórico de movimentação do bem."})
	aAdd(aHelp, {"TVL_CCUSTO", "Centro de Custo Operacao. Onde o bem está operando, ou onde operou, obtido da tabela de histórico de movimentação do bem."})
	aAdd(aHelp, {"TVL_VALAQU", "Valor da Aquisicao. Valor de compra obtido do campo T9_VALCPA  da tabela de cadastro de bem."}) 
	aAdd(aHelp, {"TVL_VIDUTI", "Vida Útil. Quantidade total de horas produtivas de um bem, obtido do campo T9_VALODES  da tabela de cadastro de bens."})
	aAdd(aHelp, {"TVL_UNIDES", "Unid. Contr. Vida Útil. Unidade de medida de vida útil, obtido do campo T9_UNIDDES da tabela de cadastro de bens."})
	aAdd(aHelp, {"TVL_DEPREM", "Vida Útil Remanescente. Quantidade de vida útil restante do bem. Cálculo: T9_VALODES – T9_CONTACU."})
	aAdd(aHelp, {"TVL_VALPRE", "Valor presente. Cálculo: Para o primeiro mês (T9_VALPRES-((T9_VALPRES/TVL_DEPREM) * TVL_CONTAD)). Para os seguintes é utilizado o valor do mês anterior."})
	aAdd(aHelp, {"TVL_VALRES", "Valor Residual. Valor restante para o bem ao final de sua vida útil. Cálculo: (T9_VALCPA * T6_PERESID)/100."})
	aAdd(aHelp, {"TVL_PARDEP", "Parcela da Depreciacao/Hora. Cálculo: (TVL_VALAQU - TVL_VALRES) / TVL_VIDUTI"})
	aAdd(aHelp, {"TVL_FUNMNT", "Fundo de Manutenção Preventiva. Cálculo: (T9_PERMAN /100) * T9_VALCPA"})
	aAdd(aHelp, {"TVL_TAXCUS", "Taxa Custo Capital. Cálculo: (TVL_VALPRE – TVL_VALPRE) * (( 1 + (%custo de capital/100) ) elevado a potência de ( 1 / 12) – 1 )) / T6_BASHMIN"})
	aAdd(aHelp, {"TVL_CLEVAR", "CLE Variável. Cálculo: TVL_PARDEP + TVL_FUNMNT  + TVL_TAXCUS."})
	aAdd(aHelp, {"TVL_SEGLIC", "Seguro Licenciamento. Percentual aplicado no valor de aquisição. Cálculo: (T9_VALCPA * T9_SEGLICEN)/100 "})
	aAdd(aHelp, {"TVL_TAXADM", "Taxa Administrativa. Cálculo: (Percentual informado na tela de parâmetros/100) *((TVL_CLEVAR * T6_BASHMIN)+ TVL_SEGLIC)"})
	aAdd(aHelp, {"TVL_INDOCI", "Índice de Ociosidade. Cálculo: (((TVL_CLEVAR * T6_BASHMIN) + TVL_SEGLIC + TVL_TAXADM)* Percentual Índice de Ociosidade) "})
	aAdd(aHelp, {"TVL_CLEFIX", "Custo de Locação de Equipamento Fixo. Cálculo: TVL_SEGLIC + TVL_TAXADM + TVL_INDOCI"})
	aAdd(aHelp, {"TVL_BASHOR", "Base de Hora Minima proporcional aos dias alocados. Cálculo: (T6_BASHMIN / Dias_corridos_mes) * TVL_DIALOC"})
	aAdd(aHelp, {"TVL_CLETOT", "Custo de Locação de Equipamento Total. Cálculo: (TVL_CLEVAR  * TVL_BASHOR) + TVL_CLEFIX"})
	aAdd(aHelp, {"TVL_CLEHOR", "Custo de Locação de Equipamento por Hora. Cálculo: (TVL_CLETOT/ TVL_BASHOR)"})
	aAdd(aHelp, {"TVL_CLEHRE", "Custo de Locação de Equipamento por Horas Reais Trabalhadas. Cálculo: Para TVL_BASHOR > TVL_CONTAD é (TVL_BASHOR * CLE Hora) e se TVL_BASHOR < TVL_CONTAD é (TVL_CONTAD * CLE Hora) "})		
	aAdd(aHelp, {"TVL_INDCAL", "Indicador Cálculo Custo. Valor proporcional ao tempo alocado caso tenha transferência no mesmo mês."})
	aAdd(aHelp, {"TVL_DIALOC", "Dias Alocado na Obra, obtido através do histórico de movimentação do bem."})
	aAdd(aHelp, {"TVL_CONTAD", "Contador acumulado no período. Cálculo: Maior contador acumulado do período - Menor contador acumulado do período."})
	aAdd(aHelp, {"TVL_MOTIVO", "Motivo de alteração do indicador do cálculo do aluguel."})
	aAdd(aHelp, {"TVL_VALFAT", "Valor Faturado. Cálculo: (T9_VALFAT\ Número de dias do mês corrente)* Dias Locado. Este campo poderá ser alterado caso esteja dentro do período informado no parâmetro MV_NGDTINC"})         
	
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdFinish
Validações Finais

@author Julio Cesar Bertolucci
@since 14/02/2014
/*/
//---------------------------------------------------------------------
Static Function fUpdFinish()

	Local cQuery	  := ""
	Local cAliasTVY := ""
	
	//---------------------------------------------------------------------
	//Ordenação dos campos da rotina de transferência
	//---------------------------------------------------------------------

	NGSX3Order("TQ2_NUMME" , "TQ2", "TQ2_FILIAL")
	NGSX3Order("TQ2_STATUS", "TQ2", "TQ2_NUMME" )
	NGSX3Order("TQ2_CODBEM", "TQ2", "TQ2_STATUS")
	NGSX3Order("TQ2_NOMBEM", "TQ2", "TQ2_CODBEM")
	NGSX3Order("TQ2_DESMOD", "TQ2", "TQ2_NOMBEM")
	NGSX3Order("TQ2_DATATR", "TQ2", "TQ2_DESMOD")
	NGSX3Order("TQ2_HORATR", "TQ2", "TQ2_DATATR")
	NGSX3Order("TQ2_POSCON", "TQ2", "TQ2_HORATR")
	NGSX3Order("TQ2_POSCO2", "TQ2", "TQ2_POSCON")
	NGSX3Order("TQ2_EMPORI", "TQ2", "TQ2_POSCO2")
	NGSX3Order("TQ2_FILORI", "TQ2", "TQ2_EMPORI")
	NGSX3Order("TQ2_DEFIOR", "TQ2", "TQ2_FILORI")
	NGSX3Order("TQ2_EMPDES", "TQ2", "TQ2_DEFIOR")
	NGSX3Order("TQ2_FILDES", "TQ2", "TQ2_EMPDES")
	NGSX3Order("TQ2_DEFIDE", "TQ2", "TQ2_FILDES")
	NGSX3Order("TQ2_CCORIG", "TQ2", "TQ2_DEFIDE")
	NGSX3Order("TQ2_DESCC2", "TQ2", "TQ2_CCORIG")
	NGSX3Order("TQ2_CTRAOR", "TQ2", "TQ2_DESCC2")
	NGSX3Order("TQ2_CCUSTO", "TQ2", "TQ2_CTRAOR")
	NGSX3Order("TQ2_DESCC1", "TQ2", "TQ2_CCUSTO")
	NGSX3Order("TQ2_CENTRA", "TQ2", "TQ2_DESCC1")
	NGSX3Order("TQ2_ORDEM" , "TQ2", "TQ2_CENTRA")
	NGSX3Order("TQ2_CAUSA" , "TQ2", "TQ2_ORDEM" )
	NGSX3Order("TQ2_DESCAU", "TQ2", "TQ2_CAUSA" )
	NGSX3Order("TQ2_EMAIL1", "TQ2", "TQ2_DESCAU")
	NGSX3Order("TQ2_EMAIL2", "TQ2", "TQ2_EMAIL1")
	NGSX3Order("TQ2_NOTFIS", "TQ2", "TQ2_EMAIL2")
	NGSX3Order("TQ2_SERIE" , "TQ2", "TQ2_NOTFIS")
	NGSX3Order("TQ2_MOTTRA", "TQ2", "TQ2_SERIE" )
	NGSX3Order("TQ2_USERIN", "TQ2", "TQ2_MOTTRA")
	NGSX3Order("TQ2_USERAL", "TQ2", "TQ2_USERIN")
	NGSX3Order("TQ2_USERCO", "TQ2", "TQ2_USERAL")
	NGSX3Order("TQ2_DATAIN", "TQ2", "TQ2_USERCO")
	NGSX3Order("TQ2_HORAIN", "TQ2", "TQ2_DATAIN")
	NGSX3Order("TQ2_DATAAL", "TQ2", "TQ2_HORAIN")
	NGSX3Order("TQ2_HORAAL", "TQ2", "TQ2_DATAAL")
	NGSX3Order("TQ2_DATACO", "TQ2", "TQ2_HORAAL")
	NGSX3Order("TQ2_HORACO", "TQ2", "TQ2_DATACO")
	
	NGSX3Order("TQF_COMBOI", "TQF", "TQF_CODIGO",,.F.)
	
	//-----------------------------------------------
	//Ajuste dos campos repetidos da parte diária 
	//ERRADOS : TQR_CAPPRO e TQR_UNICAP
	//CORRETOS: TQR_CPPROD e TQR_UNPROD
	//-----------------------------------------------
	If NGCADICBASE("TQR_CAPPRO", "A", "TQR", .F.)
		
		cQuery := " UPDATE " + RetSQLName("TQR") 
		cQuery += " SET TQR_CPPROD = TQR_CAPPRO,"
		cQuery += "     TQR_UNPROD = TQR_UNICAP" 
		cQuery += " WHERE D_E_L_E_T_ <> '*'"
		cQuery += "   AND TQR_CPPROD = ''"
		cQuery += "   AND TQR_UNPROD = ''"
		
		TCSqlExec( cQuery )
		
		//deleta campos errados
		dbSelectArea("SX3")		
		dbSetOrder(2)

		If dbSeek("TQR_CAPPRO")
		
			SX3->( RecLock("SX3",.F.) )
			SX3->( dbDelete() )
			SX3->( MsUnLock() )
			
		EndIf
		
		If dbSeek("TQR_UNICAP")
			
			SX3->( RecLock("SX3",.F.) )
			SX3->( dbDelete() )
			SX3->( MsUnLock() )
			
		EndIf
		
	EndIf
	
	//---------------------------------------------------
	// Atribui valor padrão aos campos criados na ST9 
	// para os registros já existentes na base.
	//---------------------------------------------------
	If NGCADICBASE("T9_PROPRIE", "A", "ST9", .F.)
		cQuery := " UPDATE " + RetSQLName("ST9") 
		cQuery += " SET T9_PROPRIE = '1',"
		cQuery += " 	T9_LUBRIFI = '1'
		cQuery += " WHERE D_E_L_E_T_ <> '*'"
		cQuery += "   AND T9_PROPRIE = ''"
		cQuery += "   AND T9_LUBRIFI = ''"
		
		TCSqlExec( cQuery )
	EndIf
	
	If NGCADICBASE("TTA_ORIGEM", "A", "TTA", .F.)
	
		cQuery := " UPDATE " + RetSQLName("TTA")
		cQuery += " SET TTA_ORIGEM = 'MNTA681'"
		cQuery += "	 WHERE D_E_L_E_T_ <> '*'"
		cQuery += "		 AND TTA_FOLHA IN"
		cQuery += "		 ( SELECT STL.TL_NOTFIS"
		cQuery += "			 FROM " + RetSQLName('STL') + " STL"
		cQuery += "			 INNER JOIN " + RetSQLName('STJ') + " STJ ON" 
		cQuery += "					( STJ.TJ_FILIAL = STL.TL_FILIAL"
		cQuery += "						AND STJ.TJ_ORDEM = STL.TL_ORDEM"
		cQuery += "						AND STJ.TJ_PLANO = STL.TL_PLANO )"
		cQuery += "			 INNER JOIN " + RetSQLName('ST9') + " ST9 ON"  
		cQuery += "					( STJ.TJ_FILIAL = ST9.T9_FILIAL"
		cQuery += "						AND STJ.TJ_CODBEM = ST9.T9_CODBEM )"
		cQuery += "			 WHERE STJ.D_E_L_E_T_ <> '*'"
		cQuery += "				 AND STL.D_E_L_E_T_ <> '*'"
		cQuery += "				 AND ST9.D_E_L_E_T_ <> '*'"
		cQuery += "			 GROUP BY STL.TL_NOTFIS, STL.TL_HOINICI"
		cQuery += "			 HAVING COUNT(STL.TL_NOTFIS) > 1 )"
		
		TCSqlExec( cQuery )
		
		cQuery := " UPDATE " + RetSQLName("TTA")
		cQuery += " SET TTA_ORIGEM = 'MNTA656'"
		cQuery += "	WHERE D_E_L_E_T_ <> '*'"
		cQuery += "		AND TTA_ORIGEM = ''"
		
		TCSqlExec( cQuery )
	EndIf
	
	//Atualização dos campos - caso existentes - devido a atualização no PME 
	If FwAliasInDic('TVY')
		If NGCADICBASE("TVY_QUANTB", "A", "TVY", .F.)
		
			If AllTrim( NGSEEKDIC("SX3", "TVY_QUANTB", 2,"X3_USADO") ) <> X3_NAOUSADO_USADO
			
				NGAltConteu("SX3", "TVY_QUANTB", 2, "X3_USADO", X3_NAOUSADO_USADO)
				NGAltConteu("SX3", "TVY_DTINIB", 2, "X3_USADO", X3_NAOUSADO_USADO)
				NGAltConteu("SX3", "TVY_DTFIMB", 2, "X3_USADO", X3_NAOUSADO_USADO)
				NGAltConteu("SX3", "TVY_SEQUEN", 2, "X3_USADO", X3_NAOUSADO_USADO)
				NGAltConteu("SX3", "TVY_DTINIC", 2, "X3_USADO", X3_NAOUSADO_USADO)
				NGAltConteu("SX3", "TVY_DTFIM" , 2, "X3_USADO", X3_NAOUSADO_USADO)
				NGAltConteu("SX3", "TVY_QUANT" , 2, "X3_USADO", X3_NAOUSADO_USADO)
				NGAltConteu("SX3", "TVY_CODUSU", 2, "X3_USADO", X3_NAOUSADO_USADO)
				NGAltConteu("SX3", "TVY_NOMUSU", 2, "X3_USADO", X3_NAOUSADO_USADO)
				
				cAliasTVY := GetNextAlias()
			
				cQuery := " SELECT *" 
				cQuery += " FROM " + RetSqlName("TVY") + " TVY"
				cQuery += " WHERE TVY.D_E_L_E_T_  <> '*'"
		
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTVY, .F., .F.)
				
				While (cAliasTVY)->( !EoF() )
					
					RecLock('TVX', .T.)
					
					TVX->TVX_FILIAL	:= (cAliasTVY)->TVY_FILIAL
					TVX->TVX_ID		:= (cAliasTVY)->TVY_ID
					TVX->TVX_SEQUEN	:= '001'
					TVX->TVX_DTINIC	:= SToD( (cAliasTVY)->TVY_DTINIC )
					TVX->TVX_DTFIM	:= SToD( (cAliasTVY)->TVY_DTFIM  )
					TVX->TVX_QUANT	:= (cAliasTVY)->TVY_QUANT
					TVX->TVX_DTALT	:= SToD( (cAliasTVY)->TVY_DTALT )
					TVX->TVX_CODUSU	:= (cAliasTVY)->TVY_CODUSU
					
					TVX->( MsUnlock() )
					
					//---------------------------------------------------
					//Grava Memo NA TVX
					//---------------------------------------------------
					MSMM(,,, 'Inclusão do Registro.', 1,,, "TVX", "TVX_CODMOT")
					
					(cAliasTVY)->( dbSkip() )
				EndDo
				
				(cAliasTVY)->( dbCloseArea() )
			EndIf
		EndIf
	EndIf
	
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdSX3Loc
Realiza criação de campos referentes a parte de Locação.

@author Pedro Henrique Soares de Souza
@since 17/08/2015
/*/
//---------------------------------------------------------------------
Static Function fUpdSX3Loc()

	//---------------------------------------------------------------------
	//TVL - Histórico de Custos da Locação [Locação]
	//---------------------------------------------------------------------
	aAdd(aSX3, {"TVL",Nil,"TVL_FILIAL","C",nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		"@!",;//Picture
		"",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"",;//Relacao
		"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TVL",Nil,"TVL_EMPRES","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0298,STR0298,STR0298,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Grupo Cons."###"Grupo Cons."###"Grupo Cons."
		STR0299,STR0299,STR0299,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Grupo da Empresa Consolidadora"###"Grupo da Empresa Consolidadora"###"Grupo da Empresa Consolidadora"
		"@!",;//Picture
		"",;//Valid
		X3_NAOALTERA_USADO,;//Usado
		"",;//Relacao
		"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{"TVL",Nil,"TVL_CODBEM","C",TamSX3("T9_CODBEM")[1],0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0300,STR0300,STR0300,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"código Bem"###"código Bem"###"código Bem"
		STR0301,STR0301,STR0301,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"código do Bem"###"código do Bem"###"código do Bem"
		"@!",;				 							//Picture
		"" ,;											//Valid
		X3_NAOALTERA_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		" ",1,X3_OBRIGAT_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVL",Nil,"TVL_ANOREF","C",4,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0302,STR0302,STR0302,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Ano Refer."###"Ano Refer."###"Ano Refer."
		STR0303,STR0303,STR0303,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"Ano Referencia"###"Ano Referencia"###"Ano Referencia"
		"@!",;				 							//Picture
		"" ,;											//Valid
		X3_NAOALTERA_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		" ",1,X3_OBRIGAT_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVL",Nil,"TVL_MESREF","C",2,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0304,STR0304,STR0304,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Mês Refer."###"Mês Refer."###"Mês Refer."
		STR0305,STR0305,STR0305,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"Mês Referencia"###"Mês Referencia"###"Mês Referencia"
		"@!",;				 							//Picture
		"" ,;											//Valid
		X3_NAOALTERA_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		" ",1,X3_OBRIGAT_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3, {"TVL",Nil,"TVL_EMPOPE","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0306,STR0306,STR0306,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Grupo Oper."###"Grupo Oper."###"Grupo Oper."
		STR0307,STR0307,STR0307,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Grupo da Empresa de Operacao"###"Grupo da Empresa de Operacao"###"Grupo da Empresa de Operacao"
		"@!",;//Picture
		"",;//Valid
		X3_NAOALTERA_USADO,;//Usado
		"",;//Relacao
		"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TVL",Nil,"TVL_FILOPE","C",nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0308,STR0308,STR0308,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial Oper."###"Filial Oper."###"Filial Oper."
		STR0309,STR0309,STR0309,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial de Operacao"###"Filial de Operacao"###"Filial de Operacao"
		"@!",;//Picture
		"",;//Valid
		X3_NAOALTERA_USADO,;//Usado
		"",;//Relacao
		"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	"TVL",Nil,"TVL_CCUSTO","C",TAMSX3("CTT_CUSTO")[1],0,; 	//Arquivo//Ordem//Campo//Tipo//Tamanho
		STR0310,STR0310,STR0310,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"CC Operação"###"CC Operação"###"CC Operação"
		STR0311,STR0311,STR0311,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Centro de Custo Operacao"###"Centro de Custo Operacao"###"Centro de Custo Operacao"
		"@!",;//Picture
		"",;//Valid
		X3_NAOALTERA_USADO,;//Usado
		"",;//Relacao
		"",1,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TVL",Nil,"TVL_VALAQU","N",12,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0312,STR0312,STR0312,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Valor Aquis."###"Valor Aquis."###"Valor Aquis."
		STR0313,STR0313,STR0313,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Valor da Aquisicao"###"Valor da Aquisicao"###"Valor da Aquisicao"
		"@E 999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_VIDUTI","N",9,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0314,STR0314,STR0314,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Vida Útil"###"Vida Útil"###"Vida Útil"
		STR0314,STR0314,STR0314,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Vida Útil"###"Vida Útil"###"Vida Útil"
		"@E 999,999,999",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_UNIDES","C",1,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0072,STR0072,STR0072,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Unid. Vida"###"Unid. Vida"###"Unid. Vida"
		STR0073,STR0073,STR0073,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Unid. Contr. Vida Útil"###"Unid. Contr. Vida Útil"###"Unid. Contr. Vida Útil"
		"@!",;                                          //Picture
		"Vazio() .Or. Pertence('1234')",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		STR0315,STR0315,STR0315,; //Box Port.,Box Esp.,Box Ing. //"1=Horas;2=Dias;3=Meses;4=Anos"###"1=Horas;2=Dias;3=Meses;4=Anos"###"1=Horas;2=Dias;3=Meses;4=Anos"
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_DEPREM","N",13,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0070,STR0070,STR0070,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Vida U.Rem."###"Vida U.Rem."###"Vida U.Rem."
		STR0071,STR0071,STR0071,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Vida Útil Remanescente"###"Vida Útil Remanescente"###"Vida Útil Remanescente"
		"@E 999999999999",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_VALPRE","N",14,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0316,STR0316,STR0316,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Valor Pres."###"Valor Pres."###"Valor Pres."
		STR0085,STR0085,STR0085,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Valor Presente"###"Valor Presente"###"Valor Presente"
		"@E 99,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_VALRES","N",15,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0317,STR0317,STR0317,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Valor Resid."###"Valor Resid."###"Valor Resid."
		STR0318,STR0318,STR0318,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Valor Residual"###"Valor Residual"###"Valor Residual"
		"@E 999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_PARDEP","N",16,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0319,STR0319,STR0319,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Parc. Dep/h."###"Parc. Dep/h."###"Parc. Dep/h."
		STR0320,STR0320,STR0320,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Parcela da Depreciacao"###"Parcela da Depreciacao"###"Parcela da Depreciacao"
		"@E 999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_FUNMNT","N",19,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0321,STR0321,STR0321,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Fundo Manut."###"Fundo Manut."###"Fundo Manut."
		STR0322,STR0322,STR0322,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Fundo MNT Prev. por Hora"###"Fundo MNT Prev. por Hora"###"Fundo MNT Prev. por Hora"
		"@E 999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_TAXCUS","N",16,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0323,STR0323,STR0323,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"T. Cus. Cap."###"T. Cus. Cap."###"T. Cus. Cap."
		STR0324,STR0324,STR0324,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Taxa Custo Capital"###"Taxa Custo Capital"###"Taxa Custo Capital"
		"@E 999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_CLEVAR","N",18,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0325,STR0325,STR0325,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"CLE Variável"###"CLE Variável"###"CLE Variável"
		STR0325,STR0325,STR0325,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"CLE Variável"###"CLE Variável"###"CLE Variável"
		"@E 999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_SEGLIC","N",18,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0326,STR0326,STR0326,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Seguro Lic."###"Seguro Lic."###"Seguro Lic."
		STR0327,STR0327,STR0327,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Seguro Licenciamento"###"Seguro Licenciamento"###"Seguro Licenciamento"
		"@E 99,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_TAXADM","N",16,3,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0328,STR0328,STR0328,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Taxa Admin."###"Taxa Admin."###"Taxa Admin."
		STR0329,STR0329,STR0329,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Taxa Administrativa"###"Taxa Administrativa"###"Taxa Administrativa"
		"@E 99,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_INDOCI","N",24,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0330,STR0330,STR0330,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Índ. Ocios."###"Índ. Ocios."###"Índ. Ocios."
		STR0331,STR0331,STR0331,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Índice de Ociosidade"###"Índice de Ociosidade"###"Índice de Ociosidade"
		"@E 99,999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_CLEFIX","N",24,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0332,STR0332,STR0332,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"CLE Fixo"###"CLE Fixo"###"CLE Fixo"
		STR0332,STR0332,STR0332,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"CLE Fixo"###"CLE Fixo"###"CLE Fixo"
		"@E 99,999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_BASHOR","N",24,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0333,STR0333,STR0333,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Base Hr. Mi."###"Base Hr. Mi."###"Base Hr. Mi."
		STR0334,STR0334,STR0334,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Base de Hora Minima"###"Base de Hora Minima"###"Base de Hora Minima"
		"@E 99,999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_CLETOT","N",24,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0335,STR0335,STR0335,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"CLE Total"###"CLE Total"###"CLE Total"
		STR0335,STR0335,STR0335,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"CLE Total"###"CLE Total"###"CLE Total"
		"@E 9,999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_CLEHOR","N",24,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0336,STR0336,STR0336,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"CLE Hora"###"CLE Hora"###"CLE Hora"
		STR0336,STR0336,STR0336,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"CLE Hora"###"CLE Hora"###"CLE Hora"
		"@E 99,999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_CLEHRE","N",24,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0337,STR0337,STR0337,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"CLE Hora R."###"CLE Hora R."###"CLE Hora R."
		STR0336,STR0336,STR0336,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"CLE Hora"###"CLE Hora"###"CLE Hora"
		"@E 99,999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_VALFAT","N",14,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0338,STR0338,STR0338,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Valor Fatur."###"Valor Fatur."###"Valor Fatur."
		STR0087,STR0087,STR0087,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Valor Faturado"###"Valor Faturado"###"Valor Faturado"
		"@E 99,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_EMUSO_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_INDCAL","C",1,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0339,STR0339,STR0339,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Ind. Cálculo"###"Ind. Cálculo"###"Ind. Cálculo"
		STR0340,STR0340,STR0340,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Indicador Cálculo Custo"###"Indicador Cálculo Custo"###"Indicador Cálculo Custo"
		"@!",;                                          //Picture
		"Vazio() .Or. Pertence('12')",;                                          //Valid
		X3_EMUSO_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		STR0077,STR0077,STR0077,; //Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
		" "," "," "," "," "})

	aAdd(aSX3, {"TVL",Nil,"TVL_MOTIVO","M",10,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0036,STR0036,STR0036,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Motivo"###"Motivo"###"Motivo"
		STR0341,STR0341,STR0341,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Motivo Alt. Indicador"###"Motivo Alt. Indicador"###"Motivo Alt. Indicador"
		"@!",;                                          //Picture
		"",;                                          //Valid
		X3_EMUSO_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		" "," "," "," "," "})


	aAdd(aSX3, {"TVL",Nil,"TVL_DIALOC","N",2,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0346,STR0346,STR0346,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Dias Aloc."###"Dias Aloc."###"Dias Aloc."
		STR0347,STR0347,STR0347,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Dias Alocado na Filial"###"Dias Alocado na Filial"###"Dias Alocado na Filial"
		"@E 99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","V","R"," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})
				
	aAdd(aSX3,{"TVL",Nil,"TVL_CONTAD","N",12,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0881,STR0881,STR0881,;//"Contador"
		STR0881,STR0881,STR0881,;//"Contador"
		"@E 999,999,999,999",;				 						//Picture
		"",;	//Valid
		X3_NAOALTERA_USADO,;           			//Usado
		"",;                  					//Relacao
		"",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" ",""," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
		
	//---------------------------------------------------------------------
	//TV8 - Histórico de Alteração do Aluguel [Locação]
	//---------------------------------------------------------------------
	aAdd(aSX3, {"TV8",Nil,"TV8_FILIAL","C",nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		"@!",;//Picture
		"",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"",;//Relacao
		"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


	aAdd(aSX3,{"TV8",Nil,"TV8_CODBEM","C",TAMSX3("T9_CODBEM")[1],0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0300,STR0300,STR0300,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"código Bem"###"código Bem"###"código Bem"
		STR0301,STR0301,STR0301,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"código do Bem"###"código do Bem"###"código do Bem"
		"@!",;				 							//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		" ",1,X3_NAOUSADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;							//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TV8",Nil,"TV8_DATALT","D",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0348,STR0348,STR0348,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data Alter."###"Data Alter."###"Data Alter."
		STR0349,STR0349,STR0349,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data da Alteracao"###"Data da Alteracao"###"Data da Alteracao"
		"",;				 							//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		" ",1,X3_NAOUSADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TV8",Nil,"TV8_HORALT","C",8,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0350,STR0350,STR0350,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Hora Alter."###"Hora Alter."###"Hora Alter."
		STR0351,STR0351,STR0351,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"Hora da Alteracao"###"Hora da Alteracao"###"Hora da Alteracao"
		"",;				 							//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		" ",1,X3_NAOUSADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{	"TV8",Nil,"TV8_USUARI","C",20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0352,STR0352,STR0352,;          //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Usuario"###"Usuario"###"Usuario"
		STR0353,STR0353,STR0353,;         //Desc. Port.,Desc.Esp.,Desc.Ing. //"Usuario da Alteracao"###"Usuario da Alteracao"###"Usuario da Alteracao"
		"",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;							//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{"TV8",Nil,"TV8_MOTIVO","M",10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0036,STR0036,STR0036,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Motivo"###"Motivo"###"Motivo"
		STR0036,STR0036,STR0036,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Motivo"###"Motivo"###"Motivo"
		"",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TV8",Nil,"TV8_ANTALU","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0078,STR0078,STR0078,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Aluguel ?"###"Aluguel ?"###"Aluguel ?"
		STR0354,STR0354,STR0354,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Aluguel (Anterior)"###"Aluguel (Anterior)"###"Aluguel (Anterior)"
		"@!",;//Picture
		"Vazio() .Or. Pertence('12')",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		STR0077,STR0077,STR0077,;//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TV8",Nil,"TV8_NOVALU","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0078,STR0078,STR0078,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Aluguel ?"###"Aluguel ?"###"Aluguel ?"
		STR0355,STR0355,STR0355,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Aluguel (Novo)"###"Aluguel (Novo)"###"Aluguel (Novo)"
		"@!",;//Picture
		"Vazio() .Or. Pertence('12')",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		STR0077,STR0077,STR0077,;//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TV8",Nil,"TV8_ROTINA","C",10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0356,STR0356,STR0356,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nome Rotina"###"Nome Rotina"###"Nome Rotina"
		STR0357,STR0357,STR0357,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome da Rotina"###"Nome da Rotina"###"Nome da Rotina"
		"@!",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


	//---------------------------------------------------------------------
	//TVA - Projeção de Custos [Locação]
	//---------------------------------------------------------------------
	aAdd(aSX3, {"TVA",Nil,"TVA_FILIAL","C",nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		"@!",;//Picture
		"",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"",;//Relacao
		"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{"TVA",Nil,"TVA_CODBEM","C",16,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0300,STR0300,STR0300,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"código Bem"###"código Bem"###"código Bem"
		STR0301,STR0301,STR0301,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"código do Bem"###"código do Bem"###"código do Bem"
		"@!",;				 							//Picture
		"" ,;											//Valid
		X3_NAOALTERA_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		" ",1,X3_OBRIGAT_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVA",Nil,"TVA_ANOREF","C",4,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0302,STR0302,STR0302,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Ano Refer."###"Ano Refer."###"Ano Refer."
		STR0303,STR0303,STR0303,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"Ano Referencia"###"Ano Referencia"###"Ano Referencia"
		"@!",;				 							//Picture
		"" ,;											//Valid
		X3_NAOALTERA_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		" ",1,X3_OBRIGAT_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVA",Nil,"TVA_MESREF","C",2,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0304,STR0304,STR0304,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Mês Refer."###"Mês Refer."###"Mês Refer."
		STR0305,STR0305,STR0305,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"Mês Referencia"###"Mês Referencia"###"Mês Referencia"
		"@!",;				 							//Picture
		"" ,;											//Valid
		X3_NAOALTERA_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		" ",1,X3_OBRIGAT_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3, {"TVA",Nil,"TVA_VALAQU","N",12,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0312,STR0312,STR0312,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Valor Aquis."###"Valor Aquis."###"Valor Aquis."
		STR0313,STR0313,STR0313,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Valor da Aquisicao"###"Valor da Aquisicao"###"Valor da Aquisicao"
		"@E 999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_VIDUTI","N",9,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0314,STR0314,STR0314,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Vida Útil"###"Vida Útil"###"Vida Útil"
		STR0314,STR0314,STR0314,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Vida Útil"###"Vida Útil"###"Vida Útil"
		"@E 999,999,999",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_DEPREM","N",12,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0070,STR0070,STR0070,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Vida U.Rem."###"Vida U.Rem."###"Vida U.Rem."
		STR0071,STR0071,STR0071,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Vida Útil Remanescente"###"Vida Útil Remanescente"###"Vida Útil Remanescente"
		"@E 999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_VALRES","N",15,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0317,STR0317,STR0317,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Valor Resid."###"Valor Resid."###"Valor Resid."
		STR0318,STR0318,STR0318,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Valor Residual"###"Valor Residual"###"Valor Residual"
		"@E 999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_VALPRE","N",18,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0316,STR0316,STR0316,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Valor Pres."###"Valor Pres."###"Valor Pres."
		STR0085,STR0085,STR0085,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Valor Presente"###"Valor Presente"###"Valor Presente"
		"@E 999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_PARDEP","N",15,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0415,STR0415,STR0415,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Parcela Dep."###"Parcela Dep."###"Parcela Dep."
		STR0320,STR0320,STR0320,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Parcela da Depreciacao"###"Parcela da Depreciacao"###"Parcela da Depreciacao"
		"@E 999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_FUNMNT","N",21,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0321,STR0321,STR0321,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Fundo Manut."###"Fundo Manut."###"Fundo Manut."
		STR0416,STR0416,STR0416,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Fundo Manutencao Prevent."###"Fundo Manutencao Prevent."###"Fundo Manutencao Prevent."
		"@E 999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_TAXCUS","N",18,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0417,STR0417,STR0417,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"T. Cus. Cap."###"T. Cus. Cap."###"T. Cus. Cap."
		STR0324,STR0324,STR0324,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Taxa Custo Capital"###"Taxa Custo Capital"###"Taxa Custo Capital"
		"@E 999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_CLEVAR","N",21,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0325,STR0325,STR0325,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"CLE Variável"###"CLE Variável"###"CLE Variável"
		STR0325,STR0325,STR0325,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"CLE Variável"###"CLE Variável"###"CLE Variável"
		"@E 999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_SEGLIC","N",18,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0326,STR0326,STR0326,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Seguro Lic."###"Seguro Lic."###"Seguro Lic."
		STR0327,STR0327,STR0327,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Seguro Licenciamento"###"Seguro Licenciamento"###"Seguro Licenciamento"
		"@E 999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_TAXADM","N",24,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0328,STR0328,STR0328,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Taxa Admin."###"Taxa Admin."###"Taxa Admin."
		STR0329,STR0329,STR0329,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Taxa Administrativa"###"Taxa Administrativa"###"Taxa Administrativa"
		"@E 999,999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_INDOCI","N",24,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0330,STR0330,STR0330,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"Ind. Ocios."###"Ind. Ocios."##Ind. Ocios."
		STR0331,STR0331,STR0331,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Índice de Ociosidade"###"Índice de Ociosidade"###"Índice de Ociosidade"
		"@E 999,999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_CLEFIX","N",24,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0332,STR0332,STR0332,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"CLE Fixo"###"CLE Fixo"###"CLE Fixo"
		STR0332,STR0332,STR0332,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"CLE Fixo"###"CLE Fixo"###"CLE Fixo"
		"@E 999,999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_CLETOT","N",24,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0335,STR0335,STR0335,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"CLE Total"###"CLE Total"###"CLE Total"
		STR0335,STR0335,STR0335,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"CLE Total"###"CLE Total"###"CLE Total"
		"@E 999,999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_CLEHOR","N",24,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0336,STR0336,STR0336,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"CLE Hora"###"CLE Hora"###"CLE Hora"
		STR0336,STR0336,STR0336,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"CLE Hora"###"CLE Hora"###"CLE Hora"
		"@E 999,999,999,999,999,999,999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","S","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_MPAR09","N",06,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0418,STR0418,STR0418,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"P. Cus. Cap."###"P. Cus. Cap."###"P. Cus. Cap."
		STR0419,STR0419,STR0419,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Parametro Custo Capital"###"Parametro Custo Capital"###"Parametro Custo Capital"
		"@E 999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_MPAR10","N",06,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0420,STR0420,STR0420,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"P - Tx. Adm."###"P - Tx. Adm."###"P - Tx. Adm."
		STR0421,STR0421,STR0421,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Parametro Taxa Adm."###"Parametro Taxa Adm."###"Parametro Taxa Adm."
		"@E 999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})

	aAdd(aSX3, {"TVA",Nil,"TVA_MPAR11","N",06,2,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0422,STR0422,STR0422,;                                  //Tit. Port.,Tit.Esp.,Tit.Ing. //"P. Ind. Oc."###"P. Ind. Oc.###"P. Ind. Oc.
		STR0423,STR0424,STR0424,;                              //Desc. Port.,Desc.Esp.,Desc.Ing. //"Parametro Índice Ociosid."###"Parametro Custo Ociosid."###"Parametro Custo Ociosid."
		"@E 999.99",;                                          //Picture
		"",;                                          //Valid
		X3_NAOALTERA_USADO,;                                       //Usado
		" " ,;                                          //Relacao
		" ",0,X3_USADO_RESERV," "," ",;                       //F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",; //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "})
					
	//---------------------------------------------------------------------
	//TVB - Suspensão de Aluguel [Locação]
	//---------------------------------------------------------------------
	aAdd(aSX3,{"TVB","01","TVB_FILIAL","C",nSizeFil,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,;          //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;         //Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		"@!",;                                                                                  //Picture
		"" ,;                                                                                   //Valid
		X3_NAOUSADO_USADO,;                                                               //Usado
		" " ,;                                                                  //Relacao
		" ",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
		"S","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",;                                                                   //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "     })                                                      //PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVB",Nil,"TVB_CODBEM","C",16,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0300,STR0300,STR0300,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Código Bem"###"Código Bem"###"Código Bem"
		STR0301,STR0301,STR0301,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"código do Bem"###"código do Bem"###"código do Bem"
		"@!",;				 							//Picture
		"MNTA686VAL()" ,;											//Valid
		X3_NAOALTERA_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		"TTMFIV",1,X3_OBRIGAT_RESERV," ","S",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVB",Nil,"TVB_NOME","C",40,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0047,STR0047,STR0047,; //"Nome"###"Nome"###"Nome"
		STR0106,STR0106,STR0106,; //"Nome do Bem"###"Nome do Bem"###"Nome do Bem"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"ST9->(VDISP(TVB->TVB_CODBEM,'ST9->T9_NOME'))" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","V","V"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," ","IF(ST9->(DBSEEK(xFILIAL('ST9')+TVB->TVB_CODBEM)), ST9->T9_NOME,'')"," "," "," "	})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVB",Nil,"TVB_MOTIVO","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0036,STR0036,STR0036,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Motivo"###"Motivo"###"Motivo"
		STR0425,STR0425,STR0425,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"Motivo Suspensao Aluguel"###"Motivo Suspensao Aluguel"###"Motivo Suspensao Aluguel"
		"@!",;				 							//Picture
		"MNTA686VAL()" ,;											//Valid
		X3_NAOALTERA_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		"TVC",1,X3_OBRIGAT_RESERV," ","S",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVB",Nil,"TVB_DESMOT","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0045,STR0045,STR0045,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descrição"###"Descrição"###"Descrição"
		STR0426,STR0426,STR0426,;		//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. Motivo Susp.Aluguel"###"Desc. Motivo Susp.Aluguel"###"Desc. Motivo Susp.Aluguel"
		"@!",;				 							//Picture
		" " ,;											//Valid
		X3_EMUSO_USADO,;                  						//Usado
		"TVC->(VDISP(TVB->TVB_MOTIVO,'TVC->TVC_DESMOT'))" ,;                  						//Relacao
		" ",1,X3_USADO_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","S","V","V","",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," ","IF(TVC->(DBSEEK(xFILIAL('TVC')+TVB->TVB_MOTIVO)), TVC->TVC_DESMOT,'')"," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVB",Nil,"TVB_DATINI","D",8,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0427,STR0427,STR0427,; //"Inicio Susp."###"Inicio Susp."###"Inicio Susp."
		STR0428,STR0428,STR0428,; //"Data Início Suspensao"###"Data Início Suspensao"###"Data Início Suspensao"
		"",;				 						//Picture
		"MNTA686VAL()" ,;											//Valid
		X3_NAOALTERA_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_OBRIGAT_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVB",Nil,"TVB_DATFIM","D",8,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0429,STR0429,STR0429,; //"Fim Susp."###"Fim Susp."###"Fim Susp."
		STR0430,STR0430,STR0430,; //"Data Final Suspensao"###"Data Final Suspensao"###"Data Final Suspensao"
		"",;				 						//Picture
		"MNTA686VAL()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	//---------------------------------------------------------------------
	//TVC - Motivos Suspensão de Aluguel [Locação]  
	//---------------------------------------------------------------------
	aAdd(aSX3,{"TVC","01","TVC_FILIAL","C",nSizeFil,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,;          //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;         //Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		"@!",;                                                                                  //Picture
		"" ,;                                                                                   //Valid
		X3_NAOUSADO_USADO,;                                                               //Usado
		" " ,;                                                                  //Relacao
		" ",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
		"S","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",;                                                                   //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "     })                                                      //PictVar,When,Ini BRW,GRP SX

	aAdd(aSX3,{"TVC",Nil,"TVC_MOTIVO","C",06,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0036,STR0036,STR0036,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Motivo"###"Motivo"###"Motivo"
		'Motivo de Suspensão','Motivo de Suspensão','Motivo de Suspensão',;		//Desc. Port.,Desc.Esp.,Desc.Ing. //'Motivo de Suspensão'
		"@!",;				 							//Picture
		"ExistChav( 'TVC', M->TVC_MOTIVO )" ,;											//Valid
		X3_NAOALTERA_USADO,;                  						//Usado
		" " ,;                  						//Relacao
		" ",1,X3_OBRIGAT_RESERV," "," ",;                		//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVC",Nil,"TVC_DESMOT","C",40,0,;			 	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0045,STR0045,STR0045,;  	//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descricao"###"Descricao"###"Descricao"
		'Descrição do Motivo','Descrição do Motivo','Descrição do Motivo',;		//Desc. Port.,Desc.Esp.,Desc.Ing. //'Descrição do Motivo'###'Descrição do Motivo'###'Descrição do Motivo'
		"@!",;				 							//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_OBRIGAT_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;							//Propri,Browse,Visual,Context,Obrigat
		" ",;								//VldUser
		" "," "," ",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "	})							//PictVar,When,Ini BRW,GRP SXG,Folder

	//---------------------------------------------------------------------
	//TTM - Tabela de Veículos do Grupo   
	//---------------------------------------------------------------------
	aAdd(aSX3, {'TTM','01','TTM_FILIAL','C',nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,; //Tit. Port.,Tit.Esp.,Tit.Ing.//Filial 
		STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Filial do Sistema"
		'',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'',;//Relacao
		'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TTM','02','TTM_CODBEM','C',16,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0508,STR0508,STR0508,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Bem" 
		STR0301,STR0301,STR0301,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"código do Bem"
		'@!',;//Picture
		'EXISTCPO("ST9",M->TTM_CODBEM)',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'ST9',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3,{ 'TTM','03','TTM_NOMBEM','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0509,STR0509,STR0509,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Nome do Bem"
		STR0509,STR0509,STR0509,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Nome do Bem"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'MntNBemTTM()',;//Relacao
		'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','V','V','€',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','MntNBemTTM()',' ','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{ 'TTM','04','TTM_PLACA','C',08,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0107,STR0107,STR0107,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Placa"
		STR0510,STR0510,STR0510,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Placa do Veículo"
		'@!',;//Picture
		' ',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,'–A','','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{ 'TTM','05','TTM_EMPROP','C',02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0511,STR0511,STR0511,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Emp. Propri."
		STR0512,STR0512,STR0512,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Empresa Proprietaria"
		'@!',;//Picture
		' ',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{ 'TTM','06','TTM_FILPRO','C',nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0513,STR0513,STR0513,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Filial Prop."
		STR0514,STR0514,STR0514,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Filial Proprietaria"
		'@!',;//Picture
		' ',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{ 'TTM','07','TTM_CATBEM','C',01,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0515,STR0515,STR0515,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Categ. Bem"
		STR0516,STR0516,STR0516,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Categoria do Bem"
		'@!',;//Picture
		"Pertence('1234')",;//Valid
		X3_NAOALTERA_USADO,;//Usado
		"If(Inclui,'4',TTM->TTM_CATBEM)",;//Relacao
		'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		STR0517,STR0517,STR0517,;//Box Port.,Box Esp.,Box Ing.//"1=Bem;2=Frota integrada ao TMS;3=Pneu;4=Frota nÒo integrada ao TMS"
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TTM','08','TTM_ALUGUE','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0078,STR0078,STR0078,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Aluguel ?" 
		STR0079,STR0079,STR0079,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Indica se permite aluguel"
		'@!',;//Picture
		"Vazio() .Or. Pertence('12')",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		STR0077,STR0077,STR0077,;//Box Port.,Box Esp.,Box Ing.//"1=Sim;2=Nao"
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {'TTM','09','TTM_PROPRI','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		"Propriet.","Propriet.","Propriet.",; //Tit. Port.,Tit.Esp.,Tit.Ing.//
		"Proprietário","Proprietário","Proprietário",;//Desc. Port.,Desc.Esp.,Desc.Ing.//
		'@!',;//Picture
		"Vazio() .Or. Pertence('12')",;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		"1=Proprio;2=Alugado","1=Proprio;2=Alugado","1=Proprio;2=Alugado",;//Box Port.,Box Esp.,Box Ing.//
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdSX3Loc
Realiza criação de campos referentes a parte de PME.

@author Pedro Henrique Soares de Souza
@since 17/08/2015
/*/
//---------------------------------------------------------------------
Static Function fUpdSX3PME()

	//---------------------------------------------------------------------
	//TVY - Planejamento de Obras (Atual) [PME]  
	//---------------------------------------------------------------------
	aAdd(aSX3, { "TVY", Nil, "TVY_FILIAL", "C", nSizeFil, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0098, STR0098, STR0098,; //Tit. Port., Tit.Esp., Tit.Ing.//"Filial"
		STR0099, STR0099, STR0099,;//Desc. Port., Desc.Esp., Desc.Ing.//"Filial do Sistema"
		"@!",;//Picture
		"",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "N", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "033", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_ID", "C", 6, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0901, STR0901, STR0901,; //Tit. Port., Tit.Esp., Tit.Ing.//"Código"
		STR0902, STR0902, STR0902,;//Desc. Port., Desc.Esp., Desc.Ing.//"Código do Planejamento"
		"@!",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_DESCRI", "C", 60, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0140, STR0140, STR0140,; //Tit. Port., Tit.Esp., Tit.Ing.//"Descrição"
		STR0903, STR0903, STR0903,;//Desc. Port., Desc.Esp., Desc.Ing.//"Descrição do Planejamento"
		"@!",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_CODFAM", "C", TamSX3("T6_CODFAMI")[1], 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0904, STR0904, STR0904,; //Tit. Port., Tit.Esp., Tit.Ing.//"Família"
		STR0905, STR0905, STR0905,;//Desc. Port., Desc.Esp., Desc.Ing.//"Código da Família"
		"@!",;//Picture
		"MNTA692VAL()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"ST6", 1, X3_OBRIGAT_RESERV, "", "S",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "INCLUI", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_DESFAM", "C", TamSX3("T6_NOME")[1], 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0906, STR0906, STR0906,; //Tit. Port., Tit.Esp., Tit.Ing. //"Descrição"
		STR0907, STR0907, STR0907,;//Desc. Port., Desc.Esp., Desc.Ing.//"Descrição da Família"
		"@!",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "V", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "NGSEEK('ST6', TVY->TVY_CODFAM, 1, 'T6_NOME')", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_TIPMOD", "C", TamSX3("TQR_TIPMOD")[1], 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0908, STR0908, STR0908,; //Tit. Port., Tit.Esp., Tit.Ing.//"Modelo"
		STR0909, STR0909, STR0909,;//Desc. Port., Desc.Esp., Desc.Ing.//"Código do Modelo"
		"@!",;//Picture
		"MNTA692VAL()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"TQR", 1, X3_OBRIGAT_RESERV, "", "S",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "INCLUI", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_DESMOD", "C", TamSX3("TQR_DESMOD")[1], 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0910, STR0910, STR0910,; //Tit. Port., Tit.Esp., Tit.Ing.//"Descrição"
		STR0911, STR0911, STR0911,;//Desc. Port., Desc.Esp., Desc.Ing.//"Descrição do Modelo"
		"@!",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "V", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "NGSEEK('TQR', TVY->TVY_TIPMOD, 1, 'TQR_DESMOD')", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_DTPLAN", "D", 08, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0912, STR0912, STR0912,; //Tit. Port., Tit.Esp., Tit.Ing.//"Dt. Plan."
		STR0913, STR0913, STR0913,;//Desc. Port., Desc.Esp., Desc.Ing.//"Data do Planejamento"
		"",;//Picture
		"MNTA692VAL()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "INCLUI", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
		
	aAdd(aSX3, { "TVY", Nil, "TVY_SEQUEN", "C", 03, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0923, STR0923, STR0923,; //Tit. Port., Tit.Esp., Tit.Ing.//"Sequência"
		STR0924, STR0924, STR0924,;//Desc. Port., Desc.Esp., Desc.Ing.//"Sequência Planejamento"
		"@!",;//Picture
		"",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_DTINIC", "D", 08, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0914, STR0914, STR0914,; //Tit. Port., Tit.Esp., Tit.Ing.//"Dt. Início"
		STR0915, STR0915, STR0915,;//Desc. Port., Desc.Esp., Desc.Ing.
		"",;//Picture
		"MNTA692VAL()",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_DTFIM", "D", 08, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0916, STR0916, STR0916,; //Tit. Port., Tit.Esp., Tit.Ing.//"Dt. Fim"
		STR0917, STR0917, STR0917,;//Desc. Port., Desc.Esp., Desc.Ing.//"Data Fim"
		"",;//Picture
		"MNTA692VAL()",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_QUANT", "N", 09, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0692, STR0692, STR0692,; //Tit. Port., Tit.Esp., Tit.Ing.//"Quantidade"
		STR0918, STR0918, STR0918,;//Desc. Port., Desc.Esp., Desc.Ing.//"Quantidade de Bens"
		"@E 999, 999, 999",;//Picture
		"MNTA692VAL()",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
		
	aAdd(aSX3, { "TVY", Nil, "TVY_DTALT", "D", 08, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0925, STR0925, STR0925,; //Tit. Port., Tit.Esp., Tit.Ing.//"Última Alt."
		STR0926, STR0926, STR0926,;//Desc. Port., Desc.Esp., Desc.Ing.//"Data da Última Alteração"
		"",;//Picture
		"",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_CODUSU", "C", 06, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0919, STR0919, STR0919,; //Tit. Port., Tit.Esp., Tit.Ing.//"Responsável"
		STR0920, STR0920, STR0920,;//Desc. Port., Desc.Esp., Desc.Ing.//"Código do Responsável"
		"",;//Picture
		"",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVY", Nil, "TVY_NOMUSU", "C", 40, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0921, STR0921, STR0921,; //Tit. Port., Tit.Esp., Tit.Ing.//"Descrição"
		STR0922, STR0922, STR0922,;//Desc. Port., Desc.Esp., Desc.Ing.//"Descrição do Responsável"
		"",;//Picture
		"",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "V", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "UsrFullName(TVY->TVY_CODUSU)", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
	
	//---------------------------------------------------------------------
	//TVX - Histórico da Linha de Base [PME]  
	//---------------------------------------------------------------------
	aAdd(aSX3, { "TVX", Nil, "TVX_FILIAL", "C", nSizeFil, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0098, STR0098, STR0098,; //Tit. Port., Tit.Esp., Tit.Ing.//"Filial"
		STR0099, STR0099, STR0099,;//Desc. Port., Desc.Esp., Desc.Ing.//"Filial do Sistema"
		"@!",;//Picture
		"",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "N", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "033", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVX", Nil, "TVX_ID", "C", 6, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0901, STR0901, STR0901,; //Tit. Port., Tit.Esp., Tit.Ing.//"Código"
		STR0902, STR0902, STR0902,;//Desc. Port., Desc.Esp., Desc.Ing.//"Código do Planejamento"
		"@!",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
		
	aAdd(aSX3, { "TVX", Nil, "TVX_SEQUEN", "C", 03, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0923, STR0923, STR0923,; //Tit. Port., Tit.Esp., Tit.Ing.//"Sequência"
		STR0924, STR0924, STR0924,;//Desc. Port., Desc.Esp., Desc.Ing.//"Sequência Planejamento"
		"@!",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVX", Nil, "TVX_DTINIC", "D", 08, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0914, STR0914, STR0914,; //Tit. Port., Tit.Esp., Tit.Ing.//"Dt. Início"
		STR0915, STR0915, STR0915,;//Desc. Port., Desc.Esp., Desc.Ing.
		"",;//Picture
		"MNTA692VAL()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVX", Nil, "TVX_DTFIM", "D", 08, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0916, STR0916, STR0916,; //Tit. Port., Tit.Esp., Tit.Ing.//"Dt. Fim"
		STR0917, STR0917, STR0917,;//Desc. Port., Desc.Esp., Desc.Ing.//"Data Fim"
		"",;//Picture
		"MNTA692VAL()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVX", Nil, "TVX_QUANT", "N", 09, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0692, STR0692, STR0692,; //Tit. Port., Tit.Esp., Tit.Ing.//"Quantidade"
		STR0918, STR0918, STR0918,;//Desc. Port., Desc.Esp., Desc.Ing.//"Quantidade de Bens"
		"@E 999, 999, 999",;//Picture
		"MNTA692VAL()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
		
	aAdd(aSX3, { "TVX", Nil, "TVX_MOTIVO", "M", 80, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		"Motivo", "Motivo", "Motivo",; //Tit. Port., Tit.Esp., Tit.Ing.//"Quantidade"
		"Motivo da Alteração", "Motivo da Alteração", "Motivo da Alteração",;//Desc. Port., Desc.Esp., Desc.Ing.//"Quantidade de Bens"
		"",;//Picture
		"MNTA692VAL()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "N", "A", "V", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
		
	aAdd(aSX3, { "TVX", Nil, "TVX_CODMOT", "C", 6, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		"Motivo", "Motivo", "Motivo",; //Tit. Port., Tit.Esp., Tit.Ing.//"Quantidade"
		"Motivo da Alteração", "Motivo da Alteração", "Motivo da Alteração",;//Desc. Port., Desc.Esp., Desc.Ing.//"Quantidade de Bens"
		"",;//Picture
		"MNTA692VAL()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_USADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "N", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra
		
	aAdd(aSX3, { "TVX", Nil, "TVX_DTALT", "D", 08, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0925, STR0925, STR0925,; //Tit. Port., Tit.Esp., Tit.Ing.//"Última Alt."
		STR0926, STR0926, STR0926,;//Desc. Port., Desc.Esp., Desc.Ing.//"Data da Última Alteração"
		"",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVX", Nil, "TVX_CODUSU", "C", 06, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0919, STR0919, STR0919,; //Tit. Port., Tit.Esp., Tit.Ing.//"Responsável"
		STR0920, STR0920, STR0920,;//Desc. Port., Desc.Esp., Desc.Ing.//"Código do Responsável"
		"",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVX", Nil, "TVX_NOMUSU", "C", 40, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0921, STR0921, STR0921,; //Tit. Port., Tit.Esp., Tit.Ing.//"Descrição"
		STR0922, STR0922, STR0922,;//Desc. Port., Desc.Esp., Desc.Ing.//"Descrição do Responsável"
		"",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"MNTA692REL()",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "V", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "UsrFullName(TVX->TVX_CODUSU)", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	//---------------------------------------------------------------------
	//TVZ - Histórico de Desmobilização [PME]
	//---------------------------------------------------------------------
	aAdd(aSX3, { "TVZ", Nil, "TVZ_FILIAL", "C", Nil, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0098, STR0098, STR0098,; //Tit. Port., Tit.Esp., Tit.Ing.//"Filial"
		STR0099, STR0099, STR0099,;//Desc. Port., Desc.Esp., Desc.Ing.//"Filial do Sistema"
		"@!",;//Picture
		"",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "N", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVZ", Nil, "TVZ_CODBEM", "C", TamSX3("T9_CODBEM")[1], 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0927, STR0927, STR0927,; //Tit. Port., Tit.Esp., Tit.Ing.//"Código Bem"
		STR0928, STR0928, STR0928,;//Desc. Port., Desc.Esp., Desc.Ing.//"Código do Bem"
		"@!",;//Picture
		"ExistCpo('ST9', M->TVZ_CODBEM, 1)",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"ST9", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "INCLUI", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVZ", Nil, "TVZ_NOMBEM", "C", 40, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0929, STR0929, STR0929,; //Tit. Port., Tit.Esp., Tit.Ing.//"Nome Bem"
		STR0509, STR0509, STR0509,;//Desc. Port., Desc.Esp., Desc.Ing.//"Nome do Bem"
		"@!",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"IIf(INCLUI, ' ', NGSEEK('ST9', TVZ->TVZ_CODBEM, 1, 'T9_NOME'))",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "V", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "NGSEEK('ST9', TVZ->TVZ_CODBEM, 1, 'T9_NOME')", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVZ", Nil, "TVZ_DTALT", "D", 08, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0930, STR0930, STR0930,; //Tit. Port., Tit.Esp., Tit.Ing.//"Data Alt."
		STR0931, STR0931, STR0931,;//Desc. Port., Desc.Esp., Desc.Ing.//"Data da Alteração"
		"",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"IIf(INCLUI, dDataBase, TVZ->TVZ_DTALT)",;//Relacao
		"", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVZ", Nil, "TVZ_HRALT", "C", 05, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0932, STR0932, STR0932,; //Tit. Port., Tit.Esp., Tit.Ing.//"Hora Alt."
		STR0933, STR0933, STR0933,;//Desc. Port., Desc.Esp., Desc.Ing.//"Hora da Alteração"
		"99:99",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"IIf(INCLUI, SubStr(Time(), 1, 5), TVZ->TVZ_HRALT)",;//Relacao
		"", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVZ", Nil, "TVZ_DTDES", "D", 08, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0934, STR0934, STR0934,; //Tit. Port., Tit.Esp., Tit.Ing.//"Data Desmob."
		STR0896, STR0896, STR0896,;//Desc. Port., Desc.Esp., Desc.Ing.//"Data de Desmobilização"
		"",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "A", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "INCLUI", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVZ", Nil, "TVZ_CODUSU", "C", 06, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0352, STR0352, STR0352,; //Tit. Port., Tit.Esp., Tit.Ing. //"Usuário"
		STR0935, STR0935, STR0935,;//Desc. Port., Desc.Esp., Desc.Ing.//"Código do Usuário"
		"",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"IIf(INCLUI, RetCodUsr(), TVZ->TVZ_CODUSU)",;//Relacao
		"", 1, X3_OBRIGAT_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "R", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra

	aAdd(aSX3, { "TVZ", Nil, "TVZ_NOMUSU", "C", 40, 0,; //Alias, Ordem, Campo, Tipo, Tamanho, Decimais
		STR0047, STR0047, STR0047,; //Tit. Port., Tit.Esp., Tit.Ing.//"Nome"
		STR0936, STR0936, STR0936,;//Desc. Port., Desc.Esp., Desc.Ing.//"Nome do Usuário"
		"",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"IIf(INCLUI, UsrFullName(RetCodUsr()), UsrFullName(TVZ->TVZ_CODUSU))",;//Relacao
		"", 1, X3_NAOUSADO_RESERV, "", "",;//F3, Nivel, Reserv, Check, Trigger
		"S", "S", "V", "V", "",;//Propri, Browse, Visual, Context, Obrigat
		"",;	//VldUser
		"", "", "",;//Box Port., Box Esp., Box Ing.
		"", "", "UsrFullName(TVZ->TVZ_CODUSU)", "", "",; //PictVar, When, Ini BRW, GRP SXG, Folder
		"", "", "", "", "", ""} ) //Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra


Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdSX3Loc
Realiza criação de campos referentes as tabelas padrões do sistema.

@author Pedro Henrique Soares de Souza
@since 17/08/2015
/*/
//---------------------------------------------------------------------
Static Function fUpdSX3Pad()

	//---------------------------------------------------------------------
	//ST6 - Família de Bens                  
	//---------------------------------------------------------------------
	aAdd(aSX3, {"ST6",Nil,"T6_BASHMIN","N",6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0061,STR0061,STR0061,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Base Hora"###"Base Hora"###"Base Hora"
		STR0062,STR0062,STR0062,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Base de Hora Mínima"###"Base de Hora Mínima"###"Base de Hora Mínima"
		"@E 999.99",;//Picture
		"Positivo()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"ST6",Nil,"T6_PERESID","N",6,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0063,STR0063,STR0063,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"% Residual"###"% Residual"###"% Residual"
		STR0064,STR0064,STR0064,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Percentual Residual"###"Percentual Residual"###"Percentual Residual"
		"@E 999.99",;//Picture
		"Positivo().and. M->T6_PERESID <= 99 ",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"ST6",Nil,"T6_PTAXA","N",7,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		"Taxa de Loc.","Taxa de Loc.","Taxa de Loc.",;
			"Taxa base de locação da família","Taxa base de locação da família","Taxa base de locação da família",; //STRING
		"@E 999.999",;//Picture
		"Positivo()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//---------------------------------------------------------------------
	//ST9 - Bens                  
	//---------------------------------------------------------------------
	aAdd(aSX3,{	"ST9",Nil,"T9_DTDESMO","D",08,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0895,STR0895,STR0895,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Dt. Desmob."
		STR0896,STR0896,STR0896,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Data de Desmobilização"
		"",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",1,X3_NAOUSADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","M->T9_CATBEM == '4'","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"","","","","",""} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'ST9',Nil,'T9_VALPROR','N',14,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0647,STR0647,STR0647,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Val. Compra."
		STR0648,STR0648,STR0648,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Valor Compra"
		'@E 99,999,999,999.99',;//Picture
		'Positivo()',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'',"M->T9_CATBEM == '4'",'','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"ST9",Nil,"T9_LUBRIFI","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0075,STR0075,STR0075,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Prod. Abast."
		STR0076,STR0076,STR0076,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Aplicação Prod. no Abast."
		"@!",;//Picture
		"Pertence('12')",;//Valid
		X3_EMUSO_USADO,;//Usado
		"IIf(Inclui,'1',ST9->T9_LUBRIFI)",;//Relacao
		"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		STR0077,STR0077,STR0077,;//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
		"","M->T9_CATBEM <> '3'","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"ST9",Nil,"T9_ALUGUEL","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0078,STR0078,STR0078,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Aluguel ?"###"Aluguel ?"###"Aluguel ?"
		STR0079,STR0079,STR0079,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Permite aluguel"###"Permite aluguel"###"Permite aluguel"
		"@!",;//Picture
		"Vazio() .Or. Pertence('12')",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		STR0077,STR0077,STR0077,;//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
		"","M->T9_CATBEM == '4'","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"ST9",Nil,"T9_PERMANU","N",7,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0080,STR0080,STR0080,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"% Manutenção"###"% Manutenção"###"% Manutenção"
		STR0081,STR0081,STR0081,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Percentual para Manutencao"###"Percentual para Manutencao"###"Percentual para Manutencao"
		"@E 999.999",;
		"Positivo()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","M->T9_CATBEM == '4'","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"ST9",Nil,"T9_SEGLICE","N",6,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0082,STR0082,STR0082,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"% Seg. Lic."###"% Seg. Lic."###"% Seg. Lic."
		STR0083,STR0083,STR0083,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Percentual Seguro Licenc."###"Percentual Seguro Licenc."###"Percentual Seguro Licenc."
		"@E 99.999",;//Picture
		"Positivo()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","M->T9_CATBEM == '4'","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"ST9",Nil,"T9_VALPRES","N",14,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0084,STR0084,STR0084,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Val.Presente"###"Val.Presente"###"Val.Presente"
		STR0085,STR0085,STR0085,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Valor Presente"###"Valor Presente"###"Valor Presente"
		"@E 99,999,999,999.99",;//Picture
		"Positivo()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","M->T9_CATBEM == '4'","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"ST9",Nil,"T9_VALFAT","N",14,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0086,STR0086,STR0086,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Val.Faturado"###"Val.Faturado"###"Val.Faturado"
		STR0087,STR0087,STR0087,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Valor Faturado"###"Valor Faturado"###"Valor Faturado"
		"@E 99,999,999,999.99",;//Picture
		"Positivo()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","M->T9_CATBEM == '4'","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"ST9",Nil,"T9_PROPRIE","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0091,STR0091,STR0091,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Proprietario"###"Proprietario"###"Proprietario"
		STR0091,STR0091,STR0091,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Proprietario"###"Proprietario"###"Proprietario"
		"@!",;//Picture
		"PERTENCE('12')",;//Valid
		X3_EMUSO_USADO,;//Usado
		"If(INCLUI,'1',ST9->T9_PROPRIE)",;//Relacao
		"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R",X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		STR0092,STR0092,STR0092,;//Box Port.,Box Esp.,Box Ing. //"1=Proprio;2=Terceiro"###"1=Proprio;2=Terceiro"###"1=Proprio;2=Terceiro"
		"","Inclui .And. M->T9_CATBEM == '4'","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	//---------------------------------------------------------------------
	//TQR - Tipo Modelo                   
	//---------------------------------------------------------------------
	aAdd(aSX3, {"TQR",Nil,"TQR_VALALU","N",12,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		"Val. Locação","Val. Locação","Val. Locação",; //Tit. Port.,Tit.Esp.,Tit.Ing.
		"Valor Locação","Valor Locação","Valor Locação",;//Desc. Port.,Desc.Esp.,Desc.Ing. //STRING
		"@E 999,999,999.99",;//Picture
		"Positivo()",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder@E 999,999,999.99
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd( aSX3,{ "TQR",Nil,"TQR_CPPROD","N",9,2,;                                       // Alias,Ordem,Campo,Tipo,Tamanho,Decimal
		"Capac. Prod.","Capac. Prod.","Capac. Prod.",;                      // Tit. Port.,Tit.Esp.,Tit.Ing.    // "Cp. Produtiva"
		"Capacidade Produtiva","Capacidade Produtiva","Capacidade Produtiva",; // Desc. Port.,Desc.Esp.,Desc.Ing. // "Capacidade Produtiva"
		"@E 999,999.99",; // Picture
		"Positivo()",;    // Valid
		X3_EMUSO_USADO,;  // Usado
		"",;              // Relacao
		"",1,X3_USADO_RESERV,"","",; // F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","",;         // Propri,Browse,Visual,Context,Obrigat
		"",;                         // VldUser
		"","","",;                   // Box Port.,Box Esp.,Box Ing.
		"","","","","",;             // PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","","","" } )       // Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd( aSX3,{ "TQR",Nil,"TQR_UNPROD","C",2,0,;                                                         // Alias,Ordem,Campo,Tipo,Tamanho,Decimal
		"Unid. Prod.","Unid. Prod.","Unid. Prod.",;                            // Tit. Port.,Tit.Esp.,Tit.Ing.    // "Un. Med. C. Prod."
		"Unidade De Medida","Unidade De Medida","Unidade De Medida",; // Desc. Port.,Desc.Esp.,Desc.Ing. // "Unidade de Med. Cap. Prod."
		"@!",;                              // Picture
		"ExistCpo( 'SAH',M->TQR_UNPROD )",; // Valid
		X3_EMUSO_USADO,;                    // Usado
		"",;                                // Relacao
		"SAH",1,X3_USADO_RESERV,"","",; // F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","",;            // Propri,Browse,Visual,Context,Obrigat
		"",;                            // VldUser
		"","","",;                      // Box Port.,Box Esp.,Box Ing.
		"","","","","",;                // PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","","","" } )          // Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//---------------------------------------------------------------------
	//TTA - Abastecimento em Lote      
	//---------------------------------------------------------------------
	aAdd(aSX3, { 'TTA', Nil, 'TTA_ORIGEM', 'C', 8, 0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		"Origem", "Origem", "Origem",; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Veículo"
		"Programa Origem", "Programa Origem", "Programa Origem",;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Veículo Comboio'
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'', 0, X3_USADO_RESERV, '', '',;//F3,Nivel,Reserv,Check,Trigger
		'S', 'N', 'A', 'R', '',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'', '', '',;//Box Port.,Box Esp.,Box Ing.
		'', '', '', '', '',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'N', '', '', '', ' ', ' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
						
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdSX3Loc
Realiza criação de campos referentes a parte de Abastecimento.

@author Pedro Henrique Soares de Souza
@since 17/08/2015
/*/
//---------------------------------------------------------------------
Static Function fUpdSX3Abs()

	Local nTamCodPro := TamSX3("B2_COD")[1]
	
	//---------------------------------------------------------------------
	//TV4 - Complemento do Comboio   
	//---------------------------------------------------------------------
	aAdd(aSX3, {"TV4",Nil,"TV4_FILIAL","C",nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		"@!",;//Picture
		"",;//Valid
		X3_NAOUSADO_USADO,;//Usado
		"",;//Relacao
		"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {"TV4",Nil,"TV4_COMBOI","C",TAMSX3("A2_COD")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Comboio"###"Comboio"###"Comboio"
		STR0025,STR0025,STR0025,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Comboio"###"Comboio"###"Comboio"
		"@!",;//Picture
		"",;//Valid
		X3_NAOALTERA_USADO,;//Usado
		"",;//Relacao
		"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","N","",""," ",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","001","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {"TV4",Nil,"TV4_LOJA","C",TAMSX3("A2_LOJA")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0097,STR0097,STR0097,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Loja"###"Loja"###"Loja"
		STR0097,STR0097,STR0097,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Loja"###"Loja"###"Loja"
		"@!",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3, {"TV4",Nil,"TV4_BOMBA","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0151,STR0151,STR0151,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Bomba"###"Bomba"###"Bomba"
		STR0151,STR0151,STR0151,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Bomba"###"Bomba"###"Bomba"
		"@!",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3, {"TV4",Nil,"TV4_TANQUE","C",2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0152,STR0152,STR0152,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Tanque"###"Tanque"###"Tanque"
		STR0152,STR0152,STR0152,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tanque"###"Tanque"###"Tanque"
		"@!",;//Picture
		"",;//Valid
		X3_EMUSO_USADO,;//Usado
		"",;//Relacao
		"",0,X3_OBRIGAT_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
		"",;	//VldUser
		"","","",;//Box Port.,Box Esp.,Box Ing.
		"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
		"N","","","N","N","N"}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
	//---------------------------------------------------------------------
	//TVJ - Planilha de Abastecimento
	//---------------------------------------------------------------------
	aAdd(aSX3, {'TVJ',Nil,'TVJ_FILIAL','C',nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		'@!',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3, {'TVJ',Nil,'TVJ_FOLHA','C',TAMSX3("TTA_FOLHA")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0625,STR0625,STR0625,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Folha"
		STR0625,STR0625,STR0625,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Folha"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','018','',; //PictVar,When,Ini BRW,GRP SXG,Folder
	'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3, {'TVJ',Nil,'TVJ_OBRA','C',nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0628,STR0628,STR0628,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"
		STR0628,STR0628,STR0628,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_POSTO','C',TAMSX3('A2_COD')[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0025,STR0025,STR0025,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Comboio"
		STR0025,STR0025,STR0025,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Comboio"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','001','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3, {'TVJ',Nil,'TVJ_LOJA','C',TAMSX3('A2_LOJA')[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0097,STR0097,STR0097,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Loja"
		STR0097,STR0097,STR0097,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Loja"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','002','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_DTABAS','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0109,STR0109,STR0109,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Data"
		STR0109,STR0109,STR0109,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Data"
		'99/99/9999',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_CCUSTO','C',TAMSX3("CTT_CUSTO")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0555,STR0555,STR0555,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Centro Custo"
		STR0555,STR0555,STR0555,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Centro Custo"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','004','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0537,STR0537,STR0537,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Status"
		STR0537,STR0537,STR0537,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Status"
		'@!',;//Picture
		"Pertence('12')",;//Valid
		X3_NAOALTERA_USADO,;//Usado
		"If(Inclui,'1',TVJ->TVJ_STATUS)",;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		STR0629,STR0629,STR0629,;//Box Port.,Box Esp.,Box Ing.//"1=Pendente;2=Preenchido"
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_PROD01','C',nTamCodPro,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0630,STR0630,STR0630,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Produto 1"
		STR0630,STR0630,STR0630,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Produto 1"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_DESC01','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0631,STR0631,STR0631,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Desc. 1"
		STR0631,STR0631,STR0631,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Desc. 1"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_PROD02','C',nTamCodPro,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0632,STR0632,STR0632,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Produto 2"
		STR0632,STR0632,STR0632,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Produto 2"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_DESC02','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0633,STR0633,STR0633,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Desc. 2"
		STR0633,STR0633,STR0633,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Desc. 2"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_PROD03','C',nTamCodPro,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0634,STR0634,STR0634,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Produto 3"
		STR0634,STR0634,STR0634,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Produto 3"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_DESC03','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0635,STR0635,STR0635,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Desc. 3"
		STR0635,STR0635,STR0635,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Desc. 3"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_PROD04','C',nTamCodPro,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0636,STR0636,STR0636,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Produto 4"
		STR0636,STR0636,STR0636,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Produto 4"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_DESC04','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0637,STR0637,STR0637,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Desc. 4"
		STR0637,STR0637,STR0637,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Desc. 4"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_PROD05','C',nTamCodPro,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0638,STR0638,STR0638,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Produto 5"
		STR0638,STR0638,STR0638,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Produto 5"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3, {'TVJ',Nil,'TVJ_DESC05','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0639,STR0639,STR0639,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Desc. 5"
		STR0639,STR0639,STR0639,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Desc. 5"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_PROD06','C',nTamCodPro,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0640,STR0640,STR0640,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Produto 6"
		STR0640,STR0640,STR0640,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Produto 6"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TVJ',Nil,'TVJ_DESC06','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0641,STR0641,STR0641,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Desc. 6"
		STR0641,STR0641,STR0641,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Desc. 6"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
		aAdd(aSX3, {'TVJ',Nil,'TVJ_PROD07','C',nTamCodPro,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0642,STR0642,STR0642,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Produto 7"
		STR0642,STR0642,STR0642,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Produto 7"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
		aAdd(aSX3, {'TVJ',Nil,'TVJ_DESC07','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0643,STR0643,STR0643,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Desc. 7"
		STR0643,STR0643,STR0643,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Desc. 7"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TVJ',Nil,'TVJ_USUARI','C',25,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0352,STR0352,STR0352,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Usuario"
		STR0352,STR0352,STR0352,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Usuario"
		'',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'cUsername',;//Relacao
		'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	//---------------------------------------------------------------------
	//TVP - Bens da Planilha
	//---------------------------------------------------------------------
	aAdd(aSX3, {'TVP',Nil,'TVP_FILIAL','C',nSizeFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Filial"
		STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Filial do Sistema"
		'@!',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3, {'TVP',Nil,'TVP_FOLHA','C',TAMSX3("TTA_FOLHA")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0625,STR0625,STR0625,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Folha"
		STR0625,STR0625,STR0625,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Folha"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','018','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3, {'TVP',Nil,'TVP_CODBEM','C',TamSX3("T9_CODBEM")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0644,STR0644,STR0644,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Cod. Bem"
		STR0644,STR0644,STR0644,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Cod. Bem"
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
			
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdSX3Loc
Realiza criação de campos referentes a parte de Material Rodante.

@author Pedro Henrique Soares de Souza
@since 17/08/2015
/*/
//---------------------------------------------------------------------
Static Function fUpdSX3MtR()

	//---------------------------------------------------------------------
	//TV5 - Especif. Material Rodante      
	//---------------------------------------------------------------------
	aAdd(aSX3,{"TV5","01","TV5_FILIAL","C",nSizeFil,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,;          //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;         //Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		"@!",;                                                                                  //Picture
		"" ,;                                                                                   //Valid
		X3_NAOUSADO_USADO,;                                                               //Usado
		" " ,;                                                                  //Relacao
		" ",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
		"S","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",;                                                                   //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "     })                                                      //PictVar,When,Ini BRW,GRP SXG,Folder
	              	
	aAdd(aSX3,{"TV5",Nil,"TV5_CODBEM","C",16,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0026,STR0026,STR0026,; //"Bem"###"Bem"###"Bem"
		STR0026,STR0026,STR0026,; //"Bem"###"Bem"###"Bem"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_LARSAP","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0153,STR0153,STR0153,; //"Larg.Sapatas"###"Larg.Sapatas"###"Larg.Sapatas"
		STR0154,STR0154,STR0154,; //"Largura Sapatas"###"Largura Sapatas"###"Largura Sapatas"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV5",Nil,"TV5_NUMSEC","N",4,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0155,STR0155,STR0155,; //"Núm. Secões"###"Núm. Secões"###"Núm. Secões"
		STR0156,STR0156,STR0156,; //"Número de Seções"###"Número de Seções"###"Número de Seções"
		"@E 9,999",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_TIPEST","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0157,STR0157,STR0157,; //"Tipo Esteira"###"Tipo Esteira"###"Tipo Esteira"
		STR0157,STR0157,STR0157,; //"Tipo Esteira"###"Tipo Esteira"###"Tipo Esteira"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0158,STR0158,STR0158,;	//Box Port.,Box Esp.,Box Ing. //"1=Selada;2=Seleda e Lubrificada"###"1=Selada;2=Seleda e Lubrificada"###"1=Selada;2=Seleda e Lubrificada"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV5",Nil,"TV5_ELOESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0159,STR0159,STR0159,; //"Elo Esquerdo"###"Elo Esquerdo"###"Elo Esquerdo"
		STR0160,STR0160,STR0160,; //"Medida Elo Esquerdo"###"Medida Elo Esquerdo"###"Medida Elo Esquerdo"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_ELODIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0161,STR0161,STR0161,; //"Elo Direito"###"Elo Direito"###"Elo Direito"
		STR0162,STR0162,STR0162,; //"Medida Elo Direito"###"Medida Elo Direito"###"Medida Elo Direito"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMELO","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_NUMPEC","N",4,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0165,STR0165,STR0165,; //"Núm. Peças"###"Núm. Peças"###"Núm. Peças"
		STR0166,STR0166,STR0166,; //"Número Peças"###"Número Peças"###"Número Peças"
		"@E 9,999",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_BUCESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0167,STR0167,STR0167,; //"Bucha Esquer"###"Bucha Esquer"###"Bucha Esquer"
		STR0168,STR0168,STR0168,; //"Bucha Esquerda"###"Bucha Esquerda"###"Bucha Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_BUCDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0169,STR0169,STR0169,; //"Bucha Dir."###"Bucha Dir."###"Bucha Dir."
		STR0170,STR0170,STR0170,; //"Bucha Direito"###"Bucha Direito"###"Bucha Direito"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMBUC","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_GIRADA","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0171,STR0171,STR0171,; //"Giradas"###"Giradas"###"Giradas"
		STR0171,STR0171,STR0171,; //"Giradas"###"Giradas"###"Giradas"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0077,STR0077,STR0077,;	//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TV5",Nil,"TV5_SAPESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0172,STR0172,STR0172,; //"Sapata Esq."###"Sapata Esq."###"Sapata Esq."
		STR0173,STR0173,STR0173,; //"Sapata Esquerda"###"Sapata Esquerda"###"Sapata Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_SAPDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0174,STR0174,STR0174,; //"Sapata Dir."###"Sapata Dir."###"Sapata Dir."
		STR0175,STR0175,STR0175,; //"Sapata Direita"###"Sapata Direita"###"Sapata Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMSAP","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_GARSIM","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0176,STR0176,STR0176,; //"Garra Simp."###"Garra Simp."###"Garra Simp."
		STR0177,STR0177,STR0177,; //"Garra Simples"###"Garra Simples"###"Garra Simples"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0077,STR0077,STR0077,;	//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RDDESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0178,STR0178,STR0178,; //"Roda G.D.Es."###"Roda G.D.Es."###"Roda G.D.Es."
		STR0179,STR0179,STR0179,; //"Roda Guia Diant.Esquerda"###"Roda Guia Diant.Esquerda"###"Roda Guia Diant.Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RDDDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0180,STR0180,STR0180,; //"Roda G.D.Dir"###"Roda G.D.Dir"###"Roda G.D.Dir"
		STR0181,STR0181,STR0181,; //"Roda Guia Diant.Direita"###"Roda Guia Diant.Direita"###"Roda Guia Diant.Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRDD","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TV5",Nil,"TV5_RDTESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0182,STR0182,STR0182,; //"Roda G.T.Es."###"Roda G.T.Es."###"Roda G.T.Es."
		STR0183,STR0183,STR0183,; //"Roda Guia Tras.Esquerda"###"Roda Guia Tras.Esquerda"###"Roda Guia Tras.Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RDTDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0184,STR0184,STR0184,; //"Roda G.T.Dir"###"Roda G.T.Dir"###"Roda G.T.Dir"
		STR0185,STR0185,STR0185,; //"Roda Guia Tras.Direita"###"Roda Guia Tras.Direita"###"Roda Guia Tras.Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRDT","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RS1ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0186,STR0186,STR0186,; //"Rol.Sup1 Esq"###"Rol.Sup1 Esq"###"Rol.Sup1 Esq"
		STR0187,STR0187,STR0187,; //"Roletes Superior 1 Esq."###"Roletes Superior 1 Esq."###"Roletes Superior 1 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RS1DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0188,STR0188,STR0188,; //"Rol.Sup1 Dir"###"Rol.Sup1 Dir"###"Rol.Sup1 Dir"
		STR0189,STR0189,STR0189,; //"Roletes Superior 1 Dir."###"Roletes Superior 1 Dir."###"Roletes Superior 1 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
			
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRS1","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RS2ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0190,STR0190,STR0190,; //"Rol.Sup2 Esq"###"Rol.Sup2 Esq"###"Rol.Sup2 Esq"
		STR0191,STR0191,STR0191,; //"Roletes Superior 2 Esq."###"Roletes Superior 2 Esq."###"Roletes Superior 2 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
			
	aAdd(aSX3,{"TV5",Nil,"TV5_RS2DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0192,STR0192,STR0192,; //"Rol.Sup2 Dir"###"Rol.Sup2 Dir"###"Rol.Sup2 Dir"
		STR0193,STR0193,STR0193,; //"Roletes Superior 2 Dir."###"Roletes Superior 2 Dir."###"Roletes Superior 2 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRS2","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
			
	aAdd(aSX3,{"TV5",Nil,"TV5_RE1ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0194,STR0194,STR0194,; //"Rol.Est1 Esq"###"Rol.Est1 Esq"###"Rol.Est1 Esq"
		STR0195,STR0195,STR0195,; //"Roletes Esteira 1 Esq."###"Roletes Esteira 1 Esq."###"Roletes Esteira 1 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RE1DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0196,STR0196,STR0196,; //"Rol.Est1 Dir"###"Rol.Est1 Dir"###"Rol.Est1 Dir"
		STR0197,STR0197,STR0197,; //"Roletes Esteira 1 Dir."###"Roletes Esteira 1 Dir."###"Roletes Esteira 1 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
			
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRE1","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_FLARE1","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0199,STR0199,STR0199,; //"Flange RE1"###"Flange RE1"###"Flange RE1"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RE2ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0201,STR0201,STR0201,; //"Rol.Est2 Esq"###"Rol.Est2 Esq"###"Rol.Est2 Esq"
		STR0202,STR0202,STR0202,; //"Roletes Esteira 2 Esq."###"Roletes Esteira 2 Esq."###"Roletes Esteira 2 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RE2DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0203,STR0203,STR0203,; //"Rol.Est2 Dir"###"Rol.Est2 Dir"###"Rol.Est2 Dir"
		STR0204,STR0204,STR0204,; //"Roletes Esteira 2 Dir."###"Roletes Esteira 2 Dir."###"Roletes Esteira 2 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRE2","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_FLARE2","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0205,STR0205,STR0205,; //"Flange RE2"###"Flange RE2"###"Flange RE2"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
																                                                                                                                        
	aAdd(aSX3,{"TV5",Nil,"TV5_RE3ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0206,STR0206,STR0206,; //"Rol.Est3 Esq"###"Rol.Est3 Esq"###"Rol.Est3 Esq"
		STR0207,STR0207,STR0207,; //"Roletes Esteira 3 Esq."###"Roletes Esteira 3 Esq."###"Roletes Esteira 3 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RE3DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0208,STR0208,STR0208,; //"Rol.Est3 Dir"###"Rol.Est3 Dir"###"Rol.Est3 Dir"
		STR0209,STR0209,STR0209,; //"Roletes Esteira 3 Dir."###"Roletes Esteira 3 Dir."###"Roletes Esteira 3 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRE3","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TV5",Nil,"TV5_FLARE3","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0210,STR0210,STR0210,; //"Flange RE3"###"Flange RE3"###"Flange RE3"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RE4ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0211,STR0211,STR0211,; //"Rol.Est4 Esq"###"Rol.Est4 Esq"###"Rol.Est4 Esq"
		STR0212,STR0212,STR0212,; //"Roletes Esteira 4 Esq."###"Roletes Esteira 4 Esq."###"Roletes Esteira 4 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RE4DIR","N",7,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0213,STR0213,STR0213,; //"Rol.Est4 Dir"###"Rol.Est4 Dir"###"Rol.Est4 Dir"
		STR0214,STR0214,STR0214,; //"Roletes Esteira 4 Dir."###"Roletes Esteira 4 Dir."###"Roletes Esteira 4 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRE4","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_FLARE4","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0215,STR0215,STR0215,; //"Flange RE4"###"Flange RE4"###"Flange RE4"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	                                                                                      
	aAdd(aSX3,{"TV5",Nil,"TV5_RE5ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0216,STR0216,STR0216,; //"Rol.Est5 Esq"###"Rol.Est5 Esq"###"Rol.Est5 Esq"
		STR0217,STR0217,STR0217,; //"Roletes Esteira 5 Esq."###"Roletes Esteira 5 Esq."###"Roletes Esteira 5 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RE5DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0218,STR0218,STR0218,; //"Rol.Est5 Dir"###"Rol.Est5 Dir"###"Rol.Est5 Dir"
		STR0219,STR0219,STR0219,; //"Roletes Esteira 5 Dir."###"Roletes Esteira 5 Dir."###"Roletes Esteira 5 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRE5","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_FLARE5","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0220,STR0220,STR0220,; //"Flange RE5"###"Flange RE5"###"Flange RE5"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV5",Nil,"TV5_RE6ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0221,STR0221,STR0221,; //"Rol.Est6 Esq"###"Rol.Est6 Esq"###"Rol.Est6 Esq"
		STR0222,STR0222,STR0222,; //"Roletes Esteira 6 Esq."###"Roletes Esteira 6 Esq."###"Roletes Esteira 6 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RE6DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0223,STR0223,STR0223,; //"Rol.Est6 Dir"###"Rol.Est6 Dir"###"Rol.Est6 Dir"
		STR0224,STR0224,STR0224,; //"Roletes Esteira 6 Dir."###"Roletes Esteira 6 Dir."###"Roletes Esteira 6 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRE6","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_FLARE6","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0225,STR0225,STR0225,; //"Flange RE6"###"Flange RE6"###"Flange RE6"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV5",Nil,"TV5_RE7ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0226,STR0226,STR0226,; //"Rol.Est7 Esq"###"Rol.Est7 Esq"###"Rol.Est7 Esq"
		STR0227,STR0227,STR0227,; //"Roletes Esteira 7 Esq."###"Roletes Esteira 7 Esq."###"Roletes Esteira 7 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RE7DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0228,STR0228,STR0228,; //"Rol.Est7 Dir"###"Rol.Est7 Dir"###"Rol.Est7 Dir"
		STR0229,STR0229,STR0229,; //"Roletes Esteira 7 Dir."###"Roletes Esteira 7 Dir."###"Roletes Esteira 7 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRE7","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_FLARE7","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0230,STR0230,STR0230,; //"Flange RE7"###"Flange RE7"###"Flange RE7"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RE8ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0231,STR0231,STR0231,; //"Rol.Est8 Esq"###"Rol.Est8 Esq"###"Rol.Est8 Esq"
		STR0232,STR0232,STR0232,; //"Roletes Esteira 8 Esq."###"Roletes Esteira 8 Esq."###"Roletes Esteira 8 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RE8DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0233,STR0233,STR0233,; //"Rol.Est8 Dir"###"Rol.Est8 Dir"###"Rol.Est8 Dir"
		STR0234,STR0234,STR0234,; //"Roletes Esteira 8 Dir."###"Roletes Esteira 8 Dir."###"Roletes Esteira 8 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRE8","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_FLARE8","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0235,STR0235,STR0235,; //"Flange RE8"###"Flange RE8"###"Flange RE8"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV5",Nil,"TV5_RDMESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0236,STR0236,STR0236,; //"Roda Mot.Es."###"Roda Mot.Es."###"Roda Mot.Es."
		STR0237,STR0237,STR0237,; //"Rodas Motrizes Esquerda"###"Rodas Motrizes Esquerda"###"Rodas Motrizes Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_RDMDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0238,STR0238,STR0238,; //"Roda Mot.Dir"###"Roda Mot.Dir"###"Roda Mot.Dir"
		STR0239,STR0239,STR0239,; //"Rodas Motrizes Direita"###"Rodas Motrizes Direita"###"Rodas Motrizes Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV5",Nil,"TV5_UMRDM","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	//---------------------------------------------------------------------
	//TVK - Percentuais Desgastes Limite       
	//---------------------------------------------------------------------
	aAdd(aSX3,{"TVK","01","TVK_FILIAL","C",nSizeFil,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,;          //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;         //Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		"@!",;                                                                                  //Picture
		"" ,;                                                                                   //Valid
		X3_NAOUSADO_USADO,;                                                               //Usado
		" " ,;                                                                  //Relacao
		" ",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
		"S","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",;                                                                   //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "     })                                                      //PictVar,When,Ini BRW,GRP SXG,Folder
	              	
	aAdd(aSX3,{"TVK",Nil,"TVK_CODBEM","C",16,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0026,STR0026,STR0026,; //"Bem"###"Bem"###"Bem"
		STR0026,STR0026,STR0026,; //"Bem"###"Bem"###"Bem"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TVK",Nil,"TVK_SERVIC","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST3",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SEQREL","C",3,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0241,STR0241,STR0241,; //"Sequencia"###"Sequencia"###"Sequencia"
		STR0241,STR0241,STR0241,; //"Sequencia"###"Sequencia"###"Sequencia"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TVK",Nil,"TVK_ELOPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0242,STR0242,STR0242,; //"% Aviso Elo"###"% Aviso Elo"###"% Aviso Elo"
		STR0242,STR0242,STR0242,; //"% Aviso Elo"###"% Aviso Elo"###"% Aviso Elo"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_ELOPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0243,STR0243,STR0243,; //"%Elo GeraOS"###"%Elo GeraOS"###"%Elo GeraOS"
		STR0244,STR0244,STR0244,; //"%Desgaste Elo GeraOS"###"%Desgaste Elo GeraOS"###"%Desgaste Elo GeraOS"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERELO","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_BUCPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0246,STR0246,STR0246,; //"%Bucha Aviso"###"%Bucha Aviso"###"%Bucha Aviso"
		STR0247,STR0247,STR0247,; //"Bucha Aviso"###"Bucha Aviso"###"Bucha Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_BUCPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0248,STR0249,STR0249,; //"%Bucha O.S."###"Bucha O.S."###"Bucha O.S."
		STR0250,STR0250,STR0250,; //"%Bucha Gera O.S."###"%Bucha Gera O.S."###"%Bucha Gera O.S."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERBUC","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SAPPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0251,STR0251,STR0251,; //"%Sapata Avi."###"%Sapata Avi."###"%Sapata Avi."
		STR0252,STR0252,STR0252,; //"%Sapata Aviso"###"%Sapata Aviso"###"%Sapata Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SAPPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0253,STR0253,STR0253,; //"%Sapata O.S."###"%Sapata O.S."###"%Sapata O.S."
		STR0254,STR0254,STR0254,; //"%Sapata Gera O.S."###"%Sapata Gera O.S."###"%Sapata Gera O.S."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
			
	aAdd(aSX3,{"TVK",Nil,"TVK_SERSAP","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RDDPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0255,STR0255,STR0255,; //"Roda G.D.Av."###"Roda G.D.Av."###"Roda G.D.Av."
		STR0256,STR0256,STR0256,; //"Roda Guia Diant.Aviso"###"Roda Guia Diant.Aviso"###"Roda Guia Diant.Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
			
	aAdd(aSX3,{"TVK",Nil,"TVK_RDDPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0257,STR0257,STR0257,; //"Roda G.D.O.S"###"Roda G.D.O.S"###"Roda G.D.O.S"
		STR0258,STR0258,STR0258,; //"Roda Guia Diant. O.S."###"Roda Guia Diant. O.S."###"Roda Guia Diant. O.S."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRDD","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RDTPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0259,STR0259,STR0259,; //"Roda G.T.Av."###"Roda G.T.Av."###"Roda G.T.Av."
		STR0260,STR0260,STR0260,; //"Roda Guia Tras.Aviso"###"Roda Guia Tras.Aviso"###"Roda Guia Tras.Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RDTPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0261,STR0261,STR0261,; //"Roda G.T.O.S"###"Roda G.T.O.S"###"Roda G.T.O.S"
		STR0262,STR0262,STR0262,; //"Roda Guia Tras. O.S."###"Roda Guia Tras. O.S."###"Roda Guia Tras. O.S."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRDT","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RS1PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0263,STR0263,STR0263,; //"Rol.Sup1 %AV"###"Rol.Sup1 %AV"###"Rol.Sup1 %AV"
		STR0264,STR0264,STR0265,; //"Roletes Superior 1 % Aviso"###"Roletes Superior 1 % Aviso"###"Roletes Superior 1 %Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RS1POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0266,STR0266,STR0266,; //"Rol.Sup1 %OS"###"Rol.Sup1 %OS"###"Rol.Sup1 %OS"
		STR0189,STR0189,STR0189,; //"Roletes Superior 1 Dir."###"Roletes Superior 1 Dir."###"Roletes Superior 1 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRS1","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RS2PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0267,STR0267,STR0267,; //"Rol.Sup2 %AV"###"Rol.Sup2 %AV"###"Rol.Sup2 %AV"
		STR0268,STR0268,STR0191,; //"Roletes Superior 2 % Aviso"###"Roletes Superior 2 % Aviso"###"Roletes Superior 2 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RS2POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0269,STR0269,STR0269,; //"Rol.Sup2 %OS"###"Rol.Sup2 %OS"###"Rol.Sup2 %OS"
		STR0193,STR0193,STR0193,; //"Roletes Superior 2 Dir."###"Roletes Superior 2 Dir."###"Roletes Superior 2 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRS2","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE1PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0270,STR0270,STR0270,; //"Rol.Est1 %AV"###"Rol.Est1 %AV"###"Rol.Est1 %AV"
		STR0271,STR0271,STR0271,; //"Roletes Esteira 1 % Aviso"###"Roletes Esteira 1 % Aviso"###"Roletes Esteira 1 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE1POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0272,STR0272,STR0272,; //"Rol.Est1 %OS"###"Rol.Est1 %OS"###"Rol.Est1 %OS"
		STR0197,STR0197,STR0197,; //"Roletes Esteira 1 Dir."###"Roletes Esteira 1 Dir."###"Roletes Esteira 1 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRE1","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE2PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0273,STR0273,STR0273,; //"Rol.Est2 %AV"###"Rol.Est2 %AV"###"Rol.Est2 %AV"
		STR0274,STR0274,STR0274,; //"Roletes Esteira 2 % Aviso"###"Roletes Esteira 2 % Aviso"###"Roletes Esteira 2 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE2POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0275,STR0275,STR0275,; //"Rol.Est2 %OS"###"Rol.Est2 %OS"###"Rol.Est2 %OS"
		STR0204,STR0204,STR0204,; //"Roletes Esteira 2 Dir."###"Roletes Esteira 2 Dir."###"Roletes Esteira 2 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRE2","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE3PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0276,STR0276,STR0276,; //"Rol.Est3 %AV"###"Rol.Est3 %AV"###"Rol.Est3 %AV"
		STR0277,STR0277,STR0277,; //"Roletes Esteira 3 % Aviso"###"Roletes Esteira 3 % Aviso"###"Roletes Esteira 3 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE3POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0278,STR0278,STR0278,; //"Rol.Est3 %OS"###"Rol.Est3 %OS"###"Rol.Est3 %OS"
		STR0209,STR0209,STR0209,; //"Roletes Esteira 3 Dir."###"Roletes Esteira 3 Dir."###"Roletes Esteira 3 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRE3","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE4PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0279,STR0279,STR0279,; //"Rol.Est4 %AV"###"Rol.Est4 %AV"###"Rol.Est4 %AV"
		STR0280,STR0280,STR0280,; //"Roletes Esteira 4 % Aviso"###"Roletes Esteira 4 % Aviso"###"Roletes Esteira 4 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE4POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0281,STR0281,STR0281,; //"Rol.Est4 %OS"###"Rol.Est4 %OS"###"Rol.Est4 %OS"
		STR0214,STR0214,STR0214,; //"Roletes Esteira 4 Dir."###"Roletes Esteira 4 Dir."###"Roletes Esteira 4 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
			
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRE4","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE5PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0282,STR0282,STR0282,; //"Rol.Est5 %AV"###"Rol.Est5 %AV"###"Rol.Est5 %AV"
		STR0283,STR0283,STR0283,; //"Roletes Esteira 5 % Aviso"###"Roletes Esteira 5 % Aviso"###"Roletes Esteira 5 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE5POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0284,STR0284,STR0284,; //"Rol.Est5 %OS"###"Rol.Est5 %OS"###"Rol.Est5 %OS"
		STR0219,STR0219,STR0219,; //"Roletes Esteira 5 Dir."###"Roletes Esteira 5 Dir."###"Roletes Esteira 5 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRE5","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE6PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0285,STR0285,STR0285,; //"Rol.Est6 %AV"###"Rol.Est6 %AV"###"Rol.Est6 %AV"
		STR0286,STR0286,STR0286,; //"Roletes Esteira 6 % Aviso"###"Roletes Esteira 6 % Aviso"###"Roletes Esteira 6 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE6POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0287,STR0287,STR0287,; //"Rol.Est6 %OS"###"Rol.Est6 %OS"###"Rol.Est6 %OS"
		STR0224,STR0224,STR0224,; //"Roletes Esteira 6 Dir."###"Roletes Esteira 6 Dir."###"Roletes Esteira 6 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRE6","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE7PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0288,STR0288,STR0288,; //"Rol.Est7 %AV"###"Rol.Est7 %AV"###"Rol.Est7 %AV"
		STR0289,STR0289,STR0289,; //"Roletes Esteira 7 % Aviso"###"Roletes Esteira 7 % Aviso"###"Roletes Esteira 7 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE7POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0290,STR0290,STR0290,; //"Rol.Est7 %OS"###"Rol.Est7 %OS"###"Rol.Est7 %OS"
		STR0229,STR0229,STR0229,; //"Roletes Esteira 7 Dir."###"Roletes Esteira 7 Dir."###"Roletes Esteira 7 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRE7","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE8PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0291,STR0291,STR0291,; //"Rol.Est8 %AV"###"Rol.Est8 %AV"###"Rol.Est8 %AV"
		STR0292,STR0292,STR0292,; //"Roletes Esteira 8 % Aviso"###"Roletes Esteira 8 % Aviso"###"Roletes Esteira 8 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RE8POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0293,STR0293,STR0293,; //"Rol.Est8 %OS"###"Rol.Est8 %OS"###"Rol.Est8 %OS"
		STR0234,STR0234,STR0234,; //"Roletes Esteira 8 Dir."###"Roletes Esteira 8 Dir."###"Roletes Esteira 8 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRE8","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RDMPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0294,STR0294,STR0294,; //"Roda Mot.Av."###"Roda Mot.Av."###"Roda Mot.Av."
		STR0295,STR0295,STR0295,; //"Rodas Motrizes Aviso"###"Rodas Motrizes Aviso"###"Rodas Motrizes Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_RDMPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0296,STR0296,STR0296,; //"Roda Mot.%OS"###"Roda Mot.%OS"###"Roda Mot.%OS"
		STR0297,STR0297,STR0297,; //"Rodas Motrizes %O.S."###"Rodas Motrizes %O.S."###"Rodas Motrizes %O.S."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TVK",Nil,"TVK_SERRDM","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	//---------------------------------------------------------------------
	//TV9 - Medições do Material Rodante       
	//---------------------------------------------------------------------
	aAdd(aSX3,{"TV9","01","TV9_FILIAL","C",nSizeFil,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,;          //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;         //Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		"@!",;                                                                                  //Picture
		"" ,;                                                                                   //Valid
		X3_NAOUSADO_USADO,;                                                               //Usado
		" " ,;                                                                  //Relacao
		" ",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
		"S","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",;                                                                   //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "     })                                                      //PictVar,When,Ini BRW,GRP SXG,Folder
	              	
	aAdd(aSX3,{"TV9",Nil,"TV9_CODBEM","C",16,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0026,STR0026,STR0026,; //"Bem"###"Bem"###"Bem"
		STR0026,STR0026,STR0026,; //"Bem"###"Bem"###"Bem"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_ORDEM","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0358,STR0358,STR0358,; //"Ordem"###"Ordem"###"Ordem"
		STR0359,STR0359,STR0359,; //"Ordem de Servico"###"Ordem de Servico"###"Ordem de Servico"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_PLANO","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0360,STR0360,STR0360,; //"Plano"###"Plano"###"Plano"
		STR0360,STR0360,STR0360,; //"Plano"###"Plano"###"Plano"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_DTMED","D",8,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0361,STR0361,STR0361,; //"Dt.Medicao"###"Dt.Medicao"###"Dt.Medicao"
		STR0362,STR0362,STR0362,; //"Data Medicao"###"Data Medicao"###"Data Medicao"
		"",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_ELOESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0159,STR0159,STR0159,; //"Elo Esquerdo"###"Elo Esquerdo"###"Elo Esquerdo"
		STR0160,STR0160,STR0160,; //"Medida Elo Esquerdo"###"Medida Elo Esquerdo"###"Medida Elo Esquerdo"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_ELODIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0161,STR0161,STR0161,; //"Elo Direito"###"Elo Direito"###"Elo Direito"
		STR0162,STR0162,STR0162,; //"Medida Elo Direito"###"Medida Elo Direito"###"Medida Elo Direito"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_ELOEDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0159,STR0159,STR0159,; //"Elo Esquerdo"###"Elo Esquerdo"###"Elo Esquerdo"
		STR0363,STR0363,STR0363,; //"Desgaste Elo Esquerdo"###"Desgaste Elo Esquerdo"###"Desgaste Elo Esquerdo"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_ELODDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0161,STR0161,STR0161,; //"Elo Direito"###"Elo Direito"###"Elo Direito"
		STR0364,STR0364,STR0364,; //"Desgaste Elo Direito"###"Desgaste Elo Direito"###"Desgaste Elo Direito"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDELO","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
									
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSELO","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0368,STR0368,STR0368,; //"Observacao Elo"###"Observacao Elo"###"Observacao Elo"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_BUCESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0167,STR0167,STR0167,; //"Bucha Esquer"###"Bucha Esquer"###"Bucha Esquer"
		STR0168,STR0168,STR0168,; //"Bucha Esquerda"###"Bucha Esquerda"###"Bucha Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_BUCDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0169,STR0169,STR0169,; //"Bucha Dir."###"Bucha Dir."###"Bucha Dir."
		STR0170,STR0170,STR0170,; //"Bucha Direito"###"Bucha Direito"###"Bucha Direito"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_BUCEDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0167,STR0167,STR0167,; //"Bucha Esquer"###"Bucha Esquer"###"Bucha Esquer"
		STR0369,STR0369,STR0369,; //"Desgaste Bucha Esq."###"Desgaste Bucha Esq."###"Desgaste Bucha Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_BUCDDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0169,STR0169,STR0169,; //"Bucha Dir."###"Bucha Dir."###"Bucha Dir."
		STR0370,STR0370,STR0370,; //"Desgaste Bucha Dir."###"Desgaste Bucha Dir."###"Desgaste Bucha Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDBUC","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSBUC","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0371,STR0371,STR0371,; //"Observacao Buchas"###"Observacao Buchas"###"Observacao Buchas"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_SAPESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0172,STR0172,STR0172,; //"Sapata Esq."###"Sapata Esq."###"Sapata Esq."
		STR0173,STR0173,STR0173,; //"Sapata Esquerda"###"Sapata Esquerda"###"Sapata Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_SAPDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0174,STR0174,STR0174,; //"Sapata Dir."###"Sapata Dir."###"Sapata Dir."
		STR0175,STR0175,STR0175,; //"Sapata Direita"###"Sapata Direita"###"Sapata Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_SAPEDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0172,STR0172,STR0172,; //"Sapata Esq."###"Sapata Esq."###"Sapata Esq."
		STR0372,STR0372,STR0372,; //"Desgaste Sapata Esq."###"Desgaste Sapata Esq."###"Desgaste Sapata Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_SAPDDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0174,STR0174,STR0174,; //"Sapata Dir."###"Sapata Dir."###"Sapata Dir."
		STR0373,STR0373,STR0373,; //"Desgaste Sapata Dir."###"Desgaste Sapata Dir."###"Desgaste Sapata Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDSAP","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSSAP","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0374,STR0374,STR0374,; //"Observacao Sapata"###"Observacao Sapata"###"Observacao Sapata"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RDDESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0178,STR0178,STR0178,; //"Roda G.D.Es."###"Roda G.D.Es."###"Roda G.D.Es."
		STR0179,STR0179,STR0179,; //"Roda Guia Diant.Esquerda"###"Roda Guia Diant.Esquerda"###"Roda Guia Diant.Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RDDDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0180,STR0180,STR0180,; //"Roda G.D.Dir"###"Roda G.D.Dir"###"Roda G.D.Dir"
		STR0181,STR0181,STR0181,; //"Roda Guia Diant.Direita"###"Roda Guia Diant.Direita"###"Roda Guia Diant.Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_RDDEDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0178,STR0178,STR0178,; //"Roda G.D.Es."###"Roda G.D.Es."###"Roda G.D.Es."
		STR0375,STR0375,STR0375,; //"Desgaste Roda Dian.Esq."###"Desgaste Roda Dian.Esq."###"Desgaste Roda Dian.Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RDDDDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0180,STR0180,STR0180,; //"Roda G.D.Dir"###"Roda G.D.Dir"###"Roda G.D.Dir"
		STR0376,STR0376,STR0376,; //"Desgaste Roda Dian.Dir."###"Desgaste Roda Dian.Dir."###"Desgaste Roda Dian.Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRDD","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRDD","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0377,STR0377,STR0377,; //"Observacao RDD"###"Observacao RDD"###"Observacao RDD"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RDTESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0182,STR0182,STR0182,; //"Roda G.T.Es."###"Roda G.T.Es."###"Roda G.T.Es."
		STR0183,STR0183,STR0183,; //"Roda Guia Tras.Esquerda"###"Roda Guia Tras.Esquerda"###"Roda Guia Tras.Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RDTDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0184,STR0184,STR0184,; //"Roda G.T.Dir"###"Roda G.T.Dir"###"Roda G.T.Dir"
		STR0185,STR0185,STR0185,; //"Roda Guia Tras.Direita"###"Roda Guia Tras.Direita"###"Roda Guia Tras.Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RDTEDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0182,STR0182,STR0182,; //"Roda G.T.Es."###"Roda G.T.Es."###"Roda G.T.Es."
		STR0378,STR0378,STR0378,; //"Desgaste Roda Tras.Esq."###"Desgaste Roda Tras.Esq."###"Desgaste Roda Tras.Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RDTDDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0184,STR0184,STR0184,; //"Roda G.T.Dir"###"Roda G.T.Dir"###"Roda G.T.Dir"
		STR0379,STR0379,STR0379,; //"Desgaste Roda Tras.Dir."###"Desgaste Roda Tras.Dir."###"Desgaste Roda Tras.Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRDT","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRDT","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0380,STR0380,STR0380,; //"Observacao RDT"###"Observacao RDT"###"Observacao RDT"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RS1ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0186,STR0186,STR0186,; //"Rol.Sup1 Esq"###"Rol.Sup1 Esq"###"Rol.Sup1 Esq"
		STR0187,STR0187,STR0187,; //"Roletes Superior 1 Esq."###"Roletes Superior 1 Esq."###"Roletes Superior 1 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RS1DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0188,STR0188,STR0188,; //"Rol.Sup1 Dir"###"Rol.Sup1 Dir"###"Rol.Sup1 Dir"
		STR0189,STR0189,STR0189,; //"Roletes Superior 1 Dir."###"Roletes Superior 1 Dir."###"Roletes Superior 1 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RS1EDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0186,STR0186,STR0186,; //"Rol.Sup1 Esq"###"Rol.Sup1 Esq"###"Rol.Sup1 Esq"
		STR0381,STR0381,STR0381,; //"Desgaste Rol.Sup.1 Esq."###"Desgaste Rol.Sup.1 Esq."###"Desgaste Rol.Sup.1 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RS1DDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0188,STR0188,STR0188,; //"Rol.Sup1 Dir"###"Rol.Sup1 Dir"###"Rol.Sup1 Dir"
		STR0382,STR0382,STR0382,; //"Desgaste Rol.Sup.1 Dir."###"Desgaste Rol.Sup.1 Dir."###"Desgaste Rol.Sup.1 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRS1","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRS1","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0383,STR0383,STR0383,; //"Observacao RS1"###"Observacao RS1"###"Observacao RS1"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RS2ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0190,STR0190,STR0190,; //"Rol.Sup2 Esq"###"Rol.Sup2 Esq"###"Rol.Sup2 Esq"
		STR0191,STR0191,STR0191,; //"Roletes Superior 2 Esq."###"Roletes Superior 2 Esq."###"Roletes Superior 2 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RS2DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0192,STR0192,STR0192,; //"Rol.Sup2 Dir"###"Rol.Sup2 Dir"###"Rol.Sup2 Dir"
		STR0193,STR0193,STR0193,; //"Roletes Superior 2 Dir."###"Roletes Superior 2 Dir."###"Roletes Superior 2 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RS2EDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0190,STR0190,STR0190,; //"Rol.Sup2 Esq"###"Rol.Sup2 Esq"###"Rol.Sup2 Esq"
		STR0384,STR0384,STR0384,; //"Desgaste Rol.Sup.2 Esq."###"Desgaste Rol.Sup.2 Esq."###"Desgaste Rol.Sup.2 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RS2DDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0192,STR0192,STR0192,; //"Rol.Sup2 Dir"###"Rol.Sup2 Dir"###"Rol.Sup2 Dir"
		STR0385,STR0385,STR0385,; //"Desgaste Rol.Sup.2 Dir."###"Desgaste Rol.Sup.2 Dir."###"Desgaste Rol.Sup.2 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRS2","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRS2","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0386,STR0386,STR0386,; //"Observacao RS2"###"Observacao RS2"###"Observacao RS2"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE1ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0194,STR0194,STR0194,; //"Rol.Est1 Esq"###"Rol.Est1 Esq"###"Rol.Est1 Esq"
		STR0195,STR0195,STR0195,; //"Roletes Esteira 1 Esq."###"Roletes Esteira 1 Esq."###"Roletes Esteira 1 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE1DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0196,STR0196,STR0196,; //"Rol.Est1 Dir"###"Rol.Est1 Dir"###"Rol.Est1 Dir"
		STR0197,STR0197,STR0197,; //"Roletes Esteira 1 Dir."###"Roletes Esteira 1 Dir."###"Roletes Esteira 1 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE1EDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0194,STR0194,STR0194,; //"Rol.Est1 Esq"###"Rol.Est1 Esq"###"Rol.Est1 Esq"
		STR0387,STR0387,STR0387,; //"Desgaste Rol.Est.1 Esq."###"Desgaste Rol.Est.1 Esq."###"Desgaste Rol.Est.1 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE1DDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0196,STR0196,STR0196,; //"Rol.Est1 Dir"###"Rol.Est1 Dir"###"Rol.Est1 Dir"
		STR0388,STR0388,STR0388,; //"Desgaste Rol.Est.1 Dir."###"Desgaste Rol.Est.1 Dir."###"Desgaste Rol.Est.1 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRE1","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRE1","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0389,STR0389,STR0389,; //"Observacao RE1"###"Observacao RE1"###"Observacao RE1"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_FLARE1","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0199,STR0199,STR0199,; //"Flange RE1"###"Flange RE1"###"Flange RE1"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE2ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0201,STR0201,STR0201,; //"Rol.Est2 Esq"###"Rol.Est2 Esq"###"Rol.Est2 Esq"
		STR0202,STR0202,STR0202,; //"Roletes Esteira 2 Esq."###"Roletes Esteira 2 Esq."###"Roletes Esteira 2 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE2DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0203,STR0203,STR0203,; //"Rol.Est2 Dir"###"Rol.Est2 Dir"###"Rol.Est2 Dir"
		STR0204,STR0204,STR0204,; //"Roletes Esteira 2 Dir."###"Roletes Esteira 2 Dir."###"Roletes Esteira 2 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE2EDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0201,STR0201,STR0201,; //"Rol.Est2 Esq"###"Rol.Est2 Esq"###"Rol.Est2 Esq"
		STR0390,STR0390,STR0390,; //"Desgaste Rol.Est.2 Esq."###"Desgaste Rol.Est.2 Esq."###"Desgaste Rol.Est.2 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE2DDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0203,STR0203,STR0203,; //"Rol.Est2 Dir"###"Rol.Est2 Dir"###"Rol.Est2 Dir"
		STR0391,STR0391,STR0391,; //"Desgaste Rol.Est.2 Dir."###"Desgaste Rol.Est.2 Dir."###"Desgaste Rol.Est.2 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRE2","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRE2","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0392,STR0392,STR0392,; //"Observacao RE2"###"Observacao RE2"###"Observacao RE2"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_FLARE2","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0205,STR0205,STR0205,; //"Flange RE2"###"Flange RE2"###"Flange RE2"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
																                                                                                                                        
	aAdd(aSX3,{"TV9",Nil,"TV9_RE3ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0206,STR0206,STR0206,; //"Rol.Est3 Esq"###"Rol.Est3 Esq"###"Rol.Est3 Esq"
		STR0207,STR0207,STR0207,; //"Roletes Esteira 3 Esq."###"Roletes Esteira 3 Esq."###"Roletes Esteira 3 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE3DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0208,STR0208,STR0208,; //"Rol.Est3 Dir"###"Rol.Est3 Dir"###"Rol.Est3 Dir"
		STR0209,STR0209,STR0209,; //"Roletes Esteira 3 Dir."###"Roletes Esteira 3 Dir."###"Roletes Esteira 3 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE3EDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0206,STR0206,STR0206,; //"Rol.Est3 Esq"###"Rol.Est3 Esq"###"Rol.Est3 Esq"
		STR0393,STR0393,STR0393,; //"Desgaste Rol.Est.3 Esq."###"Desgaste Rol.Est.3 Esq."###"Desgaste Rol.Est.3 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE3DDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0208,STR0208,STR0208,; //"Rol.Est3 Dir"###"Rol.Est3 Dir"###"Rol.Est3 Dir"
		STR0394,STR0394,STR0394,; //"Desgaste Rol.Est.3 Dir."###"Desgaste Rol.Est.3 Dir."###"Desgaste Rol.Est.3 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRE3","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRE3","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0395,STR0395,STR0395,; //"Observacao RE3"###"Observacao RE3"###"Observacao RE3"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_FLARE3","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0210,STR0210,STR0210,; //"Flange RE3"###"Flange RE3"###"Flange RE3"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE4ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0211,STR0211,STR0211,; //"Rol.Est4 Esq"###"Rol.Est4 Esq"###"Rol.Est4 Esq"
		STR0212,STR0212,STR0212,; //"Roletes Esteira 4 Esq."###"Roletes Esteira 4 Esq."###"Roletes Esteira 4 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE4DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0213,STR0213,STR0213,; //"Rol.Est4 Dir"###"Rol.Est4 Dir"###"Rol.Est4 Dir"
		STR0214,STR0214,STR0214,; //"Roletes Esteira 4 Dir."###"Roletes Esteira 4 Dir."###"Roletes Esteira 4 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE4EDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0211,STR0211,STR0211,; //"Rol.Est4 Esq"###"Rol.Est4 Esq"###"Rol.Est4 Esq"
		STR0396,STR0396,STR0396,; //"Desgaste Rol.Est.4 Esq."###"Desgaste Rol.Est.4 Esq."###"Desgaste Rol.Est.4 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE4DDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0213,STR0213,STR0213,; //"Rol.Est4 Dir"###"Rol.Est4 Dir"###"Rol.Est4 Dir"
		STR0397,STR0397,STR0397,; //"Desgaste Rol.Est.4 Dir."###"Desgaste Rol.Est.4 Dir."###"Desgaste Rol.Est.4 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRE4","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRE4","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0398,STR0398,STR0398,; //"Observacao RE4"###"Observacao RE4"###"Observacao RE4"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_FLARE4","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0215,STR0215,STR0215,; //"Flange RE4"###"Flange RE4"###"Flange RE4"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	                                                                                      
	aAdd(aSX3,{"TV9",Nil,"TV9_RE5ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0216,STR0216,STR0216,; //"Rol.Est5 Esq"###"Rol.Est5 Esq"###"Rol.Est5 Esq"
		STR0217,STR0217,STR0217,; //"Roletes Esteira 5 Esq."###"Roletes Esteira 5 Esq."###"Roletes Esteira 5 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE5DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0218,STR0218,STR0218,; //"Rol.Est5 Dir"###"Rol.Est5 Dir"###"Rol.Est5 Dir"
		STR0219,STR0219,STR0219,; //"Roletes Esteira 5 Dir."###"Roletes Esteira 5 Dir."###"Roletes Esteira 5 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE5EDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0216,STR0216,STR0216,; //"Rol.Est5 Esq"###"Rol.Est5 Esq"###"Rol.Est5 Esq"
		STR0399,STR0399,STR0399,; //"Desgaste Rol.Est.5 Esq."###"Desgaste Rol.Est.5 Esq."###"Desgaste Rol.Est.5 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE5DDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0218,STR0218,STR0218,; //"Rol.Est5 Dir"###"Rol.Est5 Dir"###"Rol.Est5 Dir"
		STR0400,STR0400,STR0400,; //"Desgaste Rol.Est.5 Dir."###"Desgaste Rol.Est.5 Dir."###"Desgaste Rol.Est.5 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRE5","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRE5","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0401,STR0401,STR0401,; //"Observacao RE5"###"Observacao RE5"###"Observacao RE5"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_FLARE5","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0220,STR0220,STR0220,; //"Flange RE5"###"Flange RE5"###"Flange RE5"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_RE6ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0221,STR0221,STR0221,; //"Rol.Est6 Esq"###"Rol.Est6 Esq"###"Rol.Est6 Esq"
		STR0222,STR0222,STR0222,; //"Roletes Esteira 6 Esq."###"Roletes Esteira 6 Esq."###"Roletes Esteira 6 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE6DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0223,STR0223,STR0223,; //"Rol.Est6 Dir"###"Rol.Est6 Dir"###"Rol.Est6 Dir"
		STR0224,STR0224,STR0224,; //"Roletes Esteira 6 Dir."###"Roletes Esteira 6 Dir."###"Roletes Esteira 6 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE6EDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0221,STR0221,STR0221,; //"Rol.Est6 Esq"###"Rol.Est6 Esq"###"Rol.Est6 Esq"
		STR0402,STR0402,STR0402,; //"Desgaste Rol.Est.6 Esq."###"Desgaste Rol.Est.6 Esq."###"Desgaste Rol.Est.6 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE6DDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0223,STR0223,STR0223,; //"Rol.Est6 Dir"###"Rol.Est6 Dir"###"Rol.Est6 Dir"
		STR0403,STR0403,STR0403,; //"Desgaste Rol.Est.6 Dir."###"Desgaste Rol.Est.6 Dir."###"Desgaste Rol.Est.6 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRE6","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRE6","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0404,STR0404,STR0404,; //"Observacao RE6"###"Observacao RE6"###"Observacao RE6"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_FLARE6","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0225,STR0225,STR0225,; //"Flange RE6"###"Flange RE6"###"Flange RE6"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_RE7ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0226,STR0226,STR0226,; //"Rol.Est7 Esq"###"Rol.Est7 Esq"###"Rol.Est7 Esq"
		STR0227,STR0227,STR0227,; //"Roletes Esteira 7 Esq."###"Roletes Esteira 7 Esq."###"Roletes Esteira 7 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE7DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0228,STR0228,STR0228,; //"Rol.Est7 Dir"###"Rol.Est7 Dir"###"Rol.Est7 Dir"
		STR0229,STR0229,STR0229,; //"Roletes Esteira 7 Dir."###"Roletes Esteira 7 Dir."###"Roletes Esteira 7 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE7EDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0226,STR0226,STR0226,; //"Rol.Est7 Esq"###"Rol.Est7 Esq"###"Rol.Est7 Esq"
		STR0405,STR0405,STR0405,; //"Desgaste Rol.Est.7 Esq."###"Desgaste Rol.Est.7 Esq."###"Desgaste Rol.Est.7 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE7DDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0228,STR0228,STR0228,; //"Rol.Est7 Dir"###"Rol.Est7 Dir"###"Rol.Est7 Dir"
		STR0406,STR0406,STR0406,; //"Desgaste Rol.Est.7 Dir."###"Desgaste Rol.Est.7 Dir."###"Desgaste Rol.Est.7 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRE7","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRE7","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0407,STR0407,STR0407,; //"Observacao RE7"###"Observacao RE7"###"Observacao RE7"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S ","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_FLARE7","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0230,STR0230,STR0230,; //"Flange RE7"###"Flange RE7"###"Flange RE7"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE8ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0231,STR0231,STR0231,; //"Rol.Est8 Esq"###"Rol.Est8 Esq"###"Rol.Est8 Esq"
		STR0232,STR0232,STR0232,; //"Roletes Esteira 8 Esq."###"Roletes Esteira 8 Esq."###"Roletes Esteira 8 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE8DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0233,STR0233,STR0233,; //"Rol.Est8 Dir"###"Rol.Est8 Dir"###"Rol.Est8 Dir"
		STR0234,STR0234,STR0234,; //"Roletes Esteira 8 Dir."###"Roletes Esteira 8 Dir."###"Roletes Esteira 8 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE8EDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0231,STR0231,STR0231,; //"Rol.Est8 Esq"###"Rol.Est8 Esq"###"Rol.Est8 Esq"
		STR0408,STR0408,STR0408,; //"Desgaste Rol.Est.8 Esq."###"Desgaste Rol.Est.8 Esq."###"Desgaste Rol.Est.8 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RE8DDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0233,STR0233,STR0233,; //"Rol.Est8 Dir"###"Rol.Est8 Dir"###"Rol.Est8 Dir"
		STR0409,STR0409,STR0409,; //"Desgaste Rol.Est.8 Dir."###"Desgaste Rol.Est.8 Dir."###"Desgaste Rol.Est.8 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRE8","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRE8","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0410,STR0410,STR0410,; //"Observacao RE8"###"Observacao RE8"###"Observacao RE8"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_FLARE8","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0235,STR0235,STR0235,; //"Flange RE8"###"Flange RE8"###"Flange RE8"
		"@!",;				 						//Picture
		"Vazio() .Or. PERTENCE('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
				
	aAdd(aSX3,{"TV9",Nil,"TV9_RDMESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0236,STR0236,STR0236,; //"Roda Mot.Es."###"Roda Mot.Es."###"Roda Mot.Es."
		STR0237,STR0237,STR0237,; //"Rodas Motrizes Esquerda"###"Rodas Motrizes Esquerda"###"Rodas Motrizes Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RDMDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0238,STR0238,STR0238,; //"Roda Mot.Dir"###"Roda Mot.Dir"###"Roda Mot.Dir"
		STR0239,STR0239,STR0239,; //"Rodas Motrizes Direita"###"Rodas Motrizes Direita"###"Rodas Motrizes Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RDMEDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0236,STR0236,STR0236,; //"Roda Mot.Es."###"Roda Mot.Es."###"Roda Mot.Es."
		STR0411,STR0411,STR0411,; //"Desgaste Rodas Mot.Esq."###"Desgaste Rodas Mot.Esq."###"Desgaste Rodas Mot.Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_RDMDDG","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0238,STR0238,STR0238,; //"Roda Mot.Dir"###"Roda Mot.Dir"###"Roda Mot.Dir"
		STR0412,STR0412,STR0412,; //"Desgaste Rodas Mot.Dir."###"Desgaste Rodas Mot.Dir."###"Desgaste Rodas Mot.Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_MEDRDM","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0365,STR0365,STR0365,; //"Medidor"###"Medidor"###"Medidor"
		STR0366,STR0366,STR0366,; //"Responsavel Medida"###"Responsavel Medida"###"Responsavel Medida"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('1234567')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0059,;//Box Port. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Esp. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		STR0059,;//Box Ing. //"1=Med. Profundidade;2=Ultrasom;3=Compasso;4=Paquímetro;5=Micrômetro;6=Régua;7=Outros"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSRDM","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0367,STR0367,STR0367,; //"Observacao"###"Observacao"###"Observacao"
		STR0413,STR0413,STR0413,; //"Observacao RDM"###"Observacao RDM"###"Observacao RDM"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{"TV9",Nil,"TV9_OBSCOM","M",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0414,STR0414,STR0414,; //"Comentarios"###"Comentarios"###"Comentarios"
		STR0414,STR0414,STR0414,; //"Comentarios"###"Comentarios"###"Comentarios"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;                  	//Usado
		"" ,;                  					//Relacao
		" ",1,X3_USADO_RESERV," "," ",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
		
	//---------------------------------------------------------------------
	//TVH - Material Rodante - Bem Padrão       
	//---------------------------------------------------------------------
	aAdd(aSX3,{"TVH","01","TVH_FILIAL","C",nSizeFil,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,;          //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;         //Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		"@!",;                                                                                  //Picture
		"" ,;                                                                                   //Valid
		X3_NAOUSADO_USADO,;                                                               //Usado
		" " ,;                                                                  //Relacao
		" ",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
		"S","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",;                                                                   //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "     })                                                      //PictVar,When,Ini BRW,GRP SXG,Folder
		
	aAdd(aSX3,{"TVH",Nil,"TVH_CODFAM","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0050,STR0050,STR0050,; //"Familia"###"Familia"###"Familia"
		STR0440,STR0440,STR0440,; //"código da Familia"###"código da Familia"###"código da Familia"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_TIPMOD","C",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0441,STR0441,STR0441,; //"Tipo Modelo"###"Tipo Modelo"###"Tipo Modelo"
		STR0442,STR0442,STR0442,; //"código do Tipo Modelo"###"código do Tipo Modelo"###"código do Tipo Modelo"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_LARSAP","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0153,STR0153,STR0153,; //"Larg.Sapatas"###"Larg.Sapatas"###"Larg.Sapatas"
		STR0154,STR0154,STR0154,; //"Largura Sapatas"###"Largura Sapatas"###"Largura Sapatas"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_NUMSEC","N",4,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0155,STR0155,STR0155,; //"Núm. Secões"###"Núm. Secões"###"Núm. Secões"
		STR0156,STR0156,STR0156,; //"Número de Seções"###"Número de Seções"###"Número de Seções"
		"@E 9,999",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_TIPEST","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0157,STR0157,STR0157,; //"Tipo Esteira"###"Tipo Esteira"###"Tipo Esteira"
		STR0157,STR0157,STR0157,; //"Tipo Esteira"###"Tipo Esteira"###"Tipo Esteira"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0158,STR0158,STR0158,;	//Box Port.,Box Esp.,Box Ing. //"1=Selada;2=Seleda e Lubrificada"###"1=Selada;2=Seleda e Lubrificada"###"1=Selada;2=Seleda e Lubrificada"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_ELOESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0159,STR0159,STR0159,; //"Elo Esquerdo"###"Elo Esquerdo"###"Elo Esquerdo"
		STR0160,STR0160,STR0160,; //"Medida Elo Esquerdo"###"Medida Elo Esquerdo"###"Medida Elo Esquerdo"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_ELODIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0161,STR0161,STR0161,; //"Elo Direito"###"Elo Direito"###"Elo Direito"
		STR0162,STR0162,STR0162,; //"Medida Elo Direito"###"Medida Elo Direito"###"Medida Elo Direito"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMELO","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_NUMPEC","N",4,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0165,STR0165,STR0165,; //"Núm. Peças"###"Núm. Peças"###"Núm. Peças"
		STR0166,STR0166,STR0166,; //"Número Peças"###"Número Peças"###"Número Peças"
		"@E 9,999",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_BUCESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0167,STR0167,STR0167,; //"Bucha Esquer"###"Bucha Esquer"###"Bucha Esquer"
		STR0168,STR0168,STR0168,; //"Bucha Esquerda"###"Bucha Esquerda"###"Bucha Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_BUCDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0169,STR0169,STR0169,; //"Bucha Dir."###"Bucha Dir."###"Bucha Dir."
		STR0170,STR0170,STR0170,; //"Bucha Direito"###"Bucha Direito"###"Bucha Direito"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMBUC","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_GIRADA","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0171,STR0171,STR0171,; //"Giradas"###"Giradas"###"Giradas"
		STR0171,STR0171,STR0171,; //"Giradas"###"Giradas"###"Giradas"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0077,STR0077,STR0077,;	//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_SAPESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0172,STR0172,STR0172,; //"Sapata Esq."###"Sapata Esq."###"Sapata Esq."
		STR0173,STR0173,STR0173,; //"Sapata Esquerda"###"Sapata Esquerda"###"Sapata Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_SAPDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0174,STR0174,STR0174,; //"Sapata Dir."###"Sapata Dir."###"Sapata Dir."
		STR0175,STR0175,STR0175,; //"Sapata Direita"###"Sapata Direita"###"Sapata Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMSAP","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_GARSIM","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0176,STR0176,STR0176,; //"Garra Simp."###"Garra Simp."###"Garra Simp."
		STR0177,STR0177,STR0177,; //"Garra Simples"###"Garra Simples"###"Garra Simples"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0077,STR0077,STR0077,;	//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Nao"###"1=Sim;2=Nao"###"1=Sim;2=Nao"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RDDESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0178,STR0178,STR0178,; //"Roda G.D.Es."###"Roda G.D.Es."###"Roda G.D.Es."
		STR0179,STR0179,STR0179,; //"Roda Guia Diant.Esquerda"###"Roda Guia Diant.Esquerda"###"Roda Guia Diant.Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RDDDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0180,STR0180,STR0180,; //"Roda G.D.Dir"###"Roda G.D.Dir"###"Roda G.D.Dir"
		STR0181,STR0181,STR0181,; //"Roda Guia Diant.Direita"###"Roda Guia Diant.Direita"###"Roda Guia Diant.Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRDD","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RDTESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0182,STR0182,STR0182,; //"Roda G.T.Es."###"Roda G.T.Es."###"Roda G.T.Es."
		STR0183,STR0183,STR0183,; //"Roda Guia Tras.Esquerda"###"Roda Guia Tras.Esquerda"###"Roda Guia Tras.Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RDTDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0184,STR0184,STR0184,; //"Roda G.T.Dir"###"Roda G.T.Dir"###"Roda G.T.Dir"
		STR0185,STR0185,STR0185,; //"Roda Guia Tras.Direita"###"Roda Guia Tras.Direita"###"Roda Guia Tras.Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRDT","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RS1ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0186,STR0186,STR0186,; //"Rol.Sup1 Esq"###"Rol.Sup1 Esq"###"Rol.Sup1 Esq"
		STR0187,STR0187,STR0187,; //"Roletes Superior 1 Esq."###"Roletes Superior 1 Esq."###"Roletes Superior 1 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RS1DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0188,STR0188,STR0188,; //"Rol.Sup1 Dir"###"Rol.Sup1 Dir"###"Rol.Sup1 Dir"
		STR0189,STR0189,STR0189,; //"Roletes Superior 1 Dir."###"Roletes Superior 1 Dir."###"Roletes Superior 1 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRS1","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RS2ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0190,STR0190,STR0190,; //"Rol.Sup2 Esq"###"Rol.Sup2 Esq"###"Rol.Sup2 Esq"
		STR0191,STR0191,STR0191,; //"Roletes Superior 2 Esq."###"Roletes Superior 2 Esq."###"Roletes Superior 2 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RS2DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0192,STR0192,STR0192,; //"Rol.Sup2 Dir"###"Rol.Sup2 Dir"###"Rol.Sup2 Dir"
		STR0193,STR0193,STR0193,; //"Roletes Superior 2 Dir."###"Roletes Superior 2 Dir."###"Roletes Superior 2 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRS2","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE1ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0194,STR0194,STR0194,; //"Rol.Est1 Esq"###"Rol.Est1 Esq"###"Rol.Est1 Esq"
		STR0195,STR0195,STR0195,; //"Roletes Esteira 1 Esq."###"Roletes Esteira 1 Esq."###"Roletes Esteira 1 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE1DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0196,STR0196,STR0196,; //"Rol.Est1 Dir"###"Rol.Est1 Dir"###"Rol.Est1 Dir"
		STR0197,STR0197,STR0197,; //"Roletes Esteira 1 Dir."###"Roletes Esteira 1 Dir."###"Roletes Esteira 1 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRE1","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_FLARE1","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0199,STR0199,STR0199,; //"Flange RE1"###"Flange RE1"###"Flange RE1"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE2ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0201,STR0201,STR0201,; //"Rol.Est2 Esq"###"Rol.Est2 Esq"###"Rol.Est2 Esq"
		STR0202,STR0202,STR0202,; //"Roletes Esteira 2 Esq."###"Roletes Esteira 2 Esq."###"Roletes Esteira 2 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE2DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0203,STR0203,STR0203,; //"Rol.Est2 Dir"###"Rol.Est2 Dir"###"Rol.Est2 Dir"
		STR0204,STR0204,STR0204,; //"Roletes Esteira 2 Dir."###"Roletes Esteira 2 Dir."###"Roletes Esteira 2 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRE2","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_FLARE2","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0205,STR0205,STR0205,; //"Flange RE2"###"Flange RE2"###"Flange RE2"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
																																											
	aAdd(aSX3,{"TVH",Nil,"TVH_RE3ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0206,STR0206,STR0206,; //"Rol.Est3 Esq"###"Rol.Est3 Esq"###"Rol.Est3 Esq"
		STR0207,STR0207,STR0207,; //"Roletes Esteira 3 Esq."###"Roletes Esteira 3 Esq."###"Roletes Esteira 3 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE3DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0208,STR0208,STR0208,; //"Rol.Est3 Dir"###"Rol.Est3 Dir"###"Rol.Est3 Dir"
		STR0209,STR0209,STR0209,; //"Roletes Esteira 3 Dir."###"Roletes Esteira 3 Dir."###"Roletes Esteira 3 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRE3","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_FLARE3","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0210,STR0210,STR0210,; //"Flange RE3"###"Flange RE3"###"Flange RE3"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE4ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0211,STR0211,STR0211,; //"Rol.Est4 Esq"###"Rol.Est4 Esq"###"Rol.Est4 Esq"
		STR0212,STR0212,STR0212,; //"Roletes Esteira 4 Esq."###"Roletes Esteira 4 Esq."###"Roletes Esteira 4 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE4DIR","N",7,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0213,STR0213,STR0213,; //"Rol.Est4 Dir"###"Rol.Est4 Dir"###"Rol.Est4 Dir"
		STR0214,STR0214,STR0214,; //"Roletes Esteira 4 Dir."###"Roletes Esteira 4 Dir."###"Roletes Esteira 4 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRE4","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_FLARE4","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0215,STR0215,STR0215,; //"Flange RE4"###"Flange RE4"###"Flange RE4"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
																			  
	aAdd(aSX3,{"TVH",Nil,"TVH_RE5ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0216,STR0216,STR0216,; //"Rol.Est5 Esq"###"Rol.Est5 Esq"###"Rol.Est5 Esq"
		STR0217,STR0217,STR0217,; //"Roletes Esteira 5 Esq."###"Roletes Esteira 5 Esq."###"Roletes Esteira 5 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE5DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0218,STR0218,STR0218,; //"Rol.Est5 Dir"###"Rol.Est5 Dir"###"Rol.Est5 Dir"
		STR0219,STR0219,STR0219,; //"Roletes Esteira 5 Dir."###"Roletes Esteira 5 Dir."###"Roletes Esteira 5 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRE5","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_FLARE5","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0220,STR0220,STR0220,; //"Flange RE5"###"Flange RE5"###"Flange RE5"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE6ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0221,STR0221,STR0221,; //"Rol.Est6 Esq"###"Rol.Est6 Esq"###"Rol.Est6 Esq"
		STR0222,STR0222,STR0222,; //"Roletes Esteira 6 Esq."###"Roletes Esteira 6 Esq."###"Roletes Esteira 6 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE6DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0223,STR0223,STR0223,; //"Rol.Est6 Dir"###"Rol.Est6 Dir"###"Rol.Est6 Dir"
		STR0224,STR0224,STR0224,; //"Roletes Esteira 6 Dir."###"Roletes Esteira 6 Dir."###"Roletes Esteira 6 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRE6","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_FLARE6","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0225,STR0225,STR0225,; //"Flange RE6"###"Flange RE6"###"Flange RE6"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE7ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0226,STR0226,STR0226,; //"Rol.Est7 Esq"###"Rol.Est7 Esq"###"Rol.Est7 Esq"
		STR0227,STR0227,STR0227,; //"Roletes Esteira 7 Esq."###"Roletes Esteira 7 Esq."###"Roletes Esteira 7 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE7DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0228,STR0228,STR0228,; //"Rol.Est7 Dir"###"Rol.Est7 Dir"###"Rol.Est7 Dir"
		STR0229,STR0229,STR0229,; //"Roletes Esteira 7 Dir."###"Roletes Esteira 7 Dir."###"Roletes Esteira 7 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRE7","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_FLARE7","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0230,STR0230,STR0230,; //"Flange RE7"###"Flange RE7"###"Flange RE7"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE8ESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0231,STR0231,STR0231,; //"Rol.Est8 Esq"###"Rol.Est8 Esq"###"Rol.Est8 Esq"
		STR0232,STR0232,STR0232,; //"Roletes Esteira 8 Esq."###"Roletes Esteira 8 Esq."###"Roletes Esteira 8 Esq."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RE8DIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0233,STR0233,STR0233,; //"Rol.Est8 Dir"###"Rol.Est8 Dir"###"Rol.Est8 Dir"
		STR0234,STR0234,STR0234,; //"Roletes Esteira 8 Dir."###"Roletes Esteira 8 Dir."###"Roletes Esteira 8 Dir."
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRE8","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_FLARE8","C",1,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0198,STR0198,STR0198,; //"Flange"###"Flange"###"Flange"
		STR0235,STR0235,STR0235,; //"Flange RE8"###"Flange RE8"###"Flange RE8"
		"@!",;				 						//Picture
		"Vazio() .Or. Pertence('12')" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		STR0200,STR0200,STR0200,;	//Box Port.,Box Esp.,Box Ing. //"1=Simples;2=Dupla"###"1=Simples;2=Dupla"###"1=Simples;2=Dupla"
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RDMESQ","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0236,STR0236,STR0236,; //"Roda Mot.Es."###"Roda Mot.Es."###"Roda Mot.Es."
		STR0237,STR0237,STR0237,; //"Rodas Motrizes Esquerda"###"Rodas Motrizes Esquerda"###"Rodas Motrizes Esquerda"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_RDMDIR","N",6,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0238,STR0238,STR0238,; //"Roda Mot.Dir"###"Roda Mot.Dir"###"Roda Mot.Dir"
		STR0239,STR0239,STR0239,; //"Rodas Motrizes Direita"###"Rodas Motrizes Direita"###"Rodas Motrizes Direita"
		"@E 999.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVH",Nil,"TVH_UMRDM","C",2,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0163,STR0163,STR0163,; //"Unidade"###"Unidade"###"Unidade"
		STR0164,STR0164,STR0164,; //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"SAH",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	//---------------------------------------------------------------------
	//TVI - Desgaste MNT - Bem Padrão       
	//---------------------------------------------------------------------
	aAdd(aSX3,{"TVI","01","TVI_FILIAL","C",nSizeFil,0,;             //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0098,STR0098,STR0098,;          //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial"
		STR0099,STR0099,STR0099,;         //Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"
		"@!",;                                                                                  //Picture
		"" ,;                                                                                   //Valid
		X3_NAOUSADO_USADO,;                                                               //Usado
		" " ,;                                                                  //Relacao
		" ",1,X3_NAOUSADO_RESERV," "," ",;                         //F3,Nivel,Reserv,Check,Trigger
		"S","N"," "," "," ",;                                                  //Propri,Browse,Visual,Context,Obrigat
		" ",;                                           //VldUser
		" "," "," ",;                                                                   //Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "     })                                                      //PictVar,When,Ini BRW,GRP SXG,Folder
		
	aAdd(aSX3,{"TVI",Nil,"TVI_CODFAM","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0050,STR0050,STR0050,; //"Familia"###"Familia"###"Familia"
		STR0440,STR0440,STR0440,; //"código da Familia"###"código da Familia"###"código da Familia"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_TIPMOD","C",10,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0441,STR0441,STR0441,; //"Tipo Modelo"###"Tipo Modelo"###"Tipo Modelo"
		STR0442,STR0442,STR0442,; //"código do Tipo Modelo"###"código do Tipo Modelo"###"código do Tipo Modelo"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERVIC","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_NAOUSADO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_NAOUSADO_RESERV," ","",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","N","A","R","€",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_ELOPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0242,STR0242,STR0242,; //"% Aviso Elo"###"% Aviso Elo"###"% Aviso Elo"
		STR0242,STR0242,STR0242,; //"% Aviso Elo"###"% Aviso Elo"###"% Aviso Elo"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_ELOPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0243,STR0243,STR0243,; //"%Elo GeraOS"###"%Elo GeraOS"###"%Elo GeraOS"
		STR0244,STR0244,STR0244,; //"%Desgaste Elo GeraOS"###"%Desgaste Elo GeraOS"###"%Desgaste Elo GeraOS"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERELO","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_BUCPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0246,STR0246,STR0246,; //"%Bucha Aviso"###"%Bucha Aviso"###"%Bucha Aviso"
		STR0247,STR0247,STR0247,; //"Bucha Aviso"###"Bucha Aviso"###"Bucha Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_BUCPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0248,STR0249,STR0249,; //"%Bucha O.S."###"Bucha O.S."###"Bucha O.S."
		STR0250,STR0250,STR0250,; //"%Bucha Gera O.S."###"%Bucha Gera O.S."###"%Bucha Gera O.S."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERBUC","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SAPPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0251,STR0251,STR0251,; //"%Sapata Avi."###"%Sapata Avi."###"%Sapata Avi."
		STR0252,STR0252,STR0252,; //"%Sapata Aviso"###"%Sapata Aviso"###"%Sapata Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SAPPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0253,STR0253,STR0253,; //"%Sapata O.S."###"%Sapata O.S."###"%Sapata O.S."
		STR0254,STR0254,STR0254,; //"%Sapata Gera O.S."###"%Sapata Gera O.S."###"%Sapata Gera O.S."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERSAP","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RDDPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0255,STR0255,STR0255,; //"Roda G.D.Av."###"Roda G.D.Av."###"Roda G.D.Av."
		STR0256,STR0256,STR0256,; //"Roda Guia Diant.Aviso"###"Roda Guia Diant.Aviso"###"Roda Guia Diant.Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RDDPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0257,STR0257,STR0257,; //"Roda G.D.O.S"###"Roda G.D.O.S"###"Roda G.D.O.S"
		STR0258,STR0258,STR0258,; //"Roda Guia Diant. O.S."###"Roda Guia Diant. O.S."###"Roda Guia Diant. O.S."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRDD","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RDTPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0259,STR0259,STR0259,; //"Roda G.T.Av."###"Roda G.T.Av."###"Roda G.T.Av."
		STR0260,STR0260,STR0260,; //"Roda Guia Tras.Aviso"###"Roda Guia Tras.Aviso"###"Roda Guia Tras.Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RDTPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0261,STR0261,STR0261,; //"Roda G.T.O.S"###"Roda G.T.O.S"###"Roda G.T.O.S"
		STR0262,STR0262,STR0262,; //"Roda Guia Tras. O.S."###"Roda Guia Tras. O.S."###"Roda Guia Tras. O.S."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRDT","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RS1PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0263,STR0263,STR0263,; //"Rol.Sup1 %AV"###"Rol.Sup1 %AV"###"Rol.Sup1 %AV"
		STR0264,STR0264,STR0265,; //"Roletes Superior 1 % Aviso"###"Roletes Superior 1 % Aviso"###"Roletes Superior 1 %Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RS1POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0266,STR0266,STR0266,; //"Rol.Sup1 %OS"###"Rol.Sup1 %OS"###"Rol.Sup1 %OS"
		STR0189,STR0189,STR0189,; //"Roletes Superior 1 Dir."###"Roletes Superior 1 Dir."###"Roletes Superior 1 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRS1","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RS2PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0267,STR0267,STR0267,; //"Rol.Sup2 %AV"###"Rol.Sup2 %AV"###"Rol.Sup2 %AV"
		STR0268,STR0268,STR0191,; //"Roletes Superior 2 % Aviso"###"Roletes Superior 2 % Aviso"###"Roletes Superior 2 Esq."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RS2POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0269,STR0269,STR0269,; //"Rol.Sup2 %OS"###"Rol.Sup2 %OS"###"Rol.Sup2 %OS"
		STR0193,STR0193,STR0193,; //"Roletes Superior 2 Dir."###"Roletes Superior 2 Dir."###"Roletes Superior 2 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRS2","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE1PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0270,STR0270,STR0270,; //"Rol.Est1 %AV"###"Rol.Est1 %AV"###"Rol.Est1 %AV"
		STR0271,STR0271,STR0271,; //"Roletes Esteira 1 % Aviso"###"Roletes Esteira 1 % Aviso"###"Roletes Esteira 1 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE1POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0272,STR0272,STR0272,; //"Rol.Est1 %OS"###"Rol.Est1 %OS"###"Rol.Est1 %OS"
		STR0197,STR0197,STR0197,; //"Roletes Esteira 1 Dir."###"Roletes Esteira 1 Dir."###"Roletes Esteira 1 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRE1","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE2PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0273,STR0273,STR0273,; //"Rol.Est2 %AV"###"Rol.Est2 %AV"###"Rol.Est2 %AV"
		STR0274,STR0274,STR0274,; //"Roletes Esteira 2 % Aviso"###"Roletes Esteira 2 % Aviso"###"Roletes Esteira 2 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE2POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0275,STR0275,STR0275,; //"Rol.Est2 %OS"###"Rol.Est2 %OS"###"Rol.Est2 %OS"
		STR0204,STR0204,STR0204,; //"Roletes Esteira 2 Dir."###"Roletes Esteira 2 Dir."###"Roletes Esteira 2 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRE2","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE3PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0276,STR0276,STR0276,; //"Rol.Est3 %AV"###"Rol.Est3 %AV"###"Rol.Est3 %AV"
		STR0277,STR0277,STR0277,; //"Roletes Esteira 3 % Aviso"###"Roletes Esteira 3 % Aviso"###"Roletes Esteira 3 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"S",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE3POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0278,STR0278,STR0278,; //"Rol.Est3 %OS"###"Rol.Est3 %OS"###"Rol.Est3 %OS"
		STR0209,STR0209,STR0209,; //"Roletes Esteira 3 Dir."###"Roletes Esteira 3 Dir."###"Roletes Esteira 3 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRE3","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE4PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0279,STR0279,STR0279,; //"Rol.Est4 %AV"###"Rol.Est4 %AV"###"Rol.Est4 %AV"
		STR0280,STR0280,STR0280,; //"Roletes Esteira 4 % Aviso"###"Roletes Esteira 4 % Aviso"###"Roletes Esteira 4 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE4POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0281,STR0281,STR0281,; //"Rol.Est4 %OS"###"Rol.Est4 %OS"###"Rol.Est4 %OS"
		STR0214,STR0214,STR0214,; //"Roletes Esteira 4 Dir."###"Roletes Esteira 4 Dir."###"Roletes Esteira 4 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRE4","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE5PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0282,STR0282,STR0282,; //"Rol.Est5 %AV"###"Rol.Est5 %AV"###"Rol.Est5 %AV"
		STR0283,STR0283,STR0283,; //"Roletes Esteira 5 % Aviso"###"Roletes Esteira 5 % Aviso"###"Roletes Esteira 5 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE5POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0284,STR0284,STR0284,; //"Rol.Est5 %OS"###"Rol.Est5 %OS"###"Rol.Est5 %OS"
		STR0219,STR0219,STR0219,; //"Roletes Esteira 5 Dir."###"Roletes Esteira 5 Dir."###"Roletes Esteira 5 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRE5","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE6PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0285,STR0285,STR0285,; //"Rol.Est6 %AV"###"Rol.Est6 %AV"###"Rol.Est6 %AV"
		STR0286,STR0286,STR0286,; //"Roletes Esteira 6 % Aviso"###"Roletes Esteira 6 % Aviso"###"Roletes Esteira 6 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE6POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0287,STR0287,STR0287,; //"Rol.Est6 %OS"###"Rol.Est6 %OS"###"Rol.Est6 %OS"
		STR0224,STR0224,STR0224,; //"Roletes Esteira 6 Dir."###"Roletes Esteira 6 Dir."###"Roletes Esteira 6 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRE6","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE7PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0288,STR0288,STR0288,; //"Rol.Est7 %AV"###"Rol.Est7 %AV"###"Rol.Est7 %AV"
		STR0289,STR0289,STR0289,; //"Roletes Esteira 7 % Aviso"###"Roletes Esteira 7 % Aviso"###"Roletes Esteira 7 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE7POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0290,STR0290,STR0290,; //"Rol.Est7 %OS"###"Rol.Est7 %OS"###"Rol.Est7 %OS"
		STR0229,STR0229,STR0229,; //"Roletes Esteira 7 Dir."###"Roletes Esteira 7 Dir."###"Roletes Esteira 7 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRE7","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE8PAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0291,STR0291,STR0291,; //"Rol.Est8 %AV"###"Rol.Est8 %AV"###"Rol.Est8 %AV"
		STR0292,STR0292,STR0292,; //"Roletes Esteira 8 % Aviso"###"Roletes Esteira 8 % Aviso"###"Roletes Esteira 8 % Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RE8POS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0293,STR0293,STR0293,; //"Rol.Est8 %OS"###"Rol.Est8 %OS"###"Rol.Est8 %OS"
		STR0234,STR0234,STR0234,; //"Roletes Esteira 8 Dir."###"Roletes Esteira 8 Dir."###"Roletes Esteira 8 Dir."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRE8","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RDMPAV","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0294,STR0294,STR0294,; //"Roda Mot.Av."###"Roda Mot.Av."###"Roda Mot.Av."
		STR0295,STR0295,STR0295,; //"Rodas Motrizes Aviso"###"Rodas Motrizes Aviso"###"Rodas Motrizes Aviso"
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_RDMPOS","N",5,2,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0296,STR0296,STR0296,; //"Roda Mot.%OS"###"Roda Mot.%OS"###"Roda Mot.%OS"
		STR0297,STR0297,STR0297,; //"Rodas Motrizes %O.S."###"Rodas Motrizes %O.S."###"Rodas Motrizes %O.S."
		"@E 99.99",;				 						//Picture
		"Positivo()" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{"TVI",Nil,"TVI_SERRDM","C",6,0,;	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		STR0240,STR0240,STR0240,; //"Serviço"###"Serviço"###"Serviço"
		STR0245,STR0245,STR0245,; //"Serviço O.S."###"Serviço O.S."###"Serviço O.S."
		"@!",;				 						//Picture
		"" ,;											//Valid
		X3_EMUSO_USADO,;           			//Usado
		"" ,;                  					//Relacao
		"ST4",1,X3_USADO_RESERV," ","S",;    	//F3,Nivel,Reserv,Check,Trigger
		"S","S","A","R"," ",;					//Propri,Browse,Visual,Context,Obrigat
		" ",;											//VldUser
		"","","",;									//Box Port.,Box Esp.,Box Ing.
		" "," "," "," "," "," "	})				//PictVar,When,Ini BRW,GRP SXG,Folder
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdSX3Loc
Realiza criação de campos referentes a parte de Transferência.

@author Pedro Henrique Soares de Souza
@since 17/08/2015
/*/
//---------------------------------------------------------------------
Static Function fUpdSX3Trs()

	//---------------------------------------------------------------------
	//TQ2 - Histórico de Transferência do Bem
	//---------------------------------------------------------------------
	aAdd(aSX3, {'TQ2',Nil,'TQ2_NUMME','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Num. ME','Num. ME','Num. ME',; //Tit. Port.,Tit.Esp.,Tit.Ing. //'Email Confirm.'
		'Num. ME','Num. ME','Num. ME',;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Email Responsavel Confirmação'
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'GETSXENUM("TQ2","TQ2_NUMME")',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','V','R',X3_OBRIGATORIO,;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',Nil,'TQ2_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Status','Status','Status',; //Tit. Port.,Tit.Esp.,Tit.Ing. //'Email Confirm.'
		'Status da Transferência','Status da Transferência','Status da Transferência',;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Email Responsavel Confirmação'
		'@!',;//Picture
		"Vazio() .Or. Pertence('123')",;//Valid
		X3_EMUSO_USADO,;//Usado
		'If(INCLUI,"1",TQ2->TQ2_STATUS)',;//Relacao
		'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'1=Pendente NF;2=Pendente Confirmação;3=Confirmado','1=Pendente NF;2=Pendente Confirmação;3=Confirmado','1=Pendente NF;2=Pendente Confirmação;3=Confirmado',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',Nil,'TQ2_EMPORI','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Emp Origem','Emp Origem','Emp Origem',; //Tit. Port.,Tit.Esp.,Tit.Ing. //'Email Confirm.'
		'Empresa Origem','Empresa Origem','Empresa Origem',;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Email Responsavel Confirmação'
		'@!',;//Picture
		'',;//Valid
		X3_NAOALTERA_USADO,;//Usado
		'If(INCLUI,"1",TQ2->TQ2_STATUS)',;//Relacao
		'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','V','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',Nil,'TQ2_EMPDES','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Emp Destino','Emp Destino','Emp Destino',; //Tit. Port.,Tit.Esp.,Tit.Ing. //'Email Confirm.'
		'Empresa Destino','Empresa Destino','Empresa Destino',;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Email Responsavel Confirmação'
		'',;//Picture
		'MNT693DES()',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'EMPTQ2',0,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
		'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {'TQ2',Nil,'TQ2_ORDEM','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Ordem Serv.','Ordem Serv.','Ordem Serv.',; //Tit. Port.,Tit.Esp.,Tit.Ing. //'Email Confirm.'
		STR0997,STR0997,STR0997,;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Email Responsavel Confirmação'
		'@!',;//Picture
		'EXISTCPO("STJ",M->TQ2_ORDEM) .And. MNT693OS()',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'STJ',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',Nil,'TQ2_CAUSA','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Causa Remoc.','Causa Remoc.','Causa Remoc.',; //Tit. Port.,Tit.Esp.,Tit.Ing. //'Email Confirm.'
		'Causa Remoção','Causa Remoção','Causa Remoção',;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Email Responsavel Confirmação'
		'@!',;//Picture
		'EXISTCPO("ST8",M->TQ2_CAUSA)',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'STN',0,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {'TQ2',Nil,'TQ2_DESCAU','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Desc. Causa','Desc. Causa','Desc. Causa',; //Tit. Port.,Tit.Esp.,Tit.Ing. //'Email Confirm.'
		'Desc. Causa','Desc. Causa','Desc. Causa',;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Email Responsavel Confirmação'
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'NGSEEK("ST8",M->TQ2_CAUSA+"C",1,"ST8->T8_NOME")',;//Relacao
		'',0,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','NGSEEK("ST8",TQ2->TQ2_CAUSA+"C",1,"ST8->T8_NOME")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',Nil,'TQ2_EMAIL1','C',300,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Email NF','Email NF','Email NF',; //Tit. Port.,Tit.Esp.,Tit.Ing. //'Email Confirm.'
		STR0998,STR0998,STR0998,;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Email Responsavel Confirmação'
		'',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','INCLUI','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',Nil,'TQ2_EMAIL2','C',300,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Email Confirm.','Email Confirm.','Email Confirm.',; //Tit. Port.,Tit.Esp.,Tit.Ing. //'Email Confirm.'
		STR0999,STR0999,STR0999,;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Email Responsavel Confirmação'
		'',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','ALTERA','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


	aAdd(aSX3, {'TQ2',Nil,'TQ2_NOTFIS','C',9,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Nota Fiscal' ,'Nota Fiscal' ,'Nota Fiscal' ,; //Tit. Port.,Tit.Esp.,Tit.Ing.//'Nota Fiscal' 
		'Núm. Nota Fiscal','Núm. Nota Fiscal','Núm. Nota Fiscal',;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Núm. Nota Fiscal'
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'SF202',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','!INCLUI','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',Nil,'TQ2_SERIE','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Serie' ,'Serie' ,'Serie' ,; //Tit. Port.,Tit.Esp.,Tit.Ing.//'Nota Fiscal' 
		'Serie','Serie','Serie',;//Desc. Port.,Desc.Esp.,Desc.Ing.//'Núm. Nota Fiscal'
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'',;//Relacao
		'',0,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
		'S','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','!INCLUI','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
		'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',NIL,'TQ2_USERIN','C',25,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Usuario Inc.','Usuario Inc.','Usuario Inc.',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Usuario da Inclusão','Usuario da Inclusão','Usuario da Inclusão',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'If(INCLUI,cUsername,TQ2->TQ2_USERIN)',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {'TQ2',NIL,'TQ2_USERAL','C',25,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Usuar. Alte.','Usuar. Alte.','Usuar. Alte.',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Usuario da Alteração','Usuario da Alteração','Usuario da Alteração',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'If(ALTERA,cUsername,TQ2->TQ2_USERAL)',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {'TQ2',NIL,'TQ2_USERCO','C',25,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Usuar. Conf.','Usuar. Conf.','Usuar. Conf.',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Usuario da Confirmação','Usuario da Confirmação','Usuario da Confirmação',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {'TQ2',NIL,'TQ2_DATAIN','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Dt. Inclusao','Dt. Inclusao','Dt. Inclusao',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Data da Inclusao','Data da Inclusao','Data da Inclusao',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'99:99',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'If(INCLUI,dDataBase,M->TQ2_DATAIN)',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',NIL,'TQ2_HORAIN','C',5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Hr. Inclusao','Hr. Inclusao','Hr. Inclusao',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Hora da Inclusao','Hora da Inclusao','Hora da Inclusao',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'99:99',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'If(INCLUI,SubStr(Time(),1,5),M->TQ2_HORAIN)',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {'TQ2',NIL,'TQ2_DATAAL','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Dt. Altera','Dt. Altera','Dt. Altera',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Data da Alteracao','Data da Alteracao','Data da Alteracao',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'If(ALTERA,dDataBase,M->TQ2_DATAAL)',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',NIL,'TQ2_HORAAL','C',5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Hr. Altera','Hr. Altera','Hr. Altera',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Hora da Alteracao','Hora da Alteracao','Hora da Alteracao',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'99:99',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'If(ALTERA,SubStr(Time(),1,5),M->TQ2_HORAAL)',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',NIL,'TQ2_DATACO','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Dt. Confirm.','Dt. Confirm.','Dt. Confirm.',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Data da Confirmacao','Data da Confirmacao','Data da Confirmacao',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {'TQ2',NIL,'TQ2_HORACO','C',5,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Hr. Confirm.','Hr. Confirm.','Hr. Confirm.',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Hora da Confirmacao','Hora da Confirmacao','Hora da Confirmacao',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'99:99!',;//Picture
		'',;//Valid
		X3_NAOUSADO_USADO,;//Usado
		'',;//Relacao
		'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {'TQ2',NIL,'TQ2_DESMOD','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Modelo','Modelo','Modelo',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Descricao Modelo','Descricao Modelo','Descricao Modelo',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'IF(!INCLUI, NGSEEK("TQR",NGSEEK("ST9",M->TQ2_CODBEM,1,"T9_TIPMOD"),1,"TQR_DESMOD"), " ")',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','NGSEEK("TQR",NGSEEK("ST9",TQ2->TQ2_CODBEM,1,"T9_TIPMOD"),1,"TQR_DESMOD")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',NIL,'TQ2_DEFIOR','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Descrição','Descrição','Descrição',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Descricao Filial Origem','Descricao Filial Origem','Descricao Filial Origem',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'If(!inclui, NGSEEKSM0(cEmpAnt+ cFilAnt,{"M0_NOME"})[1]," ")',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','NGSEEKSM0(cEmpAnt + cFilAnt,{"M0_NOME"})[1]','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',NIL,'TQ2_DEFIDE','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'Descrição','Descrição','Descrição',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Descricao Filial Destino','Descricao Filial Destino','Descricao Filial Destino',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'If(!inclui, NGSEEKSM0( M->TQ2_EMPDES + M->TQ2_FILDES,{"M0_NOME"})[1]," ")',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','NGSEEKSM0( TQ2->TQ2_EMPDES + TQ2->TQ2_FILDES,{"M0_NOME"})[1]','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TQ2',NIL,'TQ2_DESCC1','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'CC Destino','CC Destino','CC Destino',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Descricao CC Destino','Descricao CC Destino','Descricao CC Destino',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'If(!inclui, NGSEEK("CTT",M->TQ2_CCUSTO,1,"CTT_DESC01",TQ2->TQ2_FILDES,TQ2->TQ2_EMPDES)," ")',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','NGSEEK("CTT",TQ2->TQ2_CCUSTO,1,"CTT_DESC01",TQ2->TQ2_FILDES,TQ2->TQ2_EMPDES)','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3, {'TQ2',NIL,'TQ2_DESCC2','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
		'CC Origem','CC Origem','CC Origem',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
		'Descricao CC Origem','Descricao CC Origem','Descricao CC Origem',;//Desc. Port.,Desc.Esp.,Desc.Ing.
		'@!',;//Picture
		'',;//Valid
		X3_EMUSO_USADO,;//Usado
		'IF(!INCLUI, NGSEEK("CTT",M->TQ2_CCORIG,1,"CTT_DESC01",TQ2->TQ2_FILORI,TQ2->TQ2_EMPORI,), " ")',;//Relacao
		'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger111
		'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
		'',;	//VldUser
		'','','',;//Box Port.,Box Esp.,Box Ing.
		'','','NGSEEK("CTT",TQ2->TQ2_CCORIG,1,"CTT_DESC01",TQ2->TQ2_FILORI,TQ2->TQ2_EMPORI)','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
		'N','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdCheck
Verifica se as atualizações necessárias já foram executados

@author Pedro Henrique Soares de Souza
@since 15/09/2015
/*/
//---------------------------------------------------------------------
Static Function fUpdCheck()

	Local lExecute := .F.
	
	Do Case
		Case !NGCADICBASE("TQF_COMBOI", "A", "TQF", .F.)
		
			NGUpdObserv(CRLF + STR0987 + "UPDMNT33." + CRLF + STR0988 + "TGQYO4.", .F.)
			//"Para aplicar esta atualização é necessário executar primeiramente a função: "
			//"Para mais informações consulte o Boletim Técnico de código: "
		
		Case NGUPDGFR() //Verifica se é Frota
		
			lExecute := .T.
			
	EndCase
	
Return lExecute