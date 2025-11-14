#INCLUDE "TOTCC01.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "FWBrowse.CH"
#INCLUDE "FWMBrowse.CH"
#INCLUDE "FWMVCDEF.CH"
Static	cfilbkp	  :=  FWCodFil()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º TOTCC01    º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Monitor para a visualizacao da situacao de Lentes/Blocos º±±
±±º           º para consultar a posicao da servico no balcao da loja.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TOTCC01()


Local cQuery    		:= ""							// Query
Local cAlias 			:= GetNextAlias() 		    	// Alias Principal
Local cAlias2       	:= cAlias+"1"					// Alias da tabela 1
Local cAlias3       	:= cAlias+"2"					// Alias da tabela 2
Local aArea				:= GetArea()					// Recebe a Area
Local aStruct       	:= LF5->(DbStruct())			// Estrutura da LF5
Local cIndice 	   		:= ""							// Chave de indice 1
Local cIDes01 			:= "" 							// Nome do Indice 1
Local cIndice2 			:= ""							// Chave do Indice 2
Local cIDes02			:= ""							// Nome do Indice 2                               
Local lPaf			:=  SuperGetMv("MV_LJPAFEC",.F.,.F.)      // Verifica se esta Utilizando PAF
Static lMvLjPdvPa   := FindFunction("LjxBGetPaf") .AND. LjxBGetPaf()[2]

Private _cFilial  :=  T_GetDepPad(SM0->M0_CODFIL)
Private _aCores	  := {}
Private _aLegenda := {}
Private _aCampos  := {}
Private aRotina   := {}
Private _cOs	  := ""    // Variavel declarada como Private para funcionamento no aRotina

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("OTC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se encontrou a loja do deposito padrao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(_cFilial)
	Return
Endif
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao para o uso de PAF ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             
If lMvLjPdvPa
    Alert(STR0051)   //Esta Rotina só pode ser utilizada na Retaguarda!
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Opcoes disponiveis no menu ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRotina := MenuDef(@cAlias2)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Preenche a Legenda    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aCores	 := LegendaExt()[1]
	
	_aLegenda := LegendaExt()[2]
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos utilizados no browse Externo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aCampos := {	{STR0014,"LF5_MSFIL",  "C",  TamSX3( "LF5_MSFIL" )[1], 0, "@!"		},; //"Filial"
					{STR0015,"LF5_EMISSA", "D",  TamSX3( "LF5_EMISSA" )[1], 0, ""   	},; //"Emissao"
					{STR0017,"LF5_CV",     "C",  TamSX3( "LF5_CV" )[1], 0, "@!" 	},;	//"Num CV "
					{STR0024,"LF5_LOCALI", "C",  TamSX3( "LF5_LOCALI" )[1], 0, "@!" 	},; //"Data Mov"
					{STR0018,"LF5_LAB",    "C",  TamSX3( "LF5_LAB" )[1], 0, ""   	},; //"Lab"
					{STR0035,"LF5_ENTRLJ", "C",  TamSX3( "LF5_ENTRLJ" )[1], 0, ""	 	}}  // Saida Loja
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona as movimentacoes de estoque  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCadastro := STR0029 //"Consulta posição de LENTES/BLOCOS"
	
	dbSelectArea("LF5")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a busca Customizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT DISTINCT  "
	cQuery += "	 LF5_FILIAL    "
	cQuery += "	,'' as LF5_TM   	"
	cQuery += "	,'' as LF5_COD   	"
	cQuery += "	,LF5_UM    	"
	cQuery += "	,LF5_QUANT   	"
	cQuery += "	,LF5_CF   	"
	cQuery += "	,LF5_LOCAL    "
	cQuery += "	,LF5_DOC    	"
	cQuery += "	,LF5_CV    	"
	cQuery += "	,LF5_EMISSA   "
	cQuery += "	,LF5_GRUPO    "
	cQuery += "	,LF5_NUMSEQ   "
	cQuery += "	,LF5_TIPO    	"
	cQuery += "	,LF5_CHAVE    "
	cQuery += "	,LF5_LOTECT   "
	cQuery += "	,LF5_LOCALI   "
	cQuery += "	,LF5_NUMSER   "
	cQuery += "	,'' as LF5_REF   	"
	cQuery += "	,LF5_CODORI   "
	cQuery += "	,LF5_REFORI   "
	cQuery += "	,LF5_MOT  	"
	cQuery += "	,'' as LF5_LOG  	"
	cQuery += "	,LF5_MSFIL    "
	cQuery += "	,CASE (
	cQuery += "			SELECT COUNT(LF5_LAB) AS QTD  "
	cQuery += "			FROM " + RetSqlName( "LF5" )+ " "
	cQuery += " 		WHERE LF5_LAB <> 'OK' AND LF5_CV =LF.LF5_CV"
	cQuery += "		   ) WHEN 0 THEN 'OK' Else '' END "	
	cQuery += " AS LF5_LAB "
	cQuery += "	,LF5_OK   	"
	cQuery += "	,LF5_SERVIC   "
	cQuery += "	,LF5_STSERV   "
	cQuery += "	,'' as LF5_NUMITE    "
	cQuery += " , CASE ( "
	cQuery += "			SELECT COUNT(LF5_ENTRLJ) AS QTD "
	cQuery += "			FROM " + RetSqlName( "LF5" )+ " "
	cQuery += "			WHERE LF5_ENTRLJ <> 'OK' AND LF5_CV =LF.LF5_CV "
	cQuery += "		   ) WHEN 0 THEN 'OK' Else '' END "	
	cQuery += " AS LF5_ENTRLJ "
	cQuery += "FROM " + RetSqlName( "LF5" )+ " LF 	"  
	cQuery += " INNER JOIN " + RetSqlName( "SL1" )+ " L1 " 
	
	If Upper(TcGetDb()) $ "MSSQL / SYBASE"	//Validacao caso utilize banco de dados DB2   
   	  	cQuery += "		ON(SUBSTRING(L1_NROPCLI,1,6) = SUBSTRING(LF5_CV,1,6)) "
	Else
		cQuery += "		ON(SUBSTR(L1_NROPCLI,1,6) = SUBSTR(LF5_CV,1,6)) " 
	EndIf            
	
	cQuery += "WHERE LF5_FILIAL = '" + _cFilial + "' "
	cQuery += "	  	AND	LF.D_E_L_E_T_ <>  '*' "
	cQuery += "	  	AND	L1.D_E_L_E_T_ <>  '*' "   
	 
	If lPaf 
		cQuery += " 	AND L1_SITUA = 'OK' "
	Endif                                
	
	cQuery += " ORDER BY    "
	cQuery += "  LF5_MSFIL  "
	cQuery += " ,LF5_EMISSA "
	cQuery += " ,LF5_CV     "
	cQuery += " ,LF5_LAB    "
	cQuery += " ,LF5_LOCALI " 
	
	
	// Monta a tabela Estruturada
	TCDelFile(cAlias)
	TCDelFile(cAlias2)
	dbCreate(cAlias,aStruct,"TOPCONN")
	DbUseArea(.T.,"TOPCONN",cAlias,cAlias2,.F.,.F.)
	DbSelectArea(cAlias2)
	
	// Monta os Indices
	cIndice := "LF5_FILIAL+DtoS(LF5_EMISSA)"
	cIDes01 := GetNextAlias()
	TCDelFile(cIDes01)
	DbCreateIndex(cIDes01,cIndice,{|| cIndice},.F.)
	
	cIndice2 := "LF5_FILIAL+LF5_CV"
	cIDes02 := GetNextAlias()
	TCDelFile(cIDes02)
	DbCreateIndex(cIDes02,cIndice2,{|| cIndice2},.F.)
	
	Set Index To  (cIDes01), (cIDes02)
	
	// Monta a tabela com Valores
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias3,.T.,.F.)
	
	// Migra os Valores para a tabela Estruturada
	DbSelectArea(cAlias2)
	Append From (cAlias3)
	
	dbSelectArea(cAlias2)
	dbSetOrder(1)
	dbSeek(xFilial('SL1')+Dtos(dDataBase))
	
	mBrowse(01,01,30,70,cAlias2,_aCampos,,,,,_aCores,,,,,.F.,)    
	    (cAlias2)->(dbCloseArea())
	(cAlias3)->(dbCloseArea())
Endif

 
RestArea(aArea) 
        
If Select(cAlias2) > 0
	MsErase(cAlias2,,"TOPCONN")  
EndIf
If Select(cAlias3) > 0
	MsErase(cAlias3,,"TOPCONN")  
EndIf

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ MenuDef  ³ Autor ³ Conrado Q. Gomes      ³ Data ³ 12.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definição do aRotina (Menu funcional)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TOTCC01                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef(cAlias)
Local aRotina := { 	{STR0010 ,'T_Pesquisa(_cFilial,"'+ cAlias +'")'				,0	,2	,0	,.F.},; //"Pesquisar"
					{STR0036 ,'T_AtuStatus('+cAlias+'->LF5_CV,"'+ cAlias +'")'	,0	,2	,0	,.F.},; //"Atualizar"
					{STR0011 ,'T_VerRec('+cAlias+'->LF5_LOTECT) '				,0	,2	,0	,.F.},; //"Ver Receita"
					{STR0012 ,'T_LegVenda(_aLegenda)'							,0	,2	,0	,.F.}} 	 //"Legenda"

Return(aRotina)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ MenuInt  ³ Autor ³Microsiga              ³ Data ³ 12/04/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do aRotina (Menu funcional interno)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TOTCC01                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuInt(cAlias)
Local aRotina := { 	{STR0037	,'T_ConfLoj(1)'							,0	,2	,0	,.F.} ,; //Conf. Loja
					{STR0038	,'T_ConfLoj(2)'	   						,0	,2	,0	,.F.} ,; //Cancela Loja
					{STR0039	,'T_BaixaLab(1)'						,0	,2	,0	,.F.} ,; //Lab Concluido
					{STR0040 	,'T_BaixaLab(2)'					 	,0	,2	,0	,.F.} ,; //Cancelar Lab
					{STR0011	,'T_VerRec('+cAlias+'->LF5_LOTECT) ' 	,0	,2	,0	,.F.} ,; //"Ver Receita"
					{STR0012	,'T_LegVenda(_aLegenda)'				,0	,2	,0	,.F.}} 	  //"Legenda"

Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º AtuStatus  º Autor º Microsiga         º Data º 12/04/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º  Template de Oticas                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function AtuStatus(cOs,cTabela)

Local aCampoInt 	:= {}     			// Recebe o Array com os campos da Grid interna
Local cAlias		:= GetNextAlias()	// Recebe o Alias ára a busca do Status
Local cQuery		:= ""				// Recebe a Query
Local oBrow						    	// Objeto do Browse externo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche a Legenda    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aCores	  := LegendaInt()[1]

_aLegenda := LegendaInt()[2]


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Campos utilizados no browse interno ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampoInt := {	{"S"    ,"LF5_MOT"		},;
{STR0013,"LF5_TM"		},; //"Mov"
{STR0014,"LF5_MSFIL"	},; //"Filial"
{STR0015,"LF5_EMISSA" 	},; //"Emissao"
{STR0016,"LF5_NUMSER" 	},; //"Orc/Item/Gen"
{STR0017,"LF5_CV"		},; //"Num CV "
{STR0018,"LF5_LAB"		},; //"Lab"
{STR0035,"LF5_ENTRLJ"	},; // Saida Loja
{STR0019,"LF5_QUANT"	},; //"Qtde"
{STR0020,"LF5_REF"		},; //"Referencia"
{STR0021,"LF5_COD"		},; //"Codigo"
{STR0022,"LF5_TIPO"		},; //"Tipo"
{STR0023,"LF5_DOC"		},; //"Num Doc"
{STR0024,"LF5_LOCALI" 	},; //"Data Mov"
{STR0025,"LF5_LOTECT" 	},; //"Rec/Olho"
{STR0026,"LF5_CODORI"	},; //"Codigo Ori"
{STR0027,"LF5_REFORI"	},; //"Refer Ori"
{STR0028,"LF5_LOG"		} } //"Dt/Hr/Us Mov"


dbSelectArea('LF5')
dbSetOrder(6)
_cOs := cOs
Set Filter to LF5_FILIAL == _cFilial . AND. LF5_CV == _cOs
dbSeek(xFilial('LF5')+Dtos(dDataBase))

cCadastro := STR0029 //"Consulta posição de LENTES/BLOCOS"

aRotina := MenuInt(@cTabela)

// Pega o objeto do Browse Externo
oBrow := GetObjBrow()

mBrowse(01,01,30,70,"LF5",aCampoInt,,,,,_aCores,,,,,,,,,,,,)

dbSelectArea('LF5')
dbCloseArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche a Legenda    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aCores	  := LegendaExt()[1]

_aLegenda := LegendaExt()[2]


aRotina := MenuDef(@cTabela)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a Query para Atualizacao do Browse Externo   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT "
cQuery += " CASE ( "
cQuery += " 		SELECT "
cQuery += " 			 COUNT(LF5_LAB) AS QTD "
cQuery += " 		FROM " + RetSqlName( "LF5" )+ " "
cQuery += " 		WHERE "
cQuery += " 			LF5_LAB <> 'OK' "
cQuery += " 			AND LF5_CV =LF.LF5_CV "
cQuery += "		  ) WHEN 0 THEN 'OK' Else '' END "
cQuery += " AS LF5_LAB,  "
cQuery += " CASE ( "
cQuery += " 		SELECT "
cQuery += " 			 COUNT(LF5_ENTRLJ) AS QTD "
cQuery += " 		FROM " + RetSqlName( "LF5" )+ " "
cQuery += " 		WHERE "
cQuery += " 			LF5_ENTRLJ <> 'OK' "
cQuery += " 			AND LF5_CV =LF.LF5_CV "
cQuery += "		  ) WHEN 0 THEN 'OK' Else '' END "
cQuery += " AS LF5_ENTRLJ  "
cQuery += " FROM " + RetSqlName( "LF5" )+ " LF  "
cQuery += " WHERE  "
cQuery += " 	LF5_FILIAL = '"+ xFilial("LF5") +"'	 "
cQuery += " 	AND LF5_CV = '"+ cOs +"'  "
cQuery += " 	AND D_E_L_E_T_ <> '*' "


dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .T., .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizao Browse Externo   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cTabela)->LF5_LAB  := (cAlias)->LF5_LAB
(cTabela)->LF5_ENTRLJ  := (cAlias)->LF5_ENTRLJ

oBrow:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º ConfLab    º Autor º Microsiga         º Data º 12/05/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Baixa do Laboratorio                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function BaixaLab(nOpc)

Local cTM001   := SuperGetMv('MV_TM001')  // Sem baixa de Estoque (Verde)
Local cTM006   := SuperGetMv('MV_TM006')  // Situacao de Pendencia  (Cinza)
Local cTM007   := SuperGetMv('MV_TM007')  // Situacao de Surfassagem (Branco)

          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Bloqueia orcamento vencido 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If EMPTY(Posicione( "SL1",1,xFilial("SL1")+ SubStr(LF5->LF5_NUMITE,1,TamSx3("L1_NUM")[1]),"SL1->L1_DOC")) .AND. SL1->L1_DTLIM < dDataBase
	MsgStop(STR0041) //"Esta ação não pode ser executada. O orçamento referente esta OS está vencido"
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confirma saida do Laboratorio   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc = 1
	If LF5->LF5_LAB=='OK'
		MsgBox(STR0042) //'Lente/Bloco ja saiu do laboratorio!'
	Elseif LF5->LF5_TM$(cTM001,cTM006,cTM007)
		MsgBox(STR0043) //'Lente/Bloco nao foi baixado pelo estoque de lentes!'
	Else
		RecLock('LF5',.F.)
		LF5->LF5_LAB  := 'OK'
		LF5->LF5_HORA := Substr(Time(),1,5)
		LF5->LF5_DATA := dDATABASE
		MsUnlock()
		DbCommit()
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cancela saida do Laboratorio ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nOpc == 2
	
	If 	LF5->LF5_ENTRLJ = "OK"
		MsgStop(STR0044) //"Esta ação não pode ser executada pois já foi realzado a baixa na loja"
		Return
	EndIf
	
	If LF5->LF5_LAB<>'OK'
		MsgBox(STR0045) //'Lente/Bloco ainda nao saiu do laboratorio!'
	Else
		RecLock('LF5',.F.)
		LF5->LF5_LAB  := ''
		LF5->LF5_HORA := ''
		LF5->LF5_DATA := CTOD('')
		MsUnlock()
		DbCommit()
	Endif
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º ConfLoj    º Autor º Microsiga         º Data º 12/06/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Baixa da Loja                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function ConfLoj(nOpc)

Local cTM001   := SuperGetMv('MV_TM001')  // Sem baixa de Estoque (Verde)
Local cTM006   := SuperGetMv('MV_TM006')  // Situacao de Pendencia  (Cinza)
Local cTM007   := SuperGetMv('MV_TM007')  // Situacao de Surfassagem (Branco)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Bloqueia orcamento vencido 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If EMPTY(Posicione( "SL1",1,xFilial("SL1")+ SubStr(LF5->LF5_NUMITE,1,TamSx3("L1_NUM")[1]),"SL1->L1_DOC")) .AND. SL1->L1_DTLIM < dDataBase
	MsgStop(STR0041) //"Esta ação não pode ser executada. O orçamento referente esta OS está vencido"
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confirma saida da Loja   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc = 1                    
	
	If 	LF5->LF5_LAB != "OK"  
		MsgStop(STR0046) //"Esta ação não pode ser executada pois não foi dado baixa no laboraório."
		Return
	EndIf
	
	If LF5->LF5_ENTRLJ=='OK'
		MsgBox(STR0047) //'Lente/Bloco ja saiu da loja!'
	Elseif LF5->LF5_TM$(cTM001,cTM006,cTM007)
		MsgBox(STR0043) //'Lente/Bloco nao foi baixado pelo estoque de lentes!'
	Else
		RecLock('LF5',.F.)
		LF5->LF5_ENTRLJ := 'OK'
		LF5->LF5_HORALJ := Substr(Time(),1,5)
		LF5->LF5_DATALJ := dDATABASE
		MsUnlock()
		DbCommit()
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cancela saida da Loja    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nOpc == 2
	If LF5->LF5_ENTRLJ<>'OK'
		MsgBox(STR0048) //'Lente/Bloco ainda nao saiu da Loja!'
	Else
		RecLock('LF5',.F.)
		LF5->LF5_ENTRLJ := ''
		LF5->LF5_HORALJ := ''
		LF5->LF5_DATALJ := CTOD('')
		MsUnlock()
		DbCommit()
	Endif
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  ºLegedaInt   º Autor º Microsiga         º Data º 12/07/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ºLegenda Interna                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LegendaInt()

Local aCores   :={}
Local aLegenda :={}
Local aRet	   :={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Determina cores para cada status ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCores := {	{'EMPTY(Posicione( "SL1",1,xFilial("SL1")+ SubStr(LF5->LF5_NUMITE,1,TamSx3("L1_NUM")[1]),"SL1->L1_DOC")) .AND. SL1->L1_DTLIM < dDataBase', "BR_MARROM" }, ;
			{'LF5_TM=SuperGetMv("MV_TM001")',"BR_VERDE"   },;
			{'LF5_TM>=SuperGetMv("MV_TM002").AND.LF5_TM<=SuperGetMv("MV_TM003") ',"BR_VERMELHO"},;
			{'LF5_TM>=SuperGetMv("MV_TM004").AND.LF5_TM<=SuperGetMv("MV_TM005") ',"BR_PRETO"},;
			{'LF5_TM=SuperGetMv("MV_TM006")',"BR_CINZA"   },;
			{'LF5_TM=SuperGetMv("MV_TM007")',"BR_BRANCO"  },;
			{'LF5_TM=SuperGetMv("MV_TM009")',"BR_LARANJA" } }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Descricao que aparece na legenda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aLegenda := {	{"BR_VERMELHO",STR0004   },; //"OS Baixada via NORMAL"
				{"BR_PRETO"   ,STR0001   },; //"OS Baixada via ERRO"
				{"BR_CINZA"   ,STR0007   },; //"OS Pendente"
				{"BR_BRANCO"  ,STR0008   },; //"OS Surfassagem"
				{"BR_LARANJA" ,STR0033   },; //"OS Cancelamento de Incluir por Erro"
				{"BR_MARROM"  ,STR0034   },; //"OS Vencida"
				{"ENABLE"     ,STR0009   } } //"OS Sem Baixa"

AADD(aRet,aCores)
AADD(aRet,aLegenda)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  ºLegendaExt  º Autor º Microsiga         º Data º 12/07/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ºLegenda Externa                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LegendaExt()

Local aCores   :={}
Local aLegenda :={}
Local aRet	   :={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Determina cores para cada status ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCores := {	{'EMPTY(Posicione( "SL1",1,xFilial("SL1")+ SubStr(LF5->LF5_NUMITE,1,TamSx3("L1_NUM")[1]),"SL1->L1_DOC")) .AND. SL1->L1_DTLIM < dDataBase', "BR_MARROM" }, ;
			{'LF5_LAB != "OK" ',"BR_VERDE"   },;
			{'LF5_LAB = "OK" .AND. LF5_ENTRLJ != "OK" ',"BR_LARANJA"},;
			{'LF5_ENTRLJ = "OK" ',"BR_VERMELHO"}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Descricao que aparece na legenda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aLegenda := {	{"BR_VERMELHO",STR0049   },; //"OS Baixada via NORMAL"
				{"BR_LARANJA" ,STR0050   },; //"OS Cancelamento de Incluir por Erro"
				{"BR_MARROM"  ,STR0034   },; //"OS Vencida"
				{"ENABLE"     ,STR0009   } } //"OS Sem Baixa"

AADD(aRet,aCores)
AADD(aRet,aLegenda)

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º Pesquisa   º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Interface para pesquisa de CV                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function Pesquisa(_cFil,_cStr)

Private _cCVPesq := Space(8)
Private _lExec   := .F.


@ 01,01 To 90,265 Dialog dPesq Title OemToAnsi(STR0030) //"Pesquisa CV"
@ 10,10 Say OemToAnsi(STR0031) Size 35,10 //"Numero CV"
@ 10,42 Get _cCVPesq Picture "@E 999999"      Size 70,10
@ 25,40 Bmpbutton Type 01 Action (_lExec := .T.,Close(dPesq))
@ 25,85 Bmpbutton Type 03 Action (_lExec := .F.,Close(dPesq))
Activate Dialog dPesq Centered

oBrow := GetObjBrow()
If _lExec
	
	dbselectarea(_cstr)
	(_cstr)->(dbSetorder(2))
	
	dbselectarea("SL1")
	SL1->(DbOrderNickname("SL1OTC1")) 
	
	If Empty(_cCVPesq)
		
		oBrow:SetFilterDefault(".T.")  //Limpa o Filtro
		oBrow:ExecuteFilter(.T.)
		
	ElseIf !SL1->(DbSeek(xFilial("SL1")+ ALLTRIM(_cCVPesq)+ "00"))
		MsgBox(STR0032) //'Nao foi possivel encontrar este numero de CV!'
		
	Else
		If SL1->(FieldPos("L1_SITUA"))>0
		 
			If Empty(SL1->L1_SITUA)
		    	MsgBox(STR0052) //'Venda ainda não confirmada no PDV!'
			            
			
			Else
		  		oBrow:SetFilterDefault("'"+ ALLTRIM(_cCVPesq) +"' $ LF5_CV .AND. LF5_MSFIL ='"+ cFilbkp +"'")   // Seta o Filtro
				oBrow:ExecuteFilter(.T.)
	   		EndIf
	   	EndIf
	Endif      
	
	SL1->(dbCloseArea())
Else
	oBrow:SetFilterDefault(".T.")       //Limpa o Filtro
	oBrow:ExecuteFilter(.T.)
Endif

Return
