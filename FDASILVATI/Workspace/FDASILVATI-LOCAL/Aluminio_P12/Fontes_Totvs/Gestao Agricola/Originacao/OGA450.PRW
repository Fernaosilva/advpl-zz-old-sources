#INCLUDE "OGA450.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"
#INCLUDE "PRCONST.CH" 

/** {Protheus.doc} OGA450
Tela de gestor de entidade.

@param: 	pcCodEnt - Código da entidade
@param: 	pcLojEnt - Loja da entidade
@author: 	Marlon Richard Trettin
@since: 	17/10/14
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA450( pcCodEnt, pcLojEnt ) 

Local aCords 	 := FWGetDialogSize( oMainWnd )
Local oDlg		 := Nil
Local oFwLayer := Nil
Local oPnEnt	 := Nil
Local oPnSld	 := Nil
Local oPnCtr	 := Nil
Local oPnFold	 := Nil
Local nX       := 0
Local oBtnAtual	

Local aRetTRB := {} // Variável que recebe o retorno da criação das tabelas temporárias

//--- Definição da estrutura da tabela temporária de Saldos ---//
//[n][01] Nome do campo
//[n][02] Tipo
//[n][03] Tamanho
//[n][04] Decimal
//[n][05] Titulo
//[n][06] Picture
Local aEstruSld := { { "S_FILIAL", "C", TamSX3( "NJR_FILIAL" )[ 1 ], 0 , RetTitle( "NJR_FILIAL" )	, PesqPict("NJR","NJR_FILIAL") },;
 						{ "S_TIPO",	"C", TamSX3( "NJR_TIPO" )[ 1 ]	, 0 , RetTitle( "NJR_TIPO" )		, "@" },;
 						{ "S_DESTIP", "C", 20 							, 0 , RetTitle( "NJR_TIPO" )		, "@" },;
 						{ "S_LOJA",	"C", TamSX3( "NJR_LOJENT" )[ 1 ], 0 , RetTitle( "NJR_LOJENT" )	, "@" },;
						{ "S_CODSAF", "C", TamSX3( "NJR_CODSAF" )[ 1 ], 0 , RetTitle( "NJR_CODSAF" )	, PesqPict("NJR","NJR_CODSAF") },;
						{ "S_CODPRO", "C", TamSX3( "NJR_CODPRO" )[ 1 ], 0 , RetTitle( "NJR_CODPRO" )	, PesqPict("NJR","NJR_CODPRO") },;						
						{ "S_DESPRO", "C", TamSX3( "NJR_DESPRO" )[ 1 ], 0 , RetTitle( "NJR_DESPRO" )	, PesqPict("NJR","NJR_DESPRO") },;						
						{ "S_UM1PRO", "C", TamSX3( "NJR_UM1PRO" )[ 1 ], 0 , RetTitle( "NJR_UM1PRO" )	, PesqPict("NJR","NJR_UM1PRO") },;
						{ "S_QTDCTR", "N", 19, 2 , RetTitle( "NJR_QTDCTR" ),	"@E 999,999,999,999" },;
						{ "S_QTDFIX", "N", 19, 2 , RetTitle( "NN8_QTDFIX" ),	"@E 999,999,999,999" },;
						{ "S_QTENFX", "N", 19, 2 , STR0016					  ,	"@E 999,999,999,999" },; //Qtd. Ent. Fix. 						
						{ "S_QTDAFX", "N", 19, 2 , STR0007					  ,	"@E 999,999,999,999" },; // Qtd. a Fixar
						{ "S_QSLFCO", "N", 19, 2 , RetTitle( "NJR_QSLFCO" ),	"@E 999,999,999,999" },;
						{ "S_SLDFIS", "N", 19, 2 , RetTitle( "NJR_SLDFIS" ),	"@E 999,999,999,999" },;
						{ "S_QTEFCO", "N", 19, 2 , RetTitle( "NJR_QTEFCO" ),	"@E 999,999,999,999" },;
						{ "S_QTEFIS", "N", 19, 2 , RetTitle( "NJR_QTEFIS" ),	"@E 999,999,999,999" },;
						{ "S_QTSFCO", "N", 19, 2 , RetTitle( "NJR_QTSFCO" ),	"@E 999,999,999,999" },;
						{ "S_QTSFIS", "N", 19, 2 , RetTitle( "NJR_QTSFIS" ),	"@E 999,999,999,999" },;
						{ "S_DIFFIS", "N", 19, 2 , STR0008                 ,	"@E 999,999,999,999" },; // Dif. Fiscal
						{ "S_QTDRES", "N", 19, 2 , RetTitle( "NJR_QTDRES" ),	"@E 999,999,999,999" },;
						{ "S_QTDTRF", "N", 19, 2 , STR0004                 ,	"@E 999,999,999,999" } } 

Local aCpBrwSld := {}
Local aIndSld := { "S_FILIAL+S_TIPO+S_LOJA+S_CODSAF+S_CODPRO+S_UM1PRO", "S_FILIAL+S_LOJA+S_TIPO+S_CODSAF+S_CODPRO" } // Definição dos índices

//--- Definição da estrutura da tabela temporária de Contratos ---//
//[n][01] Nome do campo
//[n][02] Tipo
//[n][03] Tamanho
//[n][04] Decimal
//[n][05] Titulo     
//[n][06] Picture
Local aEstruCtr := { { "C_FILIAL", "C", TamSX3( "NJR_FILIAL" )[ 1 ], 0 , RetTitle( "NJR_FILIAL" ), PesqPict("NJR","NJR_FILIAL") },;
 						{ "C_MODELO", "C", TamSX3( "NJR_MODELO" )[ 1 ], 0 , RetTitle( "NJR_MODELO" ), PesqPict("NJR","NJR_MODELO") },;
 						{ "C_STATUS", "C", TamSX3( "NJR_STATUS" )[ 1 ], 0 , RetTitle( "NJR_STATUS" ), PesqPict("NJR","NJR_STATUS") },;
 						{ "C_CODCTR", "C", TamSX3( "NJR_CODCTR" )[ 1 ], 0 , RetTitle( "NJR_CODCTR" ), PesqPict("NJR","NJR_CODCTR") },;
 						{ "C_DESCRI", "C", TamSX3( "NJR_DESCRI" )[ 1 ], 0 , RetTitle( "NJR_DESCRI" ), PesqPict("NJR","NJR_DESCRI") },;
 						{ "C_DATA",	"D", 8 , 0 , RetTitle( "NJR_DATA" ), 	"@D" },;
 						{ "C_DATINI", "D", 8 , 0 , RetTitle( "NNY_DATINI" ),	"@D" },;
 						{ "C_DATFIM", "D", 8 , 0 , RetTitle( "NNY_DATFIM" ),	"@D" },;
						{ "C_QTDCTR", "N", 19, 2 , RetTitle( "NJR_QTDCTR" ),	"@E 999,999,999,999" },;
						{ "C_QTDFIX", "N", 19, 2 , RetTitle( "NN8_QTDFIX" ),	"@E 999,999,999,999" },;
						{ "C_QTENFX", "N", 19, 2 , STR0016                 ,	"@E 999,999,999,999" },; //Qtd. Ent. Fix.						
						{ "C_QTDAFX", "N", 19, 2 , STR0007                 ,	"@E 999,999,999,999" },; // Qtd. a Fixar
						{ "C_QSLFCO", "N", 19, 2 , RetTitle( "NJR_QSLFCO" ),	"@E 999,999,999,999" },;
						{ "C_SLDFIS", "N", 19, 2 , RetTitle( "NJR_SLDFIS" ),	"@E 999,999,999,999" },;
						{ "C_QTEFCO", "N", 19, 2 , RetTitle( "NJR_QTEFCO" ),	"@E 999,999,999,999" },;
						{ "C_QTEFIS", "N", 19, 2 , RetTitle( "NJR_QTEFIS" ),	"@E 999,999,999,999" },;
						{ "C_QTSFCO", "N", 19, 2 , RetTitle( "NJR_QTSFCO" ),	"@E 999,999,999,999" },;
						{ "C_QTSFIS", "N", 19, 2 , RetTitle( "NJR_QTSFIS" ),	"@E 999,999,999,999" },;
						{ "C_DIFFIS", "N", 19, 2 , STR0008                 ,	"@E 999,999,999,999" },; // Dif. Fiscal
						{ "C_QTDRES", "N", 19, 2 , RetTitle( "NJR_QTDRES" ),	"@E 999,999,999,999" },;
						{ "C_QTDTRF", "N", 19, 2 , STR0004                 ,	"@E 999,999,999,999" },;
						{ "C_RECNO", 	"N", 10, 0, "RECNO", "@ 9999999999"} } 

Local aCpBrwCtr 	:= {}
Local aIndCtr 		:= { "C_FILIAL+C_CODCTR" } // Definição dos índices

//--- Variáveis de acesso às tabelas temporárias ---//
Private cAliasSld 
Private cTrabSld 	 
Private cAliasCtr 
Private cTrabCtr
Private oBrwSld, oBrwCtr
Private aIndice1, aIndice2

Private cNoFldSLD	:= "S_TIPO"
Private cNoFldCTR	:= "C_FILIAL,C_MODELO,C_STATUS,C_RECNO"


//--- Variáveis de parâmetros de entrada da tela ---// 
Private cCodEnt := Space( TamSX3("NJ0_CODENT")[1] )
Private cLojEnt := Space( TamSX3("NJ0_LOJENT")[1] )
Private cNomEnt := Space( TamSX3("NJ0_NOME")[1] )
Private cNomLoj := Space( TamSX3("NJ0_NOMLOJ")[1] )

Private aRotAux

Private cDCodEnt   := Space( TamSX3("NJ0_CODENT")[1] )
Private cDLojEnt   := Space( TamSX3("NJ0_LOJENT")[1] )
Private cDNomEnt   := Space( TamSX3("NJ0_NOME")[1] )
Private lGeraPrevF := SuperGetMV( "MV_AGRO001", .f., .t. )

cCodEnt := iIf( Empty( pcCodEnt ), cCodEnt, pcCodEnt )
cLojEnt := iIf( Empty( pcLojEnt ), cLojEnt, pcLojEnt )
ValEntidade( cCodEnt, cLojEnt ) // Retorna o valor para as variáveis cNomEnt e cLojEnt

//--- Criação das tabelas temporárias ---//

// Tabela temporária de Saldos
aRetTRB := AGRCRIATRB( , aEstruSld, aIndSld, FunName(), .T. )
 
cTrabSld 	:= aRetTRB[3] //Nome do arquivo temporário 
cAliasSld 	:= aRetTRB[4] //Nome do alias do arquivo temporario
aCpBrwSld	:= aRetTRB[5] //Matriz com a estrutura do arquivo temporario + label e picutre

aIndice1	:= AGRINDICONS(aIndSld, aCpBrwSld )	

// Tabela temporária de Contratos
aRetTRB := AGRCRIATRB( , aEstruCtr, aIndCtr, FunName(), .T. )
 
cTrabCtr 	:= aRetTRB[3] //Nome do arquivo temporário 
cAliasCtr 	:= aRetTRB[4] //Nome do alias do arquivo temporario
aCpBrwCtr	:= aRetTRB[5] //Matriz com a estrutura do arquivo temporario + label e picutre

aIndice2	:= AGRINDICONS(aIndCtr, aCpBrwCtr )

//--- Montagem da tela ---//

oDlg := TDialog():New( aCords[ 1 ], aCords[ 2 ], aCords[ 3 ], aCords[ 4 ], STR0001, , , , , CLR_BLACK, CLR_WHITE, , , .t. ) //"Gestão de Contratos de Compras / Vendas / Armazenagem"

//--- Layers ---//
oFwLayer := FwLayer():New()
oFwLayer:Init( oDlg, .f., .t. )

	// Entidade
	oFWLayer:AddLine( 'LinEntidade', 10, .T. )				
	oFWLayer:AddCollumn( 'ColEntidade', 100, .T., 'LinEntidade' )
	oPnEnt := oFWLayer:GetColPanel( 'ColEntidade', 'LinEntidade' )
	
	// Saldos
	oFWLayer:AddLine( 'LinSaldo', 40, .F. )
	oFWLayer:AddCollumn( 'ColSaldo', 100, .T., 'LinSaldo' )
	oPnSld := oFWLayer:GetColPanel( 'ColSaldo', 'LinSaldo' )
	
	// Contratos
	oFWLayer:AddLine( 'LinContrato', 50, .F. )
	oFWLayer:AddCollumn( 'ColContrato', 100, .T., 'LinContrato' )
	oPnCtr := oFWLayer:GetColPanel( 'ColContrato', 'LinContrato' )
	
//--- Conteúdo dos panels ---// 
	
	// Entidade
	@ 003,005  Say STR0005 COLOR CLR_BLUE Pixel Of oPnEnt //"Entidade"
   	@ 001,030  MSGET cCodEnt Picture PesqPict("NJ0","NJ0_CODENT") F3 "NJ0" VALID ValEntidade(cCodEnt,) 			WHEN .T. SIZE 060,010 PIXEL OF oPnEnt  
   	@ 001,090  MSGET cLojEnt Picture PesqPict("NJ0","NJ0_LOJENT") F3 "NJ0" VALID ValEntidade(cCodEnt,cLojEnt).Or.Empty(cLojEnt) WHEN .T. SIZE 020,010 PIXEL OF oPnEnt  
   	@ 001,115  MSGET cNomEnt Picture PesqPict("NJ0","NJ0_NOME")   														WHEN .F. SIZE 120,010 PIXEL OF oPnEnt  
   	@ 001,235  MSGET cNomLoj Picture PesqPict("NJ0","NJ0_NOMLOJ")   													WHEN .F. SIZE 120,010 PIXEL OF oPnEnt  
	// Botão Atualizar
	@ 001,360 BUTTON oBtnAtual PROMPT STR0006	 SIZE 35,012 PIXEL OF oPnEnt ACTION ( A450LoadSld(),A450LoadCtr() ) //"Atualizar"

	DEFINE FWFORMBROWSE oBrwSld DATA TABLE ALIAS cAliasSLD DESCRIPTION STR0002 OF oPnSld //"Saldos"
	    oBrwSld:SetTemporary(.T.)
		oBrwSld:SetdbFFilter(.T.)
		oBrwSld:SetUseFilter(.T.)	
		oBrwSld:SetFieldFilter(AGRITEMCBRW(aCpBrwSld))	
		oBrwSld:SetSeek(,aIndice1)	
		oBrwSld:AddLegend( "S_TIPO=='1'", "RED"   ,	X3CboxDesc( "NJR_TIPO", "1" ) ) //Compra
		oBrwSld:AddLegend( "S_TIPO=='2'", "GREEN" ,	X3CboxDesc( "NJR_TIPO", "2" ) ) //Venda
		oBrwSld:AddLegend( "S_TIPO=='3'", "ORANGE",	X3CboxDesc( "NJR_TIPO", "3" ) ) //Armazenagem de 3o.
		oBrwSld:AddLegend( "S_TIPO=='4'", "YELLOW",	X3CboxDesc( "NJR_TIPO", "4" ) ) //Armazenagem em 3o.
		For nx := 1 To Len(aCpBrwSld)
			If !( aCpBrwSld[nX,1] $ cNoFldSLD )
			    nTamCpoIDX	:= 1
			    If !(aCpBrwSld[nX,2] == "C")
			    	nTamCpoIDX	:= 0.40			// Indice para Manipulação do tamanho do campo (0.50 Indica que irá utilizar 50 % do tamanho )
			    EndIF
				ADD COLUMN oColumn 	DATA 	&('{||'+aCpBrwSld[nX,1]+'}');
				 					Title	aCpBrwSld[nX,5];
				 					SIZE	aCpBrwSld[nX,3] * nTamCpoIDX;
				 					PICTURE	aCpBrwSld[nX,6];
				 					Align	IIf(aCpBrwSld[nX,2] == "N",CONTROL_ALIGN_RIGHT,CONTROL_ALIGN_LEFT);
				 					Of oBrwSld
			EndIf
		Next nx 
		oBrwSld:bChange := {|| A450LoadCtr() } 
		oBrwSld:DisableDetails()
//		oBrwSld:AddButton(STR0019,	{|| OGA440( cCodEnt, cLojEnt ) },,,,,,'40') //"Movimentações"
		oBrwSld:AddButton(STR0017,  {|| OGA450A(cCodEnt,cLojEnt,(cAliasSLD)->S_CODSAF,(cAliasSLD)->S_CODPRO, (cAliasSLD)->S_TIPO ) },,,,,,'41') 	//"Trf. Mul. Origens"
		oBrwSld:AddButton(STR0009,	{|| OGA280( cCodEnt, cLojEnt ) },,,,,,'42') //"Contr. Compra"
		oBrwSld:AddButton(STR0010,	{|| OGA290( cCodEnt, cLojEnt ) },,,,,,'43') //"Contr. Venda"
		oBrwSld:AddButton(STR0011,	{|| OGA260( cCodEnt, cLojEnt ) },,,,,,'44') //"Contr. Depósito de 3º"
		oBrwSld:AddButton(STR0012,	{|| OGA270( cCodEnt, cLojEnt ) },,,,,,'45') //"Contr. Depósito em 3º"
		oBrwSld:AddButton(STR0018,	{|| OGA261A( cCodEnt, cLojEnt ) },,,,,,'46') //"Serviços.Armaz"
		oBrwSld:AddButton("Gráfico",	{|| fVGrafSLD() },,,,,,'47') //"Gráfico"
	ACTIVATE FWFORMBROWSE oBrwSld

	DEFINE FWFORMBROWSE oBrwCtr DATA TABLE ALIAS cAliasCTR DESCRIPTION STR0003 OF oPnCtr //"Contratos"
	    oBrwCtr:SetTemporary(.T.)
		oBrwCtr:SetdbFFilter(.T.)
		oBrwCtr:SetUseFilter(.T.)
		oBrwCtr:SetSeek(,aIndice2)		
		oBrwCtr:SetFieldFilter(AGRITEMCBRW(aCpBrwCtr))	
		oBrwCtr:AddLegend( "C_MODELO=='1'"						, "WHITE"		, X3CboxDesc( "NJR_MODELO", "1" ) ) //Pré-Contrato
		oBrwCtr:AddLegend( "C_MODELO<>'1' .And. C_STATUS=='P'"	, "BLUE"		, X3CboxDesc( "NJR_STATUS", "P" ) ) //Previsto
		oBrwCtr:AddLegend( "C_MODELO<>'1' .And. C_STATUS=='A'"	, "GREEN"		, X3CboxDesc( "NJR_STATUS", "A" ) ) //Aberto
		oBrwCtr:AddLegend( "C_MODELO<>'1' .And. C_STATUS=='I'"	, "YELLOW"		, X3CboxDesc( "NJR_STATUS", "I" ) ) //Iniciado
		oBrwCtr:AddLegend( "C_MODELO<>'1' .And. C_STATUS=='E'"	, "BR_CANCEL"	, X3CboxDesc( "NJR_STATUS", "E" ) ) //Cancelado
		oBrwCtr:AddLegend( "C_MODELO<>'1' .And. C_STATUS=='F'"	, "RED"		, X3CboxDesc( "NJR_STATUS", "F" ) ) //Finalizado
		For nX := 1 To Len(aCpBrwCtr)
			If !( aCpBrwCtr[nX,1] $ cNoFldCTR )
			    nTamCpoIDX	:= 1
			    If !(aCpBrwSld[nX,2] == "C")
			    	nTamCpoIDX	:= 0.40			// Indice para Manipulação do tamanho do campo (0.50 Indica que irá utilizar 50 % do tamanho )
			    EndIF
				ADD COLUMN oColumn	DATA 	&('{||'+aCpBrwCtr[nX,1]+'}');
				 					Title 	aCpBrwCtr[nX,5];
				 					SIZE 	aCpBrwCtr[nX,3] * nTamCpoIDX;
				 					PICTURE aCpBrwCtr[nX,6];
				 					Align	IIf(aCpBrwSld[nX,2] == "N",CONTROL_ALIGN_RIGHT,CONTROL_ALIGN_LEFT);
				 					Of oBrwCtr
			EndIf
		Next nX
		oBrwCtr:DisableDetails()		
		oBrwCtr:AddButton(STR0013,	{|| oDlg:End() }												,,,,,,'31')	//"Sair"
		oBrwCtr:AddButton(STR0020,	{|| OGC003( (cAliasCTR)->C_CODCTR ) }						,,,,,,'33')	//"Romaneios"
		oBrwCtr:AddButton(STR0021,	{|| OGX001VCtr( (cAliasCTR)->C_RECNO ) }					,,,,,,'32')	//"Visualizar"
		oBrwCtr:AddButton(STR0014,	{|| At430Btn( (cAliasCTR)->C_CODCTR )   }					,,,,,,'30')	//"Financeiro"
		oBrwCtr:AddButton(STR0015,  {|| iIf( OGA450B(cCodEnt, cLojEnt, cNomEnt, cAliasCTR), A450LoadSld(), NIL ) }	,,,,,,'34') 	//"Transferência"
		oBrwCtr:AddButton("Gráfico",{|| fVGrafCTR() },,,,,,'35') //"Gráfico"
	ACTIVATE FWFORMBROWSE oBrwCtr

oDlg:Activate( , , , .t., { || .t. }, , { || } )

//--- Apaga as tabelas temporárias ---//
AGRDELETRB( cAliasSLD, cTrabSLD )  
AGRDELETRB( cAliasCTR, cTrabCTR )  

Return( )


/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Marlon Richard Trettin
@since: 	25/07/2013
@Uso: 		SIGAAGR
*/
Static Function MenuDef()    
Local aRotina := {}

aAdd( aRotina, { "DUMMY"	, "PesqBrw"   , 0, 1, 0, .t. } ) 

Return( aRotina )

/** {Protheus.doc} At430Btn
Ações do botão de FINANCEIRO

@param: 	Nil
@return:	nil
@author: 	SIGAAGR
@since: 	25/07/2013
@Uso: 		OGA010 - Entidades
*/
Static Function At430Btn( pcCodCtr )

Local cCh1TrbSld	:=	( oBrwSld:Alias() )->(S_FILIAL+S_TIPO+S_LOJA+S_CODSAF+S_CODPRO+S_UM1PRO)	//Indice 1 		do TRB de Saldos
Local cCh1TrbCtr	:=	( oBrwCtr:Alias() )->(C_FILIAL+C_CODCTR)									//Indice Unico 	do TRB de Contratos

Local nRecnoSld		:= 0
Local nRecnoCtr		:= 0
	
OGA430( pcCodCtr )			//Chamando a Função que Cuida da parte FinanceiraFixação

//Reposicionando os Registros pois no Re-load Ele Volta sempre para O Inicio
A450LoadSld()				// Fazendo um Re-load nos Dados , Ira posicionar na 1a. linha de kda Browse de Saldos
dBSelectArea( cAliasSld )
( cAliasSld )->(DbSetOrder(1))
( cAliasSld )->(DbSeek( cCh1TrbSld ))
nRecnoSld := ( cAliasSld )->( recno() )
oBrwSld:fwbrowse():Goto(nRecnoSld,.t.)


A450LoadCtr()			// Fazendo um Re-load nos Dados , Ira posicionar na 1a. linha de kda Browse de Ctratos
dBSelectArea( cAliasCtr )
( cAliasCtr )->(DbSetOrder(1))
( cAliasCtr )->(DbSeek( cCh1TrbCtr ))
nRecnoCtr := ( cAliasCtr )->( recno() )


oBrwCtr:fwbrowse():Goto(nRecnoCtr,.t.)
	
// Browses Reposicionados
	
Return()

/** {Protheus.doc} ValEntidade()
Valida a entidade

@param: 	pcEntidade		Recebe cCodEnt sozinho ou acompanhado de cLojEnt
@author: 	Marlon Richard Trettin
@since: 	28/10/14
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function ValEntidade( pcCodEnt, pcLojEnt )

DbSelectArea( "NJ0" )
DbSetOrder( 1 ) 
If DbSeek( xFilial( "NJ0" ) + pcCodEnt + iIf( !Empty( AllTrim( pcLojEnt ) ), pcLojEnt, "" ) )
	cNomEnt  := NJ0->( NJ0_NOME )
	
	If !Empty(cDCodEnt)
		cDNomEnt := NJ0->( NJ0_NOME )
	EndIf
	
	If !Empty( AllTrim( pcLojEnt ) )
		cNomLoj := NJ0->( NJ0_NOMLOJ )
	Else
		cNomLoj := Space( TamSX3( "NJ0_NOMLOJ" )[1] )
	EndIf
Else
	Return( .F. )
EndIf

Return( .T. )


/** {Protheus.doc} 
()
Carrega dados da tabela temporária de Saldos.

@param: 	Nil
@author: 	Marlon Richard Trettin
@since: 	28/10/14
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function A450LoadSld()

Local aAreaAtu	 	:= GetArea()
Local cAliasQry	:= GetNextAlias()
Local cFiltro 		:= ""

//--- Apaga conteúdo anterior da tabela temporária SLD ---//
fZapTRB( cAliasSLD )


cFiltro := " AND NJR_CODENT = '" + cCodEnt + "'"
If !Empty( AllTrim( cLojEnt ) )
	cFiltro += " AND NJR_LOJENT = '" + cLojEnt + "'"
	cNoFldSLD	:= "S_TIPO,S_LOJA"
EndIf
cFiltro := "%" + cFiltro + "%"

//--- Query para trazer os saldos ---//
BeginSql Alias cAliasQry

	SELECT NJR_FILIAL
	      ,NJR_TIPO 
	      ,NJR_CODENT
	      ,NJR_LOJENT 
	      ,NJR_CODSAF
	      ,NJR_CODPRO
	      ,NJR_UM1PRO
	      ,NJR_QTDCTR
	      ,NJR_QTEFCO
	      ,NJR_QTEFIS
	      ,NJR_QTSFCO
	      ,NJR_QTSFIS
	      ,NJR_QTDRES
	      ,NJR_QSLFCO
	      ,NJR_SLDFIS
          ,(SELECT SUM(NN8_QTDFIX) from %Table:NN8% NN8  
		      						   where NN8.%notDel%
									   AND NN8_FILIAL = %XFilial:NN8%
									   AND NN8_CODCTR = NJR_CODCTR
									   AND NN8_TIPOFX = '1') as NN8_QTDFIX
		  ,(SELECT SUM(NN8_QTDENT) from %Table:NN8% NN8  
		      						   where NN8.%notDel%
									   AND NN8_FILIAL = %XFilial:NN8%
									   AND NN8_CODCTR = NJR_CODCTR
									   AND NN8_TIPOFX = '1') as NN8_QTDENT
      
	    FROM %Table:NJR% NJR
		WHERE NJR.%notDel%
		  AND NJR_FILIAL = %XFilial:NJR%
		      %exp:cFiltro% 
			   	 	     

EndSQL

/*Alteração conforme SQL server e soma das diferenças conforme o contrato*/
DbselectArea( cAliasQry )
DbGoTop()
While ( cAliasQry )->( !Eof() )
	/*Verifica se existe agrupamento e soma se for o caso*/
	DbSelectArea( cAliasSLD )	
	if (cAliasSLD)->(dbSeek( ( cAliasQry )->NJR_FILIAL  + ( cAliasQry )->NJR_TIPO + ( cAliasQry )->NJR_LOJENT + ( cAliasQry )->NJR_CODSAF + ( cAliasQry )->NJR_CODPRO + ( cAliasQry )->NJR_UM1PRO))
		//update
		RecLock( cAliasSLD, .F. )
			( cAliasSLD )->S_QTDCTR 	+= ( cAliasQry )->NJR_QTDCTR
			( cAliasSLD )->S_QTDFIX 	+= ( cAliasQry )->NN8_QTDFIX
			( cAliasSLD )->S_QTENFX 	+= ( cAliasQry )->NN8_QTDENT
			( cAliasSLD )->S_QTDAFX 	+= ( cAliasQry )->NJR_QTDCTR - ( cAliasQry )->NN8_QTDFIX
			( cAliasSLD )->S_QSLFCO 	+= ( cAliasQry )->NJR_QSLFCO
			( cAliasSLD )->S_SLDFIS 	+= ( cAliasQry )->NJR_SLDFIS
			( cAliasSLD )->S_QTEFCO 	+= ( cAliasQry )->NJR_QTEFCO
			( cAliasSLD )->S_QTEFIS 	+= ( cAliasQry )->NJR_QTEFIS
			( cAliasSLD )->S_QTSFCO 	+= ( cAliasQry )->NJR_QTSFCO
			( cAliasSLD )->S_QTSFIS 	+= ( cAliasQry )->NJR_QTSFIS
			( cAliasSLD )->S_QTDRES 	+= ( cAliasQry )->NJR_QTDRES
			( cAliasSLD )->S_DIFFIS 	+= ( cAliasQry )->NJR_QTEFCO - ( cAliasQry )->NJR_QTEFIS
			
			If ( cAliasQry )->NJR_TIPO $ "1|3"
				If (( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NN8_QTDFIX -( cAliasQry )->NJR_QTDRES) < 0
					( cAliasSLD )->S_QTDTRF 	+= ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTDRES
				Else
					( cAliasSLD )->S_QTDTRF 	+= ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NN8_QTDFIX - ( cAliasQry )->NJR_QTDRES
				Endif	
			Else
				If ( ( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTEFCO - ( cAliasQry )->NN8_QTDFIX -( cAliasQry )->NJR_QTDRES) < 0
					( cAliasSLD )->S_QTDTRF 	+= ( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NJR_QTDRES
				Else
					( cAliasSLD )->S_QTDTRF 	+= ( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NN8_QTDFIX - ( cAliasQry )->NJR_QTDRES
				Endif	
			Endif
		( cAliasSLD )->( MsUnLock() )
	else
		//new
		RecLock( cAliasSLD, .T. )
			( cAliasSLD )->S_FILIAL 	:= ( cAliasQry )->NJR_FILIAL
			( cAliasSLD )->S_LOJA 	    := ( cAliasQry )->NJR_LOJENT
			( cAliasSLD )->S_TIPO 	    := ( cAliasQry )->NJR_TIPO
			( cAliasSLD )->S_DESTIP 	:= X3CboxDesc( "NJR_TIPO", ( cAliasQry )->NJR_TIPO )
			( cAliasSLD )->S_CODSAF 	:= ( cAliasQry )->NJR_CODSAF
			( cAliasSLD )->S_CODPRO 	:= ( cAliasQry )->NJR_CODPRO
			( cAliasSLD )->S_DESPRO 	:= Posicione('SB1',1,xFilial('SB1')+( cAliasQry )->NJR_CODPRO,'B1_DESC')
			( cAliasSLD )->S_UM1PRO 	:= ( cAliasQry )->NJR_UM1PRO
			( cAliasSLD )->S_QTDCTR 	:= ( cAliasQry )->NJR_QTDCTR
			( cAliasSLD )->S_QTDFIX 	:= ( cAliasQry )->NN8_QTDFIX
			( cAliasSLD )->S_QTENFX 	:= ( cAliasQry )->NN8_QTDENT
			( cAliasSLD )->S_QTDAFX 	:= ( cAliasQry )->NJR_QTDCTR - ( cAliasQry )->NN8_QTDFIX
			( cAliasSLD )->S_QSLFCO 	:= ( cAliasQry )->NJR_QSLFCO
			( cAliasSLD )->S_SLDFIS 	:= ( cAliasQry )->NJR_SLDFIS
			( cAliasSLD )->S_QTEFCO 	:= ( cAliasQry )->NJR_QTEFCO
			( cAliasSLD )->S_QTEFIS 	:= ( cAliasQry )->NJR_QTEFIS
			( cAliasSLD )->S_QTSFCO 	:= ( cAliasQry )->NJR_QTSFCO
			( cAliasSLD )->S_QTSFIS 	:= ( cAliasQry )->NJR_QTSFIS
			( cAliasSLD )->S_QTDRES 	:= ( cAliasQry )->NJR_QTDRES
			( cAliasSLD )->S_DIFFIS 	:= ( cAliasQry )->NJR_QTEFCO - ( cAliasQry )->NJR_QTEFIS
			
			If ( cAliasQry )->NJR_TIPO $ "1|3"
				If (( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NN8_QTDFIX -( cAliasQry )->NJR_QTDRES) < 0
					( cAliasSLD )->S_QTDTRF 	:= ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTDRES
				Else
					( cAliasSLD )->S_QTDTRF 	:= ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NN8_QTDFIX - ( cAliasQry )->NJR_QTDRES
				Endif	
			Else
				If ( ( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTEFCO - ( cAliasQry )->NN8_QTDFIX -( cAliasQry )->NJR_QTDRES) < 0
					( cAliasSLD )->S_QTDTRF 	:= ( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NJR_QTDRES
				Else
					( cAliasSLD )->S_QTDTRF 	:= ( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NN8_QTDFIX - ( cAliasQry )->NJR_QTDRES
				Endif	
			Endif
				
		( cAliasSLD )->( MsUnLock() )
	endIF

	( cAliasQry )->( DbSkip() )
EndDo
( cAliasQry )->( DbCloseArea() )

If Type("oBrwSld") <> "U"
	oBrwSld:Refresh(.T.)
EndIf

RestArea( aAreaAtu )
Return 


/** {Protheus.doc} A450LoadCtr
Carrega dados da tabela temporária de Contratos.

@param: 	Nil
@author: 	Marlon Richard Trettin
@since: 	23/10/14
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function A450LoadCtr()

Local aAreaAtu	:= GetArea()
Local cAliasQry	:= GetNextAlias()
Local cTipo		:= ( cAliasSLD )->S_TIPO 
Local cCodSaf 	:= ( cAliasSLD )->S_CODSAF
Local cCodPro 	:= ( cAliasSLD )->S_CODPRO
Local cAuxLoj		:= ( cAliasSLD )->S_LOJA

//--- Apaga conteúdo anterior da tabela temporária CTR ---//
fZapTRB( cAliasCTR )

//--- Query para trazer os Contratos ---//
BeginSql Alias cAliasQry

SELECT NJR_FILIAL
	   ,NJR_TIPO
      ,NJR_MODELO
      ,NJR_STATUS
      ,NJR_CODCTR
      ,NJR_DESCRI
      ,NJR_DATA
      ,NJR.R_E_C_N_O_ AS NJR_RECNO
      ,(SELECT MIN(NNY_DATINI) FROM %Table:NNY% NNY
		WHERE NNY.%notDel% AND NNY_FILIAL=NJR_FILIAL AND NNY_CODCTR=NJR_CODCTR) AS NNY_DATINI
      ,(SELECT MAX(NNY_DATFIM) FROM %Table:NNY% NNY
		WHERE NNY.%notDel% AND NNY_FILIAL=NJR_FILIAL AND NNY_CODCTR=NJR_CODCTR) AS NNY_DATFIM
      ,MAX(NJR_QTDCTR) as NJR_QTDCTR   
      ,MAX(NJR_QTEFCO) as NJR_QTEFCO
      ,MAX(NJR_QTEFIS) as NJR_QTEFIS
      ,MAX(NJR_QTSFCO) as NJR_QTSFCO
      ,MAX(NJR_QTSFIS) as NJR_QTSFIS
      ,MAX(NJR_QTDRES) as NJR_QTDRES
      ,MAX(NJR_QSLFCO) as NJR_QSLFCO
      ,MAX(NJR_SLDFIS) as NJR_SLDFIS
      ,SUM(NN8_QTDFIX) as NN8_QTDFIX
      ,SUM(NN8_QTDENT) as NN8_QTDENT
  FROM %Table:NJR% NJR
  LEFT JOIN %Table:NN8% NN8  ON NN8.%notDel%
							   AND NN8_FILIAL = %XFilial:NN8%
							   AND NN8_CODCTR = NJR_CODCTR
							   AND NN8_TIPOFX = '1'
 WHERE NJR.%notDel%
   AND NJR_FILIAL = %XFilial:NJR% 
   AND NJR_CODENT = %exp:cCodEnt%   
   AND NJR_LOJENT = %exp:cAuxLoj%  
   AND NJR_TIPO   = %exp:cTipo% 
   AND NJR_CODSAF = %exp:cCodSaf%
   AND NJR_CODPRO = %exp:cCodPro%
GROUP BY  NJR_FILIAL
	   ,NJR_TIPO	
      ,NJR_MODELO
      ,NJR_STATUS
      ,NJR_CODCTR
      ,NJR_DESCRI
      ,NJR_DATA
      ,NJR.R_E_C_N_O_
      
EndSQL

DbselectArea( cAliasQry )
DbGoTop()
While ( cAliasQry )->( !Eof() )

	RecLock( cAliasCTR, .T. )
		( cAliasCTR )->C_FILIAL 	:= ( cAliasQry )->NJR_FILIAL
		( cAliasCTR )->C_MODELO 	:= ( cAliasQry )->NJR_MODELO
		( cAliasCTR )->C_STATUS 	:= ( cAliasQry )->NJR_STATUS
		( cAliasCTR )->C_CODCTR 	:= ( cAliasQry )->NJR_CODCTR
		( cAliasCTR )->C_DESCRI 	:= ( cAliasQry )->NJR_DESCRI
		( cAliasCTR )->C_DATA	:= StoD( ( cAliasQry )->NJR_DATA )
		( cAliasCTR )->C_DATINI 	:= StoD( ( cAliasQry )->NNY_DATINI )
		( cAliasCTR )->C_DATFIM 	:= StoD( ( cAliasQry )->NNY_DATFIM )
		( cAliasCTR )->C_QTDCTR 	:= ( cAliasQry )->NJR_QTDCTR
		( cAliasCTR )->C_QTDFIX 	:= ( cAliasQry )->NN8_QTDFIX
		( cAliasCTR )->C_QTENFX 	:= ( cAliasQry )->NN8_QTDENT
		( cAliasCTR )->C_QTDAFX 	:= ( cAliasQry )->NJR_QTDCTR - ( cAliasQry )->NN8_QTDFIX
		( cAliasCTR )->C_QSLFCO 	:= ( cAliasQry )->NJR_QSLFCO
		( cAliasCTR )->C_SLDFIS 	:= ( cAliasQry )->NJR_SLDFIS
		( cAliasCTR )->C_QTEFCO 	:= ( cAliasQry )->NJR_QTEFCO
		( cAliasCTR )->C_QTEFIS 	:= ( cAliasQry )->NJR_QTEFIS
		( cAliasCTR )->C_QTSFCO 	:= ( cAliasQry )->NJR_QTSFCO
		( cAliasCTR )->C_QTSFIS 	:= ( cAliasQry )->NJR_QTSFIS
		( cAliasCTR )->C_QTDRES 	:= ( cAliasQry )->NJR_QTDRES
		( cAliasCTR )->C_DIFFIS 	:= ( cAliasQry )->NJR_QTEFCO - ( cAliasQry )->NJR_QTEFIS
		( cAliasCTR )->C_RECNO 	:= ( cAliasQry )->NJR_RECNO
		
		
		If ( cAliasQry )->NJR_TIPO $ "1|3"
			If (( cAliasQry )->NJR_QTEFCO - ( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NN8_QTDFIX -( cAliasQry )->NJR_QTDRES) < 0
				( cAliasCTR )->C_QTDTRF 	:= ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTDRES
			Else
				( cAliasCTR )->C_QTDTRF 	:= ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NN8_QTDFIX - ( cAliasQry )->NJR_QTDRES
			Endif	
		Else
			If ( ( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTEFCO - ( cAliasQry )->NN8_QTDFIX -( cAliasQry )->NJR_QTDRES) < 0
				( cAliasCTR )->C_QTDTRF 	:= ( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NJR_QTDRES
			Else
				( cAliasCTR )->C_QTDTRF 	:= ( cAliasQry )->NJR_QTSFCO - ( cAliasQry )->NJR_QTEFCO - 	( cAliasQry )->NN8_QTDFIX - ( cAliasQry )->NJR_QTDRES
			Endif	
		Endif
		
		
	( cAliasCTR )->( MsUnLock() )

	( cAliasQry )->( DbSkip() )
EndDo
( cAliasQry )->( DbCloseArea() )
If Type("oBrwCtr") <> "U"
	oBrwCtr:Refresh(.T.)
EndIf

RestArea( aAreaAtu )
Return 


/** {Protheus.doc} fZapTRB
Apaga todos os dados de uma tabela temporária.

@param: 	Nil
@author: 	Marlon Richard Trettin
@since: 	29/10/14
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function fZapTRB( pcAliasTRB )
	Local aAreaAtu	 	:= GetArea()
	
	If Select( pcAliasTRB ) > 0
		DbSelectArea( pcAliasTRB )
		Zap
	Endif
	
	RestArea( aAreaAtu )
Return	

//////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function fVGrafSLD()
	Local aValues := {}
	Local cTitulo := STR0002 + " " + STR0003 + " " + AllTrim( (cAliasSLD)->S_DESTIP ) + Chr(13) +; //"Saldos"##"Contratos"
						AllTrim( (cAliasSLD)->S_CODSAF ) + " " + AllTrim( (cAliasSLD)->S_DESPRO )	 
	
	aAdd( aValues, { RetTitle( "NJR_QTDCTR" ), (cAliasSLD)->S_QTDCTR } )
	If (cAliasSLD)->S_TIPO $ "1|2"
		aAdd( aValues, { RetTitle( "NN8_QTDFIX" ), (cAliasSLD)->S_QTDFIX } )
		aAdd( aValues, { STR0016, (cAliasSLD)->S_QTENFX } )	//Qtd. Ent. Fix.
		aAdd( aValues, { STR0007, (cAliasSLD)->S_QTDAFX } )	//Qtd. a Fixar
	EndIf
	aAdd( aValues, { RetTitle( "NJR_QSLFCO" ), (cAliasSLD)->S_QSLFCO } )
	aAdd( aValues, { RetTitle( "NJR_SLDFIS" ), (cAliasSLD)->S_SLDFIS } )
	aAdd( aValues, { RetTitle( "NJR_QTEFCO" ), (cAliasSLD)->S_QTEFCO } )
	aAdd( aValues, { RetTitle( "NJR_QTEFIS" ), (cAliasSLD)->S_QTEFIS } )
	aAdd( aValues, { RetTitle( "NJR_QTSFCO" ), (cAliasSLD)->S_QTSFCO } )
	aAdd( aValues, { RetTitle( "NJR_QTSFIS" ), (cAliasSLD)->S_QTSFIS } )
	aAdd( aValues, { STR0008, (cAliasSLD)->S_DIFFIS } )	// Dif. Fiscal
	aAdd( aValues, { RetTitle( "NJR_QTDRES" ), (cAliasSLD)->S_QTDRES } )
	aAdd( aValues, { STR0004, (cAliasSLD)->S_QTDTRF } )
	
	AgrCriaChart( cTitulo, aValues, "@E 999,999,999,999" )
	
Return NIL

//////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function fVGrafCTR()
	Local aValues := {}
	Local cTitulo := AllTrim( (cAliasCTR)->C_CODCTR ) + " - " + AllTrim( (cAliasCTR)->C_DESCRI )	 
	
	aAdd( aValues, { RetTitle( "NJR_QTDCTR" ), (cAliasCTR)->C_QTDCTR } )
	If (cAliasSLD)->S_TIPO $ "1|2"
		aAdd( aValues, { RetTitle( "NN8_QTDFIX" ), (cAliasCTR)->C_QTDFIX } )
		aAdd( aValues, { STR0016, (cAliasCTR)->C_QTENFX } )	//Qtd. Ent. Fix.
		aAdd( aValues, { STR0007, (cAliasCTR)->C_QTDAFX } )	//Qtd. a Fixar
	EndIf
	aAdd( aValues, { RetTitle( "NJR_QSLFCO" ), (cAliasCTR)->C_QSLFCO } )
	aAdd( aValues, { RetTitle( "NJR_SLDFIS" ), (cAliasCTR)->C_SLDFIS } )
	aAdd( aValues, { RetTitle( "NJR_QTEFCO" ), (cAliasCTR)->C_QTEFCO } )
	aAdd( aValues, { RetTitle( "NJR_QTEFIS" ), (cAliasCTR)->C_QTEFIS } )
	aAdd( aValues, { RetTitle( "NJR_QTSFCO" ), (cAliasCTR)->C_QTSFCO } )
	aAdd( aValues, { RetTitle( "NJR_QTSFIS" ), (cAliasCTR)->C_QTSFIS } )
	aAdd( aValues, { STR0008, (cAliasCTR)->C_DIFFIS } )	// Dif. Fiscal
	aAdd( aValues, { RetTitle( "NJR_QTDRES" ), (cAliasCTR)->C_QTDRES } )
	aAdd( aValues, { STR0004, (cAliasCTR)->C_QTDTRF } )
	
	AgrCriaChart( cTitulo, aValues, "@E 999,999,999,999" )
	
Return NIL

//////////////////////////////////////////////////////////////////////////////////////////////////////

Function AgrCriaChart( pcTitulo, paValues, pcPict )
	Local oFWChart
	Local oDlg
	Local aCords 	 := FWGetDialogSize( oMainWnd )
	Local aButtons := {}
	Local nX := 0

//	aAdd( aButtons, { "SELECTALL", {|| oFWChart := oFWChart:getInstance( BARCHART ) }, 		"Barras", 			"Barras" } )
//	aAdd( aButtons, { "SELECTALL", {|| oFWChart := oFWChart:getInstance( BARCOMPCHART ) }, 	"Barras Comp.", 	"Barras Comp." } )
//	aAdd( aButtons, { "SELECTALL", {|| oFWChart := oFWChart:getInstance( LINECHART ) }, 	"Linhas", 			"Linhas" } )
//	aAdd( aButtons, { "SELECTALL", {|| oFWChart := oFWChart:getInstance( PIECHART ) }, 		"Pizza", 			"Pizza" } )
	/* Valores do getInstance:
	   BARCHART  		- cria objeto FWChartBar
	   BARCOMPCHART 	- cria objeto FWChartBarComp
	   LINECHART 		- cria objeto FWChartLine
	   PIECHART 		- cria objeto FWChartPie
	*/
	
	DEFINE MSDIALOG oDlg FROM  aCords[ 1 ]+30, aCords[ 2 ]+30 TO aCords[ 3 ]-30, aCords[ 4 ]-30 TITLE pcTitulo PIXEL
		
	oFWChart := FWChartFactory():New()
	oFWChart := oFWChart:getInstance( BARCHART ) // cria objeto FWChartBar
	oFWChart:init( oDLG, .F. )
	oFWChart:setTitle( pcTitulo, CONTROL_ALIGN_CENTER )
	oFWChart:setLegend( CONTROL_ALIGN_LEFT )
	oFWChart:setMask( " *@* " )
	oFWChart:setPicture( pcPict )
	For nX := 1 to Len( paValues )
		oFWChart:addSerie( paValues[ nX, 1 ], paValues[ nX, 2 ] )
	Next nX
	oFWChart:build()
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg, {|| oDlg:End() }, {|| oDlg:End() }, , @aButtons )
	
Return
