#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "OGC003.CH"

#DEFINE CR Chr(13) + Chr(10)

/* 
############################################################################
# Função    : OGC003                                                       #
# Descrição : Consulta Romaneios			                               #
# Autor     : Ana Laura Olegini                                            #
# Data      : 08/12/2014                                                   #
############################################################################
*/
Function OGC003( pcCodCtr )
	Private oBrw		
	Private oDlg
	Private aArqRom := {}	
	Private vVetRom := {}
	Private aAlT1,aAlT2,aAlT3
	Private cAlt1,cAlT2,cAlT3
	Private cNoT1,cNoT2,cNoT3
	Private aOpcRot := {}
	//  Campo, Tipo, Tamanho, Decimal, Título, Picture
	Private aCamTot := { { "TOTAIS"			, "C", 60, 0, STR0056, "@!" },;	//"TOTAIS"
	{ "NJM_QTDFCO"},;  
	{ "NJM_QTDFIS"},;
	{ "NJM_VLRTOT"},;
	{ "BRANCO"			, "C", 60, 0, " ", "@!" } }

	Private aTotDad := {}

	Private aLegRom  := { { "NJJ_STATUS=='0'", X3CboxDesc( "NJJ_STATUS", "0" ), "VO" },;	//Pendente
	{ "NJJ_STATUS=='1'", X3CboxDesc( "NJJ_STATUS", "1" ), "AO" },;	//Completo
	{ "NJJ_STATUS=='2'", X3CboxDesc( "NJJ_STATUS", "2" ), "LA" },;	//Atualizado
	{ "NJJ_STATUS=='3'", X3CboxDesc( "NJJ_STATUS", "3" ), "VE" },;	//Confirmado
	{ "NJJ_STATUS=='4'", X3CboxDesc( "NJJ_STATUS", "4" ), "XX" } }	//Cancelado

	aAdd( aOpcRot, { STR0050, {|| OGX001VRom( (cAlT2)->NJJ_RECNO ) }, , 2, 0 } )						//"Visualizar Rom."
	aAdd( aOpcRot, { STR0051, {|| OGX001Mov( (cAlT2)->NJM_IDMOV ) }, , 2, 0 } )							//"Movimentação"
	aAdd( aOpcRot, { STR0055, {|| OGX001Ctr( (cAlT2)->NJJ_FILIAL, (cAlT2)->NJM_CODCTR ) }, , 2, 0 } )	//"Contrato"

	/*+==========================+
	|| ARQUIVO TEMPORARIO 		||
	+===========================*/

	vVetRom := {	{"NJJ_FILIAL"}	, ;
	{"NJM_IDMOV"}	, ;
	{"NJJ_CODROM"}	, ;
	{"TIPO"	  		, "C",30,0,STR0042, "@!"}	,;	//"Tipo Romaneio"
	{"TIPENT"	  	, "C",20,0,STR0024, "@!"}	,;	//"Tipo Controle"         
	{"NJJ_DATA"}	, ;		
	{"NJM_DTRANS"}	, ;		
	{"NJM_CODENT"  	, "C",TamSX3("NJ0_CODENT")[1],0,STR0046, "@!" }	,;		
	{"ENTIDADE"		, "C",TamSX3("NJ0_NOME")[1],0,STR0025, "@!" }	,;	//"Entidade"
	{"NJM_LOJENT"}	, ;
	{"NJM_NLJENT"}	, ;	//"Nome Loja"
	{"NJ0_INSCR"}	, ;	//"IE Loja"
	{"NJM_CODCTR"}	, ;
	{"NJM_CODAUT"}	, ;  //Autorizacao
	{"CODENTTERC"   , "C",TamSX3("NJ0_CODENT")[1],0,STR0047, "@!" }	,; //"Ent Terceiro"
	{"NOMENTTERC"	, "C",TamSX3("NJ0_NOME")[1],0,STR0048, "@!"}	,;	//"Nome Terceiro"    
	{"NJM_CODSAF"}	, ;
	{"STATUS"		, "C",20,0,STR0026, "@!"}	,;	//"Situação"
	{"PRODUTO"		, "C",TamSX3("B1_DESC")[1],0,STR0027, "@!"}	,;	//"Produto"
	{"NJJ_PLACA"}	, ;
	{"B5_CULTRA"}	, ;
	{"B5_CTVAR"}	, ;
	{"DESCRICAO"    , "C",TamSX3("NP4_DESCRI")[1],0,"Desc. Cult.", "@!"}  ,;  //
	{"LOCAL"		, "C",TamSX3("NNR_DESCRI")[1],0,STR0028, "@!"}	,;	//"Local"
	{"NJM_TALHAO"}	, ;
	{"NJJ_PESO1"}	, ; 
	{"NJJ_DATPS1"}	, ; 
	{"NJJ_HORPS1"}	, ; 
	{"NJJ_MODPS1"}	, ; 
	{"NJJ_PESO2"}	, ; 
	{"NJJ_DATPS2"}	, ; 
	{"NJJ_HORPS2"}	, ; 
	{"NJJ_MODPS2"}	, ; 
	{"NJJ_PSSUBT"}	, ; 
	{"NJJ_PSLIQU"}	, ; 
	{"NJM_PERDIV"}	, ;
	{"NJM_QTDFCO"}	, ;
	{"NJM_QTDFIS"}	, ;
	{"NJM_UM1PRO"}	, ;
	{"NJM_VLRUNI"}	, ;
	{"NJM_VLRTOT"}	, ;
	{"FORMPROP"		, "C",10,0,STR0045, "@!"}	,; //"Form.Prop."
	{"NJM_DOCNUM"}	, ;
	{"NJM_DOCSER"}	, ;
	{"NJM_DOCEMI"}	, ;
	{"NJM_NFPNUM"}	, ;
	{"NJM_NFPSER"}	, ;
	{"NJM_PEDIDO"}	, ;                            //Número do Pedido   
	{"ENTENTREGA"	, "C",TamSX3("NJ0_NOME")[1],0,"Entidade Entrega", "@!" }	,;	//"Entidade Entrega"
	{"NJJ_STATUS"}	, ;
	{"NJJ_RECNO"	, "N",10,0,"RECNO_NJJ", "@E 9999999999" }	,;
	{"NJM_RECNO"	, "N",10,0,"RECNO_NJM", "@E 9999999999" }	,;
	{"NJJ_TPCLAS", "C",10,0,"Classificado", "@!" }}

	vVetInd := { "NJJ_FILIAL+NJJ_CODROM", "NJJ_FILIAL+NJM_CODCTR+NJJ_CODROM", "NJJ_FILIAL+TIPO+NJJ_CODROM"}
	//--Funcao Monta Tela de Consulta de Romaneio		
	fMontaTela( pcCodCtr )
	
Return

/*
############################################################################
# Função   : fMontaTela                                                    #
# Descrição: Funcao Monta Tela de Consulta de Romaneio                     #
# Autor    : Ana Laura Olegini                                             #
# Data     : 08/12/2014                                                    #  
############################################################################
*/
Function fMontaTela( pcCodCtr )
	Local aMatSX1 :={	{STR0001	,'C', TamSX3("NJJ_FILIAL")[1]	,0, 	,     ,'G',,'.OGC00301.',,,,,,,PesqPict("NJJ","NJJ_FILIAL")	},;	//"Filial De"
	{STR0002	,'C', TamSX3("NJJ_FILIAL")[1]	,0, 	,     ,'G',,'.OGC00302.',,,,,,,PesqPict("NJJ","NJJ_FILIAL")	},;	//"Filial Ate"	
	{STR0003	,'C', TamSX3("NJJ_CODROM")[1]	,0, 	,'NJJ','G',,'.OGC00303.',,,,,,,PesqPict("NJJ","NJJ_CODROM")	},;	//"Romaneio De"
	{STR0004	,'C', TamSX3("NJJ_CODROM")[1]	,0, 	,'NJJ','G',,'.OGC00304.',,,,,,,PesqPict("NJJ","NJJ_CODROM")	},;	//"Romaneio Ate"		
	{STR0005	,'D', TamSX3("NJJ_DATA")[1]		,0,	 	,     ,'G',,'.OGC00305.',,,,,,,PesqPict("NJJ","NJJ_DATA")	},; //"Data do Romaneio De"
	{STR0006	,'D', TamSX3("NJJ_DATA")[1]		,0,		,     ,'G',,'.OGC00306.',,,,,,,PesqPict("NJJ","NJJ_DATA")	},;	//"Data do Romaneio Ate" 	
	{STR0007	,'D', TamSX3("NJM_DTRANS")[1]	,0,		,     ,'G',,'.OGC00307.',,,,,,,PesqPict("NJJ","NJM_DTRANS")	},;	//"Data da Transação De" 
	{STR0008	,'D', TamSX3("NJM_DTRANS")[1]	,0, 	,     ,'G',,'.OGC00308.',,,,,,,PesqPict("NJJ","NJM_DTRANS")	},;	//"Data da Transação Ate" 	
	{STR0009	,'C', TamSX3("NJR_CODCTR")[1]	,0,		,'NJR','G',,'.OGC00309.',,,,,,,PesqPict("NJR","NJR_CODCTR")	},;	//"Contrato De"	
	{STR0010	,'C', TamSX3("NJR_CODCTR")[1]	,0,		,'NJR','G',,'.OGC00310.',,,,,,,PesqPict("NJR","NJR_CODCTR")	},;	//"Contrato Ate"
	{STR0011	,'C', TamSX3("NJ0_CODENT")[1]	,0,		,'NJ0','G',,'.OGC00311.',,,,,,,PesqPict("NJ0","NJ0_CODENT")	},;	//"Entidade De"
	{STR0013	,'C', TamSX3("NJ0_LOJENT")[1]	,0,		,     ,'G',,'.OGC00312.',,,,,,,PesqPict("NJ0","NJ0_LOJENT")	},;	//"Loja De"
	{STR0012	,'C', TamSX3("NJ0_CODENT")[1]	,0,		,'NJ0','G',,'.OGC00313.',,,,,,,PesqPict("NJ0","NJ0_CODENT")	},;	//"Entidade Ate"
	{STR0014	,'C', TamSX3("NJ0_LOJENT")[1]	,0,		,     ,'G',,'.OGC00314.',,,,,,,PesqPict("NJ0","NJ0_LOJENT")	},;	//"Loja Ate"
	{STR0015	,'C', TamSX3("NJU_CODSAF")[1]	,0,		,'NJU','G',,'.OGC00315.',,,,,,,PesqPict("NJU","NJU_CODSAF")	},;	//"Safra De"
	{STR0016	,'C', TamSX3("NJU_CODSAF")[1]	,0,		,'NJU','G',,'.OGC00316.',,,,,,,PesqPict("NJU","NJU_CODSAF")	},;	//"Safra Ate"
	{STR0017	,'C', TamSX3("B1_COD")[1]		,0,		,'SB1','G',,'.OGC00317.',,,,,,,PesqPict("SB1","B1_COD")		},;	//"Produto De"
	{STR0018	,'C', TamSX3("B1_COD")[1]		,0,		,'SB1','G',,'.OGC00318.',,,,,,,PesqPict("SB1","B1_COD")		},;	//"Produto Ate"
	{STR0019	,'C', TamSX3("NNI_CODIGO")[1]	,0,		,'NNI','G',,'.OGC00319.',,,,,,,PesqPict("NNI","NNI_CODIGO")	},;	//"Tabela De"
	{STR0020	,'C', TamSX3("NNI_CODIGO")[1]	,0,		,'NNI','G',,'.OGC00320.',,,,,,,PesqPict("NNI","NNI_CODIGO")	},;	//"Tabela Ate"
	{AGRTITULO("NJM_CODAUT"),'C',80					,0,'AGRSEQUEPV(mv_par21,3)',' ','G',' ','',,,,,,,}}
	Local aSaveSX1 := {}
	Local aCoors	:= FWGetDialogSize( oMainWnd )
	Local oSize	:= Nil
	Local cRotF12 := iIf( Empty( pcCodCtr ), "OGC03F12()", "")
	Local ny

	Private cPergSX1	:= "OGC003" 

	// Cria ou altera as perguntas em SX1
	AGRCriaSX1( cPergSX1, aMatSX1 )	

	If ! Empty( pcCodCtr )

		// Carrega as perguntas mas não mostra a tela
		Pergunte( cPergSX1, .F. ) 

		// Salva o conteúdo das perguntas do perfil do usuário
		aSaveSX1 := AGRLoadSX1( cPergSX1, aMatSX1 )

		MV_PAR01 := IIf(Empty(xFilial("NJR")),Replicate( " ", TamSX3("NJJ_FILIAL")[1] ),xFilial("NJJ"))  	//"Filial De"		
		MV_PAR02 := IIf(Empty(xFilial("NJR")),Replicate( "Z", TamSX3("NJJ_FILIAL")[1] ),xFilial("NJJ")) 	//"Filial Ate"		
		MV_PAR03 := Replicate( " ", TamSX3("NJJ_CODROM")[1] ) 	//"Romaneio De"
		MV_PAR04 := Replicate( "Z", TamSX3("NJJ_CODROM")[1] ) 	//"Romaneio Ate"		
		MV_PAR05 := CtoD("//") 			//"Data do Romaneio De"
		MV_PAR06 := CtoD("//") 			//"Data do Romaneio Ate" 	
		MV_PAR07 := CtoD("//") 			//"Data da Transação De" 
		MV_PAR08 := CtoD("//") 			//"Data da Transação Ate"
		MV_PAR09 := pcCodCtr 			//"Contrato De"	
		MV_PAR10 := pcCodCtr			 	//"Contrato Ate"
		MV_PAR11 := Replicate( " ", TamSX3("NJ0_CODENT")[1] ) 	//"Entidade De"
		MV_PAR12 := Replicate( " ", TamSX3("NJ0_LOJENT")[1] ) 	//"Loja De"
		MV_PAR13 := Replicate( "Z", TamSX3("NJ0_CODENT")[1] ) 	//"Entidade Ate"
		MV_PAR14 := Replicate( "Z", TamSX3("NJ0_LOJENT")[1] ) 	//"Loja Ate"
		MV_PAR15 := Replicate( " ", TamSX3("NJU_CODSAF")[1] ) 	//"Safra De"
		MV_PAR16 := Replicate( "Z", TamSX3("NJU_CODSAF")[1] ) 	//"Safra Ate"
		MV_PAR17 := Replicate( " ", TamSX3("B1_COD")[1] ) 		//"Produto De"
		MV_PAR18 := Replicate( "Z", TamSX3("B1_COD")[1] ) 		//"Produto Ate"
		MV_PAR19 := Replicate( " ", TamSX3("NNI_CODIGO")[1] )	//"Tabela De"
		MV_PAR20 := Replicate( "Z", TamSX3("NNI_CODIGO")[1] )	//"Tabela Ate"
	Else
		// Abre a tela de parâmetros de perguntas
		If .Not. Pergunte( cPergSX1, .T. ) 
			Return
		EndIf
	EndIf
	//-- Carrega dados e cria arquivos temporários
	Processa( { || fLoadDados() }, STR0021 )	//"Aguarde..."

	ARGSETIFARQUI(cAlT2)		//FUNCAO DO AGRUTIL01
	AGRCONPAD(STR0022,cAlT2,cNoT2,aAlT2,vVetInd,,,,,"OGX001VRom( (cAlT2)->NJJ_RECNO )" ,aOpcRot , aCamTot, aTotDad,, cRotF12,, aLegRom )  //"Consulta Romaneio/Classificacao"-- FUNCAO MONTA TELA --- FUNCAO DO AGRUTIL01
	AGRDELETRB(cAlT2,cNoT2)	//FUNCAO DO AGRUTIL01

	// Restaura as perguntas (SX1) no perfil do usuário 
	If ! Empty( pcCodCtr )
		AGRRestSX1( aSaveSX1 )
		AGRWriteSX1( cPergSX1, aMatSX1 )
	EndIf

Return( NIL )

/*
############################################################################
# Função   : fLoadDados                                                    #
# Descrição: Filtra tabelas, cria e carrega arquivos temporários           #
# Autor    : Ana Laura Olegini                                             #
# Data     : 31/10/2014                                                    #  
############################################################################
*/
Static Function fLoadDados()
	Local nx
	Local nRecCount := 0
	Local nQtEFis	:= 0
	Local nQtEFco 	:= 0
	Local nVlETot 	:= 0
	Local nQtSFis	:= 0
	Local nQtSFco 	:= 0
	Local nVlSTot 	:= 0
	Local cDesdesNJK  := ""
	Local cClass    := ""
	Private aClass	:= {}
	Private cQryFixo:= GetNextAlias() 
	Private cQryDina:= GetNextAlias() 

	aTotDad := {}

	cQuery := " SELECT NJJ.*, NJM.*, B5_CULTRA, B5_CTVAR, NJJ.R_E_C_N_O_ as NJJ_RECNO , NJM.R_E_C_N_O_ as NJM_RECNO"
	cQuery +=   " FROM "+ RetSqlName("NJJ") + " NJJ "
	cQuery +=  " INNER JOIN "+ RetSqlName("NJM") + " NJM ON NJM.D_E_L_E_T_ = '' "
	cQuery +=                                      " AND NJM.NJM_FILIAL = NJJ.NJJ_FILIAL "
	cQuery +=                                      " AND NJM.NJM_CODROM = NJJ.NJJ_CODROM "
	cQuery +=                                      " AND NJM.NJM_CODCTR >= '" + MV_PAR09  + "'"
	cQuery +=                                      " AND NJM.NJM_CODCTR <= '" + MV_PAR10  + "'"
	cQuery +=                                      " AND NJM.NJM_CODENT >= '" + MV_PAR11  + "'"
	cQuery +=                                      " AND NJM.NJM_LOJENT >= '" + MV_PAR12  + "'"
	cQuery +=                                      " AND NJM.NJM_CODENT <= '" + MV_PAR13  + "'"
	cQuery +=                                      " AND NJM.NJM_LOJENT <= '" + MV_PAR14  + "'"

	//considera autorização
	If !empty(mv_par21)
		cQuery += "  AND NJM.NJM_CODAUT IN (" + AGRMULTOPQRY(mv_par21) + ")"
	Endif

	If !Empty(MV_PAR07)
		cQuery +=    " AND NJM.NJM_DTRANS >= '" + dTOs(MV_PAR07)  + "'"
	EndIf
	If !Empty(MV_PAR08)
		cQuery +=    " AND NJM.NJM_DTRANS <= '" + dTOs(MV_PAR08)  + "'"
	EndIf

	cQuery +=   " LEFT JOIN "+ RetSqlName("SB5") + " SB5 ON SB5.D_E_L_E_T_ = '' "
	cQuery +=                                         " AND SB5.B5_FILIAL = NJJ.NJJ_FILIAL "
	cQuery +=                                         " AND SB5.B5_COD    = NJJ.NJJ_CODPRO "	
	cQuery +=  " WHERE NJJ.D_E_L_E_T_ = '' "
	cQuery +=    " AND NJJ.NJJ_FILIAL >= '" + MV_PAR01  + "'"
	cQuery +=    " AND NJJ.NJJ_FILIAL <= '" + MV_PAR02  + "'"
	cQuery +=    " AND NJJ.NJJ_CODROM >= '" + MV_PAR03  + "'"
	cQuery +=    " AND NJJ.NJJ_CODROM <= '" + MV_PAR04  + "'"

	If !Empty(MV_PAR05) 
		cQuery +=    " AND NJJ.NJJ_DATA	  >= '" + dTOs(MV_PAR05)  + "'"
	EndIf
	If !Empty(MV_PAR06)
		cQuery +=    " AND NJJ.NJJ_DATA	  <= '" + dTOs(MV_PAR06)  + "'"
	EndIf
	cQuery +=    " AND NJJ.NJJ_CODSAF >= '" + MV_PAR15  + "'"
	cQuery +=    " AND NJJ.NJJ_CODSAF <= '" + MV_PAR16  + "'"
	cQuery +=    " AND NJJ.NJJ_CODPRO >= '" + MV_PAR17  + "'"
	cQuery +=    " AND NJJ.NJJ_CODPRO <= '" + MV_PAR18  + "'"
	cQuery +=    " AND NJJ.NJJ_TABELA >= '" + MV_PAR19  + "'"
	cQuery +=    " AND NJJ.NJJ_TABELA <= '" + MV_PAR20  + "'"

	cQuery := ChangeQuery(cQuery)
	If Select(cQryFixo) <> 0
		(cQryFixo)->(dbCloseArea())
	EndIf

	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cQryFixo,.T.,.T.)

	Count To nRecCount			//Contando o registro da query

	Procregua( nRecCount )

	vVetDim := {	{"NJK_CODROM"} , ;
					{"NJK_CODDES"} , ;
					{"NJK_DESDES"} , ;
					{"NJK_PERDES"} , ;		
					{"NJK_READES"} , ;
					{"BASDES", "N",14,2,STR0033, "@!"} , ;	//"Peso Base"
					{"NJK_DESRES"} , ;
					{"QTDRES", "N",12,2,STR0057, "@!"} ,;	//"Desconto"
					{"NJK_TPCLAS"}} 	

	If (cAlT3) <> Nil
		DbselectArea(cAlT3)
		Zap
	EndIf 		

	vVetDim := AGRCRIATRB(,vVetDim,{"NJK_CODROM+NJK_CODDES"},"OGC003",.T.) 
	cNoT3 := vVetDim[3]	//INDICE
	cAlT3 := vVetDim[4]	//ALIAS        
	aAlT3 := vVetDim[5]	//ARRAY 	

	dbSelectArea(cQryFixo)
	(cQryFixo)->(dbGoTop())

	While (cQryFixo)->(!Eof())  

		//Busca os registros de classificacao - DINAMICO
		c2Query := " SELECT NJK_CODROM, NJK_CODDES, NJK_PERDES, NJK_READES, NJK_QTDDES, NJK_DESRES, NJK_BASDES, NJK_TPCLAS "
		c2Query +=   " FROM "+ RetSqlName("NJK") + " NJK "
		c2Query +=  " WHERE NJK.D_E_L_E_T_ = '' " 
		c2Query +=  " AND NJK_FILIAL = '" + (cQryFixo)->NJJ_FILIAL  + "'" 
		c2Query +=  " AND NJK_CODROM = '" + (cQryFixo)->NJJ_CODROM  + "'" 
		c2Query +=  " AND NJK_TPCLAS = '" + (cQryFixo)->NJJ_TPCLAS  + "'" 

		c2Query := ChangeQuery(c2Query)
		If Select(cQryDina) <> 0
			(cQryDina)->(dbCloseArea())
		EndIf
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,c2Query),cQryDina,.T.,.T.)

		dbSelectArea(cQryDina)
		(cQryDina)->(dbGoTop())	

		While (cQryDina)->(!Eof())  
			cCodDesc := Alltrim((cQryDina)->NJK_CODDES)
			If !Empty(cCodDesc)
				AGRGRAVA2T(cAlT3,cQryDina)
				
				cDesdesNJK := POSICIONE('NNH',1,XFILIAL('NNH')+(cQryDina)->NJK_CODDES,'NNH_DESCRI')

				aadd (vVetRom, {"C"+cCodDesc		, "N",TamSx3("NJK_PERDES")[1],TamSx3("NJK_PERDES")[2],cDesdesNJK					    , "@!"} )
				aadd (vVetRom, {"C"+cCodDesc+"1"	, "N",TamSx3("NJK_READES")[1],TamSx3("NJK_READES")[2],substr(cDesdesNJK,1,3)+STR0030	, "@!"} )	//" % Desc"
				aadd (vVetRom, {"C"+cCodDesc+"2"	, "N",TamSx3("NJK_BASDES")[1],TamSx3("NJK_BASDES")[2],substr(cDesdesNJK,1,3)+STR0033	, "@!"} )	//" Peso Base"	
				aadd (vVetRom, {"C"+cCodDesc+"3"	, "C",TamSx3("NJK_DESRES")[1],TamSx3("NJK_DESRES")[2],substr(cDesdesNJK,1,3)+STR0032	, "@!"} )	//" Desc Result"
				aadd (vVetRom, {"C"+cCodDesc+"4"	, "N",TamSx3("NJK_QTDDES")[1],TamSx3("NJK_QTDDES")[2],substr(cDesdesNJK,1,3)+STR0031	, "@!"} )	//" Desconto"
			EndIf 

			Reclock(cAlt3, .F.)
			(cAlT3)->BASDES := (cQryDina)->NJK_BASDES * ((cQryFixo)->NJM_PERDIV / 100)
			(cAlT3)->QTDRES := (cQryDina)->NJK_QTDDES * ((cQryFixo)->NJM_PERDIV / 100)
			MsUnlock()

			(cQryDina)->(dbSkip())
		EndDo

		(cQryFixo)->(dbSkip())
	EndDo	

	//(cQryDina)->(dbCloseArea())

	If (cAlT2) <> Nil
		DbselectArea(cAlT2)
		Zap
	EndIf 	

	vVetR := AGRCRIATRB( , vVetRom, vVetInd, "OGC003", .T.) // Cria tabela temporária	
	cNoT2 := vVetR[3] //INDICE
	cAlT2 := vVetR[4] //ALIAS        
	aAlT2 := vVetR[5] //ARRAY 	

	dbselectarea(cQryFixo)
	dbgotop()
	While (cQryFixo)->(!Eof())  
		IncProc()	

		cTipoRo   := ""

		cTipoRo  := Posicione("SX5",1,xFilial("SX5")+"K5"+(cQryFixo)->NJJ_TIPO,"X5DESCRI()")

		///// Totais da tela
		nPos := aScan( aTotDad, {|x| AllTrim(x[1]) == AllTrim(cTipoRo) })
		If nPos == 0
			aAdd( aTotDad, { cTipoRo, (cQryFixo)->(NJM_QTDFCO), (cQryFixo)->(NJM_QTDFIS), (cQryFixo)->(NJM_VLRTOT), "" } )
		Else
			aTotDad[nPos,2] += (cQryFixo)->(NJM_QTDFCO)
			aTotDad[nPos,3] += (cQryFixo)->(NJM_QTDFIS)
			aTotDad[nPos,4] += (cQryFixo)->(NJM_VLRTOT)
		EndIf
		//////
		
		If (cQryFixo)->NJJ_TPCLAS = "1" .Or. (cQryFixo)->NJJ_TPCLAS = ""
			cClass := STR0058
		Else
			cClass := STR0059
		EndIf

		Reclock(cAlt2, .T.)  
		(cAlT2)->NJJ_FILIAL 	:= (cQryFixo)->NJJ_FILIAL
		(cAlT2)->NJM_IDMOV 		:= (cQryFixo)->NJM_IDMOV
		(cAlT2)->NJJ_CODROM 	:= (cQryFixo)->NJJ_CODROM
		(cAlT2)->TIPO 			:= 	Upper( cTipoRo )
		(cAlT2)->TIPENT 		:= 	Upper( X3CboxDesc( "NJJ_TIPENT", (cQryFixo)->NJJ_TIPENT ) )
		(cAlT2)->NJJ_DATA 		:= StoD((cQryFixo)->NJJ_DATA)
		(cAlT2)->NJM_DTRANS		:= StoD((cQryFixo)->NJM_DTRANS)
		(cAlT2)->NJM_CODENT 	:= (cQryFixo)->NJM_CODENT
		(cAlT2)->ENTIDADE 		:= Alltrim(Posicione( "NJ0", 1, xFilial( "NJ0" ) + (cQryFixo)->( NJM_CODENT+NJM_LOJENT ), "NJ0_NOME" ))
		(cAlT2)->NJM_LOJENT 	:= (cQryFixo)->NJM_LOJENT
		(cAlT2)->NJM_NLJENT  	:= POSICIONE('NJ0',1,XFILIAL('NJ0')+(cQryFixo)->NJM_CODENT+(cQryFixo)->NJM_LOJENT,'NJ0_NOMLOJ')
		(cAlT2)->NJ0_INSCR		:= Alltrim(Posicione( "NJ0", 1, xFilial( "NJ0" ) + (cQryFixo)->( NJM_CODENT+NJM_LOJENT ), "NJ0_INSCR" ))
		(cAlT2)->NJM_CODCTR		:= (cQryFixo)->NJM_CODCTR
		(cAlT2)->NJM_CODAUT		:= (cQryFixo)->NJM_CODAUT
		(cAlT2)->CODENTTERC		:= upper( Alltrim(Posicione( "NJP", 1, xFilial( "NJP" ) + (cQryFixo)->( NJM_CODCTR+NJM_CODAUT ), "NJP_CODTER" )) )
		(cAlT2)->NOMENTTERC		:= upper( Alltrim(Posicione( "NJ0", 1, xFilial( "NJ0" ) + Posicione( "NJP", 1, xFilial( "NJP" ) + (cQryFixo)->( NJM_CODCTR+NJM_CODAUT ), "NJP_CODTER" )+ Posicione( "NJP", 1, xFilial( "NJP" ) + (cQryFixo)->( NJM_CODCTR+NJM_CODAUT ), "NJP_LOJTER" ), "NJ0_NOME" )) )			
		(cAlT2)->NJM_CODSAF		:= (cQryFixo)->NJM_CODSAF
		(cAlT2)->STATUS			:= upper( X3CboxDesc( "NJJ_STATUS", (cQryFixo)->NJJ_STATUS ) )
		(cAlT2)->PRODUTO		:= Alltrim((cQryFixo)->NJM_CODPRO)+" - "+Posicione( "SB1", 1, xFilial( "SB1" ) + (cQryFixo)->NJM_CODPRO, "B1_DESC" )
		(cAlT2)->NJJ_PLACA		:= (cQryFixo)->NJJ_PLACA
		(cAlT2)->B5_CULTRA		:= (cQryFixo)->B5_CULTRA
		(cAlT2)->B5_CTVAR		:= (cQryFixo)->B5_CTVAR
		(cAlT2)->DESCRICAO   	:= Posicione( "NP4", 1, xFilial( "NP4" ) + (cQryFixo)->B5_CTVAR, "NP4_DESCRI" )
		(cAlT2)->LOCAL			:= Alltrim((cQryFixo)->NJM_LOCAL)+" - "+Posicione( "NNR", 1, xFilial( "NNR" ) + (cQryFixo)->NJM_LOCAL, "NNR_DESCRI" )
		(cAlT2)->NJM_TALHAO		:= (cQryFixo)->NJM_TALHAO
		(cAlT2)->NJJ_PESO1		:= (cQryFixo)->NJJ_PESO1
		(cAlT2)->NJJ_DATPS1		:= StoD((cQryFixo)->NJJ_DATPS1)
		(cAlT2)->NJJ_HORPS1		:= (cQryFixo)->NJJ_HORPS1
		(cAlT2)->NJJ_MODPS1		:= (cQryFixo)->NJJ_MODPS1
		(cAlT2)->NJJ_PESO2		:= (cQryFixo)->NJJ_PESO2
		(cAlT2)->NJJ_DATPS2		:= StoD((cQryFixo)->NJJ_DATPS2)
		(cAlT2)->NJJ_HORPS2		:= (cQryFixo)->NJJ_HORPS2
		(cAlT2)->NJJ_MODPS2		:= (cQryFixo)->NJJ_MODPS2
		(cAlT2)->NJJ_PSSUBT  	:= (cQryFixo)->NJJ_PSSUBT
		(cAlT2)->NJJ_PSLIQU		:= (cQryFixo)->NJJ_PSLIQU
		(cAlT2)->NJM_PERDIV		:= (cQryFixo)->NJM_PERDIV
		(cAlT2)->NJM_QTDFCO		:= (cQryFixo)->NJM_QTDFCO
		(cAlT2)->NJM_QTDFIS		:= (cQryFixo)->NJM_QTDFIS
		(cAlT2)->NJM_UM1PRO		:= (cQryFixo)->NJM_UM1PRO
		(cAlT2)->NJM_VLRUNI		:= (cQryFixo)->NJM_VLRUNI
		(cAlT2)->NJM_VLRTOT		:= (cQryFixo)->NJM_VLRTOT
		(cAlT2)->FORMPROP 		:=	Upper( X3CboxDesc( "NJM_TPFORM", (cQryFixo)->NJM_TPFORM ) )
		(cAlT2)->NJM_DOCNUM		:= (cQryFixo)->NJM_DOCNUM
		(cAlT2)->NJM_DOCSER		:= (cQryFixo)->NJM_DOCSER
		(cAlT2)->NJM_DOCEMI		:= StoD((cQryFixo)->NJM_DOCEMI)
		(cAlT2)->NJM_NFPNUM		:= (cQryFixo)->NJM_NFPNUM
		(cAlT2)->NJM_NFPSER		:= (cQryFixo)->NJM_NFPSER
		(cAlT2)->NJM_PEDIDO		:= (cQryFixo)->NJM_PEDIDO
		(cAlT2)->ENTENTREGA 	:= Alltrim(Posicione( "NJ0", 1, xFilial( "NJ0" ) + (cQryFixo)->NJJ_ENTENT, "NJ0_NOME" ))	
		(cAlT2)->NJJ_STATUS		:= (cQryFixo)->NJJ_STATUS
		(cAlT2)->NJJ_RECNO		:= (cQryFixo)->NJJ_RECNO
		(cAlT2)->NJM_RECNO		:= (cQryFixo)->NJM_RECNO
		(cAlT2)->NJJ_TPCLAS		:= cClass//(cQryFixo)->NJJ_TPCLAS
		MsUnlock()

		(cQryFixo)->(dbSkip())
	EndDo
	(cQryFixo)->(dbCloseArea())
	If Len( aTotDad ) == 0
		aAdd( aTotDad, { " ", 0, 0, 0, "" } )
	EndIf

	dbselectarea(cAlT2)
	aEstrD := DbStruct()

	dbselectarea(cAlT2)
	dbgotop()
	While (cAlT2)->(!Eof())  
		dbselectarea(cAlT2)
		If AGRIFSEETRB(cAlT3,(cAlT2)->NJJ_CODROM,1,.F.) 
			While (cAlT3)->(!Eof()) .AND. (cAlT3)->NJK_CODROM = (cAlT2)->NJJ_CODROM
				dbselectarea(cAlT2) 
				For nx := 1 To Fcount()
				
					nPos  := aScan(aEstrD,{|x| AllTrim(x[1]) == "C" + Alltrim((cAlT3)->NJK_CODDES) })

					If nPos > 0
						a := (cAlT3)->NJK_PERDES
						b := cAlT2+"->"+Fieldname(nPos)
						&b. := a

						c := (cAlT3)->NJK_READES
						d := cAlT2+"->"+Fieldname(nPos+1)
						&d. := c	

						e := (cAlT3)->BASDES
						f := cAlT2+"->"+Fieldname(nPos+2)
						&f. := e	

						g := (cAlT3)->NJK_DESRES
						h := cAlT2+"->"+Fieldname(nPos+3)
						&h. := g		

						x := (cAlT3)->QTDRES
						y := cAlT2+"->"+Fieldname(nPos+4)
						&y. := x			      
					EndIf
				Next nx 
				AGRDBSELSKIP(cAlT3)
			EndDo
		EndIf
		AGRDBSELSKIP(cAlT2)
	EndDo

	//-- MONTA GRIDS
	ARGSETIFARQUI(cAlT2)	//FUNCAO DO AGRUTIL01
Return

/* 
+=================================================================================================+
| Função    : OGC03F12()                                                                          |
| Descrição : Nova filtragem da base e alimentação do arquivo temporário (VIA F12)                |
| Autor     : Inácio Luiz Kolling                                                                 |
| Data      : 15/10/2014                                                                          |
+=================================================================================================+                                                                           |  
*/
Function OGC03F12()
	// Abre a tela de parâmetros de perguntas
	If .Not. Pergunte(cPergSX1, .T.)
		Return
	EndIf
	DbSelectArea(cAlt3)
	zap
	DbSelectArea(cAlt2)
	zap
	oBrowsX:oFwFilter:CleanFilter(.T.)

	//-- Carrega dados e cria arquivos temporários
	Processa( { || fLoadDados() }, STR0021 )	//"Aguarde..."

	ARGSETIFARQUI(cAlt2)
	oDlgX:end()
	AGRCONPAD(STR0022,cAlT2,cNoT2,aAlT2,vVetInd,,,,,"OGX001VRom( (cAlT2)->NJJ_RECNO )" ,aOpcRot , aCamTot, aTotDad,, "OGC03F12()",, aLegRom  )  //"Consulta Romaneio/Classificacao"-- FUNCAO MONTA TELA --- FUNCAO DO AGRUTIL01
Return
