#Include 'Protheus.ch'
#Include 'updmodmi.ch'
#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³UPDMODMI  ³ Autor ³ Mayra Camargo       ³ Fecha ³ 23/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Rutina para Update del Diccionario de Datos. Este Update   ³±±  
±±³           ³se debe ejecutar atraves del Remote.                       ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDMODMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ L Samaniego ³19/08/14| Se agregó la opción para SIGACTB al comboBox   ³±±
±±³             ³        ³ Carga las actualizaciones desde UPDCTBMI       ³±±
±±³ Laura Medina³07/01/15³ Se agrego la opcion para SIGAGPE.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ L Samaniego ³05/05/15| Se agrego la opcion para SIGALOJA.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ M. Camargo  ³01/06/15| Se implementa la opcion para SIGACOM/ECU       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Hdez   ³06/11/15|Se Modifico la etiqueta cuando se crean los in- ³±±
±±³             ³TTSUD5  |dices por la STR0065 = "Se incluyeron indices en³±±
±±³             ³        | la tabla"                                      ³±±
±±³             ³        | la tabla"                                      ³±±
±±³Alf. Medrano ³20/09/16|se modifica func. CMPAtuSX1, se actrualizan pre ³±±
±±³             ³TVVMJM  ³guntas cuando la opcion seleccionada sea la 04  ³±±
±±³             ³        ³Factura de Entrada Anticipos MEX                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ M. Camargo  ³19/10/16|Se implementa seleccion de Emp/Suc al aplicar   ³±±
±±³             ³TWIEFJ  ³las actualizaciones seleccionadas.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ L Samaniego ³01/11/16| Se agrego la opcion para SIGAATF.              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Main Function UPDMODMI()
	Local cMsg := ""

	Private _lFMx:= .F.
	Private nMod := 0
	Private aUPDEmp		:= {}
	Private cPais		:= ""
	Private cModulo 	:= ""
	Private cTitTop 	:= OemToAnsi(STR0001)	//"Atualização de Dados"
	Private aLista  	:= {}
	
	Private aSiXCpos 	:= {}
	Private aSiXEstr	:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
	Private aSX1Cpos 	:= {}
	Private aSX1Estr	:= {"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"}
	Private aSX2Cpos 	:= {}
	Private aSX2Estr	:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODOUN", "X2_MODOEMP"}
	Private aSX3Cpos 	:= {}
	Private aSX3Estr	:= {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"}
	Private aSX5Cpos 	:= {}
	Private aSX5Estr	:= {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
	Private aSX6Cpos 	:= {}
	Private aSX6Estr	:= {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME","lAtualiza"} 
	//---  lAtualiza -> .T. Inclui um novo parametro (se não existir) ou Altera todas as informacoes se exisitir o parametro
	//---               .F. Inclui o parametro somente se não existir (padrao)
	//---               A funcao compatibilizadora procura pelo rotulo 'lAtualiza'  no array aSX6ESTR e verifica se a posicao
	//---               correspondente no array aSX6Cpos possui o conteudo '__lAtualiza'. Nessas condicoes o parametro
	//---               será adicionado se não existir e, se existir, todas as informacoes do mesmo serao substituidas
	//---               pelas informadas em aSX6Cpos.
	//---               No procedimento padrao, o parametro eh adicionado no caso de nao existir. Nao ha possibilidade de 
	//---               alterar as informacoes do parametro e, portanto, o elemento __lAtualiza em aSx6Cpos eh opcional.
	Private aSX7Cpos 	:= {}
	Private aSX7Estr	:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
	Private aSX9Cpos 	:= {}
	Private aSX9Estr	:= {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
	Private aSXACpos 	:= {}
	Private aSXAEstr	:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
	Private aSXBCpos 	:= {}
	Private aSXBEstr	:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
	Private aUpdDados	:= {}
	
	Private aSX3Upds	:= {}  //Criada para exibir os campos atualizados no Log
	Private lUpdSX5		:= .F. //Criada para controlar atualizacoes no SX5
	Private lAtuSxa		:= .F. //Criada para controlar atualizacoes no SXA
	
	
	cArqEmp := "SigaMat.Emp"
	nModulo	:= 09
	
	__cInterNet := Nil
	
	#IFDEF TOP
		TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
	#ENDIF
	
	Set DELETED On
	
	//--ABERTURA DO SIGAMAT
	OpenSm0()
	DbGoTop()
	
	fLoadCtry( @cPais )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a Rotina estah sendo executada via Menu                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( Type( "oMainWnd" ) == "O" )
		cMsg := OemToAnsi(STR0002) + CRLF	//"Esta rotina nao Pode ser Executada a Partir do Menu."
		cMsg += CRLF
		cMsg += OemToAnsi(STR0003)	//"Devera ser executada via IDE ou atraves do SIGAADV."
		MsgInfo( OemToAnsi(cMsg) , OemToAnsi(STR0016) )	//"Atencao !"
		Return( Nil )
	Else
	
		If MsgYesNo(OemToAnsi(STR0004) +;	//"Deseja efetuar a atualização do Dicionario v."
					OemToAnsi(STR0005) +;					//"?  Esta rotina deve ser utilizada em Modo Exclusivo!!!  "
					OemToAnsi(STR0006), OemToAnsi(STR0016))	//"Faça backup dos Dicionários e da Base de Dados antes do processamento para eventuais falhas de atualização!"###"Atencao !"
			
			//Se ok, abre a tela para selecao dos updates
			If ( fComboBox(@nMod) )
				//Carrega o array para atualizacoes
	
				//Exemplo do aLista:
				//              Marca - Opcao - Descricao - Disponibilizado - Atualizado
				//Aadd(aLista, { .F.,   "01"  , "TESTE"   , Ctod("//"),     Ctod("//") })			
				If ( fLoadList( nMod, 1 ) )	
					//Carrega o Log se existir
					fLogUpdate( aLista, 2 )
					fRecUpdate()			
				Else
					MsgInfo( OemToAnsi(STR0015), OemToAnsi(STR0016) ) //"Não existem atualizaçãoes disponíveis"	/"Atenção"
				EndIf
			EndIf
		EndIf
	
	EndIf
Return Nil

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fComboBox ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Monta o Combo de Selecao dos Modulos                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fComboBox													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fComboBox													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fComboBox( nChoice )

	Local lRet 		:= .F.
	
	Local cOrd 		:= "1"
	
	Local aModulo 	:= {}
	
	Local oDlg		:= Nil
	Local oCombo	:= Nil
	Local oBtnOk	:= Nil
	Local oBtnCl	:= Nil
	
	nChoice 		:= 1

	//Monta array com os modulos
	fModulos( @aModulo )
	
	DEFINE MSDIALOG oDlg FROM 00,00 TO 120,440 PIXEL TITLE OemToAnsi(STR0007) //"Módulos"
	
	@ 20,05 BUTTON oBtnOk Prompt STR0009 SIZE 45 ,10   FONT oDlg:oFont ACTION (lRet := .T., oDlg:End()) OF oDlg PIXEL //"OK"
	@ 20,60 BUTTON oBtnCl Prompt STR0010 SIZE 45 ,10   FONT oDlg:oFont ACTION (oDlg:End()) OF oDlg PIXEL 				//"Cancelar"
	
	@ 05,05 COMBOBOX oCombo VAR cOrd ITEMS aModulo SIZE 206,36 PIXEL OF oDlg FONT oDlg:oFont
	
	oCombo:bChange := {|| nChoice := oCombo:nAt }
	oDlg:lEscClose := .F.	
	
	ACTIVATE MSDIALOG oDlg CENTERED

Return ( lRet )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fLoadList ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega os Arrays conforme a Solicitacao do Usuario para 	³
³		   ³cada Módulo													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fLoadList													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fComboBox													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fLoadList( nMod, nOption, cAtu )
	
	Local lRet := .F.
	
	DEFAULT nMod 	:= 0
	DEFAULT nOption := 0
	DEFAULT cAtu 	:= ""
	
	//Atencao - As opcoes devem ser carregadas no Array aLista
	//Pode ser passado por referencia ou nao, pois o Array e Private
	If ( nOption == 1 )
	
		Do Case
			//SIGAFIN
			Case( nMod == 1 )
				cModulo := "SIGAFIN"
				//Carrega as atualizacoes a serem feitas
				//Todas as atualizacoes devem ser feitas usando esta funcao
				LdLtFINMI()
			//SIGAAPD
		   	Case (nMod==2)
		   		cModulo="SIGAFAT"
		   		LdltFATMI()
		   	Case( nMod == 3 )
				cModulo := "SIGAFIS"
				//Carrega as atualizacoes a serem feitas
				//Todas as atualizacoes devem ser feitas usando esta funcao
				LdLtFISMI()
			Case( nMod == 4)
		   		cModulo := "SIGACTB"
		   		LdLtCTBMI()  
		 	Case( nMod == 5)
		   		cModulo := "SIGAGPE"
		   		LdLtGPEMI()
		   	Case(nMod == 6)
		   		cModulo := "SIGALOJA"
		   		LdLtLOJMI() 
		   	Case(nMod == 7)
		   		cModulo := "SIGACOM"
		   		LdLtCOMMI()
		   	Case(nMod == 8)
		   		cModulo := "SIGAATF"
		   		LdLtATFMI()
		EndCase
		
		If ( !Empty(aLista) )
			lRet := .T.
		EndIf
	
	ElseIf ( nOption == 2 )
	
		Do Case
			//SIGAORG
			Case( nMod == 1 )
				cModulo := "SIGAFIN"
				//Carrega as atualizacoes a serem feitas
				//Todas as atualizacoes devem ser feitas usando esta funcao			
				LdUpFINMI( cAtu )
			Case( nMod == 2 )
				cModulo := "SIGAFAT"
				//Carrega as atualizacoes a serem feitas
				//Todas as atualizacoes devem ser feitas usando esta funcao			
				LdUpFatMI( cAtu )
			Case( nMod == 3 )
				cModulo := "SIGAFIS"
				//Carrega as atualizacoes a serem feitas
				//Todas as atualizacoes devem ser feitas usando esta funcao			
				LdUpFisMI( cAtu )
			Case( nMod == 4 )
				cModulo := "SIGACTB"
				LdUpCTBMI( cAtu )   
			Case( nMod == 5 )
				cModulo := "SIGAGPE"
				LdUpGPEMI( cAtu )
			Case( nMod == 6 )  
				cModulo := "SIGALOJA"
				LdUpLOJMI( cAtu ) 
			Case ( nMod == 7 )  
				cModulo := "SIGACOM"
				LdUpCOMMI( cAtu )
			Case ( nMod == 8 )  
				cModulo := "SIGAATF"
				LdUpATFMI( cAtu )
		EndCase
		
		lRet := .T.
		
	EndIf

Return (lRet)



/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fModulos  ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Monta o Combo de Selecao dos Modulos                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fComboBox													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fComboBox													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fModulos( aMod )

	aAdd( aMod,	"SIGAFIN - " + OemToAnsi(STR0008))		//"Arquitetura Organizacional"
	aAdd( aMod,	"SIGAFAT - " + OemtoAnsi(STR0059))		// sigafat
	aAdd( aMod,	"SIGAFIS - " + OemToAnsi(STR0060))		// Libros Fiscales
	aAdd( aMod,	"SIGACTB - " + OemToAnsi(STR0061) )		// Contabilidad de Gestion
	aAdd( aMod,	"SIGAGPE - " + OemToAnsi(STR0062) )		// Gestion de Personal
	aAdd( aMod,	"SIGALOJA - " + OemToAnsi(STR0063) )		// Control de Tiendas
	aAdd( aMod,	"SIGACOM - " + OemToansi(STR0064)) // Compras
	aAdd( aMod,	"SIGAATF - " + OemToansi(STR0088)) // Activo Fijo
Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fRecUpdate   ³ Autor ³ Equipe RH             ³ Data ³ 16/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente Dicionarios de dados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fRecUpdate()

	Local nOpcA
	Local aButtons	:= {}
	Local bOk     	:= {|| nOpcA := 1 , {ProcGpe({|| CMPProc()}, OemToAnsi(STR0011), OemToAnsi(STR0012), .F.), oDlg:End()} }	//"Processando"###"Aguarde, processando preparação dos arquivos"
	Local bCancel 	:= {|| nOpcA := 0 , oDlg:End() }
	
	Private oDlg, oDlg2, oList, cVarQ
	Private oOk := 	LoadBitmap( GetResources(), "LBOK")
	Private oNo := 	LoadBitmap( GetResources(), "LBNO")
	
	//-Monta o Markbrowse
	Setapilha()
	
	DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0032) //Descrição
	
	Define MsDialog oDlg Title cTitTop +" - "+ cModulo From 000,000 To 025,080 Style 128 //-Style 128 -> Desabilita o X Superior Direito da Tecla
	oDlg:lMaximized := .T.
	oDlg:lEscClose := .F.
	
	@ 013,005 ListBox oList Var cVarQ Fields ;
				Header "",OemToAnsi(STR0026),;
						  OemToAnsi(STR0025),;           
						  OemToAnsi(STR0027),;
						  OemToAnsi(STR0028) ;	//"Ordem"/"Descrição"/"Disponibilizado"/"Atualizado"
				ColSizes 20,30,100,40,40 Size 300,150 Of oDlg Pixel
	oList:SetArray(aLista)
	oList:Align = CONTROL_ALIGN_ALLCLIENT  //Alteração efetuada para recalcular o tamanho da barra de scroolloc. 
	oList:Hide()                           //O objeto estava se perdendo quando a quantidade de registros atingia um pouco mais que 1 pagina
	oList:Show()                           //Não remover.
	oList:bLDblClick := { || (aLista[oList:nAt,01] := !aLista[oList:nAt,01]) }
	oList:bLine := { || {Iif(aLista[oList:nAt,01],oOk,oNo), aLista[oList:nAt,02], aLista[oList:nAt,03], aLista[oList:nAt,04], aLista[oList:nAt,05] } }
	oList:Refresh()      
	
	Activate MsDialog oDlg On Init fChoicBar(oDlg,bOk,bCancel,,aButtons) CENTERED
	Setapilha()

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fChoicBar   ³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao parecida com a EnchoiceBar, porem pra rodar via Remote ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fChoicBar(oDlg,bOk,bCancel,nOpcX)

	Local oBar,bSet15,bSet24,oBtOk,oBtCan,oBtAb
	Local lOk := lVolta := .F.
	Local dData   := Ctod('  /  /  ')
	Local nHoras  := 0
	Local cEvento := Space(03)
	
	DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
	//DEFINE BUTTON RESOURCE 'S4WB005N'  OF oBar       ACTION NaoDisp()	TOOLTIP 'Recortar'
	//DEFINE BUTTON RESOURCE 'S4WB006N'  OF oBar       ACTION NaoDisp()	TOOLTIP 'Copiar'
	//DEFINE BUTTON RESOURCE 'S4WB007N'  OF oBar       ACTION NaoDisp() 	TOOLTIP 'Colar'
	//DEFINE BUTTON RESOURCE 'S4WB016N'  OF oBar GROUP ACTION HelProg()	TOOLTIP 'Help de Programa...'
	oBar:nGroups += 3
	DEFINE BUTTON oBtOk RESOURCE OemToAnsi(STR0009)  OF oBar GROUP ACTION ( lLoop:=lVolta,lOk:=Eval(bOk)) TOOLTIP OemToAnsi(STR0009) + ' - <Ctrl-O>'
	SetKEY(15,oBtOk:bAction)
	DEFINE BUTTON oBtCan RESOURCE "CANCEL"  OF oBar ACTION ( lLoop:=.F.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.)) TOOLTIP OemToAnsi(STR0010) + ' - <Ctrl-X>'
	SetKEY(24,oBtCan:bAction)
	oBar:bRClicked := { || AllwaysTrue() }
	
Return Nil
	
Static Function ButtonOff(bSet15,bSet24,lOk)
	
	DEFAULT lOk := .t.
	IF lOk
		SetKey(15,bSet15)
		SetKey(24,bSet24)
	EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPProc  ³ Autor ³ Equipe RH             ³ Data ³ 16/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPProc()

	Local aTabSal		:= {}
	Local cFile    		:= ""
	Local cMask    		:= STR0018	//"Arquivos Texto (*.TXT) |*.txt|"
	Local nRecno   		:= 0
	Local cCOdEmp		:= "!!"
	Local nX			:= 0
	Local nY			:= 0
	Local nMyAt			:= 0
	Local nCnt			:= 0
	Local nPos			:= 0
	Local lGrvRCC		:= .F.
	Local lAtuRB6		:= .F.
	Local lAtuSrx		:= .F.
	Local lAtuPlanSaude := .F.
	Local lAtuX14		:= .F.
	Local lUpdExpress	:= !Empty( nPosExp := Ascan( aLista, {|x| x[1] == .T. .And. x[3] == "Ajuste SX2 e SX3 para P10 Express" } ) )
	Local lUpdDirf		:= !Empty( nPos := Ascan( aLista, {|x| x[1] == .T. .And. x[2] == "06" } ) )
	Local lUpdPort		:= !Empty( nPos := Ascan( aLista, {|x| x[1] == .T. .And. x[2] == "03" .Or. x[1] == .T. .And. x[2] == "04" } ) )
	Local lUpdRFH		:= !Empty( Ascan( aLista, {|x| x[1] == .T. .And. x[2] == "16"} ) )
	
	Private cTexto		:= ""
	Private aMsgErr	 	:= {}
	
	Private aArqUpd		:= {}
	Private aIndices	:= {}
	
	Private lUpdX14		:= .F.
	
	//--Carrega array com as Empresas do SIGAMAT
	aUPDEmp := EscEmpresa()
	
	If len(aUpdEmp) > 0		
	
		dbSelectArea("SM0")
		dbGoTop()
		GPProcRegua(SM0->(RecCount())*9)
		
		FOR nX := 1 TO Len(aUPDEmp)
			
			GPIncProc(OemToAnsi(STR0023)+OemToAnsi(STR0024)+"["+StrZero(nX,3)+"]")	//"Atualizando estruturas."/"Aguarde..."
			
			dbSelectArea("SM0")
			dbGoTo(aUPDEmp[nX,3])
			
			RpcSetType(3) //3=Nao consome licenca de uso
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			
			cTexto += 	Replicate("-",128) + CHR(13) + CHR(10)
			cTexto += 	OemToAnsi(STR0020) + SM0->M0_CODIGO + ;		//"Empresa : "
						OemToAnsi(STR0021) + FWGETCODFILIAL + "-" + SM0->M0_NOME + CHR(13)+CHR(10)	//" Filial : "
		
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica quais Updates serao feitos                                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nMyAt := 1 to Len(aLista)
				If aLista[nMyAt,01]
					fLoadList( nMod, 2, aLista[ nMyAt, 02 ] )
				EndIf
			Next nMyAt
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para o SX5 é necessario tratar a atualizacao manualmente, ja que o sx5 tem diferenciacao de   ³
			//³ filial                                                                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( !Empty(aSiXCpos) .or.;
				 !Empty(aSX1Cpos) .or.;
				 !Empty(aSX2Cpos) .or.;
				 !Empty(aSX3Cpos) .or.;
				 !Empty(aSX6Cpos) .or.;
				 !Empty(aSX7Cpos) .or.;
				 !Empty(aSX9Cpos) .or.;
				 !Empty(aSXACpos) .or.;
				 !Empty(aSXBCpos) .or.;
				 !Empty(aSX3Upds) .or. lUpdSX5 .or. lAtuSxa)
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Faz a gravacao dos SXs                                                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CMPGrava()		
				
			EndIf
			
			RpcClearEnv()
			OpenSm0Excl()
		
		Next nX
		
		//Grava o log de atualizacoes
		fLogUpdate( aLista, 1 )	
	Else
		cTexto += 	STR0067		
	EndIF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apresenta a tela final informando o que foi atualizado                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
	DEFINE MSDIALOG oDlg2 TITLE OemToAnsi(STR0031) From 3,0 to 390,560 PIXEL	//"Atualização concluída."
	@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg2 PIXEL
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont
	
	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg2:End() ENABLE OF oDlg2 PIXEL
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg2 PIXEL
	
	ACTIVATE MSDIALOG oDlg2 CENTER

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CPMGrava ³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPGrava()

	Local nCont := 0  
	Local nCpos := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza as perguntes de relatorios	                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aSX1Cpos) > 0
		GPIncProc(OemToAnsi(STR0035))	//"Analisando Perguntas de Relatórios..."
		cTexto += CMPAtuSX1()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o dicionario de arquivos  	                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aSX2Cpos) > 0
		GPIncProc(OemToAnsi(STR0036))	//"Analisando Dicionário de Arquivos..."
		cTexto += CMPAtuSX2()
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o dicionario de dados     	                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aSX3Upds) > 0
		GPIncProc(OemToAnsi(STR0031))	//"Analisando Dicionário de Dados..."
		cTexto += OemToAnsi(STR0055)+CHR(13)+CHR(10)
		For nCpos := 1 To Len(aSX3Upds)
			cTexto += aSX3Upds[nCpos][1]+CHR(13)+CHR(10)
		Next nCpos
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o dicionario de dados     	                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aSX3Cpos) > 0
		GPIncProc(OemToAnsi(STR0037))	//"Analisando Dicionário de Dados..."
		cTexto += CMPAtuSX3()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza tabelas padrao            	                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUpdSx5
		GPIncProc(OemToAnsi(STR0038))	//"Analisando Tabelas..."
		cTexto += CMPAtuSX5()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os parametros             	                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aSX6Cpos) > 0
		GPIncProc(OemToAnsi(STR0039))	//"Analisando Parâmetros..."
		cTexto += CMPAtuSX6()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os gatilhos            	                                                       	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aSX7Cpos) > 0
		GPIncProc(OemToAnsi(STR0040))	//"Analisando Gatilhos..."
		cTexto += CMPAtuSX7()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os relacionamentos        	                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aSX9Cpos) > 0
		GPIncProc(OemToAnsi(STR0044))	//"Analisando Relacionamentos..."
		cTexto += CMPAtuSX9()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os folders de cadastro      	                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aSXACpos) > 0
		GPIncProc(OemToAnsi(STR0042))	//"Analisando Folder de Cadastro..."
		cTexto +=CMPAtuSXA()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza as consultas padrao         	                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aSXBCpos) > 0
		GPIncProc(OemToAnsi(STR0043))	//"Analisando Consultas Padrões..."
		cTexto += CMPAtuSXB()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os indices                 	                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aSiXCpos) > 0
		GPIncProc(OemToAnsi(STR0044))	//"Analisando Índices..."
		cTexto += CMPAtuSIX()
	EndIf
	
	__SetX31Mode(.F.)
	For nCont := 1 To Len(aArqUpd)
		
		GPIncProc(OemToAnsi(STR0030)+OemToAnsi(STR0031)+"["+aArqUpd[nCont]+"]")	//"Atualizando estruturas."/"Aguarde..."
		If Select(aArqUpd[nCont])>0
			dbSelecTArea(aArqUpd[nCont])
			dbCloseArea()
		EndIf
		
		X31UpdTable(aArqUpd[nCont])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(	OemToAnsi(STR0015), ;					//"Atenção !"
					OemToAnsi(STR0045)+ aArqUpd[nCont] + ;	//"Ocorreu um erro desconhecido durante a atualização da tabela : "
					OemToAnsi(STR0046), ;					//". Verifique a integridade do dicionário e da tabela."
					{OemToAnsi(STR0047)},2)					//"Continuar"
			
			cTexto += OemToAnsi(STR0045)+aArqUpd[nCont] +CHR(13)+CHR(10)	//"Ocorreu um erro desconhecido durante a atualização da tabela : "
		EndIf
	Next nCont

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSIX³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSIX()

	Local cTexto 	:= ''
	Local lSIX   	:= .F.
	Local lNew   	:= .F.
	Local i      	:= 0
	Local j      	:= 0
	Local cAlias 	:= ''
	
	dbSelectArea("SIX")
	dbSetOrder(1)
	
	For i:= 1 To Len(aSiXCpos)
		If !Empty(aSiXCpos[i,1])
			If !dbSeek(aSiXCpos[i,1]+aSiXCpos[i,2])
				lNew:= .T.
			Else
				lNew:= .F.
			EndIf
			
			If lNew.Or.UPPER(Alltrim(aSiXCpos[i,3]))!=UPPER(AllTrim(CHAVE))
				aAdd(aArqUpd,aSiXCpos[i,1])
				lSIX := .T.
				If !(aSiXCpos[i,1]$cAlias)
					cAlias += aSiXCpos[i,1]+"/"
				EndIf
				
				RecLock("SIX",lNew)
				For j:=1 To Len(aSiXCpos[i])
					If FieldPos(aSiXEstr[j])>0
						FieldPut(FieldPos(aSiXEstr[j]),aSiXCpos[i,j])
					EndIf
				Next j
				MsUnLock("SIX")
				dbCommit()
			EndIf
			
			GPIncProc(OemToAnsi(STR0044))	//"Atualizando Índices..."
		EndIf
	Next i
	
	//-- Indices alterados deverao ser deletados ou dropados
	For i:=1 to Len(aIndices)
		If !Empty( aIndices[ i ] )
			//Elimina Arquivo de Indice que teve a chave modificada para recriá-lo ao reentrar no sistema
			fDeleteInd( aIndices[ i ] )
		Endif
	Next i
	
	If lSIX
		//cTexto += OemToAnsi(STR0048)+cAlias+CHR(13)+CHR(10)	//"Se incluyeron nuevos parametros. Verifique sus configuraciones y funcionalidades: "
		cTexto += OemToAnsi(STR0065)+cAlias+CHR(13)+CHR(10)	//"Se incluyeron nuevos indices."
	Else
		cTexto += OemToAnsi(STR0052)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."		
	EndIf
	
Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fDeleteInd³ Autor ³Equipe RH              ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Elimina Indices alterados do Alias passado                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fDeleteInd(cAlias)

	Local cOldAlias	:= Alias()
	Local lRet		:= .T.
	Local cIndice	:= ''
	Local cTopArq	:= ''
	Local cQuery	:= ''
	Local nOrdem	:= 1
	Local cDriver	:= __cRDD
	
	If ( Select(cAlias) > 0 )
		DbSelectArea(cAlias)
		DbCloseArea()
		If ( cAlias == cOldAlias )
			cOldAlias := ''
		EndIf
	EndIf
	
	DbSelectArea('SX2')
	DbSetOrder(1)
	If ( ! DbSeek(cAlias) )
		If ( ! Empty( cOldAlias ) )
			DbSelectArea(cOldAlias)
		EndIf
		Return(.F.)
	EndIf
	
	cIndice	 := RetArq( cDriver, AllTrim(SX2->X2_PATH) + AllTrim( SX2->X2_ARQUIVO ), .F. )
	
	If ( cDriver == 'DBFCDX' )
		If ('CTREE' $ RealRdd() )
			If ( File( cIndice ) )
				lRet := CTDelFileIdxs( cIndice )
			EndIf
		Else
			If ( File( cIndice ) )
				lRet:= MsErase( cIndice )
			Endif
		Endif
	ElseIf ( cDriver == 'DBFCDX' .And. 'CTREE' $ RealRdd() ) .Or. ( cDriver == 'CTREECDX' )
		If ( File( cIndice ) )
			lRet := CTDelFileIdxs( cIndice )
		EndIf
	ElseIf ( cDriver == 'BTVCDX' )
		If ( File( cIndice ) )
			lRet := BTVDropFileIdxs( cIndice )
		EndIf
	ElseIf ( cDriver == 'TOPCONN' )
		
		cTopArq	:= Upper(AllTrim(SX2->X2_ARQUIVO))
		
		DbSelectArea('SIX')
		DbSetOrder(1)
		DbSeek( cAlias )
		
		While ( ! Eof() ) .And. ( cAlias == SIX->INDICE )
			
			cIndice := cTopArq + AllTrim(Str(nOrdem))
			
			If ( TCCanOpen( cTopArq, cIndice ) )
				
				If ( TcSrvType() != 'AS/400' )
					If ( AllTrim( Upper( TcGetDb() ) ) == 'ORACLE' )
						cQuery := 'DROP INDEX ' + cIndice
					ElseIf ( AllTrim( Upper( TcGetDb() ) ) == 'POSTGRES' )
						cQuery := 'DROP INDEX ' + cIndice
					Else
						cQuery := 'DROP INDEX ' + cTopArq + '.' + cIndice
					EndIf
					TcSqlExec( cQuery )
				Else
					lRet:=MsErase( cIndice )
				Endif
				
			Else
				lRet := .F.
			EndIf
			
			nOrdem ++
			DbSkip()
		EndDo
		
		TcRefresh( cTopArq )
		
	Else
		If ( File(cIndice) )
			lRet := ( FErase( cIndice ) == 0 )
		EndIf
	EndIf
	
	If (!Empty(cOldAlias))
		DbSelectArea(cOldAlias)
	EndIf
	
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX1³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX1()

	Local i      := 0
	Local j      := 0
	Local lSX1	 := .F.
	Local cTexto := ''
	Local nLenGrp:= Len(SX1->X1_GRUPO)
	
	dbSelectArea("SX1")
	dbSetOrder(1)
	For i:= 1 To Len(aSX1Cpos)
		If !Empty(aSX1Cpos[i][1])
			If !dbSeek( PADR(aSX1Cpos[i,1], nLenGrp)+aSX1Cpos[i,2] )
				lSX1 := .T.
				
				RecLock("SX1",.T.)
				For j:=1 To Len(aSX1Cpos[i])
					If !Empty(FieldName(FieldPos(aSX1Estr[j])))
						FieldPut(FieldPos(aSX1Estr[j]),aSX1Cpos[i,j])
					EndIf
				Next j
				MsUnLock("SX1")
				dbCommit()
				GPIncProc(OemToAnsi(STR0049))	//"Atualizando Perguntas de Relatórios..."
			Else
			
				//Actualiza preguntas   04 - Factura de Entrada Anticipos México
				If _lFMx
				
					RecLock("SX1",.F.)
					For j:=1 To Len(aSX1Cpos[i])
						If !Empty(FieldName(FieldPos(aSX1Estr[j])))
							FieldPut(FieldPos(aSX1Estr[j]),aSX1Cpos[i,j])
						EndIf
					Next j
					MsUnLock("SX1")
					dbCommit()
					GPIncProc(OemToAnsi(STR0049))	//"Atualizando Perguntas de Relatórios..."
				
				EndIf
		
			EndIf
		EndIf
	Next i
	
	If lSX1
		cTexto += OemToAnsi(STR0044)+CHR(13)+CHR(10)	//"Incluídas novas perguntas no SX1."
	Else
		If _lFMx
			cTexto += OemToAnsi(STR0066)+CHR(13)+CHR(10)	//"Se actualizaron preguntas en SX1."
		Else
			cTexto += OemToAnsi(STR0052)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."
		EndIf
	EndIf
	
Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX2³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX2()

	Local i      := 0
	Local j      := 0
	Local cTexto := ''
	Local lSX2	 := .F.
	Local cAlias := ''
	Local cPath
	Local cNome  
	
	dbSelectArea("SX2")
	dbSetOrder(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A partir de um registro do SX2, carrega informacoes para gravacao de novo registro: path, no. ³
	//³ da empresa, modo de abertura. Neste exemplo, utilizou-se AF8.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX2->(dbSeek("SRA"))
	cPath := SX2->X2_PATH
	cNome := Substr(SX2->X2_ARQUIVO,4,5)
	cModo := SX2->X2_MODO
	
	For i:= 1 To Len(aSX2Cpos)
		If !Empty(aSX2Cpos[i][1])
			If !dbSeek(aSX2Cpos[i,1])
				RecLock("SX2",.T.)
			Else
				RecLock("SX2",.F.)		
			EndIf
			If !(aSX2Cpos[i,1]$cAlias)
				cAlias += aSX2Cpos[i,1]+"/"
			EndIf
			For j:=1 To Len(aSX2Cpos[i])
				If FieldPos(aSX2Estr[j]) > 0
					FieldPut(FieldPos(aSX2Estr[j]),aSX2Cpos[i,j])
				EndIf
			Next j
	
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2Cpos[i,1]+cNome
			if (aSX2Cpos[i,8] == "")
				SX2->X2_MODO := cModo
			else
				SX2->X2_MODO := aSX2Cpos[i,8]			
			Endif
			
			MsUnLock("SX2")
			dbCommit()
			GPIncProc(OemToAnsi(STR0045))	//"Atualizando Dicionário de Arquivos..."
			cAlias += aSX2Cpos[i,1]+If(Len(aSX2Cpos) > 1, "/", "")
			aAdd(aArqUpd,aSX2Cpos[i,1])		
			lSX2 := .T.		
		EndIf
	Next i
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Utilize o trecho abaixo para alterar a chave unica do SX2                                     ³
	//³ Altere "ALIAS" para o ALIAS do arquivo a ser alterado                                         ³
	//³ Altere "X2_CHAVE_NOVA" para a nova chave unica do SX2                                         ³
	//³ Altere "X2_CHAVE_ANTIGA" para a chave atual que se quer atualizar                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//lSX3 := CMPSXField("SX2","SR4", "X2_UNICO",;
	//					 "R4_FILIAL+R4_MAT+R4_CPFCGC+R4_CODRET+R4_ANO+R4_MES+R4_TIPOREN",;
	//					 "R4_FILIAL+R4_MAT+R4_CPFCGC+R4_CODRET+R4_MES+R4_TIPOREN")
	
	If lSX2
		cTexto += OemToAnsi(STR0046)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
	Else
		cTexto += OemToAnsi(STR0052)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."	
	EndIf
	
Return(cTexto)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX3³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX3()

	Local i      	:= 0
	Local j      	:= 0
	Local lSX3	 	:= .F.
	Local cTexto 	:= ''
	Local cAlias 	:= ''
	Local cKey		:= ""
	/*Local aHelpPor	:= {}
	Local aHelpEng	:= {}
	Local aHelpSpa	:= {}
	Local lUpdate	:= .T.*/
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	
	For i:= 1 To Len(aSX3Cpos)
		If !Empty(aSX3Cpos[i][1])
			cKey := aSX3Cpos[i][3] + Space( 10 - Len(aSX3Cpos[i][3]) )
			If !dbSeek(cKey)
				RecLock("SX3",.T.)
			Else
				RecLock("SX3",.F.)
			Endif
			For j:=1 To Len(aSX3Cpos[i])
				If FieldPos(aSX3Estr[j])>0
					FieldPut(FieldPos(aSX3Estr[j]),aSX3Cpos[i,j])
				EndIf
			Next j
			MsUnLock("SX3")
			dbCommit()
			
			lSX3 := .T.
			If !(aSX3Cpos[i,1]$cAlias)
				cAlias += aSX3Cpos[i,1]+"/"
				aAdd(aArqUpd,aSX3Cpos[i,1])
			EndIf
			GPIncProc(OemToAnsi(STR0031))	//"Atualizando Dicionário de Dados..."
		EndIf
	Next i
	
	If lSX3
		cTexto += OemToAnsi(STR0046)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
	Else
		cTexto += OemToAnsi(STR0052)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."		
	EndIf
	
Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX5³ Autor ³ Equipe RH             ³ Data ³ 28/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX5()                                                          
	Local cTexto := ""                                                                     

	If lUpdSX5	
		cTexto += OemToAnsi(STR0046)+" SX5 "+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
	Else
		cTexto += OemToAnsi(STR0052)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."			
	EndIf
Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX6³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX6()

	Local i      := 0
	Local j      := 0
	Local lSX6	 := .F.
	Local cTexto := ''
	Local cAlias := ''
	Local lNovo	 := .F.
	//-- Obtem a posicao da coluna de atualizacao na estrutura do array aSX6Est
	Local nPosUpd:= Ascan(aSX6Estr,{|x| x == 'lAtualiza'} )               
	//-- Verifica se a estrutura contem a opcao de atualizacao de parametros  
	Local lUpdate:= nPosUpd > 0 
	Local lGrava := .F.	   
	
	dbSelectArea("SX6")
	dbSetOrder(1)
	For i:= 1 To Len(aSX6Cpos)
		If !Empty(aSX6Cpos[i][2])
			lNovo	:= !dbSeek(aSX6Cpos[i,1]+aSX6Cpos[i,2])
			lGrava	:= lNovo
			//-- Se ja existir o parametro verifica a possibilidade de existir a opcao de atualizacao de parametro
			If !lNovo .and. ( Len(aSX6Cpos[i] ) >= Len(aSX6Estr) )
				//-- Se existir a coluna de atualizacao no array aSX6Est e se no array de parametros existir
				//-- a instrucao de atualizacao do parametro forca a atualizacao
				IF( nPosUpd > 0 ) .and. aSX6Cpos[i, nPosUpd ] ==  '__lAtualiza'
				  lGrava	:= .T.
				Else              
					lGrava	:= .F.
				Endif
			Endif   
			
			IF lGrava
				lSX6	:= .T.
				If !(aSX6Cpos[i,2]$cAlias)
					cAlias += aSX6Cpos[i,2]+"/"
				EndIf
				RecLock("SX6",lNovo)
				
				For j:=1 To Len(aSX6Cpos[i])
					IF aSX6Estr[j] <> 'lAtualiza'
						If !Empty(FieldName(FieldPos(aSX6Estr[j])))
							FieldPut(FieldPos(aSX6Estr[j]),aSX6Cpos[i,j])
						EndIf
					Endif
				Next j
				MsUnLock("SX6")
				dbCommit()
				GPIncProc(OemToAnsi(STR0047))	//"Atualizando Parâmetros..."
			EndIf
		EndIf
	Next i
	
	If lSX6
		cTexto += OemToAnsi(STR0048)+cAlias+CHR(13)+CHR(10)	//"Incluídos novos parâmetros. Verifique as suas configurações e funcionalidades : "
	Else
		cTexto += OemToAnsi(STR0052)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."		
	EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CMPAtuSX7 ºAutor  ³Erika Kanamori      º Data ³  11/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CMPAtuSX7()

	Local i      	:= 0
	Local j      	:= 0
	Local lSX7	 	:= .F.
	Local cTexto 	:= ''
	
	
	ProcRegua(Len(aSX7Cpos))
	dbSelectArea("SX7")
	dbSetOrder(1)
	
	
	For i:= 1 To Len(aSX7Cpos)
		
		lGravaSX7:= .T.
		
	    If dbSeek(aSX7Cpos[i,1])
	    	While SX7->X7_CAMPO == aSX7Cpos[i,1]
	    	   	If Upper(AllTrim(SX7->X7_CDOMIN)) == Upper(AllTrim(aSX7Cpos[i,4])) .And. Upper(AllTrim(SX7->X7_REGRA)) == Upper(AllTrim(aSX7Cpos[i,3]))
	    	   		lGravaSX7:= .F.
	    	   	Endif        
	    		SX7->(dbSkip())
	        End
	    Endif        
	    
	    If lGravaSX7           
	    	lSX7:= .T.
	    	RecLock("SX7",.T.) 
	    	For j:=1 To Len(aSX7Cpos[i])
				If FieldPos(aSX7Estr[j])>0
					FieldPut(FieldPos(aSX7Estr[j]),aSX7Cpos[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock("SX7")
	    
	    Endif
	
		IncProc(OemToAnsi(STR0047))	//"Atualizando Dicionário de Dados..."
	
	Next i      
	
	If lSX7
		cTexto += OemToAnsi(STR0051)+CHR(13)+CHR(10) //"Gatilhos atualizados com sucesso!"   
	Else
		cTexto += OemToAnsi(STR0052)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."	
	Endif  

Return (cTexto)    

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPSXFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada             ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                 ³±±
±±|          ³ cField      - campo a ser atualizado                       ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                     ³±±
±±|          ³ uTestValue  - valor de teste                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                        ³±±
±±³          ³ .F., caso contrário                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CMPSXField(cAlias, cIndexKey, cField, uNewValue, uTestValue)
Return CMPUpdField(cAlias, 1, cIndexKey, cField, uNewValue, uTestValue)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPUpdFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CMPUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue)

	Local aArea       := (cAlias)->(GetArea())
	Local lRet        := .F.
	Local nFieldPos   := 0
	Local aStruct     := {}
	Local nPosField   := 0
	Local uValueField := 0                
	
		dbSelectArea(cAlias)
		(cAlias)->(dbSetOrder(nOrder))
	
		// verifica se o registro existe no alias
		If !(cAlias)->(dbSeek(cIndexKey))
			RestArea(aArea)
			Return lRet	
		EndIf
		
		// verificar se o campo existe no alias
		nFieldPos := (cAlias)->(FieldPos(cField))
		
		If nFieldPos == 0
			RestArea(aArea)
			Return lRet
		EndIf
	
		// teste por valor
		If uTestValue == Nil
			// se o teste nao existe altera o valor
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()
			
			IF Alltrim(cField) == "X3_TAMANHO"  // Se Alterar o Tamanho do campo atualiza a estrutura da Tabela
				X31UpdTable(SX3->X3_ARQUIVO)
				If __GetX31Error()
					Alert(__GetX31Trace())
				Endif		
			Endif 
			
			RestArea(aArea)							
			lRet := .T.
		Else
	 
			uValueField := (cAlias)->(FieldGet(nFieldPos))
				
			aStruct := (cAlias)->(dbStruct())
			nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
			If nPosFIELD >0 
				
				// se for caracter deve retirar os brancos e maiusculas antes de comparar.
				If aStruct[nPosFIELD][2] == "C"
					uValueField := AllTrim(Upper(uValueField))
					uTestValue  := AllTrim(Upper(uTestValue))
				EndIf
			EndIf
				
			// se o teste existe, testa e altera o valor  		
			If uTestValue == uValueField
				RecLock(cAlias, .F.)
				(cAlias)->(FieldPut(nFieldPos, uNewValue))
				MsUnlock()
	
				RestArea(aArea)							
				lRet := .T.
			EndIf
		EndIf
		RestArea(aArea)
Return lRet

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fLogUpdate³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Grava as atualizacoes ja efetuadas							³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fLogUpdate													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fLogUpdate													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fLogUpdate( aList, nOption )

	Local lRet 		:= .T.
	
	Local cRdd		:= "DBFCDX"
	Local cTexto	:= ""
	Local cTxtAlias := "LOGRHUPD"
	
	Local nPos		:= 0
	Local nCont		:= 0
	Local nBytes	:= 0
	Local nTamArq	:= 0
	
	Local aFields	:= {}
	Local aAuxList	:= {}
	
	Begin Sequence
		
		If !( MsFile( cTxtAlias + GetDbExtension() , NIL , cRdd ) )
		
			AADD(aFields, { "MODULO"	,"C", Len(cModulo), 0 } )
			AADD(aFields, { "DATADIS"	,"D", 8 , 0 } )	
			AADD(aFields, { "ORDEM"		,"C", 4 , 0 } )	
			AADD(aFields, { "DESCRI"	,"C", 100 , 0 } )	
			AADD(aFields, { "DATAATU"	,"D", 8 , 0 } )
		
			If !( lRet := MsCreate( cTxtAlias , aFields , cRdd ) )
				Break				
			EndIf 
			
		EndIf
		
		If !( lRet := MsOpenDbf( .T. , cRdd , cTxtAlias , cTxtAlias , .T. , .F. , .F. , .F. ) )
			Break
		EndIf
		
		If !( lRet := ( Select( cTxtAlias ) > 0 ) )
			Break
		EndIf
		
		If ( nOption == 1 ) //Grava o Log
			(cTxtAlias)->(dbGoTop())
			If( (cTxtAlias)->(Eof()) )
				For nCont := 1 To Len(aList)
					If ( aList[ nCont, 01 ] )
						RecLock(cTxtAlias,.T.)
							(cTxtAlias)->(MODULO)	:= cModulo				//Modulo que foi efetuada a atualizacao
							(cTxtAlias)->(DATADIS)	:= aList[ nCont, 04 ]	//Data de disponibilizacao
							(cTxtAlias)->(ORDEM) 	:= aList[ nCont, 02 ]	//Atualizacao
							(cTxtAlias)->(DESCRI)	:= aList[ nCont, 03 ]	//Descricao
							(cTxtAlias)->(DATAATU)	:= dDataBase			//Data de Atualizacao
						(cTxtAlias)->(MsUnLock())
					EndIf
				Next
			Else
		        While (cTxtAlias)->( !Eof() )
					For nCont := 1 To Len(aList)
						If ( aList[ nCont, 01 ] )
							//Se o registro ja existe so muda a data de atualizacao
							If ( (cTxtAlias)->(MODULO) == cModulo .and. AllTrim((cTxtAlias)->(ORDEM)) == aList[ nCont, 02 ] )
								RecLock(cTxtAlias,.F.)
									(cTxtAlias)->(DATAATU)	:= dDataBase			//Data de Atualizacao
								(cTxtAlias)->(MsUnLock())
							Else
								RecLock(cTxtAlias,.T.)
									(cTxtAlias)->(MODULO)	:= cModulo				//Modulo que foi efetuada a atualizacao
									(cTxtAlias)->(DATADIS)	:= aList[ nCont, 04 ]	//Data de disponibilizacao
									(cTxtAlias)->(ORDEM) 	:= aList[ nCont, 02 ]	//Atualizacao
									(cTxtAlias)->(DESCRI)	:= aList[ nCont, 03 ]	//Descricao
									(cTxtAlias)->(DATAATU)	:= dDataBase			//Data de Atualizacao
								(cTxtAlias)->(MsUnLock())
							EndIf					
						EndIf
					Next
					(cTxtAlias)->(dbSkip())
				EndDo
			EndIf
				
		ElseIf ( nOption == 2 )
							
			While (cTxtAlias)->( !Eof() )
	            If ( (cTxtAlias)->(MODULO) == cModulo .and. ;
		            ( nPos := aScan( aList, { |x| x[2] == AllTrim((cTxtAlias)->(ORDEM)) } ) ) > 0 )
	            	 aList[ nPos, 05 ] := (cTxtAlias)->(DATAATU)
	            EndIf
	            (cTxtAlias)->(dbSkip())
			EndDo
		
		EndIf
		
		(cTxtAlias)->(dbCloseArea())
	
	End Sequence
	
Return (lRet)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fLoadCtry ³ Autor ³Igor Franzoi           ³ Data ³23/01/2009³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega a variavel cPais									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³fLoadCtry													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ fLoadCtry													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fLoadCtry( cPais )

	dbSelectArea("SM0")
	dbGoTop()
	
	RpcSetType(3) //3=Nao consome licenca de uso
	RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
	
	cPais := cPaisLoc
	
	RpcClearEnv()
	OpenSm0Excl()
	
Return (Nil)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSXB³ Autor ³ Equipe RH             ³ Data ³ 29/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSXB()

	Local i      := 0
	Local j      := 0          
	Local lSXB	 := .F.
	Local cTexto 	:= ''
	Local cAlias 	:= "SXB"
	Local cPergSxb  := Space(06)
	
	
	dbSelectArea("SXB")
	dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
	For i:= 1 To Len(aSXBCpos)
		If !Empty(aSXBCpos[i][1])
			cPergSxb := aSXBCpos[i,1] + Space(Len(XB_ALIAS) - Len(aSXBCpos[i,1]))
			
			If !dbSeek(cPergSxb+aSXBCpos[i,2]+aSXBCpos[i,3]+aSXBCpos[i,4])	
				RecLock("SXB",.T.)
			Else
		    	RecLock("SXB",.F.)
			Endif
		  	
			For j:=1 To Len(aSXBCpos[i])		
				If !Empty(FieldName(FieldPos(aSXBEstr[j])))
					FieldPut(FieldPos(aSXBEstr[j]),aSXBCpos[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			IncProc(OemToAnsi(STR0043))//"Atualizando Consultas Padroes..."	
			lSXB := .T.
		EndIf
	Next i
	        
	If lSXB
		cTexto += OemToAnsi(STR0046)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
	Else
		cTexto += OemToAnsi(STR0052)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."		
	EndIf  
	
Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CMPAtuSX9³ Autor ³ Equipe RH             ³ Data ³ 24/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX9                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX9()

	Local i      := 0
	Local j      := 0
	Local lSX9	 := .F.
	Local cAlias := ''
	Local cTexto := ''
	
	dbSelectArea("SX9")
	dbSetOrder(2)
	
	For i:= 1 To Len(aSX9Cpos)
		If !Empty(aSX9Cpos[i][2])
			If !dbSeek(aSX9Cpos[i,3]+aSX9Cpos[i,1])
				If !(aSX9Cpos[i,1]$cAlias)
					cAlias += aSX9Cpos[i,1]+" / "
				EndIf		
				lSX9	:= .T.
				RecLock("SX9",.T.)
			Else
				RecLock("SX9",.F.)
			EndIf	
				For j:=1 To Len(aSX9Cpos[i])
					If !Empty(FieldName(FieldPos(aSX9Estr[j])))
						FieldPut(FieldPos(aSX9Estr[j]),aSX9Cpos[i,j])
					EndIf
				Next j
				MsUnLock("SX9")
				dbCommit()
				GPIncProc(OemToAnsi(STR0013))	//"Atualização de Dicionários para Módulos de RH!"
		EndIf
	Next i
	
	If lSX9
		cTexto += OemToAnsi(STR0028)+ " " + cAlias + " " +CHR(13)+CHR(10)	//"Actualizado
	Else
		cTexto += OemToAnsi(STR0052)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."		
	EndIf

Return (cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSXA ³ Autor ³Equipe RH              ³ Data ³ 30/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function CMPAtuSXA() 

	Local i      := 0
	Local j      := 0   
	Local cAlias := ""
	Local cTexto := ''
	
	lSXA := .F.
	
	dbSelectArea("SXA")
	dbSetOrder(1)
	For i:= 1 To Len(aSXACpos)
		If !Empty(aSXACpos[i][1])
			If !dbSeek(aSXACpos[i,1]+aSXACpos[i,2])
				lSXA := .T.
				If !(aSXACpos[i,2]$cAlias)
					cAlias += aSXACpos[i,1]+"/"
				EndIf
				RecLock("SXA",.T.)
				For j:=1 To Len(aSXACpos[i])		
					If !Empty(FieldName(FieldPos(aSXAEstr[j])))
						FieldPut(FieldPos(aSXAEstr[j]),aSXACpos[i,j])
					EndIf
				Next j
		  
				dbCommit()        
				MsUnLock()
				IncProc(OemToAnsi(STR0036))//"Atualizando..."	
	
			EndIf 
		EndIf                  
	Next i
	
	If lSXA
		cTexto += OemToAnsi(STR0046)+cAlias+CHR(13)+CHR(10)	//"Tabelas atualizadas : "
	Else
		cTexto += OemToAnsi(STR0052)+CHR(13)+CHR(10)	//"A atualizacao solicitada já consta no Dicionário de Dados."		
	EndIf

Return(cTexto)
//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
             Se não for marcada nenhuma o vetor volta vazio

@author M.Camargo
@since 17/10/2016
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function EscEmpresa()
	
	//---------------------------------------------
	// Parâmetro  nTipo
	// 1 - Monta com Todas Empresas/Filiais
	// 2 - Monta só com Empresas
	// 3 - Monta só com Filiais de uma Empresa
	//
	// Parâmetro  aMarcadas
	// Vetor com Empresas/Filiais pré marcadas
	//
	// Parâmetro  cEmpSel
	// Empresa que será usada para montar seleção
	//---------------------------------------------
	Local   aRet      := {}
	Local   aSalvAmb  := GetArea()
	Local   aSalvSM0  := {}
	Local   aVetor    := {}
	Local   cMascEmp  := "??"
	Local   cVar      := ""
	Local   lChk      := .F.
	Local   lOk       := .F.
	Local   lTeveMarc := .F.
	Local   oNo       := LoadBitmap( GetResources(), "LBNO" )
	Local   oOk       := LoadBitmap( GetResources(), "LBOK" )
	Local   oDlg3, oChkMar, oLbx, oMascEmp, oSay
	Local   oButDMar, oButInv, oButMarc, oButOk, oButCanc
	
	Local   aMarcadas := {}
	
	
	dbSelectArea( "SM0" )
	aSalvSM0 := SM0->( GetArea() )
	dbSetOrder( 1 )
	dbGoTop()
	
	While !SM0->( EOF() )
	
		If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
			aAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL,SM0->(Recno()) } )
		EndIf
	
		dbSkip()
	End
	
	RestArea( aSalvSM0 )
	
	Define MSDialog  oDlg3 Title "" From 0, 0 To 280, 395 Pixel
	
	oDlg3:cToolTip := STR0068 // "Selección de Empresa/Filial"
	
	oDlg3:cTitle   := STR0069 // "Selecione la(s) Empresa(s) para Atualización"
	
	@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0070 Size 178, 095 Of oDlg3 Pixel // "Empresa"
	oLbx:SetArray(  aVetor )
	oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
	aVetor[oLbx:nAt, 2], ;
	aVetor[oLbx:nAt, 4]}}
	oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
	oLbx:cToolTip   :=  oDlg3:cTitle
	oLbx:lHScroll   := .F. // NoScroll
	
	@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0071 Message STR0072+ CRLF + STR0071 Size 40, 007 Pixel Of oDlg3;
	on Click MarcaTodos( lChk, @aVetor, oLbx )
	
	// Marca/Desmarca por mascara
	@ 113, 51 Say   oSay Prompt STR0070 Size  40, 08 Of oDlg3 Pixel
	@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
	Message STR0073  Of oDlg3
	oSay:cToolTip := oMascEmp:cToolTip
	
	@ 128, 10 Button oButInv    Prompt STR0074  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
	Message STR0075 Of oDlg3
	oButInv:SetCss( CSSBOTAO )
	@ 128, 50 Button oButMarc   Prompt STR0076   Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
	Message STR0077 + CRLF + STR0078    Of oDlg3
	oButMarc:SetCss( CSSBOTAO )
	@ 128, 80 Button oButDMar   Prompt STR0079 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
	Message STR0080 + CRLF + STR0078 Of oDlg3
	oButDMar:SetCss( CSSBOTAO )
	@ 112, 157  Button oButOk   Prompt STR0082  Size 32, 12 Pixel Action (  RetSelecao( @aRet, aVetor ), oDlg3:End()  ) ;
	Message STR0083 + CRLF + STR0084 Of oDlg3
	oButOk:SetCss( CSSBOTAO )
	@ 128, 157  Button oButCanc Prompt STR0085   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg3:End() ) ;
	Message STR0086 + CRLF + STR0087 Of oDlg3
	oButCanc:SetCss( CSSBOTAO )
	
	Activate MSDialog  oDlg3 Center
	
	RestArea( aSalvAmb )
	dbSelectArea( "SM0" )

Return  aRet



//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos
Função auxiliar para marcar/desmarcar todos os ítens do ListBox ativo

@param lMarca  Contéudo para marca .T./.F.
@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author M.Camargo
@since  17/10/2016
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} InvSelecao
Função auxiliar para inverter a seleção do ListBox ativo

@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author M.Camargo
@since  17/10/2016
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} RetSelecao
Função auxiliar que monta o retorno com as seleções

@param aRet    Array que terá o retorno das seleções (é alterado internamente)
@param aVetor  Vetor do ListBox

@author M. Camargo
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3],aVetor[nI][6], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaMas
Função para marcar/desmarcar usando máscaras

@param oLbx     Objeto do ListBox
@param aVetor   Vetor do ListBox
@param cMascEmp Campo com a máscara (???)
@param lMarDes  Marca a ser atribuída .T./.F.

@author M. Camargo
@since  17/10/2016
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
	Local cPos1 := SubStr( cMascEmp, 1, 1 )
	Local cPos2 := SubStr( cMascEmp, 2, 1 )
	Local nPos  := oLbx:nAt
	Local nZ    := 0
	
	For nZ := 1 To Len( aVetor )
		If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
			If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
				aVetor[nZ][1] := lMarDes
			EndIf
		EndIf
	Next
	
	oLbx:nAt := nPos
	oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} VerTodos
Função auxiliar para verificar se estão todos marcados ou não

@param aVetor   Vetor do ListBox
@param lChk     Marca do CheckBox do marca todos (referncia)
@param oChkMar  Objeto de CheckBox do marca todos

@author M. Camargo
@since  17/10/2016
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VerTodos( aVetor, lChk, oChkMar )
	Local lTTrue := .T.
	Local nI     := 0
	
	For nI := 1 To Len( aVetor )
		lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
	Next nI
	
	lChk := IIf( lTTrue, .T., .F. )
	oChkMar:Refresh()

Return NIL

