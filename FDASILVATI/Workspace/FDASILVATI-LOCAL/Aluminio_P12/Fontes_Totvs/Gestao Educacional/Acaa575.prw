#INCLUDE "ACAA575.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA575  ³ Autor ³ Flavia Monzano        ³ Data ³ 29/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Centros Associados                             ³±±
±±³          ³                                                            ³±±
±±³          ³ Permite o cadastro dos Centros Associados.				  ³±±
±±³          ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Acaa575()

Private aRotina 	:= 	{ 	{ STR0002, "AxPesqui" , 0, 1},; 	//"Pesquisar"
						  	{ STR0003, "ACA575Man", 0, 2},; 	//"Visualizar"
					  	  	{ STR0004, "ACA575Man", 0, 3},; 	//"Incluir"
					  	  	{ STR0005, "ACA575Man", 0, 4},; 	//"Alterar"
					  	  	{ STR0006, "ACA575Man", 0, 5} } 	//"Excluir"
					  	  	
Private aPosObj   		:= {}   
Private aInfo     		:= {} 
Private aObjects  		:= {}     
Private aSizeAut  		:= MsAdvSize() 
Private aSize	  		:= MsAdvSize(,.F.,430)         
Private cNomeCadastro 	:= STR0001 					//"Centros Associados"

AAdd( aObjects, { 100, 100, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 

aPosObj := MsObjSize( aInfo, aObjects ) 

mBrowse( 6, 1,22,75,"JEU",,,,,,)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA575Man  ³ Autor ³ Flavia Monzano       ³ Data ³ 29/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de Manutencao do Cadastro de Centros Associados.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA575Man(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±³          |                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA575                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Aca575Man(cAlias,nReg,nOpc)
Local oDlg                      // Janela de Dados      
Local nOpca  	:= 0  			// Recebe o valor de saida da DIALOG - Quando "1" operacao foi confirmada.
Local aCampoMKB := {}       	// Array com o cabeçalho da MarkBrowse
Local aCampoTRB := {}       	// Array com os dados do arquivo DBF
Local cMarca    := GetMark() 	// Caracter de Marcacao.
Local oMarkUni                  // Objeto da MarkBrowse        
Local cArqTRB   := ""       	// Nome do arquivo temporário            

Private aTela[0][0], aGets[0]   
        
//*****************************************************************************************************************
//Cria variaveis de memoria e gera o aHeader do arquivo JEU(Centros Associados)
//*****************************************************************************************************************
RegToMemory(cAlias, nOpc == 3)

//*****************************************************************************************************************
//Ajustar SXE Baleado
//Se for inclusao e o Codigo estiver preenchido, tem que ser Auto-Incremento.
//*****************************************************************************************************************
If nOpc == 3 .and. !Empty( M->JEU_CODCAS )

	//*************************************************************************************************************
	//Verificar a existencia do Codigo. Caso positivo, ajustar.
	//*************************************************************************************************************
    JEU->( dbSetOrder(1) )
    While JEU->( dbSeek( xFilial("JEU")+M->JEU_CODCAS ) )
    	ConfirmSX8()
        M->JEU_CODCAS := CriaVar( JEU_CODCAS )
	End

endif

//*****************************************************************************************************************
//Gera o Cabecalho para os campos da MarkBrowser - Unidades
//*****************************************************************************************************************
aCampoMKB := 	{ { "TRB_OK"    , , " "               			, " "            },;
				{ "TRB_CODLOC" 	, ,	Ac575TitX3("JA3_CODLOC") 	, PesqPict("JA3", "JA3_CODLOC" )},;
			    { "TRB_DESLOC" 	, ,	Ac575TitX3("JA3_DESLOC") 	, PesqPict("JA3", "JA3_DESLOC" )},;
			    { "TRB_CGC" 	, ,	Ac575TitX3("JA3_CGC") 		, PesqPict("JA3", "JA3_CGC" )},;
			    { "TRB_CEP" 	, , Ac575TitX3("JA3_CEP")   	, PesqPict("JA3", "JA3_CEP" )},;
			    { "TRB_END" 	, , Ac575TitX3("JA3_END") 		, PesqPict("JA3", "JA3_END" )},;
    			{ "TRB_NUMEND" 	, , Ac575TitX3("JA3_NUMEND") 	, PesqPict("JA3", "JA3_NUMEND" )},;
    			{ "TRB_COMPLE" 	, , Ac575TitX3("JA3_COMPLE") 	, PesqPict("JA3", "JA3_COMPLE" )},;
    			{ "TRB_BAIRRO"  , , Ac575TitX3("JA3_BAIRRO")  	, PesqPict("JA3", "JA3_BAIRRO" )},;
    			{ "TRB_CIDADE" 	, , Ac575TitX3("JA3_CIDADE") 	, PesqPict("JA3", "JA3_CIDADE" )},;
    			{ "TRB_EST" 	, , Ac575TitX3("JA3_EST") 		, PesqPict("JA3", "JA3_EST" )},;
    			{ "TRB_FONE" 	, , Ac575TitX3("JA3_FONE") 		, PesqPict("JA3", "JA3_FONE" )},;    
				{ "TRB_TIPO" 	, , Ac575TitX3("JA3_TIPO") 		, PesqPict("JA3", "JA3_TIPO" )},;        			
				{ "TRB_LOGO" 	, , Ac575TitX3("JA3_LOGO") 		, PesqPict("JA3", "JA3_LOGO" )},;    
    			{ "TRB_MAPA" 	, , Ac575TitX3("JA3_MAPA") 		, PesqPict("JA3", "JA3_MAPA" )} }

//*****************************************************************************************************************
//Gera os Itens para os campos da MarkBrowser - Unidades
//*****************************************************************************************************************
aCampoTRB := 	{ { "TRB_OK"  	, "C", 2, 0       } ,;
    			{ "TRB_CODLOC"	, "C", TamSX3("JA3_CODLOC")[1],0} ,;
			    { "TRB_DESLOC"	, "C", TamSX3("JA3_DESLOC")[1],0} ,;
			    { "TRB_CGC"		, "C", TamSX3("JA3_CGC")[1],0} ,;
			    { "TRB_CEP"		, "C", TamSX3("JA3_CEP")[1] ,0} ,;
			    { "TRB_END"		, "C", TamSX3("JA3_END")[1],0} ,;
			    { "TRB_NUMEND"	, "C", TamSX3("JA3_NUMEND")[1],0} ,;
			    { "TRB_COMPLE"	, "C", TamSX3("JA3_COMPLE")[1],0} ,;
			    { "TRB_BAIRRO" 	, "C", TamSX3("JA3_BAIRRO" )[1],0} ,;
			    { "TRB_CIDADE"	, "C", TamSX3("JA3_CIDADE")[1],0} ,;
   			    { "TRB_EST"		, "C", TamSX3("JA3_EST")[1],0} ,;
   			    { "TRB_FONE"	, "C", TamSX3("JA3_FONE")[1],0} ,;
   			    { "TRB_TIPO"	, "C", TamSX3("JA3_TIPO")[1],0} ,;
   			    { "TRB_LOGO"	, "C", TamSX3("JA3_LOGO")[1],0} ,;
			    { "TRB_MAPA"	, "C", TamSX3("JA3_MAPA")[1] ,0}  }

//*****************************************************************************************************************
//Chamada da Rotina de Armazenamento de Dados.
//*****************************************************************************************************************
Processa( { || AcaTrb575() } )

//*****************************************************************************************************************
//Cria o Arquivo de Trabalho para ser alimentado pela Query
//*****************************************************************************************************************
cArqTRB := CriaTrab(aCampoTRB,.T.)
dbUseArea(.T.,,cArqTRB,"TRB",.F.)

QRY->( DbGoTop() )
While QRY->( !Eof() )
 	RecLock("TRB",.T.)
  	TRB_OK     	:= Iif (QRY->JA3_PERTENCE == '1', cMarca, " ")  
  	TRB_CODLOC 	:= QRY->JA3_CODLOC
  	TRB_DESLOC 	:= QRY->JA3_DESLOC
  	TRB_CGC  	:= QRY->JA3_CGC
  	TRB_CEP  	:= QRY->JA3_CEP 
  	TRB_END  	:= QRY->JA3_END
	TRB_NUMEND  := QRY->JA3_NUMEND 
	TRB_COMPLE  := QRY->JA3_COMPLE
	TRB_BAIRRO  := QRY->JA3_BAIRRO
	TRB_CIDADE  := QRY->JA3_CIDADE
	TRB_EST  	:= QRY->JA3_EST 
	TRB_FONE  	:= QRY->JA3_FONE 
	TRB_TIPO  	:= QRY->JA3_TIPO 
	TRB_LOGO  	:= QRY->JA3_LOGO 	
	TRB_MAPA  	:= QRY->JA3_MAPA 
	TRB->( MsUnlock() )
	QRY->( dbSkip() )
End            

//******************************************************************************************************************
//Apaga a Query pois o TRB foi carregado.
//******************************************************************************************************************
QRY->( dbCloseArea() )
 
//******************************************************************************************************************
//Posiciona no Inicio do Arquivo.
//******************************************************************************************************************
TRB->( dbGoTop() )
    			
DEFINE MSDIALOG oDlg TITLE cNomeCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( cAlias, nReg, nOpc,,,,, aPosObj[1],, , , , , , ,.T. )
oMarkUni := MsSelect():New("TRB","TRB_OK",,aCampoMKB,,cMarca,{ aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4] },,,)

oMarkUni:oBrowse:Refresh()
oMarkUni:bAval               := { || Ac575Marca(cMarca,oMarkUni) }
oMarkUni:oBrowse:lHasMark    := .T.
oMarkUni:oBrowse:lCanAllMark := .F.
oMarkUni:oBrowse:nFreeze     := 1
If nOpc == 2 .or. nOpc == 5 	
	oMarkUni:oBrowse:Disable()
Endif
 
b400Refresh := { || oMarkUni:oBrowse:Refresh() }

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg, { || iif( Obrigatorio( aGets, aTela ), (nOpcA:=1,oDlg:End()), nOpcA:=0 ) }, { || oDlg:End() } )
b400Refresh := { || .T. }

//******************************************************************************************************************
//Quando clicado no Botao CONFIRMAR.
//******************************************************************************************************************
If nOpca == 1

	ACA575Grava(nOpc, cMarca)  
	 
ElseiF nOpc == 3
	
	RollBackSX8()

Endif

//******************************************************************************************************************
//Apaga o Arquivo de Trabalho.
//******************************************************************************************************************
TRB->( dbCloseArea() )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac575Marca     ³Autora ³Flavia Monzano   ³Data  ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a marca no Arquivo de Trabalho do MsSelect.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA575                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ac575Marca(cMarca,oMarkUni)
Local lMarca := Iif( TRB->TRB_OK <> cMarca, .T. , .F. )	// Verifica a Marcacao.
Local nRecno := TRB->( Recno() )							// Registro que esta Marcado.
 
If TRB->( !EoF() )
 
	TRB->( dbGoTo(nRecno) )      
	
	RecLock( "TRB", .F. )
	TRB->TRB_OK := Iif( lMarca, cMarca, "  " )
  	
  	TRB->( MsUnlock() )
 	
 	oMarkUni:oBrowse:Refresh(.T.)
 
Endif
 
Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac575TitX3     ³Autora ³Flavia Monzano   ³Data  ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica o título utilizado para o campo no SX3            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo: Campo que sera retornado o Titulo.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA575                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ac575TitX3(cCampo)
Local cTituCampo  := " "  	//Armazena o titulo do campo atraves de consulta ao SX3
 
If !Empty(cCampo)
	SX3->( dbSetOrder(2) )
	If SX3->(dbSeek(AllTrim(cCampo)))
		cTituCampo := X3Titulo()
	EndIf
EndIf  
 
Return(AllTrim(cTituCampo))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA575Grava³ Autor ³ Flavia Monzano       ³ Data ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de Gravacao das Tabelas (Rateios / Itens de Rateios)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA575Man(nOpc)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc    = Opcao selecionada                                ³±±
±±³          ³ cMarca  = Caracter que identifica a Marca na MarkBrowse    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA575                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Aca575Grava(nOpc, cMarca)

//*****************************************************************************************************************
//Quando Inclusao
//*****************************************************************************************************************
If nOpc == 3
	    
	JHB->(dbSetOrder(1))
	JHB->( RecLock( "JEU", .T. ) )	
//*****************************************************************************************************************
//Quando Alteracao
//*****************************************************************************************************************
Elseif nOpc == 4
	                 
	JHB->(dbSetOrder(1))
	JHB->( RecLock( "JEU", .F. ) )	   

//*****************************************************************************************************************
//Quando Exclusao
//*****************************************************************************************************************
Else
	
	Aca575DEL ()                         
	Return .T.
	
Endif

//*****************************************************************************************************************
//Gravacao dos Campos na Tabela JHB - Rateios
//*****************************************************************************************************************
JEU->JEU_FILIAL	:= xFilial("JEU")	
JEU->JEU_CODCAS	:= M->JEU_CODCAS
JEU->JEU_NOME 	:= M->JEU_NOME
JEU->JEU_SITUAC	:= M->JEU_SITUAC
JEU->JEU_CEP	:= M->JEU_CEP
JEU->JEU_END	:= M->JEU_END
JEU->JEU_NUMEND	:= M->JEU_NUMEND
JEU->JEU_COMPLE	:= M->JEU_COMPLE
JEU->JEU_BAIRRO	:= M->JEU_BAIRRO
JEU->JEU_CIDADE	:= M->JEU_CIDADE
JEU->JEU_EST	:= M->JEU_EST
JEU->JEU_FONE1	:= M->JEU_FONE1
JEU->JEU_RAMAL1	:= M->JEU_RAMAL1
JEU->JEU_FONE2	:= M->JEU_FONE2
JEU->JEU_RAMAL2	:= M->JEU_RAMAL2
JEU->JEU_NUMFAX	:= M->JEU_NUMFAX
JEU->JEU_EMAIL	:= M->JEU_EMAIL
JEU->JEU_NOMRES	:= M->JEU_NOMRES
JEU->( msUnlock() )

//*****************************************************************************************************************
//Gravacao dos Campos na Tabela JA3 - Unidades
//*****************************************************************************************************************
JA3->(dbSetOrder(5))          

TRB->( DbGoTop() )
While TRB->( !Eof() )
                                   
	If JA3->(dbSeek(xFilial("JA3") + TRB->TRB_CODLOC + M->JEU_CODCAS))    
		
		JA3->( RecLock( "JA3", .F. ) )	
		If TRB->TRB_OK <> cMarca
			JA3->JA3_CODCAS := " "
			JA3->( MsUnLock() )		   
		Endif     
		                  
	Else     
		If TRB->TRB_OK == cMarca
			JA3->(dbSetOrder(1))
			If JA3->(dbSeek(xFilial("JA3") + TRB->TRB_CODLOC))    		
				JA3->( RecLock( "JA3", .F. ) )
				JA3->JA3_CODCAS := M->JEU_CODCAS
				JA3->( MsUnLock() )
			Endif
		endif
	Endif	
   
	TRB->( dbSkip() )				
End	

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Aca575Del  ³ Autor ³ Flavia Monzano       ³ Data ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de validacao e exclusao de Centros Associados.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA575                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Aca575Del()
Local lRet := .T.      		// Variavel de Retorno
Local cArea := GetArea()	// Armazena a Area Atual


JA3->(dbSetOrder(4)) 		// Ordem: Codigo Centro Associado
      						
//******************************************************************************************************************
//Verifica a existencia do registro no cadastro de Cursos Vigentes x Rateios, nao permitindo a exclusao.
//******************************************************************************************************************
If JA3->(dbSeek(xFilial("JA3") + M->JEU_CODCAS))
   	//**************************************************************************************************************
	// Help - Este registro nao pode ser excluido pois foi encontrado relacao deste no cadastro de Unidades. 
	//**************************************************************************************************************
	Help(' ',1,'ACAA575_01')     
		
	lRet := .F.

Endif                            

//******************************************************************************************************************
//Se puder Excluir, ou seja, lRet = .T.
//******************************************************************************************************************
If lRet == .T.     

	JEU->( dbSetOrder( 1 ) )
	If JEU->( dbSeek( xFilial("JEU")+M->JEU_CODCAS) )
		JEU->( RecLock("JEU",.F.) )
		JEU->( dbDelete() )
		JEU->( MsUnLock() )		
	End              
		
Endif

//**************************************************************************************************************
// Restaura a Area
//**************************************************************************************************************
RestArea(cArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AcaTrb575³ Autor ³ Flavia Monzano        ³ Data ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAA575                         				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AcaTrb575()
Local cQuery	:= ""

//*****************************************************************************************************************
//Cria o arquivo de Trabalho
//*****************************************************************************************************************
cQuery := "SELECT "
cQuery += "'1' JA3_PERTENCE, JA3_CODLOC, JA3_DESLOC, JA3_CGC, JA3_CEP, JA3_END, JA3_NUMEND, JA3_COMPLE, "
cQuery += "JA3_BAIRRO, JA3_CIDADE, JA3_EST, JA3_FONE, JA3_TIPO, JA3_LOGO, JA3_MAPA "
cQuery += "FROM "
cQuery += RetSqlName("JA3") + " JA3, " 
cQuery += RetSqlName("JEU") + " JEU "    
cQuery += "WHERE " 
cQuery += "JA3.JA3_FILIAL = '" + xFilial( "JA3" ) + "' AND "
cQuery += "JEU.JEU_FILIAL = '" + xFilial( "JEU" ) + "' AND "
cQuery += "JA3.JA3_CODCAS = JEU.JEU_CODCAS AND "
cQuery += "JEU.JEU_CODCAS = '" + M->JEU_CODCAS + "' AND "
cQuery += "JA3.D_E_L_E_T_ <> '*' AND "
cQuery += "JEU.D_E_L_E_T_ <> '*' "

cQuery += "UNION "

cQuery += "SELECT "
cQuery += "'0' JA3_PERTENCE, JA3_CODLOC, JA3_DESLOC, JA3_CGC, JA3_CEP, JA3_END, JA3_NUMEND, JA3_COMPLE, "
cQuery += "JA3_BAIRRO, JA3_CIDADE, JA3_EST, JA3_FONE, JA3_TIPO, JA3_LOGO, JA3_MAPA "
cQuery += "FROM "
cQuery += RetSqlName("JA3") + " JA3 "    
cQuery += "WHERE " 
cQuery += "JA3.JA3_FILIAL = '" + xFilial( "JA3" ) + "' AND "
cQuery += "JA3.JA3_CODCAS = ' ' AND "
cQuery += "JA3.D_E_L_E_T_ <> '*' "
cQuery += "ORDER BY JA3_CODLOC "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

Return .T.