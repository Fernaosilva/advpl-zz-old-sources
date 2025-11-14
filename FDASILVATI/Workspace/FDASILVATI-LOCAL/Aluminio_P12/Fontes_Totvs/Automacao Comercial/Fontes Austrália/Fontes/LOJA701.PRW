#INCLUDE "LOJA701.CH"  		
#INCLUDE "PROTHEUS.CH"                             
#INCLUDE "TCBROWSE.CH"
#INCLUDE "AUTODEF.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE _PICTURE	16
#DEFINE  LOG_DIR	"\AUTOCOM\LJ7"+cEmpAnt+StrTran(Alltrim(cFilAnt)," ","")+"\"
#DEFINE _MOEDA		6  			//Posicao do campo Moeda no array aPgtos(Localizacoes)
#DEFINE _EMISSAO	7  			//Posicao do campo Data de emissao no array aPgtos(Localizacoes)
#DEFINE _FORMATEF	"CC;CD"     //Formas de pagamento que utilizam operação TEF para validação
#DEFINE _FORMAPGTO	3			//Posicao do campo Forma de Pgto no array aPgtos
#DEFINE TEF_NAOUTILIZA          "1"
#DEFINE TEF_SEMCLIENT_DEDICADO  "2"
#DEFINE TEF_COMCLIENT_DEDICADO  "3"
#DEFINE TEF_DISCADO             "4"
#DEFINE TEF_LOTE                "5"
#DEFINE X3_USADO_NAOUSADO 		"€€€€€€€€€€€€€€ "   
#DEFINE X3_NAOOBRIGAT 			" "
#DEFINE  X3_NAORESERV  			"şA"                                        
#DEFINE CRLF					CHR(10)+CHR(13)

Static __lFirstLJ7	:= .T.
Static nHdlLJ7		:= -1
Static nDescRad		:= 1													// Valor da opcao escolhida
Static lMvLjPdvPa   := FindFunction("LjxBGetPaf") .AND. LjxBGetPaf()[2]	// Indica se é pdv  
Static lPreVenda	:= SuperGetMV("MV_LJPRVEN",,.F.)						// Define se e pre-venda
Static aTitImp		:= {}        
Static oMoviVp		:= NIL													// Objeto de movimento de venda perdida
Static lR5			:= GetRpoRelease("R5") 									// Indica se o release e 11.5  
Static lAlterOrc    := .F.                    								// Controle da opcaoo de alteração de orcamento
Static aProdOrig    := {}                                                  	// Guarda os produtos alter se ser alterado
Static aProdAlter   := {}													// Armazena os produtos alterados
Static nRecnoFo		:= 0													//Recno do Controle de Formulario selecionado pelo usuario atraves da especie de documento fiscal
Static lUsaLstPre	:= SuperGetMV("MV_LJLSPRE",,.F.) .And. IIf(FindFunction("LjUpd78Ok"),LjUpd78Ok(),.F.) //Verifica se a funcionalidade Lista de Presente esta ativa e aplicada
Static lCtrAusR6	:= (GetRpoRelease ("R6") .AND. (cPaisLoc$"AUS"))				

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Loja701	 ³ Autor ³ Vendas Cliente       ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Venda Assistida                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Automacao Comercial										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LOJA701(  lAuto    ,   nOpc   ,   cCliente  ,   cLoja   ,;
				   aCopyDoc   )

Local aCores 		:= Lj7DefLeg()									// Funcao que retorna o Array com as condicoes para cores do Browse
Local cLock 		:= cUserName+cEstacao							// Variavel que recebe o nome e a estação do usuario
Local aArea			:= SE4->(GetArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³UTILIZADO NA VENDA ASSISTIDA CONCOMITANTE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aIcms       	:={}											// Array contendo informações do ICMS	                        
Local nTamA1_LOJ  	:= TamSX3("A1_LOJA")[1] 						// Tamanho do campo A1_LOJA
Local cExistCpo 	:= ""                   						// Variável utilizada para guardar uma string para gravação no arquivo SX3
Local lRet 			:= .T.											// Variavel que controla o retorno
Local lCenVenda		:= SuperGetMv("MV_LJCNVDA",,.F.)				// Indica se existe integracao com cenario de vendas
Local cTabPadrao    := ""											//parametro da tabela de preco padrao
Local oTimer        := NIL 											// Objeto que determina tempo de execucao de uma rotina 
Local cTitNumOrc    := ""                                           // Define Nome do campo LQ_NUMORC e L1_NUMORC
Local xRet                                                          // Variavel de retormo do ponto de entrada
Local cFiltro	    := NIL                                          // Filtro da mBrowse (personalizado)
Local lLJ7060       := FindFunction("U_LJ7060")                     // Verifica se existe o PE LJ7060

Private cCadastro 	:= STR0122 					//"Venda Assistida"
Private aRotina 	:=	MenuDef()          		//Array que retorna com lista de aRotina
Private oPbm														// Objeto PBM

DEFAULT lAuto 		:= .F. 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Forca DBSeek para prevenir falha a partir de Ponto de Entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AllTrim(SM0->M0_CODIGO + SM0->M0_CODFIL) <> AllTrim(cEmpAnt + cFilAnt)
	SM0->(DbSetOrder(1))   
	SM0->(DBSeek(cEmpAnt + cFilAnt))
Endif
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se nao tem midia cadastrada e for obrigatorio informar, mostra msg de alerta  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lR5 .AND. SuperGetMv("MV_LJRGMID",,0) == 2 .AND. FindFunction("LjxValMid") .AND. !LjxValMid() 
	MsgInfo(STR0203) //"O parametro MV_LJRGMID esta com o preenchimento obrigatorio porem nao existem midias cadastradas, favor regularizar."	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza nome do campo LQ_NUMORC e L1_NUMORC³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LjNfPafEcf(SM0->M0_CGC) 
	If lPreVenda               
		cTitNumOrc := STR0164 //Pre-Venda
	Else
		cTitNumOrc := STR0165 //DAV
	EndIf
	
	SX3->(dbSetOrder(2))
	If SX3->(dbSeek("L1_NUMORC"))
		RecLock("SX3",.F.)
		SX3->X3_TITULO := cTitNumOrc
		SX3->(MsUnlock())
	EndIf
	If SX3->(dbSeek("LQ_NUMORC"))
		RecLock("SX3",.F.)
		SX3->X3_TITULO := cTitNumOrc
		SX3->(MsUnlock())
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Identificar se o sistema foi aberto pelo Executavel do PAF-ECF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nModulo == 5
	cCadastro := STR0148 //"Venda Direta" 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                             
//³Tratamento para identificar se as versoes dos fontes estao³
//³compativeis                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj7VerifVer()                                                                                     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o parametro MV_CONDPAD esta preenchido e com  ³
//³um codigo valido                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SE4")
DbSetOrder(1)
If Empty(SuperGetMV("MV_CONDPAD")) .Or. !DbSeek(xFilial("SE4")+SuperGetMV("MV_CONDPAD"))
	cMsg := STR0188 + CRLF +;		// "O parâmetro MV_CONDPAD não está configurado corretamente."
			STR0189					// "Avise o administrador do sistema!"
	MsgInfo(cMsg)
	RestArea(aArea)
	Return (NIL)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o CNPJ cadastrado na impressora, eh o mesmo do SIGAMAT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFiscal .AND. !nModulo == 5
	If !LjEcfIFCNPJ()
		Return (NIL)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao do numero sequencial de documentos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFiscal .AND. !LjDocSeq()
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os campos foram criados corretamente L1->LQ / L2->LR ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CheckCampos("SL1", "SLQ")
CheckCampos("SL2", "SLR")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio de codificacao para acerto na base de dados SX3...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SX3" )
DbSetOrder( 2 )

If lFiscal .AND. cPaisLoc == "BRA"
	LjMsgRun(STR0075,,{|| aIcms := LjSetAliq(),CLR_HRED } ) // Aguarde, verificando a impressora fiscal...
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastra validacao para o campo LR_LOCALIZ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSeek( "LR_LOCALIZ" )
If Empty(Trim( SX3->X3_VALID ))
	Begin Transaction 

	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID With 'Lj7SaldoBF()'
	MsUnlock()
	
	End Transaction 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona a área para que seja criado o arquivo SLQ...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SLQ" )                                   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona a área para que seja criado o arquivo SLR...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SLR" )

DbSelectArea( "SL1" ) 
DbSetOrder(1)     // L1_FILIAL + L1_NUM
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Termino do acerto na base.                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz tratamento para que usuarios não fiscal utilizem a rotina sem ser bloqueados ³
//³por motivo de concorrencia de perifericos já que estes não alocam.               ³
//³Não permite que usuario fiscal tenha acesso a interface SIGAMDI.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SUBSTR(AllTrim(SLF-> LF_ACESSO), 3, 1)$ "SX"    // verifica se o usuario é fiscal
	If oApp:lMDI    								// verifica a propriedade do objeto verdadeiro se MDI
		MsgStop(STR0126) //"O acesso a rotina venda assistida na interface SIGAMDI não é permitido"
		lRet  := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a inicializacao das variaveis de controle do Loja, quando o LOJA701³
//³for acionado a partir do faturamento                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModulo == 5
	OpenLoja()
EndIf

If lLj7060
	xRet := U_LJ7060()
	If ValType(xRet) == "C"
	    cFiltro  := xRet
	EndIf
EndIf
If lRet
	If lAuto
		DbSelectArea('SL1')
		nPos := Ascan(aRotina,{|x| x[4]== nOpc})
		If ( nPos <> 0 )
			bBlock := &( "{ |a,b,c,d,e,f,g,h| " + aRotina[ nPos,2 ] + "(a,b,c,d,e,f,g,h) }" )
			Eval( bBlock, Alias(), (Alias())->(Recno()),nPos,Nil,cCliente,cLoja,Nil,aCopyDoc)
		EndIf
	Else
		If FindFunction("P_LJ7051")
			P_LJ7051( 2 , @aCores )
        EndIf

		If FindFunction("U_LJ7051")
			U_LJ7051( 2 , @aCores )
		EndIf   		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³LR5 = Seleciona Versão 11.5                             ³
		//³Modificada chamada do Objeto mBrowse.                   ³
		//³Versão 11.5 o parâmetro CFiltro é inserido na posição 23³
		//³Versão 11.0 o parâmetro CFiltro é inserido na posição 19³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If lR5 
			mBrowse( ,,,,"SL1",,,,,,aCores,,,,{ |x| Lj7Timer( @oTimer, x ) },,,.F.,,,,,cFiltro) 
        Else
			mBrowse( ,,,,"SL1",,,,,,aCores,,,,{ |x| Lj7Timer( @oTimer, x ) },,,.F.,cFiltro) 
	    EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("SL1")
dbSetOrder(1)
Set Filter to   

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |MenuDef	³ Autor ³ Vendas Cliente        ³ Data ³12/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de definição do aRotina                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRotina   retorna a array com lista de aRotina             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef() 

Local aRotina               // Array com as rotinas da mBrowse
Local aNRotina				// Retorno do PE para adicionar no aRotina
Local nX		:= 0

If LjNfPafEcf(SM0->M0_CGC) 
	If lMvLjPdvPa 
		aRotina:= {		{ STR0002, "AxPesqui" 	, 0 , 1 , , .F. },;	//"Pesquisar"
						{ STR0003, "LJ7Venda" 	, 0 , 2 , , .T. },;	//"Visualizacao"
						{ STR0004, "Lj7Venda" 	, 0 , 3 , , .T. },;	//"Atendimento"						
						{ STR0005, "Lj7Venda" 	, 0 , 4 , , .T. },;	//"Finaliza Venda"
						{ STR0169, "LJ7Import" 	, 0 , 3 , , .T. },;	//"Importacao"						
						{ STR0007, "Lj7Legenda"	, 0 , 8 , , .T. } }	//"Legenda"
						
	ElseIf SuperGetMV("MV_LJPRVEN",,.F.) 
		aRotina:= {		{ STR0002, "AxPesqui" 	, 0 , 1 , , .F. },;	//"Pesquisar"
						{ STR0003, "LJ7Venda" 	, 0 , 2 , , .T. },;	//"Visualização"
						{ STR0004, "Lj7Venda" 	, 0 , 3 , , .T. },;	//"Atendimento"
						{ STR0007, "Lj7Legenda"	, 0 , 8 , , .T. },;	//"Legenda"
                        { STR0211 ,"Lj7Venda"   , 0 , 5 , , .T. } }    //"Alteracao Orcamento"						
	Else
		aRotina:= {		{ STR0002, "AxPesqui" 	, 0 , 1 , , .F. },;	//"Pesquisar"
						{ STR0003, "LJ7Venda" 	, 0 , 2 , , .T. },;	//"Visualização"
						{ STR0004, "Lj7Venda" 	, 0 , 3 , , .T. },;	//"Atendimento"
						{ STR0190, "Lj7Venda" 	, 0 , 4 , , .T. },;	//"Alt. Orcamento"
						{ STR0165, "LJ7Orcam" 	, 0 , 4 , , .T. },;	//"DAV" 						
						{ STR0007, "Lj7Legenda"	, 0 , 8 , , .T. },;	//"Legenda"  
                        { STR0211 ,"Lj7Venda"   , 0 , 5 , , .T. } }    //"Alteracao Orcamento"						
	
	EndIf
Else 
	If SuperGetMV("MV_LJPRVEN",,.F.)
		aRotina:= {		{ STR0002, "AxPesqui" 	, 0 , 1 , , .F. },;	//"Pesquisar"
								{ STR0003, "LJ7Venda" 	, 0 , 2 , , .T. },;	//"Visualização"
								{ STR0004, "Lj7Venda" 	, 0 , 3 , , .T. },;	//"Atendimento"
								{ STR0005, "Lj7Venda" 	, 0 , 4 , , .T. },;	//"Finaliza Venda"
								{ STR0007, "Lj7Legenda"	, 0 , 8 , , .T. } }	//"Legenda"
	Else	
		aRotina:= {		{ STR0002, "AxPesqui" 	, 0 , 1 , , .F. },;	//"Pesquisar"
								{ STR0003, "LJ7Venda" 	, 0 , 2 , , .T. },;	//"Visualização"
								{ STR0004, "Lj7Venda" 	, 0 , 3 , , .T. },;	//"Atendimento"
								{ STR0005, "Lj7Venda" 	, 0 , 4 , , .T. },;	//"Finaliza Venda"
								{ STR0006, "LJ7Orcam" 	, 0 , 4 , , .T. },;	//"Orçamento"
								{ STR0007, "Lj7Legenda"	, 0 , 8 , , .T. },;	//"Legenda"
                                { STR0211 ,"Lj7Venda"   , 0 , 5 , , .T. } }    //"Alteracao Orcamento"
	EndIf								
EndIf
							
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PE para acrescentar mais opcoes no aRotina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("U_LJ7053()")
	aNRotina	:= 	U_LJ7053()
  	
  	If ValType(aNRotina) == "A"
  		For nX	:= 1 To Len(aNRotina)
			If Len(aNRotina[nX]) == 6	// somente adiciona se o tam for compativel	
				AAdd(aRotina , aNRotina[nX])
			EndIf	  			
		Next nX		  	
  	EndIf

EndIf
							
Return(ARotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7Venda   ³ Autor ³ Vendas Cliente       ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Venda Assistida                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Automacao Comercial										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7Venda(cAlias  , nReg  , nOpc      , aEnch	, ;
                  cCliente, cLoja , cFilContra, aCopyDoc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define objetos da tela de Venda Assistida, sao eles: 	 	 ³
//³  															 ³
//³ Objetos principais:											 ³
//³ Dialog, Enchoice, ListBox, Getdados, Panel 1, Panel 2		 ³
//³ O objeto Getdados esta declarado como Private - oGetVA       |
//³  															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                            	
Local oEncVA																			// Objeto
Local oTitulo																			// Objeto Titulo
Local oPanVA1																			// Objeto VA1
Local oPanVA2																			// Objeto VA2
Local oPanVA3																			// Objeto VA3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Area da tela para o Define da Dialog e Posicao dos objetos	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSize1 	:= MsAdvSize()															// Tamanho da tela
Local aPosObj1	:= {}																	// Area total de trabalho
Local aPosObj2	:= {}																	// Toolbar direita
Local aPosObj3	:= {}																	// Enchoice, Getdados, Panel
Local aPosObj4	:= {}																	// Panel que contem Pagamentos
Local aPosObj5	:= {}																	// Objetos dentro do painel de Totais

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define outras variaveis Local                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
Local aCpoEnc	:= {}																	// Campos que aparecerao na Enchoice (SL1)
Local aCpoGDa	:= {}																	// Campos que aparecerao na Getdados (SL2)
Local aCpoGDaDet:= {}																	// Campos que irao conter os detalhes dos produtos 
Local aMenu     := Array(4)																// Array com as opcoes de menu
Local aAlterGD	:= {}																	// Array com os campos alteraveis da GetDados
Local aBonus	:= {}																	// Lista de produtos bonificados (cenario de vendas)
Local nCount1	:= 0																	// Contador 1
Local nCount2	:= 0																	// Contador 2
Local nCount3	:= 0																	// Contador 3
Local bBloco 																			// Bloco de codigo a executar
Local cNumCaixa := xNumCaixa()															// Codigo do usuario ativo
Local nRegSL1 	:= SL1->(Recno())														// Registro do SL1 que será tratado no retorno para a MBrowse
Local lAltDados := .T.																	// Variavel que ira controlar a permissao para alterar as informarcoes da enchoice e getdados
Local nTent 	:= 0																	// Nr. de tentativas
Local cMay		:= ""																	// Guarda o cod. do orcamento a ser verificado
Local nSaveSx8 	:= GetSx8Len()															// Guarda a posicao salva do SX8
Local nX        := 0																	// Auxiliar nos comandos For...Next
Local aFuncUsu  := {}                              										// aFuncoes de usuario.
Local aAtalho   := {}                              										// Controle de atalhos da toolbar
Local aFuncTpl  := {}                              										// aFuncoes de Template.
Local lContAtend:= .T. 																	// Retorno do ponto de entrada LJ7032. Se FALSO retorna para a MBrowse e não permite continuar.
Local lCenVenda	:= SuperGetMv("MV_LJCNVDA",,.F.)										// Indica se existe integracao com cenario de vendas
Local lPrcBonus	:= .F.																	// Indica se o bonus foi processado
Local lR5       := GetRpoRelease("R5")    					                            // Indica se o release e 11.5

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas no calculo de fator                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lUsouFator	:= .F. 																// Indica se esta usando fator financeiro na venda
Local nFator		:= 0																// Indica qual eh o fator financeiro
Local cAdmFator		:= ""																// Indica a Adm. usada no fator financeiro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis com informacoes de parametrizacoes                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
Local cCliPad   := IIf( Valtype(cCliente) <> "C", SuperGetMV( "MV_CLIPAD" ), cCliente )	// Cliente
Local cLojPad   := IIf( Valtype(cLoja)  <> "C", SuperGetMV( "MV_LOJAPAD" ), cLoja )		// Loja
Local aCopyDev	:= Iif( Valtype(aCopyDoc) == "U", {}, aCopyDoc )						// Dados para troca
Local cVendPad  := SuperGetMV( "MV_VENDPAD" )                                          	// Variavel que recebe o conteudo do parametro MV_VANDPAD

//-- Controle de Log.
Local nHandle     := -1
Local cLjArq      := Space(8)
Local lLog1       := ( SubStr(LJGetProfile("LOGERRO"),1,1) == "S" )
Local aCloaCols   := {}
Local cImpressora := LjGetStation("IMPFISC")
local cPorta	  := LJGetStation("PORTIF")
Local aVetTemp    := {}                
Local lSair		  := .F.
Local aDocDev     := {}                 // Serie e numero do documento de entrada gerado pela rotina troca/devolucao

Local nPosProd 	  := 0
Local nPosTES 	  := 0
Local nPosQuant   := 0
Local nPosPRCTab  := 0
Local nPosValDesc := 0
Local nAtalho     := 5			// Controle das teclas de atalho da toolbar
Local lTefPendCS  := .F.		// Controla se existe TEF Pendente da CLISITEF
Local aTefBKPCS   := {}			// Guarda a transacao TEF Pendente da CLISITEF
Local cAlterCond  := ""			// Guarda a condicao de pagamento escolhida
Local nVlrAcrsFi  := 0 			// Variavel para calculo do juros sobre o valor financiado


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios ³
//³Paises:Chile/Colombia - F1CHI 		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCFolLocR5:= GetRpoRelease ("R5") .AND. ;
					SuperGetMv("MV_CTRLFOL",,.F.) .AND. ;
					cPaisLoc$"CHI|COL" .AND.;				
					!lFiscal

Local cSigEspFo	:= ""			//Especie de documento fiscal selecionado pelo usuario no inicio da venda.
Local cDocFo	:= ""			//Numero do documento fiscal informado pelo usuario no inicio da venda via controle de formularios.


Local bSalOrc   := {||	IIf((Lj701VRegD("SA1")) .AND. (Lj701VRegD("SA3")) .AND. (Lj701VRegD("SE4")),	;
						IIf(Lj7SetKeys() .AND. Lj7VldNCC( nOpc ), (Lj7AtuPgto(cAlterCond),IIf(LjVldF4(), IIf( lLog1, ( aCloaCols := aClone(aCols), LJGrLog(@nHandle, M->LQ_NUM, @cLJArq, cImpressora, cPorta) ), Nil ), Nil), ;
						Iif(LjVldF4(), Iif( nOpc <> 2, LJ7Gravacao(1, nOpc, nSaveSX8, @lSair, nHandle, aDocDev, lLJDTOrc, @lTefPendCS, @aTefBKPCS, NIL, NIL, nVlrAcrsFi), Nil ), Nil ), ; 
						Iif(LjVldF4(), Iif( lLog1, LJDelLog(	nHandle, aCloaCols, aCols, cLJArq, M->LQ_NUM, M->LQ_DESCONT, M->LQ_CLIENTE	, M->LQ_LOJA), Nil ), Nil ) , ;
						Iif(LjVldF4(), Iif( lSair, oDlgVA:End(), Nil ), Nil )), Nil ), Nil ) }

Local bSalVen   := {||	IIf((Lj701VRegD("SA1")) .AND. (Lj701VRegD("SA3")) .AND. (Lj701VRegD("SE4")),	;
						IIf(Lj7SetKeys(), (Lj7AtuPgto(cAlterCond), Iif( lLog1, ( aCloaCols := aClone(aCols), LJGrLog(@nHandle, M->LQ_NUM, @cLJArq, cImpressora, cPorta) ), Nil ), ;
						Iif( lCenVenda .AND. !lPrcBonus, LjMsgRun(STR0142,,{|| LJ7Bonus(nOpc,@lTefPendCS,@aTefBKPCS,@aBonus), lPrcBonus := .T. } ), Nil),; // Processando bonificação
						Iif( nOpc <> 2, LJ7Gravacao(2, nOpc, nSaveSX8, @lSair, nHandle, aDocDev, lLJDTOrc, @lTefPendCS, @aTefBKPCS, Nil, M->LQ_TPFRET, nVlrAcrsFi,cSigEspFo,cDocFo), Nil ), ;
						Iif( lLog1, LJDelLog(	nHandle, aCloaCols, aCols, cLJArq ,M->LQ_NUM, M->LQ_DESCONT, M->LQ_CLIENTE	,M->LQ_LOJA), Nil ), ;
						Iif( lCenVenda .AND. Len(aBonus)>0 , LjTelaBon(@aBonus), Nil ), ;
						Iif( lSair, oDlgVA:End(), Nil )), Nil ), Nil ) } 	  
						
Local bSalOrcAl := {||	Lj7AltOrc() .AND. oDlgVA:End()}  	 
									
Local bSair     := {||	IIf(Lj7SetKeys(), (Iif( lLog1, ( aCloaCols := aClone(aCols), LJGrLog(@nHandle, M->LQ_NUM, @cLJArq, cImpressora, cPorta) ), Nil ), ;
						Iif( lLog1, LJDelLog(	nHandle		, aCloaCols		, aCols			, cLJArq, ;
						M->LQ_NUM	, M->LQ_DESCONT	, M->LQ_CLIENTE	, M->LQ_LOJA), Nil ), ;
						MBrChgLoop(.F.), oDlgVA:End()), Nil )	}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa como Cupom Fiscal.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lVAssConc	 := LjVassConc(1)				//Indica se o cliente utiliza a Vda Assistida Concomitante

Local nTamL4_FORMAID  	:= 0
Local nTamL4_CHEQUEID	:= IIf(SL4->(FieldPos("L4_CHEQID"))>0,TamSx3("L4_CHEQID")[1],1)	// Tamanho do campo L4_CHEQID
Local nTamLQ_VEND		:= TamSx3("LQ_VEND")[1]    		// Tamanho do campo LQ_VEND
Local nTamLQ_NOMVEND	:= TamSx3("LQ_NOMVEND")[1] 		// Tamanho do campo LQ_NOMVEN
Local nTamLQ_CLIENTE	:= TamSx3("LQ_CLIENTE")[1] 		// Tamanho do campo LQ_CLIENT
Local nTamLQ_LOJA		:= TamSx3("LQ_LOJA")[1]   		// Tamanho do campo LQ_LOJA
Local nTamLQ_NOMCLI		:= TamSx3("LQ_NOMCLI")[1] 		// Tamanho do campo LQ_NOMCLI
Local nRetPis 			:= SuperGetMV("MV_VRETPIS")		// Valor minimo para dispensa de retencao de PIS.
Local nRetCof 			:= SuperGetMV("MV_VRETCOF")		// Valor minimo para dispensa de retencao de COFINS
Local nRetCsl 			:= SuperGetMV("MV_VRETCSL")		// Valor minimo para dispensa de retencao de CSLL
Local lIntegLoja 		:= SuperGetMV("MV_INTEEMS")		// Define se existe integracao do SIGALOJA com o sistema EMS
Local lTefMilha 		:= SuperGetMV("MV_TEFMILH")		// Ativa as transacöes de milhagens
Local cTpComiss			:= SuperGetMv("MV_LJTPCOM",,"1")//Tipo de calculo de comissao utilizado (1-Para toda a venda (padrao),2-Por item)
Local cLJDTORC			:= SuperGetMV("MV_LJDTORC")		// Verifica se a data do orcamento deve ser atualizada
Local lLJDTOrc			:= .T.							// Controle da atualizacao da data do pagamento
Local aLeg				:= LjAnalisaLeg(24)				// Verifica se o estado e Amazonas
Local nStorc			:= SL1->(FieldPos("L1_STORC")) 	// Vrifica se existe o campo "L1_STORC"
Local lPedRes			:= SL1->(FieldPos("L1_PEDRES")) > 0	//Verifica se existe o Campo "L1_PEDRES"
Local lPedVen			:= LjPedVen(.F.) .AND. SLR->(FieldPos("LR_CODCONT")) > 0 .AND. SLR->(FieldPos("LR_FDTENTR")) > 0		//Verifica se esta preparado para emissao de Ped. Venda
Local lTemGeraNOrc		:= .F.							//Se tem função especial para numero de orcamento
Local lValida           := .F.
Local lUsaTurno			:= lPedVen .AND. SLR->(FieldPos("LR_TURNO")) > 0 .AND. LJAnalisaLeg(47)[1]	//Verifica se esta preparado para utilzar a selecao de turnos de entrega
Local cMVCliPad			:= SuperGetMV("MV_CLIPAD") 				// Cliente padrao
Local cMvTmkLoj     	:= SuperGetMV("MV_TMKLOJ",,.F. ) 		// verIfica se ha integracao com o Callcenter
Local cMVLojPad			:= SuperGetMV("MV_LOJAPAD") 			// Loja padrao
Local nDocSai       	:= 1     								// Variavel para controle do documento emitido: 1=Cupom;2=Nota;3=Retorna a venda         
Local cX3Valid			:= 'ExistCpo("SA1", M->LQ_CLIENTE+PADR(M->LQ_LOJA,TamSX3("LQ_LOJA")[1])) .AND. Lj7ValCli()'	// Correcao temporaria para campo Valid dos campos LQ_CLIENTE e LQ_LOJA


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLjcFid	 		:= SuperGetMv("MV_LJCFID",,.F.) .AND. ;
							CrdxInt() .AND. lR5					//Indica se a recarga de cartao fidelidade esta ativa 
Local lSitTrib			:= SL2->(FieldPos("L2_SITTRIB")) > 0	// Verifica se existe o campo L2_SITTRIB					



DEFAULT cFilContra		:= ""                          
 
If nOpc == 7
	If !lR5
		MsgStop(STR0212) // Opção do menu disponivel somente para versao igual ou superior a 11.5
		Return(.F.)
	ElseIf Lj7ValidAt()
		lAlterOrc := .T. 
		nOpc      := 4	
	Else
		Return(.F.)
	EndIf	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade³
//³Limpar array de recarga de      ³
//³cartao fidelidade               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction( "LaFunhDelS")
	LaFunhDelS()
EndIf

If lMvLjPdvPa
	bSalOrc := {|| Alert(STR0149)} //"Nao e possivel gravar Orcamento no PDV"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa array dos produtos a fazer Solicitacao de compras 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
If lR5 .AND. FindFunction("LA590SetSC") .AND. AllTrim(Str(SuperGetMv("MV_LJGERSC",,1))) $ "2|3"        
	LA590SetSC()  
Endif

//Atribuindo valor falso a variavel static lFreteAlt do fonte LOJA701A.PRW
SetFretAlt(.F.)

If (LjNfPafEcf(SM0->M0_CGC) .AND. nOpc == 4) .OR. (Len(aLeg) >= 1 .AND. nOpc == 4) .OR. (cPaisLoc == "ARG" .AND. nOpc == 4)
	If LjNfPafEcf(SM0->M0_CGC) .OR. aLeg[1] .OR. (cPaisLoc == "ARG" .AND. nOpc == 4)
		If nStOrc > 0
			If UPPER(SL1->L1_STORC) == "C"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ "Orçamento cancelado. Não poderá ser impresso."  ### "Atenção"³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Alert(STR0118, STR0015)
				Return(.F.)
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ "Criar o campo L1_STORC, conforme boletim técnico do BOPS 117209" ### "Atenção"³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Alert(STR0117, STR0015)
			Return(.F.)
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define GetDados da tela de Venda Assistida, Os outros objetos³
//³ estao declarados como Local (Dialog, Enchoice, ListBox,      |
//| Panel 1, Panel 2)											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
Private oGetVA         
Private lpTPAbISS := ( SuperGetMV("MV_TPABISS",, "1") == "2" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for interface MDI redefine o tamanho da tela para evitar  ³
//³ o scroll horizontal e vertical                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
If SetMDIChild()
	aSize1[5] := aSize1[5] - 12
	aSize1[3] := aSize1[5] / 2
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define objetos que devem ser Private                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oDlgVA										// Contem a dialog principal
Private oPgtos										// Contem as parcelas de pagamento
Private oPgtosSint									// Contem as parcelas de pagamento sintetizadas
Private oDescCondPg									// Descricao da condicao de pagamento (qdo utilizada via SE4)
Private oCondPg										

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis Private para a rotina de reserva            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
Private cLojaLocal	:= ""							// Codigo (LJ_CODIGO) da loja local

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define outras variaveis Private                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
Private cTabPad 	:= SuperGetMV("MV_TABPAD")			// Tabela de preco padrao
Private aFontes		:= {}								// Array com os fontes a serem utilizados para exibicao da tela
Private aPosCpo		:= {}								// Contem posicao relativa dos campos do aCols
Private aPosCpoDet 	:= {}								// Contem posicao relativa dos campos do aColsDet (array de detalhes dos produtos)
Private aBotTB		:= {}								// Array com os botoes da toolbar
Private aTela[0][0],aGets[0]							// Variaveis para validacao da enchoice
Private	nMoedaCor	:= 1                                //Moeda da venda
Private lVisuSint	:= If(SL4->(FieldPos("L4_FORMAID"))>0,.T.,.F.) 	//Indica se a interface utilizará a forma de visualização sintetizada ou a antiga, evitando problemas com a metodologia anterior
Private aPgtos		:= { {Ctod(Space(8)),0,Space(2),{},NIL,NIL,NIL,If(lVisuSint,Space(nTamL4_FORMAID),Space(01)),Space(nTamL4_CHEQUEID),0} } // Array para o objeto oPgtos
Private aPgtosSint	:= { {Space(02),0,TransForm(0,PesqPict("SL4","L4_VALOR",,nMoedaCor)),If(lVisuSint,Space(nTamL4_FORMAID),Space(01)),Ctod(Space(8)),{},Space(nTamL4_CHEQUEID),0} } // Array para o objeto oPgtosSint
Private aAdmFinanc 	:= {}								// Array com as administradoras financeiras
Private nDecimais 	:= MsDecimais(nMoedaCor)			// Casas decimais que esta trabalhando o sistema
Private nTxMoeda    := 1                               // Taxa da moeda
Private cDescCondPg	:= Space(TamSX3("E4_DESCRI")[1])	// Descricao da condicao de pagamento (qdo utilizada via SE4)
Private bRefresh	:= {|| oGetVA:oBrowse:Refresh() }	// Bloco de codigo que sera chamado na funcao MafisRef (funcao fiscal)
Private aDesconto 	:= { 0, 0, 0 }						// Array para controle do desconto [1]-Tipo (1-Antes da cond.pg|2-Depois) [2]-%Desconto [3]-Vlr.Desconto
Private aAcrescimo	:= { 0, 0 }							// Array para controle do acrescimo [1]-Valor do acrescimo [2]-Percentual do acrescimo
Private nRotina 	:= nOpc 							// Variavel que indica qual a opcao selecionada no menu (aRotina) | 1-Pesquisar 2-Visualizar 3-Atendimento 4-Finaliza Venda
Private aColCustom  := {} 								// Coluna customizada no ListBox de Parcelas
Private lRecebe		:= .F.								// Variavel que indica que esta sendo efetuado recebimentos (LOJXREC)
Private lLayAway    := .F.                             // Indica se a venda corresponde a finalizacao de Lay-Away(POR|EUA)
Private aTitulo		:= {}									// Array com os titulos a serem recebidos (LOJXREC)
Private cOldTpFrete		:= ""							// Armazena o tipo de frete usado para gravar o orcamento


Private aPISCofCSL  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do array aTotais												³
//³ 															 			³
//³ Observacoes:		 													³
//³ 	1) Dimensao 4 x 4	 									 			³
//³ 	2) O tamanho maximo do titulo deve ser 15 caracteres	 			³
//³ 															 			³
//³ [Titulo]		[Valor]	[Objeto do valor]	[Picture]	[Objeto do SAY]	³
//³ [1] - Sub-total															³
//³ [2] - Desconto %													 	³
//³ [3] - Desconto $												 		³
//³ [4] - Total da venda											 		³
//³ [5] - Total das parcelas										 		³
//³ [6] - Troco             										 		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao esquecer de passar o parametro de Moeda corrente na PesqPict³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTotais	:= {{ STR0029	, 0, Nil, PesqPict("SL1", "L1_VLRTOT" ,,nMoedaCor), NIL},;  //"Sub-total + impostos"   
					 {STR0030	, 0, Nil, PesqPict("SL1", "L1_DESCNF" ,,nMoedaCor), NIL},;  //"Desconto %"
 					 {STR0031	, 0, Nil, PesqPict("SL1", "L1_DESCONT",,nMoedaCor), NIL},;  //"Desconto $"
 					 {STR0032	, 0, Nil, PesqPict("SL1", "L1_VLRTOT" ,,nMoedaCor), NIL},;  //"Total de Mercadorias"
 					 {STR0033	, 0, Nil, PesqPict("SL1", "L1_VLRTOT" ,,nMoedaCor), NIL},;  //"Total Parcelas"
 					 {STR0034	, 0, Nil, PesqPict("SL1", "L1_VLRTOT" ,,nMoedaCor), NIL}}   //"Troco"                       
 					 
Private aRodape := {{"",NIL}} 					 
Private bConsCredit := {|| (SA1->(DbSetOrder(1)),IIf(SA1->(DbSeek(xFilial("SA1")+M->LQ_CLIENTE+M->LQ_LOJA)),;
                           fConsWizard({	SA1->A1_NOME	, SA1->A1_PESSOA	, SA1->A1_NREDUZ	, SA1->A1_END,;
                           					SA1->A1_CEP		, SA1->A1_DDD		, SA1->A1_TEL		, SA1->A1_CGC,;
                           					SA1->A1_RG		, SA1->A1_DTNASC}),.T.))}
 					 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do array aFuncoes												³
//³ 																		³
//³ Tem como objetivo definir TODAS as funcoes que estao disponiveis para 	³
//³ a interface de venda													³
//³ 															 			³
//³ Observacoes:		 													³
//³ 	1) Dimensao n x 8	 									 			³
//³ 															 			³
//³ Conteudo das colunas										 			³
//³ 															 			³
//³ [1] - Titulo para o menu										 		³
//³ [2] - Titulo para botao	(tip)											³
//³ [3] - Resource															³
//³ [4] - Funcao a ser executada 										 	³
//³ [5] - Aparece na toolbar lateral ? (TRUE / FALSE)						³
//³ [6] - Habilitada ? (TRUE / FALSE)					 					³
//³ [7] - Grupo	(1 - Gravacao, 2 - Detalhes, 3 - Estoque, 4 - Outros)       ³
//³ [8] - Tecla de atalho                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ******************  I  M  P  O  R  T  A  N  T  E  ********************* ³
//³ A ordem dos itens do array aFuncoes nao pode ser alterados              ³
//³ Se for criada uma nova opcao, essa deverah ser criada por ultimo.       ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for lAlterOrc esta com a opção de alteracao de orc    ³
//³ entao a função de defpagto nao e chamada                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lAlterOrc
	Private aFuncoes := {	{STR0035, STR0036, "SALVAR",	bSalOrc																																, .T., .T., 1, {VK_F4,   "F4"} },;		// "Como orcamento" ### "Gravar como orcamento"
							{STR0037, STR0038, "PEDIDO",	bSalVen																																, .T., .F., 1, {VK_F5,   "F5"} },;		// "Como venda"### "Gravar como venda"
							{STR0039, STR0039, "FINAL",		bSair																																, .T., .T., 1, {VK_F6,   "F6"} },;		// "Sair" ### "Sair"
							{STR0040, STR0041, "PRECO",		{|| IIf(Lj7SetKeys(), Lj7DefPag(.F., @oPanVA3, aPosObj4, oEncVA, nOpc, @lTefPendCS, @aTefBKPCS, @cAlterCond, NIL, @nVlrAcrsFi), nil)}	, .T., .T., 2, {VK_F7,   "F7"} },;		// "Pagamento" ### "Definir pagamentos"
							{STR0042, STR0043, "BMPVISUAL",	{|| IIf(Lj7SetKeys(), Lj7DetItem(nOpc, @lTefPendCS, @aTefBKPCS), nil) } 															, .T., .T., 2, {VK_F8,   "F8"} },;		// "Item" ### "Detalhar item"
							{STR0044, STR0045, "CARGA",		{|| IIf(Lj7SetKeys(), LJ7Frete(nOpc), nil)	}																						, .T., .T., 2, {VK_F9,   "F9"} },;		// "Frete" ### "Detalhar frete"
							{STR0046, STR0047, "HISTORIC",	{|| IIf(Lj7SetKeys(), Lj7DetCli( M->LQ_CLIENTE ), nil) }																			, .F., .T., 2, {VK_F10, "F10"} },;		// "Cliente" ### "Detalhar cliente"
							{STR0048, STR0049, NIL,			{|| IIf(Lj7SetKeys() .AND. nOpc<>2,LJ7BtnRes( 1 ), nil) }																			, .F., .T., 3, {VK_F11, "F11"} },;		// "Efetuar reserva" ### "Reservar produto"
							{STR0050, STR0051, NIL,			{|| IIf(Lj7SetKeys() .AND. nOpc<>2,LJ7BtnRes( 2 ), nil) }																			, .F., .T., 3, {VK_F12, "F12"} },;		// "Consultar reserva" ### "Consultar reserva de produto"
							{STR0052, STR0053, NIL,			{|| IIf(Lj7SetKeys(), LJ7Estoque(), nil) }																							, .F., .T., 3, {1, "Ctrl+A"} },;		// "Consultar estoque" ### "Consultar estoque de produto"
							{STR0054, STR0054, "BUDGETY",	{|| IIf(Lj7SetKeys() .AND. nOpc<>2,Lj7VldDesc( oPanVA3 ), nil) }																	, .T., .T., 2, {2, "Ctrl+B"} },;		// "Desconto" ### "Desconto"
							{STR0055, STR0055, "PRECO",		{|| IIf(Lj7SetKeys() .AND. nOpc<>2,Lj7Tabela(), nil) }																				, .T., .T., 2, {3, "Ctrl+C"} },;		// "Tabela de Preços" ### "Tabela de Preços"
							{STR0072, STR0072, "SALARIOS",	{|| IIf(Lj7SetKeys() .AND. LJ7Recebe(nOpc, @oTitulo),;
				 											Lj7DefPag(.F., @oPanVA3	, aPosObj4, oEncVA, nOpc, @lTefPendCS, @aTefBKPCS, @cAlterCond, NIL, @nVlrAcrsFi), nil) }					, .T., .T., 4, {4, "Ctrl+D"} },;		// "Recebimentos" ### "Recebimentos"
							{STR0115, STR0115, "CHAVE2",	{|| IIf(Lj7SetKeys(), LJ7CONSEL( nOpc, SuperGetMV("MV_TEFGRT") ), nil) } 															, .T., .T., 4, {5, "Ctrl+E"}  }}		// "Consulta Eletronica" ### "Consulta Eletronica"
Else 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O fechamento da venda nao pode ser feito dentro da alteracao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aFuncoes := {	{STR0035, STR0036, "SALVAR",	bSalOrcAl																																, .T., .T., 1, {VK_F4,   "F4"} },;		// "Como orcamento" ### "Gravar como orcamento"
							{STR0037, STR0038, "PEDIDO",	{||}																																, .T., .F., 1, {VK_F5,   "F5"} },;		// "Como venda"### "Gravar como venda"
							{STR0039, STR0039, "FINAL",		bSair																																, .T., .T., 1, {VK_F6,   "F6"} },;		// "Sair" ### "Sair"
							{STR0040, STR0041, "PRECO",		{||}	, .T., .T., 2, {VK_F7,   "F7"} },;		// "Pagamento" ### "Definir pagamentos"												{STR0042, STR0043, "BMPVISUAL",	{|| IIf(Lj7SetKeys(), Lj7DetItem(nOpc, @lTefPendCS, @aTefBKPCS), nil) } 															, .T., .T., 2, {VK_F8,   "F8"} },;		// "Item" ### "Detalhar item"
							{STR0042, STR0043, "BMPVISUAL",	{|| IIf(Lj7SetKeys(), Lj7DetItem(nOpc, @lTefPendCS, @aTefBKPCS), nil) } 															, .T., .T., 2, {VK_F8,   "F8"} },;		// "Item" ### "Detalhar item"
							{STR0044, STR0045, "CARGA",		{|| IIf(Lj7SetKeys(), LJ7Frete(nOpc), nil)	}																						, .T., .T., 2, {VK_F9,   "F9"} },;		// "Frete" ### "Detalhar frete"
							{STR0046, STR0047, "HISTORIC",	{|| IIf(Lj7SetKeys(), Lj7DetCli( M->LQ_CLIENTE ), nil) }																			, .F., .T., 2, {VK_F10, "F10"} },;		// "Cliente" ### "Detalhar cliente"
							{STR0048, STR0049, NIL,			{|| IIf(Lj7SetKeys() .AND. nOpc<>2,LJ7BtnRes( 1 ), nil) }																			, .F., .T., 3, {VK_F11, "F11"} },;		// "Efetuar reserva" ### "Reservar produto"
							{STR0050, STR0051, NIL,			{|| IIf(Lj7SetKeys() .AND. nOpc<>2,LJ7BtnRes( 2 ), nil) }																			, .F., .T., 3, {VK_F12, "F12"} },;		// "Consultar reserva" ### "Consultar reserva de produto"
							{STR0052, STR0053, NIL,			{|| IIf(Lj7SetKeys(), LJ7Estoque(), nil) }																							, .F., .T., 3, {1, "Ctrl+A"} },;		// "Consultar estoque" ### "Consultar estoque de produto"
							{STR0054, STR0054, "BUDGETY",	{|| IIf(Lj7SetKeys() .AND. nOpc<>2,Lj7VldDesc( oPanVA3 ), nil) }																	, .T., .T., 2, {2, "Ctrl+B"} },;		// "Desconto" ### "Desconto"
							{STR0055, STR0055, "PRECO",		{|| IIf(Lj7SetKeys() .AND. nOpc<>2,Lj7Tabela(), nil) }																				, .T., .T., 2, {3, "Ctrl+C"} },;		// "Tabela de Preços" ### "Tabela de Preços"
							{STR0072, STR0072, "SALARIOS",	{|| IIf(Lj7SetKeys() .AND. LJ7Recebe(nOpc, @oTitulo),;
					 										NIL, nil) }	, .T., .T., 4, {4, "Ctrl+D"} },;		// "Recebimentos" ### "Recebimentos"
							{STR0115, STR0115, "CHAVE2",	{|| IIf(Lj7SetKeys(), LJ7CONSEL( nOpc, SuperGetMV("MV_TEFGRT") ), nil) } 															, .T., .T., 4, {5, "Ctrl+E"}  }}		// "Consulta Eletronica" ### "Consulta Eletronica"
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o processo de Lista de Presentes      ³
//³ esta aplicaso, caso sim, habilita o botao	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaLstPre
	nAtalho++
	aAtalho  := Lj7Atalho(nAtalho)
	AAdd(aFuncoes,  {STR0225,STR0226,STR0227,{|| IIF(Lj7SetKeys(),Lj7BtnLista(), nil) }, .F., .T., 4,aAtalho})   //// "Consulta Lista", "Consulta Lista de Presentes", "NOTE"
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Chile - F1CHI                           ³
//³Alteracao da PICTURE do campo L1_DESCNF, por ser o     ³
//³unico no array aTotais que trabalha com decimais, assim³
//³ignorando a variavel nMoedaCor.                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "CHI" .AND. GetRpoRelease("R5")
	aTotais[2][4]:= PesqPict("SL1", "L1_DESCNF")
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a moeda padrao a ser utilizada para a venda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA"
	nMoedaCor	:= SuperGetMV("MV_LJMDORC",,1)
	nTxMoeda	:= RecMoeda(dDataBase,nMoedaCor)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a pre-venda estiver configurada, nao deve permitir   ³
//³descontos na alteracao do orcamento e PAF-ECF           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LjNfPafEcf(SM0->M0_CGC) .AND. !nModulo == 5 
	If lFiscal .AND. nOpc == 4 .AND. LjMPreVend(SM0->M0_CGC)
		aFuncoes[11][4] := {||}
	EndIf

	If lMvLjPdvPa 
		aFuncoes[6][4] 		:= {||}
		aFuncoes[8][4] 		:= {||}		
		aFuncoes[14][4] 	:= {||}
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao deve mais permitir salvar como venda, caso nao seja ³
	//³um PDV conforme o projeto PAF-ECF SIGA OFF LINE         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	If !lMvLjPdvPa 
		aFuncoes[13][4] 	:= {||} 	//Nao permite efetuar recebimentos quando nao for PDV 
		aDel(aFuncoes,2)
		aSize(aFuncoes,Len(aFuncoes)-1)
	EndIf	      
EndIf

If SuperGetMv("MV_LJCATPR",.F.,.F.)
     
    //Funcionalidade para apenas TOP
	#IFDEF TOP                                    
		nAtalho++
		aAtalho  := Lj7Atalho(nAtalho)
		AAdd(aFuncoes, {STR0178, STR0178 , "SDUPROPR", {|| If(nOpc<>2, LjMsgRun(STR0177,,{|| Lj7ConProCat(1, aCpoGDa) } ), Nil) }, .T., .T., 4, aAtalho} ) //Aguarde. Consulta....##"Pesquisa Produtos na Categoria de Produtos" ##"Pesquisa Produtos na Categoria de Produtos"
		
		nAtalho++
		aAtalho  := Lj7Atalho(nAtalho)		                                                                              
		AAdd(aFuncoes, {STR0179, STR0179, "PMSRELA", {|| If(nOpc<>2, LjMsgRun(STR0177,,{|| Lj7ConProCat(2, aCpoGDa) } ), Nil) }, .T., .T., 4, aAtalho} ) //Aguarde. Consulta.... ##"Pesquisa Produtos Equivalentes" ##"Pesquisa Produtos Equivalentes"
	   	nAtalho++
		aAtalho  := Lj7Atalho(nAtalho)		                                                                              
		AAdd(aFuncoes, {STR0209, STR0209, "SDURECALL", {|| If(nOpc<>2, LjMsgRun(STR0177,,{|| Lj7SugVend(aCpoGDa) } ), Nil) }, .T., .T., 4, aAtalho} ) //Aguarde. Consulta.... ##"Sugestao de vendas"		
	#ENDIF
	
EndIf 

If HasTemplate("DRO")
	If SuperGetMv("MV_PLSATIV",.F.,.F.) .AND. SuperGetMv("MV_PLSDRO",.F.,.T.)
		DbSelectArea("BSP")
		BSP->(DbSetOrder(1))
		If SuperGetMv("MV_PLSLDR",.F.,"") == "" 
			Aviso(STR0136,STR0137,{"Ok"},2) //"INTEGRAÇÃO PLS"##"Para a Integração com PLS necessita criar o Parametro 'MV_PLSLDR' para informar o Tipo de Lançamento no Módulo Plano de Saúde"
			Return
		Else
			 If !BSP->(DbSeek(xFilial("BSP")+SuperGetMv("MV_PLSLDR",.F.)))
	 	   		Aviso(STR0136,STR0138,{"Ok"},2)//"INTEGRAÇÃO PLS"##"Para a Integração com PLS necessita criar um Tipo de Lançamento no Módulo Plano de Saúde de acordo com informado no parametro 'MV_PLSLDR'" 
	   		 	Return
	   		 Else 
	   		     If BSP->BSP_TIPSER <> "1"
	   		     	Aviso(STR0136,STR0139,{"Ok"},2)//"INTEGRAÇÃO PLS" ##"Para a Integração com PLS o Tipo de Lançamento no Módulo Plano de Saúde informado no parametro 'MV_PLSLDR' tem quer ser débito"
	   		 		Return
	   		     Endif
	   		 Endif
		Endif
	Endif
Endif 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soh define o tamanho do SX3 caso o campo exista³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisuSint                                       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tamanho do campo L4_FORMAID³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTamL4_FORMAID  	:= TamSX3("L4_FORMAID")[1] 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui a opcao "Fator Financeiro" no menu Outros            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAtalho++
aAtalho  := Lj7Atalho(nAtalho)
AAdd(aFuncoes, {STR0105, STR0105, NIL, {|| If(nOpc<>2, Lj7Fator(@oPanVA3,@lUsouFator,@nFator,@cAdmFator), Nil) }, .F., .T., 4, aAtalho} ) //"Financiamento" ## "Financiamento"


If !lMvLjPdvPa
    nAtalho++
    aAtalho  := Lj7Atalho(nAtalho)
	AADD( aFuncoes,	 {STR0112, STR0112, "reload",;
	{|| If(FUNNAME() == "LOJA701", Loja720(	M->LQ_CLIENTE, M->LQ_LOJA, .T., @aDocDev,;
												nOpc, oPanVA3:lVisibleControl ),.F.) }, .T., .T., 4, aAtalho })	//"Troca de Mercadorias" ### "Troca de Mercadorias"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui o botao Menu Fiscal apenas se a nova funcao existir no repositorio.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( LjNfPafEcf(SM0->M0_CGC) .AND. FindFunction("LjxMenFis") .AND. lMvLjPdvPa) .OR. cPaisLoc $ "COL|CHI"
	If !(cPaisLoc $ "COL|CHI")
	    nAtalho++
	    aAtalho  := Lj7Atalho(nAtalho)
		AADD( aFuncoes,	 {STR0163, STR0163, "historic",	{|| LjxMenFis(.T.)}, .T., .T., 4, aAtalho })	//"Menu Fiscal" ### "Menu Fiscal"
	Endif 

    nAtalho++
    aAtalho  := Lj7Atalho(nAtalho)
	AADD( aFuncoes,	 {STR0170, STR0170, "SIMULACAO",	{|| Fr271D050(1)}, .F., .T., 4, aAtalho })	 //"Sangria" ### "Sangria"
	
    nAtalho++
    aAtalho  := Lj7Atalho(nAtalho)
	AADD( aFuncoes,	 {STR0171, STR0171, "simulacao",	{|| Fr271D050(2)}, .F., .T., 4, aAtalho }) //"Suprimento" ### "Suprimento"

	If !(cPaisLoc $ "COL|CHI")
	    nAtalho++
	    aAtalho  := Lj7Atalho(nAtalho)
		AADD( aFuncoes,	 {STR0172, STR0172, "impressao",	{|| Loja160(), oDlgVA:End()}, .F., .T., 4, aAtalho }) //"Reducao Z" ### "Reducao Z"
		         
		nAtalho++
		aAtalho  := Lj7Atalho(nAtalho)
		AAdd(aFuncoes, {STR0173  ,  STR0173    , NIL,     {|| LJMsgRun(STR0174,,{|| Lj7CaUlCup(	)}) }, .F., .T., 4, aAtalho} ) //"Cancelamento" ## "Cancelamento"
	Endif 		
EndIf   
If cPaisLoc <> "BRA"
	nAtalho++
	aAtalho := Lj7Atalho(nAtalho)
	Aadd(aFuncoes,{STR0083,STR0083,"EDIT",{|| If(nOpc<>2,Lj7Moeda(),Nil)}, .T., .T.,2, aAtalho})  //"Moeda"###"Moeda"
	If (cPaisLoc $ "POR|EUA") .OR. (cPaisLoc $ "MEX|COL" .AND. lR5) .OR. lCtrAusR6
		nAtalho++
		aAtalho := Lj7Atalho(nAtalho)
		Aadd(aFuncoes,{STR0084,STR0084, "AUTOM",	{|| If(nOpc<>2,Lj7LayAway(aCpoGDaDet),Nil) }, .T., .T., 2, aAtalho})   // "Lay-Away"### "Lay-Away"
	EndIf
	aPgtos := { {Ctod(Space(8)),0,Space(3),{},NIL,nMoedaCor,Ctod(Space(8)),If(lVisuSint,Space(nTamL4_FORMAID),Space(01)),Space(nTamL4_CHEQUEID),0} }
EndIf
If CrdxInt()
	nAtalho++
	aAtalho := Lj7Atalho(nAtalho)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³"Cliente(CRD)","Selecionar cliente"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aFuncoes,{STR0098,STR0099,"POSCLI",{|| If(nOpc<>2,Lj7CliCRD(),Nil)}, .T., .T., 4, aAtalho} )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o array aCrdCliente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Lj7SetCRDClie(.T.)    
	
	nAtalho++
	aAtalho := Lj7Atalho(nAtalho)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³"Credito","Analisar credito"	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aFuncoes,{STR0096,STR0097,"SIMULACAO",{|| If(nOpc<>2,Lj7CRDAval(nOpc),Nil)}, .T., .T., 4, aAtalho} )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se houver integracao com cenario de vendas, exibe o botao³
//³para consulta de bonificacao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCenVenda 
	nAtalho++
	aAtalho := Lj7Atalho(nAtalho)
	AAdd(aFuncoes,{STR0144,STR0145,"BONUS",{||LjConBonus()},.T.,.T.,4,aAtalho}) //"Bônus"###"Exibe produtos bonificados para a venda atual"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao LJ7016 para Fidelizacao (CRDXFUNE)           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction( "LJ7016()" )
	aFunc :=LJ7016(nOpc)
	If ValType( aFunc ) == "A"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Todas as configuracoes de outros devem ir para a pasta "Outros"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len( aFunc )
			AAdd( aFuncoes, aFunc[nX] )
		Next nX
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui a opcao Turno            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaTurno
	nAtalho++
	aAtalho  := Lj7Atalho(nAtalho)																			
	AAdd(aFuncoes, {STR0180 , STR0180 , "CLOCK01", {|| If(nOpc<>2, Lj7Turno(), Nil) }, .T., .T., 4, aAtalho} ) //"Periodo de Entrega
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui a opcao midia no menu lateral				        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
If lR5 .AND. FindFunction("LjxGetMid") .AND. AllTrim(Str(SuperGetMv("MV_LJRGMID",,0))) $ "1|2"
	nAtalho++
	aAtalho  := Lj7Atalho(nAtalho)		                                                                              
	AAdd(aFuncoes, {STR0202, STR0202, "OBJETIVO", {|| M->LQ_MIDIA:= LjxGetMid(M->LQ_MIDIA)}, .T., .T., 4, aAtalho} ) // Midia		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada de Templates para customizacao da barra aFuncoes        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistTemplate( "LJ7016" )
	aFuncTpl := ExecTemplate( "LJ7016", .F., .F., {nOpc, nAtalho} )	
	
	If ValType( aFuncTpl ) == "A"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Todas as configuracoes de outros devem ir para a pasta "Outros"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len( aFuncTpl )
			AAdd( aFuncoes, aFuncTpl[nX] )
		Next nX
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclusao do parâmetro nOpc no ponto de entrada LJ7016³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "LJ7016" ) 
	aFuncUsu := ExecBlock( "LJ7016", .F., .F., {nOpc, nAtalho} )
	
	If ValType( aFuncUsu ) == "A"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Todas as configuracoes de outros devem ir para a pasta "Outros"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len( aFuncUsu )
			AAdd( aFuncoes, aFuncUsu[nX] )
		Next nX
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para validar o acesso a tela de atendimento da venda³
//³ Se retornar falso, volta para a MBrowse.                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "LJ7032" )
	lContAtend := ExecBlock( "LJ7032", .F., .F., { nOpc } )
	If ValType( lContAtend ) == "L" .AND. !lContAtend
		Return Nil
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Objetos aCols    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aHeader[0], aCols
Private aColsDet 	:= {}		// Variaveis que irao conter os detalhes dos produtos
Private aHeaderDet 	:= {} 		// Variaveis que irao conter os detalhes dos produtos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Objetos TEF      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nValorBase   := 0
Private nEntrada     := 0
Private aTefDados    := {}
Private aParcTef     := {}
Private aTefMult     := {}
Private cGaranch     := ""
Private aCartaoMH    := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas pela NCC ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aNCCItens  := {}
Private nNCCUsada  := 0
Private nNCCGerada := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas no SIGAPHOTO ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModulo == 72
	Private lGradProd := .F. 
	Private aBalcItens:= {}
EndIf

If LjNfPafEcf(SM0->M0_CGC) 
	If lFiscal
	 	If ! LjVldSerie()
			Return (.F.)
		EndIf
	EndIf
Else
 	If ! LjVldSerie()
		Return (.F.)
	EndIf
EndIf

If cPaisLoc <> "BRA"
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Variaveis utilizadas para Impostos Variaveis ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	Private nVlrImpDisc  := 0  //Total dos impostos discriminados
   	Private aImpsSL1  := {}
   	Private aImpsSL2  := {}
   	Private aTotImpsV := {}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	O array aDadosJur armazena os resultados do calculo dos juros ou desconto      ³
	//³	financeiro sendo que o mesmo eh valorizado na funcao Lj010RecVB, que se        ³
	//³	encontra no Loja010c.prw                                                       ³
	//³                                                                                ³
	//³	Descricao do Array                                                             ³
	//³	aDadosJur[1] => Total do acrescimo                                             ³
	//³	aDadosJur[2] => Valor Liquido da Venda                                         ³
	//³	aDadosJur[3] => Valor Base da Venda                                            ³
	//³	aDadosJur[4] => Valor total dos impostos                                       ³
	//³	aDadosJur[5] => Total de desconto                                              ³
	//³	aDadosJur[6] => Valor anterior do imposto                                      ³
	//³	aDadosJur[7] => Taxa de juros			                                       ³
	//³	aDadosJur[8] => Percentual de desconto                                         ³
	//³	aDadosJur[9] => Valor do desconto financeiro                                   ³
	//³	                                                                               ³
	//³	                                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	Private aDadosJur := {0,0,0,0,0,0,0,0,0}
   	Private aMoedas   := {}
  	Private aTroco    := {0,0,0,0,0}
    Private cSimbCheq := AllTrim(MVCHEQUE)
    Private oLBBaixa //Objeto utilizado na rotina de troco localizada...	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria os tipos de titulo, correspondentes as moedas, no arquivo SX5...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	For nX := 1	To MoedFin()
    	If(!(Empty(SuperGetMV("MV_MOEDA"+Ltrim(STR(nX))))))
			LjCriaSimb(nX)
      	EndIf
   	Next nX   
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o registro esta sendo utilizado                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo txt para semafaro, para não permitir finalizar  ³
	//³ dois orcamento ao mesmo tempo, nome do arquivo:              ³
	//³ FILIAL+ORCAMENTO.CAIXA                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Lj7XSL1('C')
		Return .F.
	EndIf 
	If !SoftLock(cAlias)
		Return .F.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica qual a opcao selecionada e valida se pode ou nao entrar na     ³
//³ rotina. Nao permitir acessar finalizacao de venda se jah existe um      ³
//³ documento fiscal atrelado ao orcamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 .AND. (!Empty(SL1->L1_DOC) .OR. !Empty(SL1->L1_DOCPED) .OR. (lPedRes .AND. !Empty(SL1->L1_PEDRES))) .AND. !lAlterOrc
	Aviso( STR0019, STR0071, {STR0028} )  // "Atenção" ### "Esse orçamento já foi finalizado." ### "Ok"
	Lj7XSL1('D')
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a data de validade do orcamento. Nao permite finalizar a venda ³
//³ se o orcamento jah estiver vencido                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 .AND. Empty(Trim( SL1->L1_FILRES+SL1->L1_ORCRES )) .AND. SL1->L1_DTLIM < dDatabase
	Help( "", 1, "DTVENCIDO" )
	Lj7XSL1('D')
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario eh um caixa para poder efetuar atendimentos       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !IsCaixaLoja( cNumCaixa ) .AND. (nOpc == 3 .OR. nOpc == 4)
	Aviso( STR0056, STR0057 + Alltrim(cUserName) + ;  //"Atenção" ### "O usuário "
	STR0058, {STR0028} )  //" não poder  fazer vendas. Utilize a opção Senhas/Caixas no Menu Miscelânea para incluir um Caixa. Caso já exista um cadastrado, re-entre no sistema com uma senha de Caixa." ### "Ok"
	Lj7XSL1('D')
	Return .F.
EndIf
               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario e fiscal e se o remote e LINUX ,pois o mesmo nao pode efetuar atendimentos  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (GetRemoteType() == REMOTE_LINUX .AND. lFiscal )
	Aviso( STR0056, STR0141 , {STR0028} )  //" Atencao## "Não é permitido efetuar o atendimento para o usuário fiscal no ambiente LINUX " ### "Ok"
	Lj7XSL1('D')
	Return (.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Verifica se M0_ESTCOB esta preenchido para a validacao referente a legislacao  |
//| de acordo com cada estado 													   | 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(SM0->M0_ESTCOB)
   //"Foi detectado que o campo referente ao estado de cobranca(M0_ESTCOB) nao esta configurado."
   //"Solicite ao Administrador para configurar o arquivo sigamat.emp."
   MsgStop(STR0113 + CRLF + STR0114)
   Lj7XSL1('D')
   Return .F.
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se utiliza impressao Concomitante, tem permissao para ³
//³impressao de NF e eh finalizacao da venda, verifica se³
//³o orcamento foi criado como CF ou NF.                 ³
//³DEFAULT: Impressao de Cupom Fiscal                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If (LjConcNota() .OR. !lFiscal ) .AND. nOpc == 4
	If SL1->(FieldPos("L1_IMPNF")) > 0
	    If LjNfAltDoc(SM0->M0_CGC)
			nDocSai := Aviso( STR0183 ,STR0184,{STR0185,STR0186,STR0187}) //"Documento Fiscal de Saida"##"Qual Documento Fiscal de Saida sera impresso na venda?"##"Cupom"##"Nota"##"Cancela"
			If nDocSai == 2  
				DbSelectArea("SA1")
				DbSetOrder(1)
				If DbSeek(xFilial("SA1") + SL1->L1_CLIENTE + SL1->L1_LOJA)
					LjNFFimVd(.T.,.F.,.T.)		//Altera para emissao de Nota Fiscal
				EndIf
			EndIf
		Else
			If SL1->L1_IMPNF
				DbSelectArea("SA1")
				DbSetOrder(1)
				If DbSeek(xFilial("SA1") + SL1->L1_CLIENTE + SL1->L1_LOJA)
					LjNFFimVd(.T.,.F.,.T.)		//Altera para emissao de Nota Fiscal
				EndIf
			EndIf
		EndIf	
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta o tamanho do array aBotTB (botoes da toolbar)                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aBotTB := Array( Len(aFuncoes) )
         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos do cabecalho 									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If SL1->(FieldPos("L1_NUMORC")) > 0 .AND. SL1->(FieldPos("L1_TPORC")) > 0 .AND. LjNfPafEcf(SM0->M0_CGC)
	aCpoEnc	:= { "LQ_NUM","LQ_NUMORC", "LQ_VEND", "LQ_NOMVEND", "LQ_CLIENTE", "LQ_LOJA", "LQ_NOMCLI", "LQ_DTLIM" }      	
Else
	aCpoEnc	:= { "LQ_NUM", "LQ_VEND", "LQ_NOMVEND", "LQ_CLIENTE", "LQ_LOJA", "LQ_NOMCLI", "LQ_DTLIM" }
EndIf

If cPaisLoc == "ARG"
	If SLR->( FieldPos( "LQ_PROVENT" ) ) > 0
		aAdd( aCpoEnc, "LQ_PROVENT" )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos dos itens 									 ³
//³ 															 ³
//³ LR_ITEM		-	01											 ³
//³ LR_PRODUTO	-	02											 ³
//³ LR_DESCRI	-	03											 ³
//³ LR_QUANT	-	04											 ³
//³	LR_VRUNIT	-	05											 ³
//³	LR_VLRITEM	-	06											 ³
//³	LR_UM		-	07											 ³
//³	LR_DESC 	-	08											 ³
//³	LR_VALDESC	-	09											 ³
//³	LR_ENTREGA	-	10	                            			 ³
//³	LR_VDMOST	-	11											 ³
//³	LR_VDOBS	-	12											 ³
//³ 															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lPedVen
	aCpoGDa		:= {	"LR_ITEM"	, "LR_PRODUTO", "LR_DESCRI"	, "LR_QUANT", ;
						"LR_VRUNIT"	, "LR_VLRITEM",	"LR_UM"		, "LR_DESC"	, ;
						"LR_VALDESC", "LR_ENTREGA",	"LR_CODCONT", "LR_FDTENTR"}	// Campos da Getdados
Else	
	aCpoGDa		:= {	"LR_ITEM"	, "LR_PRODUTO", "LR_DESCRI"	, "LR_QUANT", ;
						"LR_VRUNIT"	, "LR_VLRITEM",	"LR_UM"		, "LR_DESC"	, ;
						"LR_VALDESC", "LR_ENTREGA" }	// Campos da Getdados
EndIf
If GetRpoRelease("R5")
		AAdd(aCpoGDa,"LR_GARANT")			// Campos da Getdados
		AAdd(aCpoGDa,"LR_NSERIE")
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do arrays que contem os campos da getdados que     ³
//³ poderao ser alterados                                        ³
//³ aCpoGDaDet - Campos da getdados com os detalhes do produto   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPedVen
	aAlterGD 	:= { 	"LR_PRODUTO", "LR_DESCRI"	, "LR_QUANT"	, "LR_VRUNIT", ;
						"LR_UM"		, "LR_DESC"		, "LR_VALDESC"	, "LR_ENTREGA",;
						"LR_CODCONT", "LR_FDTENTR"}	// Campos que podem ser alterados na Getdados
Else
	aAlterGD 	:= { 	"LR_PRODUTO", "LR_DESCRI"	, "LR_QUANT"	, "LR_VRUNIT", ;
						"LR_UM"		, "LR_DESC"		, "LR_VALDESC"	, "LR_ENTREGA" }	// Campos que podem ser alterados na Getdados
EndIf

If cPaisLoc == "ARG"
	If SLR->( FieldPos( "LR_PROVENT" ) ) > 0
		aAdd( aCpoGDa, "LR_PROVENT" )
		aAdd( aAlterGD, "LR_PROVENT" )
	EndIf
EndIf

If SLR->(FieldPos("LR_VDMOST")) > 0
	AADD(aCpoGDa, "LR_VDMOST")
	AADD(aAlterGD, "LR_VDMOST")
EndIf

If SLR->(FieldPos("LR_VDOBS")) > 0
	AADD(aCpoGDa, "LR_VDOBS")
	AADD(aAlterGD, "LR_VDOBS")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for lAlterOrc esta com a opção de alteracao de orc    ³
//³ entao a função de defpagto nao e chamada                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAlterOrc
	aAlterGD 	:= { "LR_ENTREGA" } 
EndIf					
If FindFunction("Lj7HasDtEM") .AND. Lj7HasDtEM() .AND. lPedVen	
	aAdd( aCpoGda, "LR_FDTMONT" ) 
	aAdd( aAlterGD, "LR_FDTMONT" ) 		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a comissao for calculada por item, exibe o campo do vendedor no aCols³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj701X3Vnd(cTpComiss)
If cTpComiss == "2" .OR. cTpComiss == "3"
	AAdd(aCpoGDa,"LR_VEND")
	AAdd(aAlterGD,"LR_VEND")
EndIf

//Verifica se o Processo de Lista esta ativo
If lUsaLstPre
	//Verifica se os campos estao criados e se ja nao estao no array de apresentacao dos campos para incluir
	If SLR->( FieldPos("LR_CODLPRE") ) > 0 .AND. aScan( aCpoGDa, "LR_CODLPRE" ) == 0
		AAdd(aCpoGDa,"LR_CODLPRE")
	EndIf
	
	If SLR->( FieldPos("LR_ITLPRE") ) > 0 .AND. aScan( aCpoGDa, "LR_ITLPRE" ) == 0
		AAdd(aCpoGDa,"LR_ITLPRE")
	EndIf
	
	If SLR->( FieldPos("LR_ENTREGA") ) > 0 .AND. aScan( aCpoGDa, "LR_ENTREGA" ) == 0
		AAdd(aCpoGDa,"LR_ENTREGA")
		AAdd(aAlterGD,"LR_ENTREGA")
	EndIf

	If SLR->( FieldPos("LR_MSMLPRE") ) > 0 .AND. aScan( aCpoGDa, "LR_MSMLPRE" ) == 0	//Codigo da mensagem do Comprador
		AAdd(aCpoGDa,"LR_MSMLPRE")
		AAdd(aCpoGDa,"LR_MSGLPRE")
	EndIf

	If SLR->( FieldPos("LR_REMLPRE") ) > 0 .AND. aScan( aCpoGDa, "LR_REMLPRE" ) == 0	//Codigo da mensagem do Remetente
		AAdd(aCpoGDa,"LR_REMLPRE")
		AAdd(aCpoGDa,"LR_REVLPRE")
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos dos itens da aColsDet (aCols de detalhes dos   ³
//³ produtos                                                     ³
//³                                                              ³
//³ LR_ITEM		-	01											 ³
//³ LR_PRODUTO	-	02											 ³
//³ LR_TES   	-	03											 ³
//³ LR_CF		-	04											 ³
//³	LR_BASEICM	-	05											 ³
//³	LR_VALICM	-	06											 ³
//³	LR_VALIPI	-	07											 ³
//³	LR_VALISS 	-	08											 ³
//³	LR_TABELA	-	09											 ³
//³	LR_DESCPRO	-	10											 ³
//³	LR_PRCTAB	-	11											 ³
//³	LR_FRETE	-	12											 ³
//³	LR_SEGURO	-	13											 ³
//³	LR_DESPESA	-	14											 ³
//³	LR_RESERVA	-	15											 ³
//³	LR_LOJARES	-	16											 ³
//³	LR_ORCRES 	-	17											 ³
//³	LR_EMPRES 	-	18											 ³
//³	LR_FILRES   -	19											 ³
//³	LR_LOCAL    -	20											 ³
//³	LR_NSERIE   -	21											 ³
//³ LR_LOTECTL	-   22  										 ³
//³ LR_NLOTE    -   23											 ³
//³ LR_LOCALIZ  -   24											 ³
//³ LR_DTVALID  -   25	 									 	 ³
//³ LR_CODREG   -   26	 									 	 ³
//³ LR_VLDESRE  -   27	 									 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	aCpoGDaDet	:= {"LR_ITEM"	, "LR_PRODUTO"	, "LR_TES"		, "LR_CF"		, ;
					"LR_BASEICM", "LR_VALICM"	, "LR_VALIPI"	, "LR_VALISS"	, ;
					"LR_TABELA"	, "LR_DESCPRO"	, "LR_PRCTAB"	, "LR_VALFRE"	, ;
					"LR_SEGURO"	, "LR_DESPESA"	, "LR_RESERVA"	, "LR_LOJARES"	, ;
					"LR_ORCRES"	, "LR_EMPRES"	, "LR_FILRES"	, "LR_LOCAL"	, ;
					"LR_NSERIE"	, "LR_LOTECTL"	, "LR_NLOTE"	, "LR_LOCALIZ"	}  // Campos da Getdados com os detalhes do produto
Else
	aCpoGDaDet	:= {"LR_ITEM"	, "LR_PRODUTO"	, "LR_TES"		, "LR_CF"		, ;
					""			, ""			, ""			, ""			, ;
					"LR_TABELA"	, "LR_DESCPRO"	, "LR_PRCTAB"	, "LR_VALFRE"	, ;
					"LR_SEGURO"	, "LR_DESPESA"	, "LR_RESERVA"	, "LR_LOJARES"	, ;
					"LR_ORCRES"	, "LR_EMPRES"	, "LR_FILRES"	, "LR_LOCAL"	, ;
					"LR_NSERIE"	, "LR_LOTECTL"	, "LR_NLOTE"	, "LR_LOCALIZ" }  // Campos da Getdados com os detalhes do produto					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona ao array aCpoGda os campos referentes aos impostos...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SLR")
	While !Eof() .AND. SX3->X3_ARQUIVO == "SLR"
		If (X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL)  .AND.;
		   ("LR_BASIMP"$AllTrim(X3_CAMPO) .OR. "LR_VALIMP"$AllTrim(X3_CAMPO))
			AAdd(aCpoGDaDet,Trim(X3_CAMPO))
		EndIf
		DbSkip()
	End
    If cPaisLoc $ "POR|EUA" .OR. (cPaisLoc$"MEX|COL" .AND. lR5) .OR. lCtrAusR6
       AAdd(aCpoGDaDet,"LR_NUMLAY")
       AAdd(aCpoGDaDet,"LR_ITEMLAY")
    EndIf
EndIf 

If SLR->( FieldPos( "LR_VALEPRE" ) ) > 0
	aAdd( aCpoGDaDet, "LR_VALEPRE" )
EndIf
If SLR->( FieldPos( "LR_DTVALID" ) ) > 0
	aAdd( aCpoGDaDet, "LR_DTVALID" )
EndIf

If SLR->( FieldPos( "LR_CODREG" ) ) > 0
	aAdd( aCpoGDaDet, "LR_CODREG" )
EndIf  

If SLR->( FieldPos( "LR_VLDESRE" ) ) > 0
	aAdd( aCpoGDaDet, "LR_VLDESRE" )
EndIf

If lUsaTurno
	aAdd( aCpoGDaDet, "LR_TURNO" )
EndIf
  
If lSitTrib
	aAdd( aCpoGDaDet, "LR_SITTRIB" )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SIGAPHOTO - nModulo 72³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModulo == 72 
	If SLR->( FieldPos( "LR_ENVELO" ) ) > 0   
		aAdd( aCpoGDaDet, "LR_ENVELO" )
	EndIf
	
	If SLR->( FieldPos( "LR_KIT" ) ) > 0
		aAdd( aCpoGDaDet, "LR_KIT" )
	EndIf
		
	If SLR->( FieldPos( "LR_BRINDE" ) ) > 0
		aAdd( aCpoGDaDet, "LR_BRINDE" )
	EndIf
	
	If SLR->( FieldPos( "LR_CLIENV" ) ) > 0
		aAdd( aCpoGDaDet, "LR_CLIENV" )
	EndIf
	
	If SLR->( FieldPos( "LR_LOJENV" ) ) > 0
		aAdd( aCpoGDaDet, "LR_LOJENV" )
	EndIf 

	If SLR->( FieldPos( "LR_PA2ITEM" ) ) > 0
		aAdd( aCpoGDaDet, "LR_PA2ITEM" )
	EndIf 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿  
//³ Verifica se usa reserva sem estoque. Se usar     ³
//³ Grava numero da solicitacao de compra no item    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
If lR5 .AND. AllTrim(Str(SuperGetMv("MV_LJGERSC",,1))) $ "2|3" 
	If SLR->( FieldPos( "LR_SOLCOM" ) ) > 0
		aAdd( aCpoGDaDet, "LR_SOLCOM" )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿  
//³ Grava Qtde dias da validade da garantia do produto   ³   
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
If lR5 .AND. SLR->( FieldPos( "LR_VLGAPRO" ) ) > 0
	aAdd( aCpoGDaDet, "LR_VLGAPRO" )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade                                   ³
//³Caso a funcionalidade de recarga de cartao fidelidade estiver ativa³
//³serao acrescentadas as colunas que armazenarao os dados            ³
//³da recarga informados na tela de inclusao de saldo (LOJXFUNH)      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLjcFid
	If SLR->( FieldPos( "LR_NUMCFID" ) ) > 0   
		aAdd( aCpoGDaDet, "LR_NUMCFID" )
	EndIf
	
	If SLR->( FieldPos( "LR_DTSDFID" ) ) > 0   
		aAdd( aCpoGDaDet, "LR_DTSDFID" )
	EndIf
	
	If SLR->( FieldPos( "LR_VLRCFID" ) ) > 0   
		aAdd( aCpoGDaDet, "LR_VLRCFID" )
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Reinicia controles das regras de desconto para a venda assistida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjDescRst()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se é inclusão ou alteracao para fazer o tratamento  ³
//³ para os campos da enchoice. ( Le os campos do SL1 e armazena ³
//³ nas variaveis de memoria do SLQ )                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3

	RegToMemory( "SLQ", .T. )
	RegToMemory( "SLR", .T. ) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o SXE e o SXF estejam corrompidos cNumOrc estava se repetindo.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If FindFunction("LjTemGeraNOrc")
    	lTemGeraNOrc := LjTemGeraNOrc()	
    Else
    	lTemGeraNOrc := .F.
    EndIf
    
	If LjNfPafEcf(SM0->M0_CGC) 
		lValida := IIF(!lTemGeraNOrc, .T., .F.)
	Else
		lValida := IIF(!LjAnalisaLeg(37)[1] .OR. !lTemGeraNOrc, .T., .F.)
	EndIf
	
	If lValida
	cMay := Alltrim(xFilial("SL1"))+M->LQ_NUM
	FreeUsedCode()
	SL1->(DbSetOrder(1))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se dois orcamentos iniciam ao mesmo tempo a MayIUseCode impede que ambos utilizem o mesmo numero.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTent := 0
	While SL1->(DbSeek(xFilial("SL1")+M->LQ_NUM)) .OR. !MayIUseCode(cMay)
		If ++nTent > 20
			Final(STR0059)  //"Impossivel gerar numero sequencial de orcamento correto. Informe ao administrador do sistema."
		EndIf
		While (GetSX8Len() > nSaveSx8)
			ConfirmSx8()
		End
		M->LQ_NUM    := CriaVar("LQ_NUM")
		FreeUsedCode()
		cMay := Alltrim(xFilial("SL1"))+M->LQ_NUM
	End
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenche os dados da Enchoice com informacoes padrão mas      ³
	//³prioriza a  dados da Enchoice com informacoes padrão          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->LQ_VEND    := PadR(If(Empty(M->LQ_VEND),cVendPad,M->LQ_VEND),nTamLQ_VEND," ")
	M->LQ_NOMVEND := PadR(If(Empty(M->LQ_NOMVEND),Posicione( "SA3",1,xFilial("SA3")+cVendPad,"SA3->A3_NOME" ),M->LQ_NOMVEND),nTamLQ_NOMVEND," ")
	M->LQ_CLIENTE := PadR(If(Empty(M->LQ_CLIENTE),cCliPad,M->LQ_CLIENTE),nTamLQ_CLIENTE," ")
	M->LQ_LOJA    := PadR(If(Empty(M->LQ_LOJA),cLojPad,M->LQ_LOJA),nTamLQ_LOJA," ")
	M->LQ_NOMCLI  := PadR(If(Empty(M->LQ_NOMCLI),Posicione( "SA1",1,xFilial("SA1")+cCliPad+cLojPad,"SA1->A1_NOME" ),M->LQ_NOMCLI),nTamLQ_NOMCLI," ")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Forca a correcao do Valid temporariamente, evitando UPD.³
	//³ Alterado para utilizar o TamSX3 para a qtde. de casas do³
	//³ LQ_CLIENTE e LQ_LOJA									³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("LQ_CLIENTE")) 
		If SX3->X3_VALID <> cX3Valid
			RecLock("SX3", .F.)
			REPLACE SX3->X3_VALID	WITH cX3Valid
			SX3->(MsUnlock())
		EndIf
	EndIf
	If SX3->(DbSeek("LQ_LOJA"))
		If SX3->X3_VALID <> cX3Valid
			RecLock("SX3", .F.)
			REPLACE SX3->X3_VALID	WITH cX3Valid
			SX3->(MsUnlock())
		EndIf
	EndIf
Else
	RegToMemory( "SLQ", .F., .F. )
	RegToMemory( "SLR", .F., .F. )
	
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SLQ")
	While !Eof() .AND. SX3->X3_ARQUIVO == "SLQ"
		If X3Uso(SX3->X3_USADO)
			cVar := "M->" + Alltrim(SX3->X3_CAMPO)
			If SX3->X3_CONTEXT == "V"
				bBloco := { || &(cVar) := Criavar(SX3->X3_CAMPO) }
			Else
				bBloco := &("{ || &(cVar) := SL1->(FieldGet(FieldPos('L1_"+Alltrim(Substr(SX3->X3_CAMPO,4,Len(SX3->X3_CAMPO)))+"'))) }")
			EndIf
			Eval( bBloco )
		EndIf
		SX3->(DbSkip())
	End
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimento as variaveis de impostos para o caso de finalizacao da venda³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SL1->( FieldPos("L1_VALPIS")) > 0 .AND. ;
       SL1->( FieldPos("L1_VALCOFI")) > 0 .AND. ;
       SL1->( FieldPos("L1_VALCSLL")) > 0

		LJPCCIni(SL1->L1_CLIENTE, SL1->L1_LOJA, SL1->L1_EMISSAO)

		If SL1->L1_VALPIS > nRetPis
			LJPCCAlt("SL", { SL1->L1_VLRTOT, SL1->L1_VALPIS })
		EndIf
		
		If SL1->L1_VALCOFI > nRetCof
			LJPCCAlt("SL", { ,, SL1->L1_VALCOFI })		
		EndIf
		
		If SL1->L1_VALCSLL > nRetCsl
			LJPCCAlt("SL", { ,,, SL1->L1_VALCSLL })
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define campos da Getdados. Se for alteracao eh responsavel   ³
//³ por carrecar os dados do orcamento e dados de pagamento.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj7MontaGD(  "SLR"      ,@aCpoGDa    ,nOpc      ,aCpoGDaDet    ,;
             @aAlterGD	,cFilContra  )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios                        ³
//³Apresentar a tela "Dados do Formulario" para que o usuario 	 ³
//³informe os dados do formulario que sera utilizado na venda 	 ³
//³Paises: Chile/Colombia - F1CHI								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpc==3 .OR. nOpc==4).AND. lCFolLocR5
	If !LjxEspxFo(@cSigEspFo,@cDocFo,NIL,@nRecnoFo)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se realizou uma troca, verifica se deseja estornar a operacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If Len(aCopyDev) > 0 .AND. nOpc <> 2 .AND. aCopyDev[5] == 1 			
		   If MsgYesNo(STR0230)// "Confirma o cancelamento da operação de troca/devolução ?"
		      Lj720EstTroc(aCopyDev)	      
		      Return (.F.)		   
		   EndIf		   		   
		EndIf	
		
		If !(Len(aCopyDev) > 0) .AND. !(nOpc <> 2) .AND. !(aCopyDev[5] == 1 )	
			Return Nil
		EndIf
	EndIf
EndIf 
                      
If nOpc == 3

	If MaFisFound("NF")
		MaFisEnd()
	EndIf

	aVetTemp := LjRecLog(M->LQ_NUM)

	M->LQ_NOMVEND := PadR(Posicione( "SA3",1,xFilial("SA3")+M->LQ_VEND,"SA3->A3_NOME" ),nTamLQ_NOMVEND," ")
	M->LQ_NOMCLI  := PadR(Posicione( "SA1",1,xFilial("SA1")+M->LQ_CLIENTE+M->LQ_LOJA,"SA1->A1_NOME" ),nTamLQ_NOMCLI," ")

	If Len(aVetTemp) == 2
	
		aCols    := aClone(aVetTemp[01])
		aColsDet := aClone(aVetTemp[02])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a parte fiscal dos produtos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosProd    := aScan(aHeader, { |x| AllTrim(x[02]) == "LR_PRODUTO" })
		nPosTES     := aScan(aHeaderDet, { |x| AllTrim(x[02]) == "LR_TES" })
		nPosQuant   := aScan(aHeader, { |x| AllTrim(x[02]) == "LR_QUANT" })
		nPosPRCTab  := aScan(aHeaderDet, { |x| AllTrim(x[02]) == "LR_PRCTAB" })
		nPosValDesc := aScan(aHeader, { |x| AllTrim(x[02]) == "LR_VALDESC" })

		MaFisIni( M->LQ_CLIENTE , M->LQ_LOJA , "C"  , "S"  ,;
		          NIL           , NIL         , NIL  , .F. ,;
		          "SB1"         , "LOJA701"   )
		
		For nX := 1 To Len(aCols)
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Adiciona as variaveis nas funcoes fiscais                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisAdd( aCols[nX,nPosProd]     ,;                // Produto
			          aColsDet[nX,nPosTES]   ,;                // TES
			          aCols[nX,nPosQuant]    ,;                // Quantidade
			          aColsDet[nX,nPosPRCTab],;                // Preco unitario
			          aCols[nX,nPosValDesc]  ,;                // Valor do desconto
			          ""                     ,;                // Numero da NF original 
			          ""                     ,;                // Serie da NF original
			          0                      ,;                // Recno da NF original
			          0                      ,;                // Valor do frete do item
			          0                      ,;                // Valor da despesa do item
			          0                      ,;                // Valor do seguro do item
			          0                      ,;                // Valor do frete autonomo
			          ( aColsDet[nX,nPosPRCTab] * aCols[nX,nPosQuant] ),;  // Valor da mercadoria 
			          0 )                                      // Valor da embalagem

			If ! aCols[nX,Len(aCols[nX])]
				Lj7T_SubTotal( 2, ( Lj7T_SubTotal(2) + MaFisRet(nX, "IT_TOTAL") ))
			EndIf
		Next nX
		Lj7T_Total( 2, Lj7T_SubTotal(2))
	EndIf	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define posicao dos objetos									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj7RetPos( aSize1    , @aPosObj1 , @aPosObj2 , @aPosObj3 , ;
           @aPosObj4 , @aPosObj5 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identifica o cliente caso utiliza TEF e cartoes CCS          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaTef .AND. lIntegLoja .AND. lTefMilha
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³aRet[1] ->Retorna o tipo do cartao³
	//³1 - Magnetico                     ³
	//³2 - Não Magnético                 ³
	//³3- CPF                            ³
	//³4- Abandona                       ³
	//³aRet[2] -> O dado sendo:          ³
	//³1,2 -> Numero do cartão           ³
	//³3 -> numero do cpf                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ "C" - Pesquisa o CPF no CCS e retorna o numero do cartao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCartaoMH:=L010TCart('C')
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega fontes												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjFontes()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta as variaveis de numero de contrato na finalizacao da venda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CrdxInt() .AND. nOpc == 4
   Lj7SetContra()
EndIf                                     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe cupom aberto e tenta cancelar se não conseguir³
//³o caixa não poderá trabalhar com a impressora para o caso da     ³
//³venda ser concomitante                                           ³
//³Nao faz o cancelamento do cupom quando for finalizacao da venda. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVAssConc .AND. nOpc == 3
	Lj7Canc(.F.)						//.T. - Pergunta antes .F. - Não pergunta se deseja cancelar

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se foram recuperados itens de um orcamento anterior, ³
	//³estes devem ser registrados novamente no ECF.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aVetTemp) == 2
		For nX := 1 to Len(aCols)
			N := nX
			LJ7ImpItCC( N )
		Next nX
	EndIf
EndIf                 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se utiliza troca de serie automatica quando o COO for reinicializado.³
//³Emite aviso para rodar a rotina de reserva de series.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc ==3 .OR. nOpc ==4
	LJNSrDisp()
	Lj720SetTroca(.F.)                // Seta(inicializa) a variavel estatica lTroca = .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a data do orcamento esta diferente da data atual e analisa se  ³
//³ esta deve ser atualizada, de acordo com o parametro MV_LJDTORC, onde:      ³
//³ "N" - Nunca Ajusta as datas, ou seja, sempre a que foi gravada             ³
//³ "S" - Sempre Ajusta as datas, ou seja, Atualiza a data baseado no dia atual³
//³ "P" - Pergunta, ou seja, fara uma pergunta se deseja ajustar as datas      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 .AND. dDataBase > M->LQ_EMISSAO

	lLJDTOrc := (cLJDTORC == "S")
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pergunta ao usuario quando o parametro for igual a 'P'³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cLJDTORC == "P"
		lLJDTORC := MsgYesNo( STR0111 ) //"Deseja ajustar as datas das parcelas do orcamento, com base na data de hoje?"
	EndIf

	If lLJDTOrc
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ajusta data das parcelas ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len(aPgtos)		
			aPgtos[nX][1] := DataValida( aPgtos[nX][1] + (dDatabase - M->LQ_EMISSAO) )
		Next nX
		    
		M->LQ_EMISSAO := dDataBase
		     
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para a finalizacao da venda, a aTotImps esta zerada³
//³sendo que o correto eh estar preenchida            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 .AND. cPaisLoc <> "BRA"
	If Len(aTotImpsV) == 0
		For nX := 1 To Len(aColsDet)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se esta deletado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !aColsDet[nX][Len(aColsDet[nX])]
				Lj7TotImpsV(nX, 7)	
			EndIf
		Next nX 
	EndIf
EndIf


If nModulo == 5
	cCadastro	:= STR0148 //"Venda Direta" 
Else 
	cCadastro	:= STR0122 //"Venda Assistida" 
EndIf  


DEFINE MSDIALOG oDlgVA TITLE cCadastro  FROM aSize1[7],0 TO aSize1[6],aSize1[5] OF oMainWnd PIXEL  //"Venda Assistida"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria Enchoice.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oEncVA   := MsMGet()		:New("SLQ", nReg, If(!lAltDados,2,nOpc), , , , aCpoEnc, aPosObj3[1], , 3, , , , , , .T. )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao do bmp que contera a toolbar do lado direito		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ aPosObj1[ 2,1 ], aPosObj1[ 2,2 ] BITMAP oBarBmp RESNAME "PROJETOAP" OF oDlgVA SIZE aPosObj1[ 2,3 ],aPosObj1[ 2,4 ] NOBORDER PIXEL
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria botoes da toolbar a direita							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nCount2 := Len(aFuncoes)
	nCount3	:= 0
	For nCount1 := 1 To nCount2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Funcao aparece na toolbar ?									 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aFuncoes[nCount1, 5]
			nCount3 ++
			@ aPosObj2[ nCount3,1 ], aPosObj2[ nCount1,2 ]*2 BTNBMP aBotTB[nCount3] RESOURCE Lj7F_Imag(nCount1) SIZE aPosObj2[ 1,3 ], aPosObj2[ 1,4 ] OF oDlgVA PIXEL MESSAGE Lj7F_Dica(nCount1)
			aBotTB[nCount3]:bAction := Lj7F_Func(nCount1)
		EndIf
		Lj7F_Menu( nCount1, Lj7F_Menu( nCount1 ))  // Habilita ou desabilita o menu e setkey.
	Next nCount1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria variavel para controle de alteracao na enchoice e       ³
	//³ getdados. Quando for um orcamento criado pela rotina de      ³
	//³ reserva nao poderah permitir alteracoes nos dados.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	If !lAlterOrc
		lAltDados := If( nOpc == 4 .AND. !Empty(SL1->L1_ORCRES) .AND. !Empty(SL1->L1_FILRES), .F., .T. ) 
	Else
		lAltDados := .T.
	EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se orçamento ja foi importado para o pdv.          ³
	//³ Caso sim, nao podera alterar o orçamento no retaguarda,     ³
	//³ apenas visualizar.       					                					³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAltDados .AND. nOpc==4
		lAltDados := FR271CVldImp(SL1->L1_NUM)	// Se .T. nao foi importado ainda		
		If !lAltDados 
			nOpc:=2 // Apenas Visualizar
	   		MsgStop(STR0159+ SL1->L1_NUM + STR0162, STR0001 )// O Orçamento "###" já foi importado da Retaguarda."
	   	EndIf
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria a Getdados e Panel								         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetVA   := MsGetDados()	:New(aPosObj3[2,1], aPosObj3[2,2], aPosObj3[2,3], aPosObj3[2,4], If(!lAltDados,2,nOpc),"Lj7LinOk",,"+LR_ITEM",.T., aAlterGD,,.T., 1000,,,,If(!lAltDados,"(.F.)","Lj7ValDel"), oDlgVA)
	oGetVA:oBrowse:bGotFocus	:= {|| Lj7CabOk(oEncVA) }     
	
	If LjDatFon()
		oGetVA:bEditCancel	:= {||	LjGetCancel(oGetVA) }
	EndIf 

	oTitulo  := TCBrowse()		:New(aPosObj3[1,2]+12, aPosObj3[1,1]-12, aPosObj3[1,4]-6, aPosObj3[1,3]-6,,,{20,30,22,33,35,35,35,35,35},oDlgVA,,,,,,,,,,,,,,.T.)
	oTitulo:lVisible := .F.
	
//	MaFisRodape(1,oDlgVA,,{180,10,( aPosObj3[2,4]-aPosObj3[2,2] )-10,53},{||},.T.)

	oPanVA1  := TPanel()		:New(aPosObj3[3,1], aPosObj3[3,2], "", oDlgVA, NIL, .T., .F.,;
								 NIL, NIL, aPosObj3[3,3], aPosObj3[3,4], .T., .F. )
								  
	oPanVA2  := TPanel()		:New(aPosObj3[4,1], aPosObj3[4,2], "", oDlgVA, NIL, .T., .F.,;
								 NIL, NIL, aPosObj3[4,3], aPosObj3[4,4], .T., .F. )


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria botoes do menu 										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 01, 010	BUTTON STR0085  	SIZE 50, 12 OF oDlgVA PIXEL ACTION Lj7MPopUp( 1, @oPanVA3, aPosObj4 )  //"Gravação"
	@ 01, 065	BUTTON STR0086  	SIZE 50, 12 OF oDlgVA PIXEL ACTION Lj7MPopUp( 2, @oPanVA3, aPosObj4 )	//"Detalhes"
	@ 01, 120	BUTTON STR0087  	SIZE 50, 12 OF oDlgVA PIXEL ACTION Lj7MPopUp( 3, @oPanVA3, aPosObj4 )	//"Estoque"
	@ 01, 175	BUTTON STR0088  	SIZE 50, 12 OF oDlgVA PIXEL ACTION Lj7MPopUp( 4, @oPanVA3, aPosObj4 )	//"Outros"
	


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria os objetos para Sub-total								 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 05, aPosObj5[1,2]	SAY aTotais[1, 5]	VAR aTotais[1, 1]								SIZE 100,08 OF oPanVA1	PIXEL 						FONT aFontes[1]
	@ 05, aPosObj5[2,2]	SAY aTotais[1, 3]	VAR Transform( aTotais[1, 2], aTotais[1, 4] )	SIZE 047,10 OF oPanVA1	PIXEL RIGHT COLOR CLR_HRED	FONT aFontes[1]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria os objetos para Desconto %								 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 05, aPosObj5[3,2]	SAY aTotais[2, 5]	VAR aTotais[2, 1]								SIZE 080,08 OF oPanVA1	PIXEL 						FONT aFontes[1]
	@ 05, aPosObj5[4,2]	SAY aTotais[2, 3] 	VAR Transform( aTotais[2, 2], aTotais[2, 4] )	SIZE 028,10 OF oPanVA1	PIXEL RIGHT COLOR CLR_HRED	FONT aFontes[1]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria os objetos para Desconto $								 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 05, aPosObj5[5,2]	SAY aTotais[3, 5]	VAR aTotais[3, 1]								SIZE 100,08 OF oPanVA1	PIXEL 						FONT aFontes[1]
	@ 05, aPosObj5[6,2]	SAY aTotais[3, 3]	VAR Transform( aTotais[3, 2], aTotais[3, 4] )	SIZE 040,10 OF oPanVA1	PIXEL RIGHT COLOR CLR_HRED	FONT aFontes[1]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria os objetos para Total 										 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 04, aPosObj5[7,2]	SAY aTotais[4, 5]	VAR aTotais[4, 1]								SIZE 100,08 OF oPanVA1	PIXEL 						FONT aFontes[2]
	@ 04, aPosObj5[8,2]	SAY aTotais[4, 3]	VAR Transform( aTotais[4, 2], aTotais[4, 4] )	SIZE 065,10 OF oPanVA1	PIXEL RIGHT COLOR CLR_HRED	FONT aFontes[2]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria os objetos para O Rodape						         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	@ 01, 01	        SAY aRodape[1, 2]	VAR aRodape[1, 1]								SIZE 490,08 OF oPanVA2	PIXEL 						FONT aFontes[1]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria interface para definicao dos pagamentos				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for lAlterOrc esta com a opção de alteracao de orc    ³
	//³ entao a função de defpagto nao e chamada                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lAlterOrc
		LJ7DefPag(.T., @oPanVA3, aPosObj4, oEncVA, nOpc, @lTefPendCS, @aTefBKPCS, @cAlterCond, NIL, @nVlrAcrsFi)
		If lVisuSint 
			aPgtosSint := Lj7MontPgt(aPgtos)
			oPgtosSint:SetArray( aPgtosSint )
			oPgtosSint:Refresh()
		EndIf
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o aCopyDev for maior que zero, significa que          ³
	//³a operacao de troca foi feita pela rotina do menu LOJA720³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aCopyDev) > 0
		aDocDev := {}
		aDocDev := aClone(aCopyDev)
	EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for lAlterOrc esta com a opção de alteracao de orc    ³
	//³ entao a função de defpagto nao e chamada                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lAlterOrc
		ACTIVATE MSDIALOG oDlgVA ON INIT (Lj7SetKeys(.T.),;
		IIf(nOpc == 4, Lj7DefPag(.F., @oPanVA3, aPosObj4, oEncVA, nOpc, @lTefPendCS, @aTefBKPCS, NIL, NIL, @nVlrAcrsFi), Nil), IIf(lFiscal .AND. nOpc == 4 .AND.LjMPreVend(SM0->M0_CGC),oGetVA:oBrowse:Disable(),Nil),LJ7NFTroca((Len(aCopyDev) > 0)) );
		VALID Lj7Sair( nOpc, nSaveSx8, aDocDev )
	Else
		ACTIVATE MSDIALOG oDlgVA ON INIT (Lj7SetKeys(.T.),;
		IIf(nOpc == 4, NIL, Nil), IIf(lFiscal .AND. nOpc == 4 .AND.LjMPreVend(SM0->M0_CGC),oGetVA:oBrowse:Disable(),Nil),LJ7NFTroca((Len(aCopyDev) > 0)) );
		VALID Lj7Sair( nOpc, nSaveSx8, aDocDev )
	EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita SetKeys      									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCount2 := Len(aFuncoes)
For nCount1 := 1 To nCount2
	Lj7F_Menu(nCount1, .F.)
Next nCount1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a finalizacao da funcao fiscal                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MaFisFound()
	MaFisEnd(.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o orcamento para a MBrowse nao ficar "em branco"   ³
//³ no caso de finalizacao de orcamento com reserva em outra loja³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3		// Inclusao
	SL1->(DbSetOrder(1))
	SL1->(DbSeek(xFilial("SL1")+M->LQ_NUM),.T.)
ElseIf nOpc == 4		// Finaliza venda
	SL1->(dbGoTo(nRegSL1))
EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7MontaGD ³ Autor ³ Vendas Cliente       ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta aCols e aHeader da GetDados 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ void Lj7MontaGD(cExp1, aExp2, nExp3, aExp4, aExp5)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1 - Alias que sera carregado							  ³±±
±±³          ³ aExp2 - Array com os campos que devem ser carregados 	  ³±±
±±³          ³ nExp3 - Define qual e a opcao (Inclusao, alteracao ...)	  ³±±
±±³          ³ aExp4 - Array com os campos para montar o array de detalhe ³±±
±±³          ³         dos produtos                                       ³±±
±±³          ³ aExp5 - Array com os campos que podem ser alterados na     ³±±
±±³          ³ GetDados													  ³±±
±±³          ³ cExp6 - Filial do contrato (passada pelo SIGACRD)          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³ Se for uma alteracao ira carrecar os itens da venda e      ³±±
±±³          ³ as formas de pagamento.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7MontaGD( cAlias		,aCpoGDa   	,nOpc    ,aCpoGDaDet,;
                      aAlterGD	,cFilContra )
                      
Local aArea 	  	:= GetArea()						// Armazena area atual (alias, order e recno)
Local aTmpHeader	:= {}								// aHeader temporario
Local aTmpCols	 	:= {}  							    // aCols temporario
Local aCampos		:= {}								// Campos que serao utilizados no aCols
Local nCount1		:= 0								// Contador 1
Local nX 			:= 0								// Variavel auxiliar para controle de looping
Local nVlrSubTotal 	:= 0								// Variavel que contem o subTotal da venda
Local cX3_Valid		:= ""								// Variavel auxiliar para a montagem da GetDados
Local cCampo 		:= ""								// Variavel que carrega os campos do aCols
Local nItem			:= 0								// Contador dos itens da venda
Local nVlrParcelas	:= 0								// Valor das parcelas
Local nMoedaParc    := 1								// Moeda utilizada no SL4
Local nL2_VLRITEM 	:= 0								// Variavel para controle do valor total do item para adicionar na MaFisAdd
Local nL2_VLRUNIT 	:= 0								// Variavel para controle do valor unitario do item para adicionar na MaFisAdd
Local nL2_VALFRET 	:= 0								// Variavel para controle do valor unitario do frete
Local lRetCC		:= .T.								// Variavel para controle da impressao do item durante a concomitancia
Local lVAssConc	 	:= LjVassConc()						//Indica se o cliente utiliza a Vda Assistida Concomitante
Local aIcms         := {} 								// Array com o ICMS
Local nVlrSubCIPI	:= 0								// Sub Total com o calculo correto do IPI, quando for liquido
Local nTamL4_FORMAID:= 0						 		// Tamanho do campo L4_FORMAID
Local nVlIpi 		:= 0								// Guarda valor de imposto para somar na hora de dar o display
Local cFilPesq		:= ""								// Filial a pesquisar 
Local cFilAux		:= ""								// Filial a pesquisar utilizada dentro do while
Local cValCampo		:= ""								// Armazena o conteudo de cCampo
Local lMV_LOJKIT 	:= SuperGetMV("MV_LOJKIT", ,.F.)	//Parametro que indica se ira' utilizar ou nao o Kit de produtos
Local lLjPedVe		:= SuperGetMV("MV_LJPEDVE", NIL, .F.)	//Parametro que determina se utiliza a nova forma de Entrega
Local cMvDescSai	:= SuperGetMV("MV_DESCSAI",,"1")		// Desconto tratamento localizacoes
Local nTamL4_CHEQUEID := IIf(SL4->(FieldPos("L4_CHEQID"))>0,TamSx3("L4_CHEQID")[1],1)	// Tamanho do campo L4_CHEQID
Local lSaveVisu		:= .F.								// Variavel para controlar se foi realizado uma visualizacao de orcamento no meio de uma venda
Local nCount        := 0                                // Numero de controle do item
Local cMVEstado 	:= SuperGetMV("MV_ESTADO",,"")  // parametro que indica o estado 
Local nPosDtCF		:= 0
Local nVlrDesconto  := 0                                // Valor do desconto

DEFAULT	cFilContra	:= ""								// Filial do contrato, chamado do SIGACRD.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader a partir dos campos do SX3         	         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek(cAlias)

If lVisuSint
	nTamL4_FORMAID	:= TamSX3("L4_FORMAID")[1]
EndIf

While !Eof() .AND. SX3->X3_ARQUIVO == cAlias

	If aScan( aCpoGDa, Alltrim(SX3->X3_CAMPO) ) > 0 .OR. (SX3->X3_PROPRI $ "UT" .AND. X3Uso(SX3->X3_USADO))
	
		If aScan( aCpoGDa, Alltrim(SX3->X3_CAMPO) ) == 0	
			aAdd( aCpoGDa, Alltrim(SX3->X3_CAMPO) )
			If SX3->X3_VISUAL <> "V"
				aAdd( aAlterGD, Alltrim(SX3->X3_CAMPO) )
			EndIf
		Else
			If SX3->X3_VISUAL == "V"
				If aScan( aAlterGD, Alltrim(SX3->X3_CAMPO) ) > 0
					aDel(aAlterGD, aScan( aAlterGD, Alltrim(SX3->X3_CAMPO) ))
					aSize(aAlterGD, Len(aAlterGD)-1)			
				EndIf
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Critica se foi solicitado um campo que nao pertence ao Alias ³
		//³ da Getdados em questao										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SX3->X3_ARQUIVO <> cAlias
			Aviso(	STR0008,; //"Inconsistencia"
					STR0009	+ CRLF +; //"No array da Getdados foram inseridos campos que nao pertencem"
					STR0010	+ CRLF +; //"ao Alias em questao. Este campo sera ignorado."
					STR0011 + aCpoGDa[nCount1] + STR0012 + cAlias,{STR0028}) //"Campo: "###" - Alias: " ### "OK"
			Loop		
		EndIf
	         
		aAdd(aCampos	, AllTrim( X3_CAMPO ))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a checagem dos campos da aCols para ver se eh preciso    ³
		//³ fazer alguma validacao										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		cX3_Valid := Alltrim(SX3->X3_VALID)
		
		If Alltrim(SX3->X3_CAMPO) == "D1_ITEM"
			cX3_Valid := .T.
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se a venda for concomitante não permitir a alteração de nenhum dado na aCols após a |
		//|digitação do produto, pois já foi impresso										   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lVAssConc
			If !Empty( Alltrim(cX3_Valid) )
				cX3_Valid := "Lj7VldAlIt()" + " .AND. " + cX3_Valid
			Else 
				cX3_Valid := "Lj7VldAlIt()"
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando for alteracao ele nao pode carregar a validacao da   ³ 
			//³funcao Lj7VldAlIt()										   ³
			//³A validacao e feita pela funcao Lj7ValidAt() antes de	   ³
			//³ inicia a rotina de altercao								   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lAlterOrc
				cX3_Valid := ""	
			EndIf
		Else
			If lMV_LOJKIT		
				If Alltrim(SX3->X3_CAMPO) == "LR_PRODUTO"
					If !Empty( Alltrim(cX3_Valid) )
						cX3_Valid := "LjVldKIT()"+  ".AND." + cX3_Valid
					EndIf			
				EndIf
			EndIf	
			If lLjPedVe
				If AllTrim(SX3->X3_CAMPO) == "LR_ENTREGA"
					If Empty( Alltrim(cX3_Valid) )
						cX3_Valid := "LjVldEnt()"
					Else 
						cX3_Valid := "LjVldEnt()" + " .AND. " + cX3_Valid
					EndIf
				EndIf
				If AllTrim(SX3->X3_CAMPO) == "LR_CODCONT"
					If Empty(Alltrim(cX3_Valid))
						cX3_Valid := "LjVldCnt()"
					Else 
						cX3_Valid := "LjVldCnt()" + " .AND. " + cX3_Valid
					EndIf
				EndIf
			EndIf
		EndIf
		
		aAdd(aTmpHeader	,{	X3TITULO()	,;	//01 Titulo	
							X3_CAMPO	,;	//02 Campo		
							X3_PICTURE	,;	//03 Picture
							X3_TAMANHO	,;	//04 Tamanho
							X3_DECIMAL	,;	//05 Decimal
							cX3_Valid	,;	//06 Valid do campo
							X3_USADO	,;	//07 Se utilizado ou nao
							X3_TIPO		,;	//08 Tipo
							X3_ARQUIVO	,;	//09 Arquivo
							X3_CONTEXT 	})	//10 Conteudo
	EndIf
	
	DbSkip()
End

If Len(aCpoGDa) = Len(aTmpHeader)
	aCpoGDa := {}
	For nX := 1 to Len(aTmpHeader)
		If !IsHeadRec( aTmpHeader[nX][2] ) .And. !IsHeadAlias( aTmpHeader[nX][2] )
			aAdd(aCpoGda, aTmpHeader[nX][2])
		EndIf
	Next nX
EndIf

If HasTemplate("PCL")
	AAdd(aCpoGDaDet,"LR_BICO")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona campos do Walk-Thru no aTmpHeader³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AdHeadRec( "SL2", aTmpHeader )
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeaderDet e aColsDet que contera os detalhes dos      ³
//³ produtos                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(2)
For nX := 1 to Len(aCpoGDaDet)
	If DbSeek( PadR(aCpoGDaDet[nX],10,"") )
		cX3_Valid := Alltrim(SX3->X3_VALID)
		If aCpoGDaDet[nX] == "LR_TES"
			If !("LJ7ALTCF()" $ Upper(cX3_Valid))
				RecLock("SX3" , .F.)
				Replace SX3->X3_VALID With (cX3_Valid + " .AND. LJ7ALTCF()")
				MsUnlock()
			EndIf
		ElseIf aCpoGDaDet[nX] == "LR_PRODUTO" .AND. HasTemplate("PCL")
			If !("LJ7PROD(.T.)" $ Upper(cX3_Valid))
				RecLock("SX3" , .F.)
				cX3_Valid	:= StrTran(Upper(cX3_Valid) , "LJ010PRODUTO()" , "")					
				If Empty(cX3_Valid)
					Replace SX3->X3_VALID With ("LJ7PROD(.T.)")
				Else
					Replace SX3->X3_VALID With (cX3_Valid + " .AND. LJ7PROD(.T.)")
				EndIf
				MsUnlock()
			EndIf	
		ElseIf aCpoGDaDet[nX] == "LR_BICO"
			If  (SX3->X3_OBRIGAT <> X3_NAOOBRIGAT)
				RecLock("SX3" , .F.)
				Replace SX3->X3_OBRIGAT 	 With (X3_NAOOBRIGAT)
				Replace SX3->X3_USADO  		With (X3_USADO_NAOUSADO)
				Replace SX3->X3_RESERV  	With (X3_NAORESERV)
				MsUnlock()
			EndIf			
		EndIf	
		
		aAdd( aHeaderDet,{	X3TITULO()	,;	//01 Titulo
							X3_CAMPO	,;	//02 Campo	
							X3_PICTURE	,;	//03 Picture
							X3_TAMANHO	,;	//04 Tamanho
							X3_DECIMAL	,;	//05 Decimal
							cX3_Valid	,;	//06 Valid
							X3_USADO	,;	//07 Usado
							X3_TIPO		,;	//08 Tipo
							X3_ARQUIVO	,;	//09 Arquivo
							X3_CONTEXT 	})	//10 Conteudo
	Else						
		aAdd( aHeaderDet,{	"","","",0,0,"","","","","" } )	
	EndIf

Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara o array Private aPosCpo com as posicoes relativas	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj7PosRel(aCpoGDa, aCampos, aCpoGdaDet)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se eh inclusao ou alteracao para criar um aCols     ³
//³ vazio ou recuperar um orcamento gravado                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa a parte fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If !MaFisFound("NF")
		MaFisIni(	M->LQ_CLIENTE	,;	//01 Codigo Cliente/Fornecedor
					M->LQ_LOJA		,;	//02 Loja do Cliente/Fornecedor 
					"C"				,;	//03 C:Cliente , F:Fornecedor
					"S"				,; 	//04 Tipo da NF
					Nil				,;	//05 Tipo do Cliente/Fornecedor 
					Nil				,;	//06 Relacao de Impostos que suportados no arquivo
					Nil				,;	//07 Tipo de complemento 
					.F.				,;	//08 Permite Incluir Impostos no Rodape .T./.F. 
					"SB1"			,;	//09 Alias do Cadastro de Produtos - ("SBI" P/ Front Loja) 
					"LOJA701")			//10 Nome da rotina que esta utilizando a funcao
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Na inclusao monta o array com 1 elemento vazio               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTmpCols := Array( 1, Len(aTmpHeader) + 1 )
	
	LjHeader(cAlias, aCpoGDa, @aTmpCols)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa as variaveis ref.ao calculo de juros              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->LQ_JUROS 	:= 0
	M->LQ_TIPOJUR 	:= 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia com os valores padrão para o Walk-Thru³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTmpCols[1][ aScan( aTmpHeader, {|x| IsHeadRec( x[2] ) } ) ] := 0
	aTmpCols[1][ aScan( aTmpHeader, {|x| IsHeadAlias( x[2] ) } ) ] := "SL2"
	aTmpCols[1][ Len(aTmpHeader) + 1 ] := .F.

Else                                                                         
	If !Empty(cFilContra)
		cFilPesq := cFilContra
	Else
		cFilPesq := xFilial("SL2")
	EndIf

	If nOpc == 2 .AND. MaFisFound("NF")
		MaFisSave()						// Guarda os dados da NF atual
		MaFisEnd()
		lSaveVisu := .T.
	EndIf
      
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se tem midia no orcamento carrega midia para variavel de memoria  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lR5 .AND. AllTrim(Str(SuperGetMv("MV_LJRGMID",,0))) $ "1|2"
		If !Empty(SL1->L1_MIDIA)
			M->LQ_MIDIA := SL1->L1_MIDIA
		Endif
	Endif		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando for "alteracao" carrega os itens no aCols e aColsDet  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nItem := 0
	DbSelectArea("SL2")
	DbSetOrder(1)
	DbSeek(cFilPesq+SL1->L1_NUM)     
	
	nCount  := 0

	While !Eof() .AND. SL2->L2_FILIAL+SL2->L2_NUM == cFilPesq+SL1->L1_NUM
		aAdd( aTmpCols, Array( Len(aTmpHeader) + 1 ) )
		nCount  := nCount + 1 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a variavel para controle da impressao do item     ³
		//³ durante a venda concomitante                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRetCC := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o aCols                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len(aTmpHeader)
			cCampo := "L2_" + Alltrim(Substr(aTmpHeader[nX][2],4,Len(aTmpHeader[nX][2])))
	        nL2_VLRITEM := SL2->L2_VLRITEM + SL2->L2_DESCPRO + SL2->L2_VALDESC
		    nL2_VLRUNIT := SL2->L2_VRUNIT
		    If IsHeadRec( cCampo )
		    	aTmpCols[Len(aTmpCols)][nX] := SL2->(Recno())
		    ElseIf IsHeadAlias( cCampo )
		    	aTmpCols[Len(aTmpCols)][nX] := "SL2"
			ElseIf AllTrim(cCampo) == "L2_VLRITEM"
				aTmpCols[Len(aTmpCols)][nX] := ( FieldGet(FieldPos(cCampo)) )
			ElseIf AllTrim(cCampo) == "L2_VRUNIT"
				aTmpCols[Len(aTmpCols)][nX] := SL2->L2_VRUNIT 
			ElseIf AllTrim(cCampo) == "L2_REVLPRE" .AND. lUsaLstPre
				If SL2->(FieldPos("L2_REMLPRE")) > 0
					aTmpCols[Len(aTmpCols)][nX] := Lj843RtSYP(SL2->L2_REMLPRE)
			    EndIf
			ElseIf AllTrim(cCampo) == "L2_MSGLPRE" .AND. lUsaLstPre
				If SL2->(FieldPos("L2_MSMLPRE")) > 0
					aTmpCols[Len(aTmpCols)][nX] := Lj843RtSYP(SL2->L2_MSMLPRE)
			    EndIf
			Else
				aTmpCols[Len(aTmpCols)][nX] := FieldGet(FieldPos(cCampo))
			EndIf

		Next nX
        aTmpCols[Len(aTmpCols)][Len(aTmpHeader) + 1] := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o aColsDet                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd( aColsDet, Array( Len(aCpoGDaDet) + 1 ) )
		For	nX := 1 to Len(aCpoGDaDet)

			cCampo := "L2_" + Alltrim(Substr(aCpoGDaDet[nX],4,Len(aCpoGDaDet[nX])))

			If AllTrim(cCampo) == "L2_VLRITEM"
				aColsDet[Len(aColsDet)][nX] := ( FieldGet(FieldPos(cCampo)) + L2_DESCPRO )
			ElseIf AllTrim(cCampo) == "L2_VRUNIT"
				aColsDet[Len(aColsDet)][nX] := SL2->L2_VRUNIT 
			ElseIf AllTrim(cCampo) == "L2_TABELA" 
	  			cValCampo := FieldGet(FieldPos(cCampo))			
	  			
				If SB0->(FieldPos("B0_PRV" + cValCampo) )	> 0	
					aColsDet[Len(aColsDet)][nX] := cValCampo	
				Else
					aColsDet[Len(aColsDet)][nX] := "1"                                                     					
				EndIf					
			Else
				aColsDet[Len(aColsDet)][nX] := FieldGet(FieldPos(cCampo))
			EndIf
			
		Next nX
		aColsDet[Len(aColsDet)][Len(aCpoGDaDet) + 1] := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa as funcoes fiscais                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If !MaFisFound("NF")
			MaFisIni(	M->LQ_CLIENTE	,;	//01 Codigo do cliente
						M->LQ_LOJA		,;	//02 Loja 
						"C"				,;	//03 Cliente ou Fornecedor 
						"S"				,;	//04 Tipo da Nota Fiscal 
						Nil				,;	//05 Tipo de Cliente/Fornecedor 
						Nil				,;	//06 Relacao de Impostos que suportados no arquivo 
						Nil				,;	//07 Tipo de complemento
						.F.				,;	//08 Permite Incluir Impostos no Rodape .T./.F.
						"SB1"			,;	//09 Alias do Cadastro de Produtos - ("SBI" P/ Front Loja) 
						"LOJA701" ) 		//10 Nome da rotina que esta utilizando a funcao
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama as funcoes fiscais                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If MaFisFound("NF")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz um tratamento especifico para visualizacao de orcamentos.³
			//³ Como o loja manipula os valores dos itens referents a descon-³
			//³ tos e acrescimos, temos que recalcular o desconto financeiro ³
			//³ antes de mostrar o orcamento na tela.                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If nOpc == 2
            	
            	If cPaisLoc == "BRA"
	            	nL2_VLRITEM := SL2->L2_VLRITEM + SL2->L2_DESCPRO + SL2->L2_VALDESC
            	Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Para localizacoes, necessario verificar antes do parametro      ³
					//³pois se estiver como 1, o nL2_VLRITEM deve estar sem o desconto.³
					//³Se estiver como 2, considera o desconto (calculos da MATXFIS)   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            		If cMvDescSai == "1"
		            	nL2_VLRITEM :=	SL2->L2_VLRITEM + 0
            		ElseIf cMvDescSai == "2"
						nL2_VLRITEM := SL2->L2_VLRITEM + SL2->L2_VALDESC
            		EndIf
            	EndIf
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Adiciona o valor do desconto no valor do item e no total     ³
				//³ senao a funcao fiscal faz o calculo com o desconto dobrado   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nL2_VLRITEM := SL2->L2_VLRITEM + SL2->L2_VALDESC
			EndIf
			nL2_VLRUNIT := IIf(cPaisLoc == "BRA", nL2_VLRITEM / SL2->L2_QUANT, SL2->L2_VLRITEM / SL2->L2_QUANT)
			nL2_VALFRET	:= IIf( nOpc <> 2 , SL2->L2_VALFRE , 0 )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Adiciona as variaveis nas funcoes fiscais                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+SL2->L2_PRODUTO))     
	 
			SF4->(DbSetOrder(1))
			SF4->(DbSeek(xFilial("SF4")+SL2->L2_TES))     
	    	
			MaFisIniLoad(nCount, ;
						{SL2->L2_PRODUTO,;	//IT_PRODUTO
						SL2->L2_TES,; 		//IT_TES
						SB1->B1_CODISS,; 	//IT_CODISS
						SL2->L2_QUANT,;		//IT_QUANT
						"",; 				//IT_NFORI
						"",; 				//IT_SERIORI
						SB1->(RecNo()),;	//IT_RECNOSB1
						SF4->(RecNo()),;	//IT_RECNOSF4
						0  }) 				//IT_RECORI
			
			MaFisLoad("IT_VALMERC"	,nL2_VLRITEM	,nCount) 
			MaFisLoad("IT_PRCUNI"	,nL2_VLRUNIT	,nCount)        
			MaFisLoad("IT_DESCONTO"	,SL2->L2_VALDESC,nCount)
			MaFisLoad("IT_FRETE"	,nL2_VALFRET 	,nCount)			
			MaFisLoad("IT_SEGURO"	,SL2->L2_SEGURO ,nCount)
			MaFisLoad("IT_DESPESA"	,SL2->L2_DESPESA,nCount)			
			
			MaFisRecal("",nCount)
			
			MaFisEndLoad(nCount,2)	 
		
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se estiver configurado para fazer a concomitancia, faz a im- ³
		//³ pressao dos itens no ECF. Nao faz este controle quando for   ³
		//³ visualizacao                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 2 .AND. lVAssConc
			lRetCC := LJ7ImpItCC( Len(aTmpCols), aTmpCols, aTmpHeader, aIcms , .T.)
		EndIf

		If lRetCC
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Incrementa a variavel com o subtotal da venda.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nItem ++
			nVlrSubTotal += MaFisRet( nItem, "IT_TOTAL" )			
			nVlrDesconto += MaFisRet( nItem, "IT_DESCONTO" )
			If cPaisLoc == "MEX" .AND. cMvDescSai == "1" 
				nVlrSubTotal := nVlrSubTotal - nVlrDesconto 
			EndIf			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se existir IPI liquido, deve abater do IPI de cada um dos itens³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If MaFisRet( nItem, "IT_VALIPI" ) > 0
				SF4->( DbSetOrder( 1 ) )   
	
				If !Empty(cFilContra)
					cFilAux := cFilContra
				Else
					cFilAux := xFilial("SF4")
				EndIf
			
				If SF4->( DbSeek( cFilAux + MaFisRet( nItem, "IT_TES" ) ) )
					If SF4->F4_TPIPI == "L"
						nVlrSubCIPI		:= 0
						nVlrSubCIPI		:= nVlrSubTotal - MaFisRet( nItem, "IT_VALIPI" )
						nVlrSubTotal	:= nVlrSubTotal - MaFisRet( nItem, "IT_VALIPI" )
						MaFisAlt("IT_BASEIPI", ( MaFisRet( nItem, "IT_TOTAL" ) - MaFisRet( nItem, "IT_VALIPI" ) - MaFisRet(nItem,"IT_VALSOL") ) - ( ( ( MaFisRet(nItem, "IT_TOTAL") - MaFisRet( nItem, "IT_VALIPI" ) - MaFisRet(nItem,"IT_VALSOL")) * SL1->L1_DESCNF ) / 100 ), nItem )
						nVlrSubCIPI		:= nVlrSubCIPI + (nVlIpi := MaFisRet( nItem, "IT_VALIPI" ))
					EndIf
				EndIf
				
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³A linha acima foi altera devido a uma diferenca de centavos qdo utilizada                   ³
			//³a funcao fiscal para fazer pedidos.                                                         ³
			//³Exemplo:                                                                                    ³
			//³Fazer uma venda de 2 produtos com substituição trib.                                        ³
			//³                                                                                            ³
			//³   qtd  prcunit  total                                                                      ³
			//³1)  1 x 18.90 = 22,75 (valor jah com impostos)                                              ³
			//³2)  1 x 61,00 = 75,00 (valor jah com impostos)                                              ³
			//³Total = 97,75                                                                               ³
			//³                                                                                            ³
			//³Se vender soh o item 2                                                                      ³
			//³2)  1 x 61,00 = 74,99                                                                       ³
			//³                                                                                            ³
			//³A diferença fica se for feito um pedido com o exemplo 1 sendo o                             ³
			//³primeiro item reservado na mesma loja e o 2o com reserva na                                 ³
			//³loja 02.                                                                                    ³
			//³Aih quando for finalizar a venda do orçamento na loja 02 vai ficar com R$0,01 de diferenca. ³
			//³                                                                                            ³
			//³O tratamento acima foi incluido para pegar os valores jah gravados quando for finalizacao   ³
			//³da venda de um orcamento "filho" e nao mais pegar da MaFisRet                               ³
			//³                                                                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Else
			MafisDel(Len(aTmpCols),.T.)		
		EndIf

		DbSelectArea("SL2")
		DbSkip()
	End

	If lSaveVisu
		MaFisRestore()		// Restaura os dados da venda
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso for finalizacao e tiver permissao para aletara o 		³
	//³ documento fiscal ( nota/cupom ) atualiza o CFOP dos produtos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == 4 .AND. LjNfAltDoc(SM0->M0_CGC)
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek(xFilial("SA1") + M->LQ_CLIENTE + M->LQ_LOJA)
			If cMVEstado <> SA1->A1_EST
				nPosDtCF := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_CF"})					// Posicao do Codigo do CF 
				
				For nX := 1 To Len(aColsDet)
					aColsDet[nX][nPosDtCF] := MaFisRet(nX,"IT_CF")
				Next nX
			EndIf
        EndIf
    EndIf    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se houver apenas um item, estiver configurado para concomi-  ³
	//³ tancia e o item nao foi impresso corretamente, cria uma aCols³
	//³ zerada como se fosse selecionada a opcao de Atendimento      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lVAssConc
		If Len(aTmpCols) == 1 .AND. aTmpCols[1][Len(aTmpCols[1])]
			aTmpCols := Array( 1, Len(aTmpHeader) + 1 )
			aTmpCols[Len(aTmpCols)][Len(aTmpHeader) + 1] := .F.
			LjHeader(cAlias, aCpoGDa, @aTmpCols)
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Qdo "alteracao" carrega as formas de pagamento               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aPgtos 			:= {}
	aPgtosSint  	:= {}
	nVlrParcelas 	:= 0
                                         
	If !Empty(cFilContra)
		cFilAux := cFilContra
	Else
		cFilAux := xFilial("SL4")
	EndIf
	
	DbSelectArea("SL4")
	DbSetOrder(1)
	DbSeek(cFilAux+SL1->L1_NUM)
	While !Eof() .AND. SL4->L4_FILIAL+SL4->L4_NUM == cFilAux+SL1->L1_NUM
	
		If Empty(SL4->L4_ORIGEM)
			aAdd( aPgtos, {	SL4->L4_DATA							 ,;	//01 Data do orcamento
							SL4->L4_VALOR							 ,;	//02 Valor
							SL4->L4_FORMA							 ,;	//03 Forma de pagamento
							{}										 ,;	//04 Array de parcelas
							NIL										 ,;	//05 Data base
							IIf(cPaisLoc<>"BRA",SL4->L4_MOEDA,NIL)	 ,;	//06 Moeda 
			               	IIf(cPaisLoc<>"BRA",SL4->L4_DATA,NIL)	 ,;	//07 Data 
			               	If(lVisuSint,SL4->L4_FORMAID,Space(01)) ,;	//08 FormID 
			               	Space(nTamL4_CHEQUEID) ,;					//09 ChequeID
			               	If(SL4->(FieldPos("L4_VLMOED1")) > 0,SL4->L4_VLMOED1,0)	}) //10 Valor da moeda 1
			               	
			If cPaisLoc <> "BRA"
			   nMoedaParc  := SL4->L4_MOEDA
			EndIf
			nVlrParcelas += Round(xMoeda(SL4->L4_VALOR - SL4->L4_TROCO,nMoedaParc,nMoedaCor,dDatabase,nDecimais+1,,nTxMoeda),nDecimais)
		EndIf
		DbSkip()
	End
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao foi gravada as condicoes de pagto nao permite que     ³
	//³ inicialize o aPgtos vazio                                    ³
	//³ Array para o objeto oPgtos	                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aPgtos)
	   aPgtos 		:= {{	Ctod(Space(8))							   		,;	//01 Data orcamento  
	   						0										   		,;	//02 Valor 
	   						Space(2)								   		,;	//03 Forma de pagamento
	                       	{}										   		,;	//04 Array de parcelas 
	                       	NIL										   		,;	//05 Data 
	                       	IIf(cPaisLoc<>"BRA",nMoedaCor,NIL)				,;	//06 Moeda
	                       	IIf(cPaisLoc<>"BRA",Ctod(Space(8)),NIL)		,;	//07 Data 
	                       	If(lVisuSint,Space(nTamL4_FORMAID),Space(01))	,;	//08 FormID
							Space(nTamL4_CHEQUEID) ,;							//09 ChequeID
	                       	0										 	  }}	//10 Valor da moeda 1

	   aPgtosSint 	:= { {	Space(02)												,;	//01 Forma de pagato  
	   						0														,;	//02 Qtde de parcelas
	                       Transform(0,PesqPict("SL4","L4_VALOR",NIL,nMoedaCor))	,;	//03 Valor 
	                       If(lVisuSint,Space(nTamL4_FORMAID),Space(01)) 			,;	//04 FormID
	                       Ctod(Space(8))                                       	,;	//05 Data 
	                       {}  		                           						,;	//06 Array de parcelas
	                       Space(nTamL4_CHEQUEID) ,;									//07 ChequeID
	                       0	} }														//08 Valor da moeda 1
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as variaveis ref. ao calculo dos juros               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->LQ_JUROS 	:= SL1->L1_JUROS
	M->LQ_TIPOJUR	:= SL1->L1_TIPOJUR
	
	If M->LQ_TPFRET == "C"  // CIF
		M->LQ_TPFRET := "1"	
	Else  // FOB
		M->LQ_TPFRET := "2"	
	EndIf
	cOldTpFrete := M->LQ_TPFRET

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acerta as variaveis de desconto                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDesconto := { Val(SL1->L1_TIPODES), SL1->L1_DESCNF, SL1->L1_DESCONT }
	Lj7T_DescV( 2, aDesconto[03] )
	Lj7T_DescP( 2, aDesconto[02] )
	Lj7T_SubTotal( 2, nVlrSubTotal + nVlIpi )
	Lj7SetDescAnt( aDesconto[03] )

	If nOpc <> 2
		If cPaisLoc == "BRA"
			Lj7T_Total( 2, Lj7T_SubTotal(2) - Lj7T_DescV(2) + Lj7CalcFrete() )			
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza tratamento para localizacoes. Pois se o   ³
			//³MV_DESCSAI estiver como 2, o SubTotal ja esta com ³
			//³desconto.                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cMvDescSai == "1" .AND. cPaisLoc == "MEX"
				Lj7T_Total( 2, Lj7T_SubTotal(2) + Lj7CalcFrete() )
			ElseIf cMvDescSai == "1"
            	Lj7T_Total( 2, Lj7T_SubTotal(2) - Lj7T_DescV(2) + Lj7CalcFrete() )
			ElseIf cMvDescSai == "2"
				Lj7T_Total( 2, Lj7T_SubTotal(2) + Lj7CalcFrete() + Round( ( Lj7T_SubTotal(2) * (M->LQ_JUROS/100) ),2))
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acerta a variavel de acrescimo                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SL1->L1_JUROS > 0
	    If cPaisLoc $ "ARG|CHI|COL" .AND. nOpc == 2
		    aAcrescimo[1] := ( nVlrParcelas + Iif( LJxDAbISS(), MaFisRet(,'NF_VALISS'), 0 ) + SL1->L1_CREDITO - ;
		    	               LJ7T_SubTotal(2) - Lj7CalcFrete() )				          // Valor do acrescimo
	    Else
	    	aAcrescimo[1] := ( nVlrParcelas + Iif( LJxDAbISS(), MaFisRet(,'NF_VALISS'), 0 ) + SL1->L1_CREDITO - ;
			                   LJ7T_SubTotal(2) + aDesconto[3] - Lj7CalcFrete() )		  // Valor do acrescimo
		EndIf                   
	    aAcrescimo[2] := SL1->L1_JUROS														// Percentual do acrescimo
   	Endif                   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realizado tratamento abaixo. Pois caso o parametro MV_LJTROCO         ³
	//³estivesse habilitado, o troco estava sendo considerado como acrescimo.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SuperGetMV("MV_LJTROCO",,.F.) .AND. SL1->( FieldPos( "L1_TROCO1" ) ) > 0
		aAcrescimo[1] := Max(aAcrescimo[1] - SL1->L1_TROCO1,0)
	EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for visualizacao soma o acrescimo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nOpc == 2
	    If cPaisLoc == "BRA"
		    Lj7T_Total( 2, Lj7T_SubTotal(2) - Lj7T_DescV(2) + aAcrescimo[1] )
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza tratamento para localizacoes. Pois se o   ³
			//³MV_DESCSAI estiver como 2, o SubTotal ja esta com ³
			//³desconto.                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cMvDescSai == "1"
				Lj7T_Total( 2, Lj7T_SubTotal(2) - Lj7T_DescV(2) + aAcrescimo[1] )
			ElseIf cMvDescSai == "2"
				Lj7T_Total( 2, Lj7T_SubTotal(2) + aAcrescimo[1] )
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pega o codigo da loja local                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(cLojaLocal)
		DbSelectArea("SLJ")
		DbSetOrder(3)	// Filial + RpcEmp + RpcFil
		If DbSeek(xFilial("SLJ")+SM0->M0_CODIGO+FWGETCODFILIAL)
			cLojaLocal := SLJ->LJ_CODIGO
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as variaveis ref. a moeda                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc <> "BRA"
	   Lj7SetMoeda(SL1->L1_MOEDA,SL1->L1_TXMOEDA)
	   Lj7SetPicture()
    EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta a variavel na tela do Troco                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Lj7AjustaTroco()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a linha no aCols                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	n := 1
EndIf

aHeader := aClone(aTmpHeader)
aCols   := aClone(aTmpCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura area anterior                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Lj7RetPos ³ Autor ³ Vendas Cliente       ³ Data ³ 29/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna posicao para criacao de objetos					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj7RetPos()					                         	  ³±±
±±³          ³ aExp1 - Array com a area total da tela					  ³±±
±±³          ³ aExp2 - Array da area de trabalho                     	  ³±±
±±³          ³ aExp3 - Array da toolbar a direita		            	  ³±±
±±³          ³ aExp4 - Array dos objetos								  ³±±
±±³          ³ aExp5 - Array dos objetos (contem a area do Panel          ³±±
±±³          ³ de Pagamentos.                                             ³±±
±±³          ³ aExp6 - Array dos objetos totais (dentro do Panel 		  ³±±
±±³          ³ de totais)                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj7RetPos(	aSize1		, aPosObj1	, aPosObj2	, aPosObj3	,;
							aPosObj4	, aPosObj5	)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area de trabalho da tela 							 ³
//³ Area T.Trab = Area da tela - (Area Enchoicebar+Area Toolbar) ³
//³ 															 ³
//³ Obs: O aSize1 foi definido na funcao principal 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aObjects1	:= {}								// Definicao da area dos objetos
Local aInfo1	:= {}								// Informacoes para a divisao da area

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area da toolbar a direita							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSize2	:= {}
Local aObjects2	:= {}
Local aInfo2	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area dos objetos - Enchoice, Getdados e Panel		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSize3	:= {}
Local aObjects3	:= {}
Local aInfo3	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area do objeto - Panel para Pagamentos 			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSize4	:= {}
Local aObjects4	:= {}
Local aInfo4	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area do objeto - Dentro do Panel de Totais          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aObjects5	:= {}
Local aInfo5	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define outras variaveis										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
Local nCount1	:= 0								// Contador 1
Local nCount2	:= Len(aFuncoes)					// Contador 2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona objetos para calculo da area						 ³
//³ Toolbar e Enchoicebar										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects1, { 100, 100, .T., .T. } )
aAdd( aObjects1, { 010, 100, .F., .T. } )		// Reserva a toolbar lateral direita (X e sempre fixo)

aInfo1 	 := { aSize1[ 1 ], aSize1[ 2 ], aSize1[ 3 ], aSize1[ 4 ], 2, 2 }
aPosObj1 := MsObjSize( aInfo1, aObjects1, , .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os botoes para calculo de area						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCount1 := 1 To nCount2
	aAdd( aObjects2, { 28,  28, .F., .F., .T. } )
Next nCount1
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a area da toolbar a direita							 ³
//³ Foi adicionado +15 na altura da barra p/ simular um BMP maior³
//³ isso possibilitara os botoes sairem na mesma altura que a 	 ³
//³ Enchoice.													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize2   := aPosObj1[2]
aInfo2   := { aSize2[ 2 ], aSize2[ 1 ]+15, aSize2[ 4 ], aSize2[ 3 ], 0, 0 }
aPosObj2 := MsObjSize( aInfo2, aObjects2, .F. , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona objetos para calculo da area						 ³
//³ Enchoice, Getdados e Panel		 							 ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects3, { 050, 025, .T., .T. } )			// Enchoice	(Cabecalho)
aAdd( aObjects3, { 080, 050, .T., .T. } ) 			// GetDados	(Itens)
aAdd( aObjects3, { 025, 015, .T., .F., .T. } )		// Panel 1	(Totais)
aAdd( aObjects3, { 025, 010, .T., .F., .T. } )		// Panel 2	(Mensagens)

aSize3   := aPosObj1[1]
If lR5
	aInfo3   := { aSize3[ 2 ], (aSize3[ 1 ]+10), aSize3[ 4 ], aSize3[ 3 ], 2, 2 }
Else
	aInfo3   := { aSize3[ 2 ], (aSize3[ 1 ]), aSize3[ 4 ], aSize3[ 3 ], 2, 2 }
Endif
aPosObj3 := MsObjSize( aInfo3, aObjects3, .T. , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona objetos para calculo da area						 ³
//³ Enchoice, Getdados e Panel		 							 ³
//³ E feito dessa forma para identificar a area que a GetDados 	 ³
//³ ocupa. Lembrando que a diferenca entre a GetDados e o Panel  ³
//³ e que o 2o precisa estar em pixel, dai a necessidade		 ³	
//³ de repetir os objetos.										 ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects4, { 050, 025, .T., .T. } )			// Enchoice	(Cabecalho)
aAdd( aObjects4, { 080, 050, .T., .T., .T. } ) 	// Panel 3	(Pagamentos)
aAdd( aObjects4, { 025, 015, .T., .F., .T. } )		// Panel 1	(Totais)
aAdd( aObjects4, { 025, 010, .T., .F., .T. } )		// Panel 2	(Mensagens)

aSize4   := aPosObj1[1]
aInfo4   := { aSize4[ 2 ], aSize4[ 1 ], aSize4[ 4 ], aSize4[ 3 ], 2, 2 }
aPosObj4 := MsObjSize( aInfo4, aObjects4, .T. , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona objetos para calculo da area						 ³
//³ dos objetos dentro do Panel totais                           ³
//³ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ³
//³               I  M  P  O  R  T  A  N  T  E                   ³
//³ Esses objetos estao 'pendurados' no aPosObj4[3]              ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects5, { 100, 030, .T., .T. } )	// Titulo do subtotal
aAdd( aObjects5, { 100, 030, .T., .T. } )	// Valor  do subtotal
aAdd( aObjects5, { 055, 030, .T., .T. } )	// Titulo do Desconto %
aAdd( aObjects5, { 055, 030, .T., .T. } )	// Valor  do Desconto %
aAdd( aObjects5, { 085, 030, .T., .T. } )	// Titulo do Desconto $
aAdd( aObjects5, { 085, 030, .T., .T. } )	// Valor  do Desconto $
aAdd( aObjects5, { 132, 030, .T., .T. } )	// Titulo do Total da venda
aAdd( aObjects5, { 132, 030, .T., .T. } )	// Valor  do Total da venda

aInfo5 := { 0, 0, aPosObj4[3,3], aPosObj3[3,4], 2, 2 }
aPosObj5 := MsObjSize( aInfo5, aObjects5, .T., .T. )

Return .T.
          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Lj7PosRel ³ Autor ³ Vendas Cliente       ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atribui a posicao relativa dos campos para uso no aCols    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj7PosRel( aExp1, aExp2, aExp3 )                           ³±±
±±³          ³ aExp1 - Array que contem QUAIS campos sao utilizados no 	  ³±±
±±³          ³         aCols.	                                          ³±±
±±³          ³ aExp2 - Array que contem QUAIS campos sao utilizados no    ³±±
±±³          ³         aCols.	                                          ³±±
±±³          ³ aExp3 - Array com os campos que serao utilizados no        ³±±
±±³          ³         aColsDet (aCols que contem os detalhes dos produ-  ³±±
±±³          ³         tos)                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7PosRel( aCpoGDa, aCampos, aCpoGDaDet )
Local nCount1	:= 0						// Contador 1
Local nCount2	:= Len(aCpoGDa)				// Contador 2 - Contem quantidade de campos do aCols
Local nPos 		:= 0                        // Posicao de busca dentro do array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento dos campos da aCols                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCount1 := 1 To nCount2
	nPos := Ascan(aCampos,{|x| AllTrim(x) == AllTrim(aCpoGDa[nCount1])})	
	aAdd( aPosCpo, { aCpoGDa[ nCount1 ], nPos } )
Next nCount1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento dos campos da aColsDet                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCount1 := 0
nCount2 := Len(aCpoGDaDet)
For nCount1 := 1 to nCount2
	nPos := aScan( aHeaderDet, { |x| Alltrim(Upper(x[2])) == Alltrim(Upper(aCpoGDaDet[nCount1])) } )
	aAdd( aPosCpoDet, { aCpoGDaDet[ nCount1 ], nPos } )
Next nCount1

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Lj7MPopUp ³ Autor ³ Vendas Cliente       ³ Data ³ 08/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta o menu PopUp										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj7MPopUp(nExp1, oExp2, aExp3)							  ³±±
±±³			 ³ nExp1 - Qual a opcao foi selecionada						  ³±±
±±³			 ³ oExp2 - Objeto que contem o panel de pagamentos			  ³±±
±±³			 ³ aExp3 - Objeto que contem a posicao que o panel de 		  ³±±
±±³			 ³ pagamentos devera ser montado.					 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7MPopUp( nOpcao, oPanVA3, aPosObj4 )
Local oMenu
Local oMenuItem	:= {}
Local nCount1	:= 0
Local nCount2	:= Len(aFuncoes)

MENU oMenu POPUP

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Esta habilitado para aparecer no menu ?						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCount1 := 1 To nCount2
		If Lj7F_Grup(nCount1) == nOpcao
			aAdd( oMenuItem, MenuAddItem( Lj7F_Titu(nCount1),,, Lj7F_Menu(nCount1),,,, oMenu, Lj7F_Func(nCount1),,,,,{|| .T.}) )
		EndIf
	Next nCount1
		
ENDMENU

ACTIVATE POPUP oMenu AT 10+nOpcao+(60*(nOpcao-1)),oDlgVA:nTop+32

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Lj7Sair	 ³ Autor ³ Vendas Cliente       ³ Data ³ 08/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Sai da venda										 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := Lj7Sair( ExpN1, ExpN2, ExpA3 )                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - nOpc. Rotina executada na MBrowse                  ³±±
±±³          ³ ExpN2 - Controle do semaforo (SX8)                         ³±±
±±³          ³ ExpA3 - Array com os dados do documento de entrada gerado  ³±±
±±³          ³ pela devolucao de mercadorias						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - Logico. Se permite ou nao sair da venda            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±              
±±³Uso		 ³ LOJA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7Sair( nOpc, nSaveSx8, aDocDev )
Local lRet			:= .T.
Local aReservas		:= {}
Local nX			:= 0                                        
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2] 		// Posicao da codigo do produto
Local nPosDtReserva	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_RESERVA"})				// Posicao do codigo da reserva
Local nPosDtLojaRes	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOJARES"})				// Posicao do codigo da reserva
Local nPosDtLocal  	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOCAL"})					// Posicao do local (armazem) 
Local nPosItem		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ITEM"})][2]		    // Posicao do Codigo do item
Local cMsg 			:= "" 																	   		// Mensagem que sera mostrada na tela de confirmacao de saida da rotina.
Local aNumContra    := {}                      														// Array com os contratos que devem ser verificados se serao cancelados 
Local cRetorno		:= Space(10)																	// Variavel que controla o retorno			
Local aRet			:= {.F.,'',''}																	// Array contendo informações do retorno
Local nRet          := 0																			// variavel numerica de retorno	
Local lVAssConc		:= LjVassConc()										//Indica se o cliente utiliza a Vda Assistida Concomitante
Local lConfSaida    := .T.                      													// Controla se deve pergunta se deseja sair da venda
Local lGravacao     := ("LJ7GRAVACAO" $ Upper(ProcName(3)))   										//Controla se foi chamado da gravacao(orcamento ou venda) 
Local lLj7033       := ExistBlock( "LJ7033" )                 										//Controla se existe o ponto de entrada LJ7033
Local lUsafd      	:= SuperGetMV("MV_LJUSAFD",,.F.) 												// Utiliza Fidelizacao de cliente ??
Local lLog4         := Subs(LJGetProfile("LOGERRO"),4,1) == "S" 									// Log de Recuperacao, grava as parcelas
Local lLj7047       := FindFunction ("U_LJ7047")                                                 	// Verifica se Existe o Ponto de Entrada 
Local xRet                                                                                          // Variavel de retormo do ponto de entrada
Local lValReserv    := .F.                                                                          // Valida a Delecao da reserva quando for Tempalte de Otica
Local nCount        := 0                                                                            // Contador do For 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclusao do  ponto de entrada LJ7047 para permitir ou nao a saida da tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLj7047
   xRet  := U_LJ7047(lGravacao, aDocDev, nOpc)
   If ValType(xRet) == "L"
      lRet  := xRet
   EndIf
EndIf   

If lRet
	If !lGravacao
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao checa as reservas se for Visualizacao                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa se existe reserva. Nao permitir abandonar a rotina     ³
			//³ e deixar rotinas pendentes.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(aColsDet)
				For nX := 1 to Len(aCols)
					If !aCols[nX][Len(aCols[nX])] .AND. Len(aColsDet) >= nX .AND. !Empty(aColsDet[nX][nPosDtReserva])
						aAdd(aReservas, {	aColsDet[nX][nPosDtReserva],;		// Codigo da reserva 
											aColsDet[nX][nPosDtLojaRes],;		// Codigo da loja
											aCols[nX][nPosProd],;				// Codigo do produto
											aColsDet[nX][nPosDtLocal],;			// Local (armazem) da reserva 
											NIL,;
											aCols[n][nPosItem]})				// Item
					EndIf
				Next nX
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se eh necessario cancelar as reservas mas soh se    ³
		//³ for opcao de orcamento. Nao deve fazer a validacao se for    ³
		//³ Finalizacao da venda.                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If HasTemplate("OTC")
		   DbSelectArea("SL1")
		   DbSetOrder(1)
		   	   If DbSeek(xFilial("SL1") + M->LQ_NUM )
			      lValReserv := .T.   
			      If ExistTemplate("LJ7002")
	              	 ExecTemplate( "LJ7002", .F., .F., {1, Nil, 1} )
                  EndIf
		       EndIf 	    
		   If nOpc == 3.AND. !lValReserv
		   		DbSelectArea("LF4")
		   		DbSetOrder(2)
		   		If DbSeek(xFilial("LF4") + M->LQ_NUM)
		      		RecLock( "LF4", .F. )
	          		REPLACE LF4->LF4_NUMORC WITH ""
	          		MsUnlock()
		   		EndIf
		   EndIf		
		EndIf	
		If !Empty(aReservas) .AND. nOpc == 3 .AND. !lValReserv
			If MsgYesNo(STR0013) //"As reservas que foram efetuadas serão canceladas. Deseja sair da venda ?"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Faz o cancelamento das reservas                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Lj7CancRes( aReservas )
				Lj7AtuResOrc(M->LQ_NUM, .T.)
				lRet := .T.
			Else
				lRet := .F.
			EndIf					      	
			lConfSaida  := .F.
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se realizou uma troca, verifica se deseja estornar a operacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If lRet .AND. Len(aDocDev) > 0 .AND. nOpc <> 2 .AND. aDocDev[5] == 1 
		   //"ATENÇÃO!! Confirma a saida da rotina e o cancelamento da operacao de troca?"
		   If MsgYesNo(STR0104)
		      Lj720EstTroc(aDocDev)	      
		      lRet  := .T.
		   Else
		      lRet  := .F.   
		   EndIf   
		   lConfSaida  := .F.	   
		EndIf
		If nOpc == 2
		   cMsg := STR0093		// 'Deseja sair da visualizacäo ?'
		Else
		   cMsg := STR0014 	// 'Deseja sair da venda ?'
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o cancelamento do Cupom quando for concomitante qdo sair ³
		//³ da venda. Nao faz essa verificacao qdo eh visualizacao       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .AND. nOpc <> 2 .AND. lVAssConc
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Verifica se ha um cupom em aberto. Caso afirmativo, faz o    ³
		   //³ cancelamento antes da abertura de outro                      ³
		   //³ .T. pergunta antes de cancelar o cupom                       ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   nRet := IFStatus( nHdlECF, '5', @cRetorno )
		   If nRet == 7
		      //"Existe um Cupom Fiscal em aberto, deseja efetuar o cancelamento e abandonar a venda ?"
		      cMsg := STR0103
			  lRet := MsgYesNo( cMsg, STR0015 )	 //###'Atenção'
			  If lRet
				  If LjProfile(8) 
				     nRet := IFCancCup( nHdlECF )
				    			     
					 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					 //³Cancela importacao de orçamento caso seja PDV³
					 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					 If lMvLjPdvPa
					 	LJ7CancImp() 
					 EndIF
					 If Lj7VerCmd( nRet )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³dá um tempo para a impressora fazer a impressao do cancelamento³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					    Inkey(8)   
						lRet:=.T.
					 Else
					    lRet:=.F.
					 EndIf
				  Else 
				     lRet:=.F.			  
				  EndIf	 
			  EndIf
		   ElseIf lConfSaida
		      lRet := MsgYesNo( cMsg, STR0015 )	 //###'Atenção'
		   EndIf
		ElseIf lConfSaida .AND. lRet
		   lRet := MsgYesNo( cMsg, STR0015 )	 //###'Atenção'
		EndIf
	    If lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Zera a variavel statica cCondSE4  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    LjZeracCondSE4()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Apaga arquivo de recuperacao quando estiver configurado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        If lLog4
		    	LjDeLogR( M->LQ_NUM )
		    EndIf     
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Libera o Registro do SE1 do LockByName			             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRecebe .AND. Len(aTitulo) > 0
				For nX := 1 To Len(aTitulo)
					If ValType(aTitulo[nX]) == "A" .AND. Len(aTitulo[nX]) > 20
						UnLockByName(aTitulo[nX][21],.T.,.F.,.T. )
					EndIf	
				Next nX
			EndIf
			If CrdxInt()
		      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		      //³Cancela o contrato caso nao seja associado ao orcamento           ³
		      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			   		   
		      aNumContra  := AClone(Lj7GetContra())
		      If Len(aNumContra) > 0
	   	  		  Conout("1.LOJA701C - Lj7Sair - " +;
	   	  		  			" Orcamento: " 	+ If( Empty(M->LQ_NUM), "", M->LQ_NUM ) +;
		               		" Contrato: " 	+ If( Empty(aNumContra[1][1]), "", aNumContra[1][1]) +;		
		      		  		" Chama a funcao CrdAtuPend " )
		      		  		
		         CrdAtuPend( "SL1"   ,10    ,aNumContra,.F.    ,;
		                      .T.    )
		      Else
		      	 Conout("1.LOJA701C - Lj7Sair - " +;
		      	 		" Orcamento: " 	+ If( Empty(M->LQ_NUM), "", M->LQ_NUM ) +;
		      	   		" Validacao: Len(aNumContra) = 0, nao chama a funcao CrdAtuPend " )
		      EndIf
		      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		      //³Restaura o backup dos arqs. MA7, MAH e MAL se nao confirmar a venda.    ³
		      //³Chamado apenas na finalizacao da venda, pois jah deve ter um orcamento  ³	      
		      //³associado a um contrato 											     ³	      	      
		      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			   		   	      
		      If nOpc == 4
		      	 Conout("2.LOJA701C - Lj7Sair - " +;
		      	 		" Orcamento: " 	+ If( Empty(M->LQ_NUM), "", M->LQ_NUM ) +;
		               	" Contrato: " 	+;
		               	If (Len(aNumContra) > 0, If( Empty(aNumContra[1][1]), "", aNumContra[1][1]),"") +;		
		      		   	" Chama a funcao Lj7RestInfCRD " )
		         Lj7RestInfCRD()
		      EndIf   
		      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³Inicializa as variaveis de contrato 								   ³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
	          Lj7SetCRDClie(.T.)          //Inicializa o array aCrdCliente e cContrato - Integracao SIGACRD          
	          
	          If lUsaFd
	    	      Lj7AtuPremio(.T.)	      //Inicializa as variaveis de Resgate de Premio
	          EndIf
	          
	       Else
		   	  Conout("3.LOJA701 - Lj7PrepOrc - " +;
		   	  		" Orcamento: " + If( Empty(M->LQ_NUM), "", M->LQ_NUM ) +;
		   	  		"  Sem Integracao com o CRD")
	       EndIf          
	    EndIf
	EndIf
EndIf	
If lRet
	While (GetSx8Len() > nSaveSX8)
		RollBackSx8()
	End
	MsUnlockAll()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Na finalizacao de venda com reserva de um orcamento previamente gerado, quando o SL1 esta posicionado no registro filho ³
	//³posiciono-o no registro PAI para o correto fechamento da funcao Lj7XSL1.                                                |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
	If nOpc == 4
		If SL1->L1_NUM <> SL2->L2_NUM
			SL1->( DbSetOrder(1) )
			SL1->( DbSeek(xFilial("SL1")+M->LQ_NUM),.T.)
		EndIf
	EndIf
	Lj7XSL1('D')
	
	If lLj7033
	    ExecBlock("LJ7033", .F., .F., {lGravacao, nOpc})
	EndIf
	
	If FindFunction("Lj7FinalNF") .AND. nOpc <> 2
		Lj7FinalNF()
	EndIf	
	
EndIf

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ LjHeader  ³ Autor ³ Vendas Cliente       ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Carrega aCols (vazio para inclusao de orcamentos)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj7Header(cExp1, aExp2, aExp3)                     		  ³±±
±±³          ³ cExp1 - Alias que sera carregado							  ³±±
±±³          ³ aExp2 - Array com os campos que devem ser carregados 	  ³±±
±±³          ³ aExp3 - Array que contera os itens						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjHeader(cAlias, aCpoGDa, aTmpCols, lSugeAut)
Local nCount1	:= 0								// Contador 1
Local nCount2	:= 0								// Contador 2
Local nUsado	:= 0								// Contador de campo usado
Local aArea 	:= GetArea()						// Armazena area atual (alias, order e recno)
Local cSeek		:=""								// Variável que ira guardar o nome do campo, sera .F. quando sugestao automatica
Default lSugeAut := .F.                             // Variavel logica de Sugestao Vendas
DbSelectArea("SX3")
DbSetOrder(2)
nCount2 := Len(aCpoGDa)
For nCount1 := 1 To nCount2
	cSeek := Iif(lSugeAut,aCpoGDa[nCount1][2], aCpoGDa[nCount1])
	If DbSeek(cSeek)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Critica se foi solicitado um campo que nao pertence ao Alias ³
		//³ da Getdados em questao										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If SX3->X3_ARQUIVO <> cAlias
			Loop		
		EndIf
	
		nUsado++

		If X3_TIPO == "C"
			aTmpCols[1][nUsado] := Space(X3_TAMANHO)

		ElseIf X3_TIPO == "M"
			aTmpCols[1][nUsado] := ""

		ElseIf X3_TIPO == "L"
			aTmpCols[1][nUsado] := .F.
			
		Else
			aTmpCols[1][nUsado] := CriaVar( AllTrim(X3_CAMPO), .T. )
			
		EndIf
		
		If AllTrim(X3_CAMPO) == "LR_ITEM"
			aTmpCols[1][nUsado] := StrZero(1,TamSx3("LR_ITEM")[1])
		EndIf
	EndIf
	DbSkip()	
Next nCount1
aTmpCols[1][nUsado+1] := .F.

RestArea(aArea)							// Restaura area anterior

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ LjFontes	 ³ Autor ³ Vendas Cliente       ³ Data ³ 01/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Carrega no array PRIVATE aFontes os fontes que serao usados³±±
±±³			 ³ na exibicao das telas.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LjFontes()					                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjFontes()

Local oFonte1
Local oFonte2
Local oFonte3

DEFINE FONT oFonte1 NAME "Arial" BOLD
DEFINE FONT oFonte2 NAME "Arial" SIZE 08,17 BOLD
DEFINE FONT oFonte3 NAME "Courier New"

aAdd(aFontes, oFonte1)
aAdd(aFontes, oFonte2)
aAdd(aFontes, oFonte3)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7LinOk  ºAutor  ³ Vendas Cliente     º Data ³  27/07/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a linha do Produto (MsGetDados Principal)           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7LinOk()

Local lRet 			:= .T. 						                     	 // Retorno da Funcao
Local nX 			:= 0                                                 // Controle de loop
Local lLJ7030T	    := ExistTemplate("LJ7030") 
Local lLJ7030		:= ExistBlock("LJ7030")      
Local nLJ7030		:= 0
Local cMensagem		:= ""
Local nPosMostruario:= AScan(aHeader,{|x| AllTrim(x[2]) == "LR_VDMOST" }) 	// Tipo, mostruario ou saldao
Local nPosObsMostrua:= AScan(aHeader,{|x| AllTrim(x[2]) == "LR_VDOBS" }) 	// Observacao, mostruario ou saldao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada do Ponto de Entrada para uso de Template               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLJ7030T
	lRet := ExecTemplate( "LJ7030", .F., .F., { 1 } )
	If ValType(lRet) <> "L"
		lRet := .T.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama o ponto de entrada na LinOk                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLJ7030
	lRet := Execblock( "LJ7030", .F., .F., { 1 ,nLJ7030 } )
	If ValType(lRet) <> "L"
		lRet := .T.
	EndIf
EndIf

If lRet 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Checa os campos obrigatorios da Getdados                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !aCols[n][Len(aCols[n])]
		For nX := 1 to Len( aCols[n] ) - 1
		    If X3Obrigat( Alltrim(aHeader[nX][2]) ) .AND. Empty( aCols[n][nX] )
		    	lRet := .F.
		    	Exit
			EndIf
		Next nX
	EndIf            
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o ajuste do array de Detalhe dos produtos e chama as     ³
	//³ funcoes fiscais para calcular os impostos                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ7Detalhe(.F.)
EndIf
If lRet .AND. HasTemplate("PCL")
	lRet := T_TPLPCLVL()
EndIf

If lRet .AND. FindFunction("Lj7HasDtEM") .AND.  Lj7HasDtEM()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida a data de entrega e montagem.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := If( !Lj7ValEntr(,@cMensagem), .F., lRet )
	lRet := If( !Lj7ValMont(,@cMensagem), .F., lRet )
	
	If !lRet
		Alert( cMensagem )
	EndIf
EndIf
	
//Validacao de produtos Mostruarios/Saldao
If lRet .And. nPosMostruario > 0 .And. nPosObsMostrua > 0 .And. !aCols[n][Len(aCols[n])] .And. aCols[n,nPosMostruario] <> "N" .And. !Empty(aCols[n,nPosMostruario]) .And. Empty(aCols[n,nPosObsMostrua])
	Aviso(STR0196,STR0197,{"Ok"},2)	 //"Produto Mostruário/Saldão"#"Ao informar uma venda de um item de mostruário ou saldão, é obrigatório informar a observação do item."
	lRet := .F.
EndIf	

Eval(bRefresh)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7TudOk  ºAutor  ³ Vendas Cliente     º Data ³  01/10/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida todos os itens cadastrados. (MsGetDados Principal)  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpN1 - Incica se a funcao foi chamada via                  º±±
±±º          ³      1 - Salvar como orcamento                             º±±
±±º          ³      2 - Salvar como venda                                 º±±
±±º          ³      3 - Salvar como pedido                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7TudOk( nTipo )

Local lRet 			:= .T. 																		// Retorno da Funcao
Local nX 			:= 0   																		// Var. Auxiliar
Local nY 			:= 0   																		// Var. Auxiliar
Local lApagados     := .T.                             											// Var. que verifica se todos os itens nao estao deletados
Local nLen          := Len( aCols )					   											// Len aCols
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local lLJ7030T		:= ExistTemplate("LJ7030") 													// Template
Local lLJ7030		:= ExistBlock("LJ7030")														// Ponto de Entrada
Local nPosEntr		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ENTREGA"})][2]	// Posicao da codigo do produto
Local nPosResP		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_RESERVA"})			// Posicao Reserva
Local cMsg			:= ""																		// Mensagem de validacao do campo Entrega
Local lEntrega		:= .F.																		// Se altera o conteudo do campo LR_ENTREGA para Nao.
Local nPosCpo		:= 0																		// Posicao do Campo LR_ENTREGA no aHeader

Local nPosItem		:= 0																		// Posicao do Campo LR_ITEM no aHeader
Local nPosProduto	:= 0																		// Posicao do Campo LR_PRODUTO no aHeader
Local nPosOrcRes    := 0																		// Posicao do Campo LR_ORCRES no aHeader

Local lLj7048		:= ExistBlock("LJ7048")														// Verifica se existe o Ponto de Entrada que permite Finalizar a Venda sem efetuar a reserva
Local lReserva		:= .F.																		// Retorno do Ponto de Entrada LJ7048
Local NAnt			:= 0
Local cMensagem		:= ""
Local nPosMostruario:= AScan(aHeader,{|x| AllTrim(x[2]) == "LR_VDMOST" })						// Tipo, mostruario ou saldao
Local nPosObsMostrua:= AScan(aHeader,{|x| AllTrim(x[2]) == "LR_VDOBS" })						// Observacao, mostruario ou saldao
Local cCampo		:= ""																		// Nome do campo em memoria sem a identificao M->


DEFAULT nTipo 		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checar se existem itens cadastrados no aCols                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nLen <= 0 ) .OR. ( ( nLen == 1 ) .AND. Empty( aCols[1][nPosProd] ) )
	MsgStop(STR0016) //"Para confirmar a gravação, é necessário que haja produtos cadastrados!"
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe alguma celula em edicao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	cCmpo	:= Replace(ReadVar(),"M->", "")
	If !Empty(cCmpo) .AND. aScan( oGetVA:AALTER, cCmpo ) <> 0
		lRet :=	.F.
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada do Ponto de Entrada para uso de Template               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. lLJ7030T
	lRet := ExecTemplate( "LJ7030", .F., .F., { 2 } )
	If ValType(lRet) <> "L"
		lRet := .T.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama o ponto de entrada na LinOk                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. lLJ7030
	lRet := Execblock( "LJ7030", .F., .F., { 2 , nTipo } )
	If ValType(lRet) <> "L"
		lRet := .T.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checar se existe  alguma forma de pagamento definida                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRet
	If nTipo == 1 .AND. Lj7T_TotPar(2)=0
		MsgStop(STR0082) //"Para confirmar a gravação, é necessário que haja definido forma de pagamento"
		lRet := .F.
	EndIf	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa os campos obrigatorios da Getdados e se todos os itens estao apagados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet 
	For nX := 1 To Len(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifico se o registro nao esta deletado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! aCols[nX][Len(aCols[nX])]

			lApagados := .F. //Existem registros válidos

			For nY := 1 to Len(aCols[nX])-1
			    If X3Obrigat( Alltrim(aHeader[nY][2]) ) .AND. Empty( aCols[nX][nY] )
			    	lRet := .F.
			    	Exit
				EndIf
			Next nY
			
			//Validacao produto MOSTRUARIO ou SALDAO
			If lRet 
				If lRet .And. nPosMostruario > 0 .And. nPosObsMostrua > 0 .And. !aCols[nX][Len(aCols[nX])] .And. aCols[nX,nPosMostruario] <> "N" .And. !Empty(aCols[nX,nPosMostruario]) .And. Empty(aCols[nX,nPosObsMostrua])
					Aviso(STR0196,STR0197,{"Ok"},2)	 //"Produto Mostruário/Saldão"#"Ao informar uma venda de um item de mostruário ou saldão, é obrigatório informar a observação do item."
					lRet := .F.
					Exit
				EndIf	
			EndIf			
			If lRet .AND. FindFunction("Lj7HasDtEM") .AND.  Lj7HasDtEM()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Valida a data de entrega e montagem.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				NAnt := N 
				N := nX
				lRet := If( !Lj7ValEntr(,@cMensagem), .F., lRet )
				lRet := If( !Lj7ValMont(,@cMensagem), .F., lRet )
				
				If !lRet
					Alert( cMensagem )
				EndIf
				N := NAnt
				
				Loop
			EndIf			
			
		EndIf      
	
		If !lRet
			Help(1," ","OBRIGAT")
			Exit
		EndIf
	Next nX   
	
	If lApagados
		MsgStop( STR0016 ) //"Para confirmar a gravação, é necessário que haja produtos cadastrados!"
		lRet := .F.
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi utilizada o conceito de Seriais, caso positivo, verificar³
//³se os campos estão devidamente cadastrados antes de gravar o             ³
//³orcamento como Venda.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lRet ) .AND. ( nTipo == 2 ) 
	For nX := 1 To Len( aColsDet )
		If ! aCols[nX][Len(aCols[nX])]
			If !Lj7Serial(.T.,nX)
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nX
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedimento para preencher o LR_ENTREGA para "N"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lRet ) .AND. nPosEntr > 0
	For nX := 1 To Len(aColsDet)
		If !aColsDet[nX][Len(aColsDet[nX])]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retira Posterior ou Entrega CD.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(aColsDet[nX][aPosCpoDet[nPosResP][2]]) .AND. aCols[nX][nPosEntr] $ "1|3"
				If lLj7048
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Determina se deve permitir a seleção do campo Entrega, sem³
					//³efetuar as reservas.                                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lReserva := ExecBlock( "LJ7048", .F., .F., {aCols[nX]})
					If lReserva
						lEntrega := .T.
						Exit
					Endif
				Else
					lEntrega := .T.
					Exit
				EndIf
			EndIf
		EndIf
	Next nX
EndIf

If lEntrega
	nPosCpo := aScan(aHeader, { |x| AllTrim(x[2]) == "LR_ENTREGA" } )
	If nPosCpo > 0
		//"O campo '"	STR0123
		//"' da grade de itens só tem efeito para itens com reserva. Para efetuar reservas utilize a opção 'Efetuar Reserva (F11)' do botão Estoque. O conteúdo do campo '" STR0124
		//"' será alterado para 'Não'. Deseja continuar?" STR0125

		cMsg := STR0123 + AllTrim(aHeader[nPosCpo][1]) + STR0124 + AllTrim(aHeader[nPosCpo][1]) + STR0125

		If MsgYesNo(cMsg,STR0015)	//Atenção
			For nX := 1 To Len(aColsDet)
				If !aColsDet[nX][Len(aColsDet[nX])]
					If Empty(aColsDet[nX][aPosCpoDet[nPosResP][2]]) .AND. aCols[nX][nPosEntr] $ "1|3"
						aCols[nX][nPosEntr]	 := "2"
					EndIf
				EndIf
			Next nX
		Else
			lRet := .F.
		EndIf
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7ValDel ºAutor  ³ Vendas Cliente     º Data ³  27/07/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida e efetua as alteracoes dos valores da Array padrao  º±±
±±º          ³ caso haja uma delecao do produto. (MsGetDados Principal)   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ lExp1 := Determina se envia o cancelamento para o ECF	  º±±
±±º          ³          quando for concomitante							  º±±
±±º          ³ lExp2 := Determina se faz ou nao o controle do lP7VlDev    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7ValDel( lCancECF, lContrPassou, lCancAuto , lEndVendCC)

Local lRet				:= .T.																		// Retorno da funcao
Local nAuxTotal			:= 0																		// Auxiliar para calculo do subtotal e total
Local nPosItem			:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ITEM"})][2]		// Posicao do Codigo do item
Local nPosVlItem		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VLRITEM"})][2]	// Posicao do Valor do item
Local nPosProd			:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local nGarant			:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_GARANT"})][2]		// Posicao da Garantia Estendida 
Local nPosNSerie        := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_NSERIE"})][2]	// Posicao do Numero de Serie do Produto
Local nPosDtReserva		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_RESERVA"})			// Posicao do codigo da reserva
Local nPosDtLojaRes		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOJARES"})			// Posicao do codigo da reserva
Local nPosDtLocal		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOCAL"})				// Posicao do local (armazem)
Local lDeleted			:= aCols[n][Len(aCols[n])]     											// Coluna que controla se o item já está deletado
Local nX				:= 0																		// Utilizada em lacos
Local lAtuSaldo			:= .T.                      												// Determina se o saldo deve ser atualizado - Localizacoes
Local cMsg				:= ""																		// Msg que sera mostrada no rodape da tela da Venda Assistida
Local lVAssConc	 		:= LjVassConc()																// Indica se o cliente utiliza a Vda Assistida Concomitante
Local lLJ7037t			:= ExistTemplate( "LJ7037" )												// Ponto de entrada antes das validacoes do sistema
Local lLJ7037			:= ExistBlock( "LJ7037" )													// Ponto de entrada antes das validacoes do sistema
Local lRetPE			:= .T.																		// Retorno do ponto de entrada LJ7037
Local nTamLR_RESERVA	:= TamSx3("LR_RESERVA")[1]													// Tamanho do campo LR_RESERVA
Local nTamLR_LOJARES	:= TamSx3("LR_LOJARES")[1]													// Tamanho do campo LR_LOJARES
Local cSup				:= Space( 15 )																// Variavel utilizada para senha de superior.
Local cTipoCalc			:= SuperGetMV("MV_LJTPCAL",,"3")											// Tipo de Calculo de desconto
Local lAtuImpFis		:= .T.															            // Atualiza os impostos e valores totais
Local oKeyMotivo		:= Nil																		// Procura motivo de desconto
Local nPosDescPro		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_DESCPRO"})			// Posicao do descontro proporcinal
Local nPosPrcTab		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_PRCTAB"})				// Posicao do preco de tabela
Local nPosValDesc  		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VALDESC"})][2]	// Posicao da quantidade
Local nPosVlDescP  		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_DESC"})][2]       // Valor do desconto em percentual
Local nPosQtda  		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_QUANT"})][2]	// Posicao da quantidade
Local nPosVrUnit		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VRUNIT"})][2]	// Posicao do Valor unitario
Local nY				:= 0																		// Utilizada em lacos
Local nBkLine			:= n
Local nBKP				:= 0
Local lVendaPerdida		:= .F. 												// Habilita funcionalidade de vendas perdidas
Local lVepe				:= .F.												//Retorno do preenchimento da tela de venda perdida.
Local nItemVp			:= 0   
Local cTpComiss			:= SuperGetMv("MV_LJTPCOM",,"1")		// Tipo de calculo de comissao utilizado (1-Para toda a venda (padrao),2-Por item)
Local cVend				:= ""									// Vendedor gravado no item                                                                     // Numero do item de venda não vendido.
Local nPosVend			:= 0 									// Posicao do vendedor
Local lCenVenda			:= SuperGetMv("MV_LJCNVDA",,.F.)											// Indica se existe integracao com cenario de vendas
Local aDesProCoP        := {}
Local nPosIt            := 0   
Local nVlrItemCF		:= 0																		//Valor do item a ser impresso no cupom fiscal (somente LR_Entrega=Retira)
Local nPosEntrega		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_ENTREGA"})][2]	// Posicao da Unidade de Medida
Local cEntrega			:= ""																		// Controle do tipo de entrega do item
Local lExLegSP10   		:= FindFunction("Lj950SP10OK")										  		// Verifica a existencia da funcao que valida a legislacao paulista que limita o cupom fiscal em 10.000,00
Local lExTotalCF		:= FindFunction("LJXTotalCF")												// Verifica a existencia da funcao que calcula o total do cupom fiscal

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLjcFid 			:= SuperGetMv("MV_LJCFID",,.F.) .AND. CrdxInt() .AND. lR5	//Indica se a recarga de cartao fidelidade esta ativa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios ³
//³Paises:Chile/Colombia - F1CHI		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCFolLocR5		:= GetRpoRelease ("R5") .AND. ;
						SuperGetMv("MV_CTRLFOL",,.F.) .AND. ;
						cPaisLoc$"CHI|COL" .AND.;				
						!lFiscal
						
Local cSigEspFo		:= ""					// Especie (SIGLA) do formulario informado pelo usuario no inicio da venda

DEFAULT lCancECF		:= .T.				// Determina se envia o cancelamento para o ECF quando for concomitante
DEFAULT lContrPassou	:= .T.				// Determina se faz ou nao o controle do lP7VlDev
DEFAULT lCancAuto       := .T.	 			// Cancelamento automatico do item não checa permissão do usuario 
DEFAULT lEndVendCC		:= .F.				// Finaliza Venda Concomitante
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A variavel lP7VlDev foi criada devido a um bug na funcao de    ³
//³delecao que estah sendo chamada 2 vezes.                       ³
//³Quando esta funcao eh chamada por dentro do fonte nao eh       ³
//³necessario fazer o controle do lP7VlDev e esta variavel tem que³
//³iniciar a funcao como False e sair da funcao como False        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static lP7VlDev		:= .F.
Static lValidSenha	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao que verifica se o usuario que esta vinculado ao vendedor do item e o mesmo que esta logado no momento.³
//³Autoriza ou nao deletar o item, verifica integridade de cadastros e lancamentos.								³
//³Realizado controle atraves da variavel lValidSenha e juncao entre as Funcoes Lj7VldUs e Lj7VldVp 			³
//³para que seja verificado somente uma vez de acordo com o bug na funcao de delecao que esta sendo 			³
//³chamada 2 vezes e gera inconsistencia.   																	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lR5 .AND. !(lValidSenha)  
	lValidSenha := .T.
		If cTpComiss== "3"	
			If !Lj7VldUs()
				lRet 	:= .F.				
				Return lRet
			Else
				lP7VlDev := .F.			
			EndIf
			lVendaPerdida := Lj7VldVp()			
		Else
			lVendaPerdida := Lj7VldVp()			
		Endif
ElseIf (lValidSenha)
	lValidSenha := .F.
	lP7VlDev 	:= .T.
EndIf	
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for multiplos vendedores, o campo do vendedor estara  ³
//³visivel no getdados, logo a posicao no array sera valida.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpComiss <> "1"
	nPosVend:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VEND"})][2]	
Endif	

If !lP7VlDev
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para validar a delecao da linha antes da     ³
	//³ chamada do cancelamento da concomitancia                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lLJ7037t
		lRetPE := ExecTemplate( "LJ7037", .F., .F. )
		If ValType( lRetPE ) == "L"
			lRet := lRetPE
		EndIf
	EndIf
	
	If lLJ7037
		lRetPE := ExecBlock( "LJ7037", .F., .F. )
		If ValType( lRetPE ) == "L"
			lRet := lRetPE
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida se o eh para fazer as validacoes do sistema            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o cod. do produto foi digitado  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty( aCols[n][nPosProd] )
			lRet := .F.
		EndIf
		
		If lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o registro selecionado esta sendo deletado         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !aCols[n][Len(aCols[n])]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se eh concomitante e se o usuario tem permissao para delecao.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lVAssConc .AND. lCancAuto 
					lRet := LJProfile(	7,		@cSup,		Nil,	Nil, ;
										Nil,	.T. )
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existem reservas                                   ³
				//³Nao permitir deletar o item sem antes cancelar a reserva       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				If Len( aColsDet ) >= n .AND. lRet    
					//Verifca se o produto esta digitado e se a Reserva esta preenchida
					//Incluida a validacao para o codigo da Reserva diferente de "S", conforme requisitado na Lista de Presentes
					If !Empty( aCols[n][nPosProd] ) .AND. !Empty( aColsDet[n][nPosDtReserva] ) .AND. Alltrim(aColsDet[n][nPosDtReserva]) <> "S"				
						If !HasTemplate("OTC")
							If MsgYesNo( STR0017 )										// "Existe uma reserva para esse produto, se for deletado a reserva será cancelada. Deseja continuar ?"
								aRet := Lj7CancRes(	  {{aColsDet[n][nPosDtReserva],;	// Numero da Reserva
														aColsDet[n][nPosDtLojaRes],;	// Codigo da loja da reserva
														aCols[n][nPosProd],;			// Codigo do produto
														aColsDet[n][nPosDtLocal],;		// Codigo do local (armazem) 
														NIL,;
														aCols[n][nPosItem]}} )			// Item							
								lRet := aRet[1][2]
								If !lRet
									MsgInfo( STR0018 )									// "A reserva não pode ser cancelada. O item não será deletado"
									// Validacao de modulos, P.E e Templates
									lRet := Lj7Call003(nPositem)								
								Else
									// Validacao de modulos, P.E e Templates
									lRet := Lj7Call003(nPositem)     
									If lRet															
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Limpa o array onde estava o numero da reserva³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										aColsDet[n][nPosDtReserva] := Space( nTamLR_RESERVA )
										aColsDet[n][nPosDtLojaRes] := Space( nTamLR_LOJARES )
										Lj7AtuResOrc (M->LQ_NUM)
									EndIf	
								EndIf
							Else
								// Validacao de modulos, P.E e Templates
								lRet := Lj7Call003(nPositem)							
							EndIf
				   		Else
					   		// Validacao de modulos, P.E e Templates
							lRet := Lj7Call003(nPositem)
							If lRet										   
							  Lj7AtuResOrc (M->LQ_NUM)
							EndIf
				   		EndIf
					Else
					   	// Validacao de modulos, P.E e Templates
						lRet := Lj7Call003(nPositem)				   
					EndIf
				EndIf 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Delecao do Item/Produto pertencente ao Array aDesProCop,³
				//³do Cenario de vendas no momento de criacao da NCC       ³
				//³ para utilização na proxima Venda/Compra pelo Cliente.  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lR5 .AND. lCenVenda .AND. lRet .AND. FindFunction("LjGetCVar")
					aDesProCoP := LjGetCVar()  
					If Len(aDesProCoP) > 0
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Roda o "For" para posicionar no Array o produto 		³
						//³que está sendo procurado e realiza a delecao.        ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nX := 1 To Len(aDesProCoP)
							nPosIt    := aCols[n][nPosItem]
							If aDesProCoP[nX][4] = nPosIt 
								aDel(aDesProCop,nX)
 								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Retorna o valor do Array atualizado através da Função LjSetCVar(A)³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 								LjSetCVar(aDesProCoP)
							EndIf
						Next nX
					EndIf	
				EndIf 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//|Exclui o item no cupom fiscal somente com venda assistida concomitante e se  |
				//|estiver sendo chamada do delete da linha. Nao chama a funcao de cancelamento |
				//|se a funcao estiver sendo chamada da LJ7Prod() e houve algum erro no registro|
				//|do item                                                                      |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lRet
					If lVAssConc .AND. lCancECF
						lRet := Lj7CancIt()    // Cancela o Item no cupom fiscal
					EndIf
				EndIf
				
				If lRet
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Subtrai do total dos impostos o item excluido³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cPaisLoc <> "BRA"

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Retorna o valor do preco unitario e dos itens, no aCols sem³
						//³o desconto global quando eh deletado um item no aCols.     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nRotina == 4 .AND. Lj7T_DescV( 2 ) > 0
							For nY:= 1 to Len(aCols)
								If !aCols[nY][Len(aCols[nY])]
									aCols[nY][nPosVrUnit] := Round( ((aColsDet[nY][nPosDescPro] / aCols[nY][nPosQtda]) + aCols[nY][nPosVrUnit]), 2 )
									aCols[nY][nPosVlItem] := (aColsDet[nY][nPosPrcTab] * aCols[nY][nPosQtda]) - aCols[nY][nPosValDesc]
								EndIf
							Next nY  
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Retira o valor do item do SubTotal e Total                     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nAuxTotal := LJ7T_Subtotal(2) - IIf( MaFisFound("IT",n), MaFisRet(n, "IT_TOTAL"), aCols[n][nPosVlItem] )
					EndIf                   
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Chama a funcao fiscal para deletar o item                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   	If lR5 .AND. Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_GARANT"}) > 0  
						nGarant	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_GARANT"})][2]
					EndIf
					MaFisDel(n, .T.)
					If !lP7VlDev .AND. lR5 .AND. !Empty(aCols[n][nGarant])
						oGetVA:GoTo(n+1)
						MaFisDel(n, .T.)
					    aCols[n, Len(aHeader)+1] := .T.
						oGetVA:GoTo(nBkLine)
					ElseIf (n>1) .AND. (SubStr(AllTrim(aCols[n-1][nGarant]), 1, 2) == SuperGetMV("MV_LJTPGAR",,"GE")) .AND. !Empty(aCols[n-1][nPosNSerie])
						aCols[n-1][nGarant]		:= "" 	//Zera a Amarracao do Produto Garantia Estendida do Produto Principal
						aCols[n-1][nPosNSerie]	:= ""	//Zera o numero Serial no Produto que foi preenchido pela Garantia Estendida
					EndIf							
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Acerta o valor total do orcamento.                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cPaisLoc == "BRA"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Acerta o valor total do orcamento.                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nAuxTotal := MaFisRet(, "NF_TOTAL")
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ajusta o array de detalhes                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Len( aColsDet ) >= n
						aColsDet[n][Len(aColsDet[n])] := .T.
						
						
						If lR5 .AND. lVendaPerdida 						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Ao excluir um item de venda, informar os dados³
							//³do movimento de venda perdida, referente ao   ³
							//³item que deixou de ser vendido.               ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					    
	  						If oMoviVp == NIL
		  						oMoviVp := LJCVenPer():New()
		  					EndIf
			        	            
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Validar codigo do vendedor³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
				        	If cTpComiss == "1"
								cVend := M->LQ_VEND 
							Else
								If nPosVend > 0
									If !Empty (aCols[n][nPosVend])
										cVend := aCols[n][nPosVend]
									Else
										cVend := M->LQ_VEND 								
									Endif                                                   
								Else
									cVend := M->LQ_VEND								
								Endif
							EndIf				        	
				        	
				        	oMoviVp:AddItem (n,aCols[n][nPosProd],aCols[n][nPosQtda],M->LQ_LOJA,cVend,M->LQ_CLIENTE,M->LQ_EMISSAO  )						        							        	
	
				        	FWExecView(STR0198,'LOJA740', 3, , { || lVepe:=.T., lVepe},,30 )			        	
				        	
				        	If !lVepe				        		
								MsgAlert(STR0199)//"O movimento de venda perdida para este item não será gravado !"
								LA701RemVp()			    
							Endif
					    Endif
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Release 11.5 - Cartao Fidelidade 							    ³
						//³Se a funcionalidade de recarga de saldo em cartao fidelidade     ³
						//³estiver ativa,ao excluir um produto o array aRecSaldo sera limpo.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
					    If lLjcFid
					    	LaFunhDelS()
					    EndIf           
					EndIf
				EndIf
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Nao deixar dar um recall no item ja excluido e cancelado na impressora fiscal³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lVAssConc    
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Limitacao de 10.000,00 - Legislacao Paulista 	³                 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lExLegSP10 .AND. lExTotalCF
						If nPosEntrega > 0
							If ValType(aCols[n][nPosEntrega]) == "C"
								cEntrega := aCols[n][nPosEntrega]
							EndIf
						EndIf       
						
						If !LjNFFimVd()
							If LJXTpRetira(cEntrega)
								nVlrItemCF := aCols[n][nPosVlItem]
							EndIf
							lRet := Lj950SP10OK(LJXTotalCF() + nVlrItemCF, 2)
						EndIf
					EndIf

					// Validacao de modulos, P.E e Templates
					lRet := Lj7Call003(n, nPositem)					
					
					If lRet									
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Chama a funcao fiscal para desmarcar a delecao do item         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					   	If lR5 .AND. Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_GARANT"}) > 0  
							nGarant	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_GARANT"})][2]
						EndIf						
						MaFisDel( n, .F. )
						If !lP7VlDev .AND. lR5 .AND. !Empty(aCols[n][nGarant])
							oGetVA:GoTo(n+1)
							MaFisDel(n, .F.)
							aCols[n, Len(aHeader)+1] := .F.
							oGetVA:GoTo(nBkLine)
						EndIf								

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Ajusta o array de detalhes                                     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Len( aColsDet ) >= n
							aColsDet[n][Len(aColsDet[n])] := .F.
							Lj7Detalhe(.F.)
						EndIf
					EndIf
					
					// Soma ao total dos impostos o item que anteriormente estava deletado...
					If cPaisLoc == "BRA"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Acerta o valor total do orcamento.                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nAuxTotal := MaFisRet(, "NF_TOTAL")
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Acrescenta o valor no SubTotal e Total                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nAuxTotal := LJ7T_Subtotal(2) + IIf( MaFisFound("IT", n), MaFisRet(n, "IT_TOTAL"), aCols[n][nPosVlItem] )
					EndIf
				Else                    
					MsgAlert(STR0231) // Não é permitido restaurar um item cancelado no modo concomitante!
					lRet := .F.				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Validacao de modulos, P.E e Templates ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Lj7Call003(n, nPositem)									
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿				
				//³Ao desfazer a exclusao de um item de venda,   ³
				//³descartar o movimento de venda perdida        ³
				//³relacionado.					                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
				If lR5 .AND. lVendaPerdida 				
			  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Obter numero do item pelo indice da colecao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		  			LA701RemVp()			    
				Endif
			EndIf
		EndIf
	EndIf
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizo variaveis da tela                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Lj7T_Subtotal( 2, nAuxTotal )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama a rotina para validar o desconto no total³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Lj7T_DescP( 2 ) > 0 .OR. Lj7T_DescV( 2 ) > 0
		 	If cTipoCalc == "4"
				Lj7ZeraDesc()
				lAtuImpFis		:= .T.	// Deve atualizar os valores totais e impostos
		 	Else
		 		Lj7PergDes()
		 	EndIf		
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso o Valor Total do Orcamento fique negativo ZERA o desconto ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aTotais[4,2] < 0
			Lj7T_DescP(2,0)
			Lj7T_DescV(2,0)
		EndIf
		
		If lAtuImpFis
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Na finalizacao da venda concomitante nao chama a ZeraPgos pois os objetos nao estao instanciados ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lEndVendCC
				Lj7ZeraPgtos()
			EndIf	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizo variaveis da tela                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Lj7T_Total( 2, Lj7T_Subtotal( 2 ) - Lj7T_DescV(2) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ao excluir o item recalcula todos os valores e impostos variaveis    ³
			//³Localizacoes                                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc <> "BRA"
				aTotImpsV := {}
				Lj7T_Subtotal( 2, 0 )
				Lj7T_Total( 2, 0 )
				
				nAuxTotal   := 0
				nVlrImpDisc := 0
				
				For nX  := 1 to Len(aCols)
					If !aCols[nX][Len(aCols[nX])]
						M->LR_DESC := aCols[nX][nPosVlDescP]
						nBKP := n
						n := nX
						lj7VlItem(3,nil,nil,nil,.T.)
						n := nBKP
					EndIf
					If aColsDet[nX][Len(aColsDet[nX])]
						Loop
					EndIf
					nAuxTotal  += IIf(MaFisFound("IT", nX), MaFisRet(nX, "IT_TOTAL"), aCols[nX][nPosVlItem])
				Next nX
				
				If !aCols[n][Len(aCols[n])]
					Lj7RecalImp(n,4)
				Else
					Lj7RecalImp(n,5)
				EndIf

				Lj7T_Subtotal( 2, nAuxTotal )
				Lj7T_Total( 2, LJ7T_SubTotal(2) )
				
				cMsg :=	STR0091 + TransForm( Lj7T_ImpsV( "3",2 ), PesqPict( "SLR", "LR_VALIMP1",,nMoedaCor ) ) + Space( 10 ) + ;	// "Total Impostos Incluidos "
				STR0092 + TransForm( Lj7T_ImpsV( "1",2 ), PesqPict( "SLR", "LR_VALIMP1",,nMoedaCor ) )						// "Total Impostos Discriminados"
				Lj7R_Rodape( cMsg )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Release 11.5 - Controle de Formularios 								  ³
				//³Apenas se a espécie do formulario escolhido pelo usuário no   	      ³
				//³inicio da venda for FCT-FACTURA,o valor do imposto sera discriminado.  ³ 				
				//³Paises:Chile/Colombia - F1CHI		 								  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lCFolLocR5 .AND. LjGRecFo() > 0 
					LjxDadosFo(LjGRecFo(),NIL,@cSigEspFo)
					If Rtrim(cSigEspFo) == "FCT" 		
						cMsg := STR0092+TransForm(A410Arred(Lj7T_ImpsV("1",2),"L1_VALIMP1",nMoedaCor),PesqPict("SLR","LR_VALIMP1",,nMoedaCor))//"Total Impostos Discriminados"			        		
			   		EndIf   		
				Else
					cMsg :=	STR0091 + TransForm( Lj7T_ImpsV( "3",2 ), PesqPict( "SLR", "LR_VALIMP1",,nMoedaCor ) ) + Space( 10 ) + ;	// "Total Impostos Incluidos "
					STR0092 + TransForm( Lj7T_ImpsV( "1",2 ), PesqPict( "SLR", "LR_VALIMP1",,nMoedaCor ) )						// "Total Impostos Discriminados"			    	
				EndIf                                                                                                                                            
				
				Lj7R_Rodape( cMsg )				
				
			EndIf
		EndIf	
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se eh para fazer o controle da variavel lP7VlDev. Vide     ³
//³ comentarios da declaracao no inicio desta funcao                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContrPassou
	lP7VlDev := !lP7VlDev
EndIf
	     
If 	lRet .AND.  FindFunction("Lj7Mv_Desc")  .AND. 	Lj7Mv_Desc()   .AND. AliasIndic('MDT') 
	
	oMotivoDes := Lj7GetMot()
		
 	If (!oMotivoDes == Nil)  
	
 		// Verifica se retornou colecao de motivo com chave "n"
 		oMotivoDes:RmValida(n)
 	
 	EndIf   

EndIf

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Lj7CabOk ³ Autor ³ Vendas Cliente        ³ Data ³ 13/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa as validacoes dos Gets.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := LJ7CabOk( ExpO1 )                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 - Objeto da enchoice                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - Validou ou nao os campos da enchoice               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Lj7CabOk( oEnchoice )

Local lRet 	:= .T.		//Retorno da funcao

Do Case
   Case Empty(M->LQ_CLIENTE) .OR. ;
        Empty(M->LQ_LOJA)    .OR. ;
        Empty(M->LQ_VEND)
                        
	    Aviso(STR0019, STR0020,{STR0028}) //"Atenção"###"Faltam informar campos obrigatórios no cabeçalho da venda." ### "Ok"
	    oEnchoice:SetFocus()
	    lRet := .F.
   OtherWise
	    If !MaFisFound("NF")
		   MaFisIni( M->LQ_CLIENTE , M->LQ_LOJA , "C" , "S"  , ;
		             NIL           , NIL         , NIL , .F. , ;
		             "SB1"         , "LOJA701"   )
	    EndIf	
EndCase

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³LJ7SetKeysºAutor  ³ Vendas Cliente     º Data ³  02/10/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega/Retira as definicoes de teclado (SetKey)           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpL1 - True para Habilitar Setkey                         º±±
±±º          ³         False para Desabilitar SetKey                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Logico - o estado atual dos botoes de atalho.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701 - Inicializacao/Fechamento do Dialog Principal     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7SetKeys( lHabilita )
Local  nCount   := 0                // Variavel de loop

Static lLj7SKey := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna o valor da variavel publica, ja que no LOJA720 ³
//³(LOCXNF) ela eh alterada                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA" .AND. ProcName(1) == "LOJA720"
	bRefresh := {|| oGetVA:oBrowse:Refresh() }	// Bloco de codigo que sera chamado na funcao MafisRef (funcao fiscal)
EndIf

If ValType(lHabilita) == "L"
	lLj7SKey := lHabilita

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita/Desabilita SetKeys                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCount := 1 To Len( aFuncoes )
		Lj7F_Menu( nCount, lHabilita )
	Next nCount
EndIf
Return lLj7SKey

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7legenda ³ Autor ³ Vendas Cliente       ³ Data ³ 16/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Legenda da Venda Assistida                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Automacao Comercial										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7Legenda()

Local aLegenda := { {"BR_VERDE",	STR0021},; 	//"Orçamentos em aberto"
					{"BR_VERMELHO",	STR0022},; 	//"Vendas efetuadas"
					{"BR_AMARELO",	STR0023},; 	//"Orcamentos com reservas"
					{"BR_AZUL",		STR0024},; 	//"Pedidos encerrados"
					{"BR_PRETO",	STR0025},; 	//"Orcamentos em aberto vencidos"
					{"BR_MARROM",	STR0026},; 	//"Devoluções pendentes"
					{"BR_BRANCO",	STR0090},; 	//"Transação TEF desfeita"
					{"BR_LARANJA",	STR0129},; 	//"Orcamentos com Pedidos de Venda"
					{"BR_CINZA",	STR0135},; 	//"Orcamentos pagos no FrontLoja"
					{"BR_PINK",		STR0140},; 	//"Orcamentos Cancelados"
					{"BPMSEDT1",	STR0201} } //"Vendas Estornadas"		  //// estorno								
					
If FindFunction("P_LJ7051")
	P_LJ7051( 1 , @aLegenda )
EndIf

If FindFunction("U_LJ7051")
	U_LJ7051( 1 , @aLegenda )
EndIf



BrwLegenda(STR0027,STR0007,aLegenda) 			//"Orcamentos"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7Orcam  ºAutor  ³ Vendas Cliente     º Data ³  21/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chama o rdmake para impressao do orcamento                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Loja701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7Orcam()
Local cScrOrc 	:= SuperGetMV("MV_SCRORC")	//Nome do rdmake de impressao de orcamento
Local aRetLeg	:= LJAnalisaLeg(36)
Local lPreVenda	:= SuperGetMV("MV_LJPRVEN",,.F.)
	
If LjNfPafEcf(SM0->M0_CGC) 
	If lPreVenda .AND. LjMPreVend(SM0->M0_CGC)
		LJMsgLeg(aRetLeg)	
	Else	
		If FindFunction("LOJR210")
			LOJR210()
		EndIf
	EndIf     
Else
If LJAnalisaLeg(36)[1] .AND. LjMPreVend(SM0->M0_CGC)
		LJMsgLeg(aRetLeg)	
Else	
If ExistBlock(cScrOrc)
	ExecBlock(cScrOrc,.F.,.F.)
	EndIf
EndIf
EndIf


Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7ESTOQUEºAutor  ³ Vendas Cliente     º Data ³  23/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para consulta do estoque                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ7Estoque()

Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local nPosDtLocal  	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOCAL"})				// Posicao do local (armazem)
Local cProduto 		:= ""																		// Cod. do produto
Local oEstoque																					// Obj. dialog Estoque
Local lContinua     := .T.																		// Define se continua a execucao da funcao
Local xRet																						// Retorno do Ponto de Entrada LJ7045
 
If FindFunction("U_LJ7045")
	xRet  := U_LJ7045()
	If Valtype(xRet) == "L"
		If !xRet
			lContinua  := .F.
		EndIf
	EndIf
EndIf 
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se usar a consulta de estoque por filial, chama tela de consulta³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua .AND. lR5 .AND. SuperGetMV("MV_LJESTFL",,.F.) .AND. FindFunction("LJXEstoque()")
	LJXEstoque()
	lContinua  := .F.	
Endif

If lContinua
	If !Empty(aCols[n][nPosProd]) .AND. Len(aColsDet) >= n
		cProduto 	:= aCols[n][nPosProd]
		cLocal 		:= aColsDet[n][nPosDtLocal]
		
		DbSelectArea( "SB1" )
		DbSeek( xFilial() + cProduto )
		
		DbSelectArea( "SB2" )
		DbSeek( xFilial() + cProduto + cLocal )
		
		DbSelectArea( "SB0" )
		DbSeek( xFilial() + cProduto )
		
		DbSelectArea( "SB9" )
		DbSeek( xFilial() + cProduto + cLocal )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desabilita as teclas de atalho                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Lj7SetKeys(.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mostra dados do Produto.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oEstoque FROM 10, 16 TO 29, 73.5 TITLE STR0060;  //"Consulta Estoque"
		STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgVA
		
		//ÚÄÄÄÄÄÄÄÄ¿
		//³ Dados  ³
		//ÀÄÄÄÄÄÄÄÄÙ
		@	8, 2 TO	43, 187 OF oEstoque PIXEL
		@ 51, 2 TO	70, 187 OF oEstoque PIXEL
		@ 76, 2 TO 135, 187 OF oEstoque PIXEL
		
		@ 4,    2 SAY STR0061 	            SIZE	56, 7 OF oEstoque PIXEL  // Dados do Produto:
		@ 16,   4 SAY STR0062 				SIZE	21, 7 OF oEstoque PIXEL  // C¢digo
		@ 15,  26 MSGET SB1->B1_COD      	SIZE	49, 9 OF oEstoque PIXEL When .F.
		@ 16,  83 SAY STR0063 			    SIZE	25, 7 OF oEstoque PIXEL  // Unidade
		@ 15, 110 MSGET SB1->B1_UM       	SIZE	14, 9 OF oEstoque PIXEL When .F.
		@ 16, 137 SAY STR0064  				SIZE	18, 7 OF oEstoque PIXEL  // Grupo
		@ 15, 158 MSGET SB1->B1_GRUPO    	SIZE	14, 9 OF oEstoque PIXEL When .F.
		@ 30,   4 SAY STR0065 			    SIZE	32, 7 OF oEstoque PIXEL // Descri‡Æo
		@ 29,  36 MSGET SB1->B1_DESC     	SIZE   130, 9 OF oEstoque PIXEL When .F.
		@ 40, 335 TO 40, 335 OF oEstoque PIXEL
		@ 46,   3 SAY STR0066 + cLocal     SIZE	    60, 7 OF oEstoque PIXEL // "Estoque - Armazém "
		
		//ÚÄÄÄÄÄÄÄÄ¿
		//³ Saldo  ³
		//ÀÄÄÄÄÄÄÄÄÙ
		@ 57,   4 SAY STR0067	 SIZE 21, 7 OF oEstoque PIXEL  // Inicial
		@ 56,  25 MSGET SB9->B9_QINI Picture PesqPict("SB9","B9_QINI") SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 57,  89 SAY STR0068 SIZE 18, 7 OF oEstoque PIXEL  // Atual
		@ 56, 107 MSGET SaldoSb2() Picture PesqPict("SB2","B2_QATU") SIZE 49, 9 OF oEstoque PIXEL When .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄ¿
		//³ Precos	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÙ
		@ 71,  3 SAY STR0069            SIZE 53, 7 OF oEstoque PIXEL // Pre‡os de Venda:
		@ 82,  6 SAY "1 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 93,  6 SAY "2 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 103, 6 SAY "3 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 122, 6 SAY "5 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 83, 93 SAY "6 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 103,93 SAY "8 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 93, 93 SAY "7 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 112,93 SAY "9 -"    SIZE 11, 7 OF oEstoque PIXEL
		@ 112, 6 SAY "4 -"    SIZE 11, 7 OF oEstoque PIXEL
		
		@ 82,  18 MSGET SB0->B0_PRV1 Picture PesqPict("SB0","B0_PRV1",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 91,  18 MSGET SB0->B0_PRV2 Picture PesqPict("SB0","B0_PRV2",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 101, 18 MSGET SB0->B0_PRV3 Picture PesqPict("SB0","B0_PRV3",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 111, 18 MSGET SB0->B0_PRV4 Picture PesqPict("SB0","B0_PRV4",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 121, 18 MSGET SB0->B0_PRV5 Picture PesqPict("SB0","B0_PRV5",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 82, 106 MSGET SB0->B0_PRV6 Picture PesqPict("SB0","B0_PRV6",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 91, 106 MSGET SB0->B0_PRV7 Picture PesqPict("SB0","B0_PRV7",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 101,106 MSGET SB0->B0_PRV8 Picture PesqPict("SB0","B0_PRV8",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		@ 111,106 MSGET SB0->B0_PRV9 Picture PesqPict("SB0","B0_PRV9",_PICTURE,1) SIZE 49, 9 OF oEstoque PIXEL When .F.
		DEFINE SBUTTON FROM 010,192 TYPE 1 ACTION oEstoque:End() ENABLE OF oEstoque
		
		ACTIVATE MSDIALOG oEstoque CENTERED
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Habilita as teclas de atalho                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Lj7SetKeys(.T.)
	Else
		Aviso( STR0056, STR0070, {STR0028} ) //"Atenção" ### "Selecione um produto na tela de vendas e então chame essa rotina novamente." ### "Ok"
	EndIf
EndIf
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7Recebe ºAutor  ³ Vendas Cliente     º Data ³  22/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chama a funcao de Recebimentos                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nExp1 - Opcao selecionada no aRotina                       º±±
±±º          ³ oExp2 - Objeto Listbox com as condicoes de pagamento       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ7Recebe( nOpc, oTitulo )

Local lRet := .F.									    // Retorno da funcao
Local aRet												// Array com os dados retornados
Local nI												// Controle de loop
Local aHeader											// Dados do cabecalho
Local nVlrTotal											// Valor total
Local cMV_LJRECEB := SuperGetMV("MV_LJRECEB")			// Param. que indica se o recebimento esta ativo
Local cPicE1_Val := PesqPict("SE1", "E1_VALOR", 13)		// Pictures usadas para a edicao dos valores
Local cPicE1_Mul := PesqPict("SE1", "E1_MULTA", 13)		// Pictures usadas para a edicao dos valores
Local cPicE1_Jur := PesqPict("SE1", "E1_JUROS", 13)		// Pictures usadas para a edicao dos valores
Local cPicE1_Des := PesqPict("SE1", "E1_DESCONT", 13)	// Pictures usadas para a edicao dos valores
Local cCodCli	 := Space(TamSx3("A1_COD")[1])			// Variavel para receber o codigo do cliente da rotina de recebimento de titulos
Local cLojaCli	 := Space(TamSx3("A1_LOJA")[1])		// Variavel para receber a loja do cliente da rotina de recebimento de titulos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - SmartClient HTML³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction ("LjChkHtml")
	If LjChkHtml()
		FwAvisoHtml()
		Return lRet
	EndIf
EndIf
If !lRecebe .AND. nOpc==3

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desabilita SetKeys      									 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Lj7SetKeys(.F.)
	If Aliasindic("SLV")
		lRecebe	:= .T.
	EndIf
	aRet := LJReceb( @cCodCli, @cLojaCli )
	If aRet[1] > 0
	     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza as informacoes do cliente na tela de venda assistida com o cliente que foi       ³
		//³ selecionado os titulos                                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M->LQ_CLIENTE	:= cCodCli
		M->LQ_LOJA		:= cLojaCli
		M->LQ_NOMCLI 	:= Posicione("SA1",1,xFilial("SA1")+cCodCli+cLojaCli,"SA1->A1_NOME")
	     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o Valor Recebido > 0  Armazena o valor recebido, para permitir a baixa parcial do titulo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nVlrTotal := 0
		aTitulo := {}
		For nI := 1 To Len(aRet[2])
			If aRet[2][nI][1]
				AAdd(aTitulo, AClone(aRet[2][nI]))
				nVlrTotal += aRet[2][nI][10]
			EndIf
		Next nI
		lRecebe := .T.
		LJRecHeade(cMV_LJRECEB,, @aHeader)
		oTitulo:SetArray(aTitulo)
		oTitulo:aHeaders := aHeader
		oTitulo:bLine := {|| { aTitulo[oTitulo:nAt][2],;
							   aTitulo[oTitulo:nAt][3],;
							   aTitulo[oTitulo:nAt][4],;      
							   aTitulo[oTitulo:nAt][5],;
							   Transform(aTitulo[oTitulo:nAt][ 6],cPicE1_Val),;
							   Transform(aTitulo[oTitulo:nAt][ 7],cPicE1_Mul),;
							   Transform(aTitulo[oTitulo:nAt][ 8],cPicE1_Jur),;
							   Transform(aTitulo[oTitulo:nAt][ 9],cPicE1_Des),;
							   Transform(aTitulo[oTitulo:nAt][10],cPicE1_Val) }}
		oTitulo:lVisible := .T.
		oTitulo:Refresh()
		lRet := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizar o valor total³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Lj7T_SubTotal( 2, nVlrTotal )
		Lj7T_Total( 2, Lj7T_Subtotal( 2 ) )
		
		If lMvLjPdvPa
			Lj7aTitSet(aRet)
		EndIf
	Else
		lRecebe	:= .F.
	EndIf
	If lRecebe .AND. !MaFisFound()
		MaFisIni(M->LQ_CLIENTE, M->LQ_LOJA, "C", "S", Nil, Nil, Nil, .F., "SB1", "LOJA701")
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita SetKeys      									     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Lj7SetKeys(.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Refresh no campo condicao de pagamento na interface         ³
//³do venda assistida visando habilitar ou desabilitar o campo ³
//³caso exista validacao no X3_WHEN do campo LQ_CONDPG.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oCondPg:Refresh()

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7AvalCreºAutor  ³ Vendas Cliente     º Data ³ 15/09/2003  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a avaliacao do credito do cliente                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ7AvalCred(nTipo)

Local aRetValue := {.T., ""}					// Retorno da avaliação de credito
Local cMsg      := ""							// Mensagem da nao aprovacao do credito
Local nSaldup   := 0							// Total das parcelas com vencto em ddatabase.
Local nPos      := 0							// Contador do For para aPgtos
Local lAnCred   := .F.							// Boleano utilizado para controle do fluxo logico da rotina
Local cCredLj   := SuperGetMV( "MV_CREDLJ" )	// Indica se analise de credito deve ser feita por cliente ou loja
Local cCliPad   := SuperGetMV( "MV_CLIPAD" )	// Cliente Padrao
Local cLojPad   := SuperGetMV( "MV_LOJAPAD" )	// Loja do Cliente Padrao

Default nTipo := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ignorar a analise de credito para cliente "padrao"       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->LQ_CLIENTE + M->LQ_LOJA == cCliPad + cLojPad .OR. Upper(cCredLj) == "N"
	lAnCred	:= .F.
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ignorar a analise de credito quando pagamento for em dinheiro ³
	//|pois codigo do consumidor permite tal venda                   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nPos := 1 to Len(aPgtos)
		If !IsMoney(aPgtos[nPos][_FORMAPGTO]) 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento para nao avaliar o credito de clientes que 	  ³
			//³ estejam pagando a venda com cartao de credito ou debito   ³
			//³ cuja o cadastro da administradora financeira nao esteja   ³
			//³ com com o campo financiamento proprio = "SIM".            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (aPgtos[nPos][_FORMAPGTO]$_FORMATEF .AND. lUsaTef) 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Funcao para selecionar a administradora financeira. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Lj7InfPgtos(nTipo)
				
				If Posicione("SAE",1,xFilial("SAE")+SubStr(AllTrim(aPgtos[nPos][4][5]),1,3),"AE_FINPRO") == "S"			
					lAnCred	:= .T. // Analisar o credito
					nSaldup += aPgtos[nPos][2]
				EndIf
			Else
				lAnCred	:= .T. // Analisar o credito
				nSaldup += aPgtos[nPos][2] 
			EndIf
		Endif	
	Next nPos
EndIf

If ExistBlock( "LJ7014" ) .AND. lAnCred
	lAnCred := ExecBlock("LJ7014" , .F., .F., {M->LQ_CLIENTE, M->LQ_LOJA, nSaldup, aPgtos})
EndIf

If LJProfile(1) .AND. lAnCred
	aRetValue[1] := MaAvalCred(M->LQ_CLIENTE, M->LQ_LOJA, nSaldup, 1, .F., @aRetValue[2])
	If ( SuperGetMV("MV_LJVCRED",, "1") == "1" )  // valida se verifica analise de crédito pelas regras do sigaloja
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek(xFilial("SA1") + M->LQ_CLIENTE +M->LQ_LOJA)
			If (SA1->A1_SALDUP + nSalDup) > SA1->A1_LC .AND. SA1->A1_RISCO <> "A"
				aRetValue[1] := .F.
				aRetValue[2] := "01"		                
			EndIf
		EndIf
	EndIf
	If !Empty(aRetValue[2])
		If aRetValue[2] == "01"
			cMsg := STR0073 //"01-Sem Limite de Crédito"
		ElseIf aRetValue[2] == "04"
			cMsg := STR0074 //"04-Limite de Crédito Vencido"
		Else
			cMsg := STR0075 //"99-Outros"
		EndIf
		MsgStop(cMsg)
	EndIf
EndIf

Return( aRetValue )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7XSL1   ºAutor  ³ Vendas Cliente     º Data ³  30/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Semafaro para fechamento de orcamentos filhos              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ Lj7XSL1(cTipo)											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³	cTipo = Comando, sendo:									  º±±
±±º          ³	"C" - Cria o arquivo                    				  º±±
±±º          ³	"D" - Deleta o arquivoo                    				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Resultado do comando                                       º±±
±±º          ³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Loja701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7XSL1( cTipo )

Local cExt    := 'LJ7'
Local cImpArq := Space(10)
Local nI      := 0
Local cArq    := SL1->L1_FILIAL+SL1->L1_NUM
Local aDirect 
Local lRet    := .T.

cArq := StrTran(Alltrim(cArq)," ","")      // Faz o tratamento no nome do arquivo

If cTipo == "C"
	LJ7ChkSL1Dir()
	cImpArq := STR0076+SL1->L1_NUM						// "Orcamento   :"
	cImpArq += STR0077+DToC(Date())+CRLF				// "Data        :"
	cImpArq += STR0078+Time()+CRLF						// "Hora        :"
	cImpArq += STR0079+Str(SL1->(RECNO()),9)+CRLF		// "Registro SL1:"
	nHdlLJ7 := FCreate(LOG_DIR+cArq+"."+cExt)
	If !Empty(Ferror())
	    LJMsgRun(STR0080+SL1->L1_NUM+STR0081,,{|| Inkey(2)}) 	//'Orcamento '###' já sendo finalizado por outra estação...'
	    lRet:=.F.
	    MsUnlockAll()
    Else
		FWrite( nHdlLJ7, cImpArq )
	EndIf
ElseIf cTipo == "D"
	If File(LOG_DIR+cArq+"."+cExt)
		FClose( nHdlLJ7 ) 
		FErase(LOG_DIR+cArq+"."+cExt)
	EndIf	
ElseIf cTipo == "L"  //Limpa
	aDirect := Directory(LOG_DIR+"*.*")
    For nI := 1 to Len(aDirect)
		If File( LOG_DIR+aDirect[nI][1] )
			FErase(LOG_DIR+aDirect[nI][1])
		EndIf
	Next nI
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ChkLogDir³ Autor ³ Vendas Cliente        ³ Data ³ 26/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica a existencia do diretorio de Log                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOJA701                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LJ7ChkSL1Dir()

If __lFirstLJ7
	MakeDir("\AUTOCOM")
	MakeDir("\AUTOCOM\LJ7"+cEmpAnt+StrTran(Alltrim(cFilAnt)," ",""))
	__lFirstLJ7 := .F.
EndIf

Return(NIL)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7DetCli ³ Autor ³ Vendas Cliente        ³ Data ³ 07/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Chama a tela de historico                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1 := Cliente pertencente a Venda                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOJA701                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Lj7DetCli( cCliente )

Local nPosProduto 	:= aScan( aHeader, { |x| x[2] == "LR_PRODUTO" } )		// Posicao do produto no aHeader
Local nTamA3		:= TamSx3("LQ_NOMVEND")[1] 								// Tamanho do campo LQ_NOMVEN
Local nTamA1		:= TamSx3("LQ_NOMCLI")[1] 								// Tamanho do campo LQ_NOMCLI
Private nFolder 	:= 1 													// Variavel utilizada na funcao TkHistLoj

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava situacao da venda atual                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaFisSave()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita as teclas de atalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj7SetKeys(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a tela do historico                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TkHistLoj( cCliente, IIf( aCols[ n, Len(aCols[n]) ], "", aCols[n,nPosProduto] ), Nil )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura venda                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaFisRestore()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os campos virtuais                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M->LQ_NOMVEND := PadR(Posicione( "SA3",1,xFilial("SA3")+M->LQ_VEND,"SA3->A3_NOME" ), nTamA3, " " )
M->LQ_NOMCLI  := PadR(Posicione( "SA1",1,xFilial("SA1")+M->LQ_CLIENTE+M->LQ_LOJA,"SA1->A1_NOME" ), nTamA1, " " )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita as teclas de atalho                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj7SetKeys(.T.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ LOJA701  ºAutor  ³ Vendas Cliente     º Data ³  08/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se os campos das tabelas SL1->SLQ e SL2->SLR      º±±
±±º          ³ criados corretamente                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cExp1 := Tabela 01 para verificacao de campos              º±±
±±º          ³ cExp2 := Tabela 02 para verificacao de campos              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CheckCampos( cTabela1, cTabela2 )

Local nI			:= 0									// Variavel para o laco do FOR NEXT
Local aStru1		:= &(cTabela1)->(dbStruct())			// Estrutura dos campos da primeira tabela
Local aStru2		:= &(cTabela2)->(dbStruct())			// Estrutura dos campos da segunda tabela
Local cMensagem		:= ""									// Campos com irregularidades SL1->SLQ e SL2->SLR
Local cMensagem2	:= ""									// Campos com irregularidades - não existem no SX3

SX3->(DbSetOrder(2))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os campos da Tabela1 existem na Tabela2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len(aStru1)
	If AScan(aStru2, {|x| Substr(x[1],4,999) == Substr(aStru1[nI][1],4,999)}) == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o campo for de usuario ou de template, mostra a mensagem³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SX3->(DbSeek(aStru1[nI][1]))
			If SX3->X3_PROPRI $ "UT"
				cMensagem += aStru1[nI][1]+","
			EndIf
		Else
			cMensagem2 += aStru1[nI][1]+","
		EndIf
	EndIf
Next nI
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os campos da Tabela2 existem na Tabela1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len(aStru2)
	If AScan(aStru1, {|x| Substr(x[1],4,999) == Substr(aStru2[nI][1],4,999)}) == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o campo for de usuario ou de template, mostra a mensagem³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SX3->(DbSeek(aStru2[nI][1]))
			If SX3->X3_PROPRI $ "UT"
				cMensagem += aStru2[nI][1]+","
			EndIf
		Else
			cMensagem2 += aStru2[nI][1]+","
		EndIf
	EndIf
Next nI
If !Empty(cMensagem)
	// "Atenção", "Ao criar um campo na tabela SL1/SL2 é necessário criá-lo também exatamente igual na tabela SLQ/SLR respectivamente. Por favor, revise-os."
	Aviso(STR0015, STR0094 + CRLF + cMensagem, {"Ok"})
EndIf
If !Empty(cMensagem2)
	// "Atenção", "Os campos abaixo existem na tabela mas não foram encontrados no dicionário de dados. Por favor, revise-os."
	Aviso(STR0015, STR0095 + CRLF + cMensagem2, {"Ok"})
EndIf

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7Atalho ºAutor  ³ Vendas Cliente     º Data ³  01/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Controle das teclas de atalho na toolbar                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ Lj7Atalho(ExpN1)   									      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1 - sequencial da tecla de atalho                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Tecla de atalho                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7Atalho( nAtalho )

Local aRet   := {}	// Retorno da funcao

If nAtalho == 5
   aRet  := {5,"Ctrl+E"}
ElseIf nAtalho == 6
   aRet  := {6,"Ctrl+F"}
ElseIf nAtalho == 7
   aRet  := {7,"Ctrl+G"}
ElseIf nAtalho == 8
   aRet  := {8,"Ctrl+H"}   
ElseIf nAtalho == 9
   aRet  := {9,"Ctrl+I"}      
ElseIf nAtalho == 10
   aRet  := {10,"Ctrl+J"}     
ElseIf nAtalho == 11
   aRet  := {11,"Ctrl+K"}  
ElseIf nAtalho == 12
   aRet  := {12,"Ctrl+L"}  
ElseIf nAtalho == 13
   aRet  := {13,"Ctrl+M"}     
ElseIf nAtalho == 14
   aRet  := {14,"Ctrl+N"}     
ElseIf nAtalho == 15
   aRet  := {15,"Ctrl+O"}     
ElseIf nAtalho == 16
   aRet  := {16,"Ctrl+P"}     
ElseIf nAtalho == 17
   aRet  := {17,"Ctrl+Q"}     
ElseIf nAtalho == 18
   aRet  := {18,"Ctrl+R"}     
ElseIf nAtalho == 19
   aRet  := {19,"Ctrl+S"}     
ElseIf nAtalho == 20
   aRet  := {20,"Ctrl+T"}     
EndIf
   
Return (aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7Canc   ºAutor  ³ Vendas Cliente     º Data ³  02/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe cupom fiscal aberto antes de iniciar a   º±±
±±º          ³operação de venda                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³lExp1 := Habilita/Desabilita pergunta de confirmacao do     º±±
±±º          ³         cancelamento.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA - Venda Assistida Concomitante                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7Canc( lPergunt )

Local lRet		 := .F.
Local lCancelou	 := .F.
Local cRetorno	 := " "
Local lCancela	 := .T.

DEFAULT lPergunt := .F.

nRet := IFStatus( nHdlECF, '5', @cRetorno )
If nRet = 7
	If !lPergunt      	//Cancelo sem efetuar a pergunta
		Aviso(STR0100,STR0101,{STR0102}) //"Problemas com o ECF" - "Existe um Cupom Fiscal em aberto e será cancelado!" - "OK"
	    lCancela := .T.
	Else
		//Pergunto antes de cancelar
		If 1 == MsgYesNo(STR0100) //"Problemas com o ECF" - "Existe um Cupom Fiscal em aberto, deseja efetuar o cancelamento e abandonar a venda?" - "Sim" "Não"
 		   lCancela := .T.
		Else 
 		   lCancela := .F.
		EndIf
	EndIf
	If lCancela  
		nRet := IFCancCup( nHdlECF )
		If Lj7VerCmd( nRet )
			lRet := .T.
		Else
			lRet := .F.
		EndIf    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Da um tempo para a impressora fazer a impressao do cancelamento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Inkey(8) 
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Todos os cancelamentos de cupom irao chamar esta função, portanto abrimos um PE para gravação de logs³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("L7CAN")
	ExecBlock("L7CAN",.F.,.F.,{lCancelou})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se foi efetuada a pergunta para o usuário devo tratar se a resposta foi sim ou nao para o programa que chamou³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPergunt
   lRet := lCancela
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7VldF4   ³ Autor ³ Vendas Cliente       ³ Data ³ 16/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao da opcao de F4 (Gravacao)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Automacao Comercial										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjVldF4()

Local lRet		:= .T.		//Retorno da funcao   
Local cCampo	:= ReadVar()

lRet := ((!Empty(cCampo) .AND. SubStr(cCampo,1,5) <> "M->LR") .OR. Empty(cCampo) )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7VldNCC  ³ Autor ³ Vendas Cliente       ³ Data ³ 20/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao da NCC no orcamento F4 (Gravacao)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Parametros³ ExpN1 := Indica que tipo de operacao esta sendo realizada  |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Retorno   ³ Retorna Verdadeiro ou Falso                                |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Automacao Comercial										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7VldNCC( nOpc )
Local lRet 			:= .F.

// VerIfica se foi usada NCC e desconsidera se for orcamento
// se o usuario desejar. 
If nNCCUsada > 0 
    lRet := MsgYesNo( STR0134 )		// "A Nota de Credito (NCC) sera desconsiderada ao gravar o orcamento e as parcelas serao recalculadas de acordo com a condicao de pagamento. Deseja continuar?"
	If lRet
		nNCCUsada := 0
		LJ7VldCond( M->LQ_CONDPG, @cDescCondPg, @oDescCondPg, @oPgtos, "" )
		Lj7lAtuCond( .T. )	
		Lj7CondPg( 2, M->LQ_CONDPG,, ( ! nNCCUsada > 0 ))
		Lj7AjustaTroco()	

		If lVisuSint
			oPgtosSint:Refresh()
		EndIf
			
		oPgtos:Refresh()
	EndIf
Else
	lRet := .T.
EndIf
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7PergDes ³ Autor ³ Vendas Cliente       ³ Data ³ 25/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a tela de desconto, se eh pelo valor, % ou zera     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJA701             	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7PergDes()

Local oDescWnd						// Objeto da tela de Desconto
Local oFntDesc						// Objeto que define a fonte
Local oFntDesc1						// Objeto que define a fonte
Local oDescSay1						// Objeto com o label
Local oDescSay2						// Objeto com o label
Local oDescRad						// Objeto radio, para selecionar a opcao desejada

//Local nDescRad	:= 1				// Valor da opcao escolhida
Local nOpcA		:= 1				// Opcao de confirmacao do usuario
Local nValorDesc:= 0				// Recalcula o valor do desconto se manteve a opcao por percentual
Local cBitMap 	:= "PROJETOAP"		// Imagem utilizada na caixa de dialogo
Local lIpiLiq   := .F.				// Controla se existe algum produto com IPI Liquido
Local nX		:= 0				// Contador do For
Local nPosProd 	:= aScan( aHeader, { |x| x[2] == "LR_PRODUTO" } ) // Retorna a posicado do "LR_PRODUTO"

While ++nX <= Len(aCols)
	If MaFisRet( nX, "IT_VALIPI" ) > 0
		If !aCols[nX, Len(aHeader)+1] .AND. !Empty(aCols[nX, nPosProd])
			If MaFisRet( nX, "IT_VALIPI" ) > 0
				SF4->( DbSetOrder( 1 ) )
				lIpiLiq := SF4->( DbSeek( xFilial( "SF4" ) + MaFisRet( nX, "IT_TES" ) ) ) .AND. ;
									SF4->F4_TPIPI == "L"
				
			EndIf
		EndIf
	EndIf
End
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se tiver apenas 1 produto na aCols e possuir algum produto com IPI, nao exibe a tela. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lIpiLiq .AND. nX > 2

	DEFINE FONT oFntDesc  NAME "Ms Sans Serif" BOLD
	DEFINE FONT oFntDesc1 NAME "Arial" SIZE 15, 20 BOLD
	
	DEFINE MSDIALOG oDescWnd TITLE STR0054 FROM 10, 10 TO 130, 360 OF GetWndDEFAULT() PIXEL STYLE DS_MODALFRAME	//"Desconto"
	@ 0 , 0 BITMAP oBmp RESNAME cBitMap oF oDescWnd SIZE 200,488 NOBORDER WHEN .F. PIXEL 
		
	@ 05, 07 SAY oDescSay1 VAR STR0106 SIZE 200, 10 PIXEL OF oDescWnd Font oFntDesc		// "Foi detectado uma alteração no desconto do Valor Total."
	@ 20, 07 SAY oDescSay2 VAR STR0107 SIZE 099, 10 PIXEL OF oDescWnd Font oFntDesc		// "Você deseja:"
	
	@ 30, 07 RADIO	oDescRad VAR nDescRad 3D SIZE 99, 10 PROMPT STR0108, ;	// "Manter o Valor do Desconto?"
					STR0109, STR0110 OF oDescWnd PIXEL		// "Manter a Porcentagem do Desconto?" | "Zerar o valor e a porcentagem?"
	
	DEFINE SBUTTON FROM 35, 135 TYPE 1 ACTION ( nOpcA := 1, IIF(LjValidPer(nDescRad),oDescWnd:End(),NIL) ) ENABLE PIXEL OF oDescWnd
	
	oDescWnd:LESCCLOSE := .F.
		
	ACTIVATE DIALOG oDescWnd CENTERED
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera o desconto no total³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Lj7T_DescP( 2,0 )
	Lj7T_DescV( 2,0 )
	Lj7T_Total( 2, LJ7T_SubTotal(2) )
EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7CONSEL ºAutor  ³ Vendas Cliente     º Data ³  06/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta de cheque eletrotico.                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1 := Indica que tipo de operacao esta sendo realizada  º±±
±±º          ³ ExpC1 := Retorna o conteudo do paramentro MV_TEFGRT        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Returna Verdadeiro ou Falso                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJ7CONSEL( nOpc, cTefGrt )
Local lRet := .F.								// Variavel de retorno da funcao.

If nOpc <> 2 .AND. cTefGrt <> "S" .AND. lUsaTef
	Do Case
		Case cTipTef == TEF_SEMCLIENT_DEDICADO
			LOJA010T("C")
			lRet := .T.
		Case cTipTef == TEF_COMCLIENT_DEDICADO
			LOJA012T()
			lRet := .T.
	EndCase
Else
	// "Atenção", "Para utilizar esta função, configurar o parâmetro MV_TEFGRT diferente 'S', 
	// ser um usuário TEF e estar na tela de atendimento. {OK}
	Aviso(STR0015, STR0116, {STR0102})
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7AtuPgtoºAutor  ³ Vendas Cliente     º Data ³  16/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualizacao da forma de pagamento                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj7AtuPgto( cAlterCond )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for lAlterOrc esta com a opção de alteracao de orc    ³
//³ entao a função de Lj7AtuPgto nao e chamada              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lAlterOrc
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se cAlterCond não foi preenchida, a Cond.Pgto nao foi alterada, portanto nao deve ser validada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If cAlterCond <>  M->LQ_CONDPG .AND. !Empty(cAlterCond) 
		LJ7VldCond(M->LQ_CONDPG,@cDescCondPg,@oDescCondPg,@oPgtos, @cAlterCond) 
	EndIf

	If lVisuSint
		oPgtosSint:Refresh()
	EndIf

	oPgtos:Refresh()
EndIf	

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Lj7VerifVeºAutor  ³ Vendas Cliente     º Data ³  27/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se a versao esta compativel para ser utilizada    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj7VerifVer()
Local lRet    := .T.       // Retorno da funcao 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se a versao do fonte contempla o tratamento do frete ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("LjxVerFret") .AND. LjxVerFret() >= 20060927
	If FindFunction("Lj7VerFret") .AND. Lj7VerFret() >= 20060927
		lRet  := .T.
	Else
	    lRet  := .F.
		Final(STR0120) 		//Atualizar LOJA701C E LOJXFUNC !!!
	EndIf
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³LjValidPerºAutor  ³ Vendas Cliente     º Data ³  14/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Realiza a validacao para desconto no aCols                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjValidPer(nOpcDesc)
Local aDesc 		:= {}				// Array com as informacoes de desconto
Local lRet 			:= .F.				// Retorno da funcao
Local nValorDesc 	:= 0				// Valor de desconto

DEFAULT nOpcDesc := 1					// Opcao escolhida

Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mantem o valor do desconto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nOpcDesc == 1
		nValorDesc := ( 100 * Lj7T_DescV(2) ) / LJ7T_SubTotal(2)
		aDesc := {"P",nValorDesc}      

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica permissao para desconto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LjProfile(11, Nil, aDesc, nValorDesc, Lj7T_DescV(2))
			Lj7T_DescP( 2, nValorDesc )
			Lj7T_Total( 2, LJ7T_SubTotal(2) - Lj7T_DescV(2) )
			nValorDesc	:= 0
			lRet := .T.
		EndIf		
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mantem o percentual do desconto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nOpcDesc == 2
		nValorDesc := ( LJ7T_SubTotal(2) * Lj7T_DescP(2) ) / 100
		aDesc := {"V",nValorDesc}      

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica permissao para desconto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LjProfile(11, Nil, aDesc, Lj7T_DescP(2), nValorDesc)
			Lj7T_DescV( 2, nValorDesc )
			Lj7T_Total( 2, LJ7T_SubTotal(2) - nValorDesc )
			nValorDesc	:= 0
			lRet := .T.
		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera o desconto no total³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nOpcDesc == 3
		Lj7T_DescP	( 2,0 )
		Lj7T_DescV	( 2,0 )
		Lj7T_Total	( 2, LJ7T_SubTotal(2) )		
		lRet := .T.
EndCase                

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjDocSeq  ºAutor  ³ Vendas Clientes    º Data ³ 09/11/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para verificar a integridade do numero sequencial de º±±
±±º          ³notas fiscais, armazenado no MV_DOCSEQ.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjDocSeq()
Local aArea		:= GetArea()				// Armazena o posicionamento atual
Local aAlias	:= {"SD1","SD2","SD3"}		// Tabelas que utilizam controle de sequencia de documentos
Local aAreaTmp	:= {}						// Armazenamento temporario das areas utilizadas
Local cBusca	:= ""						// String para busca pelo ultimo sequencial
Local lRet		:= .T.						// Retorno da funcao
Local cMax		:= ""						// Maior documento encontrado entre as tabelas
Local cDoc		:= ""						// Maior documento encontrado para cada tabela
Local nX		:= 0						// Auxiliar de loop
Local nTamSeq	:= 0						// Tamanho do campo de controle de sequencia

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o usuario utiliza numeracao especifica, utilizando o ponto³
//³de entrada xProxNum, nao faz validacao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("XPROXNUM")
	RestArea(aArea)
	Return .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Le o tamanho dos campos de sequencial e monta a string      ³
//³com este tamanho para busca pelo ultimo sequencial utilizado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTamSeq	:= TamSx3("D3_NUMSEQ")[1]
cBusca := Replicate("z",nTamSeq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Le o maior numero sequencial existente entre os documentos³
//³de entrada (SD1), saida (SD2) e movimentacao de materiais ³
//³(SD3)                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aAlias)
	
	DbSelectArea(aAlias[nX])
	aAreaTmp := GetArea()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ordem do DocSeq nas tabelas SD1, SD2 e SD3³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSetOrder(4) 
	DbSeek(xFilial(aAlias[nX])+cBusca,.T.)
	DbSkip(-1)
	
	If &(PrefixoCPO(aAlias[nX]) + "_FILIAL") == xFilial(aAlias[nX])
		cDoc := &(PrefixoCPO(aAlias[nX]) + "_NUMSEQ")
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena o maior sequencial entre as tres tabelas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cDoc > cMax
		cMax := cDoc
	EndIf
	
	RestArea(aAreaTmp)   
	
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o proximo numero a partir do MV_DOCSEQ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cProx := Soma1(PadR(SuperGetMv("MV_DOCSEQ"),nTamSeq),,,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o MV_DOCSEQ esta gravado corretamente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cMax >= cProx
	lRet := .F.
	MsgStop(STR0127 + cMax + STR0128 ,"MV_DOCSEQ")	//"Problema no conteudo do parametro MV_DOCSEQ. O valor correto deveria ser: "###". A venda assistida não poderá ser executada até sua correção."
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7DefLeg ºAutor  ³Vendas Clientes     º Data ³  24/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Define as cores das Legendas                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj7DefLeg()
Local aCores	:= {}																			//Array com as validacoes e cores da Legenda
Local lLjPedVe	:= SuperGetMV("MV_LJPEDVE", NIL, .F.)											//Verifica se utiliza emissao de Pedidos de Venda
Local lPosPed	:= SL1->(FieldPos("L1_PEDRES")) > 0 .AND. SLQ->(FieldPos("LQ_PEDRES")) > 0	//Verifica se os campos L1_PEDRES e LQ_PEDRES estao criados

Aadd(aCores, {'!Empty(L1_DOC) .AND. !Empty(L1_SERIE) .AND. AllTrim(L1_STATUS) == "T"  .AND. (FieldPos("L1_STATUES") = 0 .Or. Empty(L1_STATUES))'																					,"BR_BRANCO"	})	//"Transação TEF desfeita"
Aadd(aCores, {'!Empty(L1_DOC) .AND. !Empty(L1_SERIE) .AND. L1_STATUS <> "D" .AND. L1_STATUS <> "F"   .AND. (FieldPos("L1_STATUES") = 0 .Or. Empty(L1_STATUES))'  																	,"BR_VERMELHO"	})	//"Vendas efetuadas"
Aadd(aCores, {'FieldPos("L1_STATUES")> 0 .and. !Empty(L1_STATUES)',"BPMSEDT1"     })    //"Vendas estornadas"  -   estorno
Aadd(aCores, {'Empty(L1_DOC) .AND. Empty(L1_RESERVA) .AND. dDataBase<=L1_DTLIM .AND. L1_STATUS <> "D" .AND. IIf(SL1->(FieldPos("L1_STORC")) >0, L1_STORC <> "C", .T.)   .AND. (FieldPos("L1_STATUES") = 0 .Or. Empty(L1_STATUES))'	,"BR_VERDE"		})	//"Orçamentos em aberto" 

If lLjPedVe .AND. lPosPed
	Aadd(aCores, {'Empty(L1_DOC) .AND. !Empty(L1_RESERVA) .AND. Empty(L1_DOCPED) .AND. L1_STATUS <> "D" .AND. Empty(L1_PEDRES)'											,"BR_AMARELO"	})	//"Orcamentos com reservas"
	Aadd(aCores, {'Empty(L1_DOC) .AND. !Empty(L1_RESERVA) .AND. Empty(L1_DOCPED) .AND. L1_STATUS <> "D" .AND. !Empty(L1_PEDRES)'										,"BR_LARANJA"	})	//"Orcamentos com Pedidos de Venda"
Else
	Aadd(aCores, {'Empty(L1_DOC) .AND. !Empty(L1_RESERVA) .AND. Empty(L1_DOCPED) .AND. L1_STATUS <> "D"'																,"BR_AMARELO"	})	//"Orcamentos com reservas"
EndIf

Aadd(aCores, {'Empty(L1_DOC) .AND.  Empty(L1_RESERVA) .AND. dDataBase>L1_DTLIM  .AND. L1_STATUS<>"D" .AND. IIf(SL1->(FieldPos("L1_STORC")) > 0 , L1_STORC <> "C" , .T.)',"BR_PRETO"		})	//"Orcamentos em aberto vencidos"
Aadd(aCores, {'Empty(L1_DOC) .AND. L1_TIPO=="P"       .AND. !Empty(L1_DOCPED)   .AND. L1_STATUS<>"D"  .AND. (FieldPos("L1_STATUES") = 0 .Or. Empty(L1_STATUES))'						   											,"BR_AZUL"		})	//"Pedidos encerrados" 
Aadd(aCores, {'L1_STATUS="D"'																												   							,"BR_MARROM"	})	//"Devoluções pendentes"
If LjNfPafEcf(SM0->M0_CGC) 
	Aadd(aCores, {'Empty(L1_DOC) .AND. SL1->(FieldPos("L1_STORC")) > 0 .AND. L1_STORC == "C"'																			,"BR_PINK" 		})	//"Orçamentos Cancelados"
Else
Aadd(aCores, {'Empty(L1_DOC) .AND. LjAnalisaLeg(6)[1] .AND. SL1->(FieldPos("L1_STORC")) > 0 .AND. L1_STORC == "C"'														,"BR_PINK" 		})	//"Orçamentos Cancelados"
EndIf

If SL1->(FieldPos("L1_NUMFRT")) > 0
	Aadd(aCores, {'L1_STATUS = "F" .AND. L1_SITUA = "FR" .AND. !Empty(L1_NUMFRT)   .AND. (FieldPos("L1_STATUES") = 0 .Or. Empty(L1_STATUES))'																						,"BR_CINZA"		})	//"Orcamnetos pagos no FrontLoja"
	Aadd(aCores, {'(!Empty(L1_DOC) .OR. !Empty(L1_DOCPED)) .AND. L1_STATUS = "F" .AND. Empty(L1_NUMFRT) .AND. !Empty(L1_NUMORIG)'										,"BR_AZUL"		})	//"Pedidos encerrados" 
EndIf
Return aCores

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj701VRegDºAutor  ³Vendas CRM          º Data ³  09/22/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que verifica a existencia  de registros dependentes  º±±
±±º          ³em outras tabelas. Retorna .T. se encontrado.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Tabelas de Cliente e Vendedor                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj701VRegD(cAliasCad)

Local lRet := .T.    //variavel que recebe .T. ou .F. da funcao ExistCpo()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//Verifica se o registro existe.					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAliasCad == "SA1" .AND.	!Empty(M->LQ_CLIENTE + M->LQ_LOJA)
	lRet := ExistCpo(cAliasCad,M->LQ_CLIENTE + M->LQ_LOJA,	1)
ElseIf cAliasCad == "SA3" .AND.	!Empty(M->LQ_VEND)
	lRet := ExistCpo(cAliasCad,	M->LQ_VEND, 1)
ElseIf cAliasCad == "SE4" .AND.	!Empty(M->LQ_CONDPG) .AND. !lAlterOrc
	lRet := ExistCpo("SE4",M->LQ_CONDPG)
EndIf

//Caso a consulta padrao F3 estiver aberta nao deixara executar 
If Type("InConPad") <> "U" .AND. InConPad
	lRet := .F.
EndIf

Return lRet            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7ZeraDescºAutor  ³Vendas CRM         º Data ³  09/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Zera o desconto nos itens do aCols e recalcula os impostos  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701													  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7ZeraDesc()

Local nX			:= 0																	// Contador do For
Local nPosDtDProp	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_DESCPRO"})			// Posicao do Desconto proporcional
Local nPosVlItem	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]// Posicao do Valor do item
Local nPosValDesc	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VALDESC"})][2]// Posicao do valor de desconto
// Caso seja tipocalc == 4 e localizado vai recalcular os impostos para os itens restantes
If Len(aCols) > 1 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera o desconto no total³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "BRA"
		Lj7T_DescP	( 2,0 )
		Lj7T_DescV	( 2,0 )
		Lj7T_Total	( 2, LJ7T_SubTotal(2) )	
	Else
		Lj7T_DescP( 2,0 )
		Lj7T_DescV( 2,0 )
		Lj7T_Total( 2, 0 )
		Lj7T_Subtotal( 2, 0 )
		For nX := 1 To Len(aCols)
			If !aColsDet[nX][Len(aColsDet[nX])]
				If aColsDet[nX][nPosDtDProp] > 0
				    If IsInCallStack("LJ7Venda") .AND. nRotina <> 4
						MaFisAlt("IT_VALMERC",aCols[nX][nPosVlItem],nX)
					Else
						MaFisAlt("IT_VALMERC",aCols[nX][nPosVlItem] + aCols[nX][nPosValDesc],nX)
					EndIf	
					aColsDet[nX][nPosDtDProp] := 0     
				EndIf	
				Lj7RecalImp(nX,1)
			EndIf	
		Next nX
	EndIF
EndIf

Return(Nil)          
       
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    Lj7Timer	³ Autor ³ Vendas Cliente        ³ Data ³15/06/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que define timer ler abastecimento e atualizar 	  ´±±
±±³mbrowse da tela de orcamentos                             			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil             											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj7Timer( oTimer, oMBrowse )

	Local nMil   	 := 1000                                // Valor para transformar em milesimos de segundos 
	Local nSegAt 	 := SuperGetMV("MV_PCLTMP",,10)         // Segundos que a tela de orçamentos será atualizada
	Local lExecTimer := SuperGetMV("MV_PCLAPE",,.F.)        // Define se o usuario de template usura o concentrador ionics APE

	If HasTemplate("PCL") .AND. lExecTimer
                                  
		DEFINE TIMER oTimer INTERVAL nMil*nSegAt ACTION Lj7Refresh( GetObjBrow(), oTimer ) Of oMBrowse   
		oTimer:Activate()  
                                               
	EndIF
	
Return NIL                

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    Lj7Refresh	³ Autor ³ Vendas Cliente        ³ Data ³15/06/09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que atualiza orcamentos automaticamente na tela  	  ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil             											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj7Refresh( oObjBrow, oTimer ) 
	oTimer:Deactivate()
	oObjBrow:Refresh()  
	oTimer:Activate()
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjConBonusºAutor  ³Vendas CRM          º Data ³  30/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta a bonificacao para a venda atual                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjConBonus()

Local aArea		:= GetArea()	   		 							// Armazena o posicionamento atual
Local aColsBon	:= {}					  							// aCols enviado a funcao de regra de descontos
Local aPosCpos	:= {1,2,3}											// Posicao dos campos codigo, quant. e TES no aColsBon
Local aBonus	:= {}												// Retorno da rotina de processamento de bonus

Local cCondPg	:= M->LQ_CONDPG										// Condicao de pagamento utilizada
Local cTabPreco	:= cTabPad											// Tabela de precos utilizada

Local nX		:= 0			   		 							// Auxiliar de loop 
Local nPos		:= 0												// Indice de pesquisa no aColsBon
Local nPProduto	:= aScan(aHeader,{|x|AllTrim(x[2])=="LR_PRODUTO"})	// Posicao do campo Codigo
Local nPQuant	:= aScan(aHeader,{|x|AllTrim(x[2])=="LR_QUANT"})	// Posicao do campo Quantidade
Local nPTotItem	:= aScan(aHeader,{|x|AllTrim(x[2])=="LR_VLRITEM"})	// Posicao do campo Total do item
Local nPTES		:= aScan(aHeaderDet,{|x|AllTrim(x[2])=="LR_TES"})	// Posicao do campo TES

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Sintetiza os produtos validos em um acols simplificado para a³
//³rotina de regra de bonificacao                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aCols)
	If !aTail(aCols[nX]) .AND. !Empty(aCols[nX][nPProduto])
		If (nPos:= aScan(aColsBon,{|x|x[1] == aCols[nX][nPProduto] .AND. x[3] == aColsDet[nX][nPTES]})) == 0
			AAdd(aColsBon,{aCols[nX][nPProduto],aCols[nX][nPQuant],aColsDet[nX][nPTES],.F.})
		Else
			aColsBon[nPos][2] += aCols[nX][nPQuant]
		EndIf
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa a regra de bonificacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aColsBon) > 0
	aBonus	:= LjxeRBonus(aColsBon,aPosCpos,M->LQ_CLIENTE,M->LQ_LOJA,cTabPreco,cCondPg)
EndIf

If Len(aBonus) > 0 
	LjTelaBon(aBonus)
Else
	MsgInfo(STR0146) //"Nenhum produto será bonificado para a venda atual"
EndIf

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj701X3VndºAutor  ³Vendas CRM          º Data ³  06/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o SX3 de acordo com o parametro MV_LJTPCOM, para     º±±
±±º          ³permitir a edicao do campo LQ_VEND ou LR_VEND               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA701 4                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj701X3Vnd(cTpComiss)

Local aArea		:= GetArea()
Local aAreaSX3	:= SX3->(GetArea())

DbSelectArea("SX3")
DbSetOrder(2)//X3_CAMPO

DbSeek("LQ_VEND")
RecLock("SX3",.F.)
If cTpComiss == "2" .OR. cTpComiss == "3"
	SX3->X3_VISUAL := "V"
Else
	SX3->X3_VISUAL := "A"
EndIf
MsUnLock()

RestArea(aAreaSX3)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Lj7VL2SERIE   ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do campo L2_NSERIE. A funcao LjVlrSerie foi        º±±
±±º          ³ substituida pela funcao LjVl2Serie                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nil                                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7VLRSERIE()	
	Local nPosQtd	:= aScan( aHeader, { |x| AllTrim(x[2]) == "LR_QUANT" } )
	
	If nPosQtd > 0 .AND. !Empty(&(ReadVar()))
		If aCols[N][nPosQtd] > 1
			Alert( STR0175 ) // "A quantidade desse produto não pode ser maior que 1, pois há um número de série atrelado a ele."
			aCols[N][nPosQtd] := 1
		EndIf
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Lj7VLRENTR    ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do campo LR_FDTENTR.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a data é válida ou não.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7VLRENTR()
	Local dDataEntrega	:= CToD( "//" )
	Local lValido		:= .F.
	Local cMensagem		:= ""	

	If ReadVar() == "M->LR_FDTENTR"
		dDataEntrega := &( ReadVar() )
	EndIf
	
	lValido := Lj7ValEntr( dDataEntrega, @cMensagem )
		
	If !lValido
		Alert( cMensagem )
	EndIf
Return lValido

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Lj7VLRMONT    ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do campo LR_FDTMONT.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a data é válida ou não.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7VLRMONT() 
	Local dDataMontagem	:= CToD( "//" )
	Local lValido		:= .F.
	Local cMensagem		:= ""

	If ReadVar() == "M->LR_FDTMONT"
		dDataMontagem := &( ReadVar() )
	EndIf
	
	lValido := Lj7ValMont( dDataMontagem, @cMensagem )
		
	If !lValido
		Alert( cMensagem )
	EndIf		
Return lValido

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Lj7ValEntr    ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação da data de entrega.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a data é válida ou não.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7ValEntr( dDataEntrega, cMensagem )
	Local nPosMontagem	:= aScan( aHeader, { |x| x[2] == "LR_FDTMONT" } )
	Local nPosEntrega	:= aScan( aHeader, { |x| x[2] == "LR_FDTENTR" } )	
	Local dDataMontagem	:= CToD( "//" )
	Local lValido		:= .F.
	
	If nPosMontagem > 0
		dDataMontagem := aCols[N, nPosMontagem]
	EndIf
	If nPosEntrega > 0 .AND. dDataEntrega == Nil
		dDataEntrega := aCols[N, nPosEntrega]
	EndIf
		
	lValido := Lj7ValEntMon( dDataEntrega, dDataMontagem, @cMensagem )
Return lValido

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Lj7ValMont    ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação da data de montagem.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a data é válida ou não.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7ValMont( dDataMontagem, cMensagem )
	Local nPosMontagem	:= aScan( aHeader, { |x| x[2] == "LR_FDTMONT" } )
	Local nPosEntrega	:= aScan( aHeader, { |x| x[2] == "LR_FDTENTR" } )	
	Local dDataEntrega	:= CToD( "//" )	
	Local lValido		:= .F.
	
	If nPosMontagem > 0 .AND. dDataMontagem == Nil
		dDataMontagem := aCols[N, nPosMontagem]
	EndIf
	If nPosEntrega > 0
		dDataEntrega := aCols[N, nPosEntrega]
	EndIf
		
	lValido := Lj7ValEntMon( dDataEntrega, dDataMontagem, @cMensagem )
Return lValido


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Lj7ValEntMon  ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do conjunto da data de entrega e montagem.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se o conjunto é válido ou não.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7ValEntMon( dDataEntrega, dDataMontagem, cMensagemErro )
	Local lValido	:= .T.

	If dDataEntrega != CToD( "//" ) .AND. dDataMontagem != CToD( "//" )
		If !dDataEntrega <= dDataMontagem
			lValido := .F.
			cMensagemErro := STR0176 // "Data de entrega deve ser igual ou menor que a data de montagem"
		EndIf
	EndIf	
Return lValido

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Lj7PegaMontagem ºAutor³ Vendas CRM      º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pega a data de montagem padrão.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProduto: Produto utilizado para pegar a data de montagem.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Data de montagem padrão.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7PegaMontagem( cProduto )
	Local aArea			:= GetArea()
	Local nDiasMontagem	:= GetNewPar( "MV_LJDIAMO", 0 )
	Local dDataMontagem := CTOD( "//" )
	Local nCount		:= 0
	
	If nDiasMontagem > 0
		DbSelectArea( "SB5" )
		DbSetOrder(1)
		If DbSeek( xFilial( "SB5" ) + cProduto )			
			If SB5->B5_MONTA == "1"		
				dDataMontagem := dDatabase
				// Só conta de segunda a sábado
				For nCount := 1 To nDiasMontagem
					dDataMontagem += 1
					If Dow( dDataMontagem ) == 0
						dDataMontagem += 1					
					EndIf
				Next
			EndIf
		EndIf
	EndIf
	
	RestArea( aArea )
Return dDataMontagem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Lj7PegaEntrega  ºAutor³ Vendas CRM      º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pega a data de entrega padrão.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cProduto: Produto utilizado para pegar a data de entrega.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Data de entrega padrão.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7PegaEntrega( cProduto )
	Local aArea			:= GetArea()
	Local nDiasEntrega	:= GetNewPar( "MV_LJDIAEN", 0 )
	Local dDataEntrega	:= CTOD( "//" )
	Local nCount		:= 0
	
	If nDiasEntrega > 0
		dDataEntrega := dDatabase
		For nCount := 1 To nDiasEntrega
			dDataEntrega += 1
			If Dow( dDataEntrega ) == 0
				dDataEntrega += 1					
			EndIf
		Next
	EndIf            
	
	RestArea( aArea )
Return dDataEntrega
                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Lj7HasDtEM    ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se a alteração para a geração de OS na gravação do  º±±
±±º          ³ orçamento, está ativa.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a alteração e os campos necessários existem.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7HasDtEM()
	Local aArea		:= GetArea()
	Local lHasDtEM	:= .F.
	
	DbSelectArea( "SX3" )
	DbSetOrder( 2 )
	lHasDtEM := DbSeek( "LR_FDTMONT" ) .AND. DbSeek( "LR_FDTENTR" )	
	
	RestArea( aArea )
Return lHasDtEM

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Lj7EliProdPed ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a eliminação do produto de um determinado pedido.     º±±
±±º          ³ Usado principalmente na troca, devolução ou eliminação de    º±±
±±º          ³ resíduo.                                                     º±±
±±º          ³ Se a OS não tiver mais produtos, ela é eliminada.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cPedido: Número do pedido responsável pelo item.             º±±
±±º          ³ cProduto: Código do produto a ser eliminado da OS.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nil                                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7EliProdPed( cPedido, cProduto )
	Local aAreaSC5			:= SC5->(GetArea())
	Local aAreaSL2			:= SL2->(GetArea())
	Local aArea				:= GetArea()
	Local nItensRestantes	:= 0
	Local aAApagar			:= {}
	Local nCount			:= 0
	Local cOrcamento		:= ""
	Local lLJ7057			:= ExistBlock( "LJ7057" )	// Ponto de entrada executado pouco antes da exclusão da ordem de serviço. Inicialmente disponibilizado para que o cliente possa cancelar algum agendamento que foi feito para a OS

	// Verifica se o pedido tem orçamento no loja
	DbSelectArea( "SC5" )
	DbSetOrder( 1 )
	
	If DbSeek( xFilial( "SC5" ) + cPedido )
		cOrcamento := SC5->C5_ORCRES
		
		// Procura o orçamento pai que gerou o pedido
		DbSelectArea( "SL2" )
		DbSetOrder( 1 )
		
		If DbSeek( xFilial( "SL2" ) + cOrcamento )
			cOrcamento := SL2->L2_NUM		
			// Acha a ordem de servico amarrada ao orçamento do loja
			DbSelectArea( "AB6" )
			DbSetOrder( 5 )
			
			If DbSeek( xFilial( "AB6" ) + cOrcamento )
				// Para cada ordem de servico existente
				While	xFilial( "AB6" )	== AB6->AB6_FILIAL .AND.;
						cOrcamento			== AB6->AB6_NUMLOJ
						
					nItensRestantes	:= 0
					aAApagar		:= {}
						
					// Pega os itens que devem ser apagados
					DbSelectArea( "AB7" )
					DbSetOrder( 1 )
					
					If DbSeek( xFilial( "AB7") + AB6->AB6_NUMOS )
						While	xFilial( "AB7" )	== AB7->AB7_FILIAL	.AND.;
								AB6->AB6_NUMOS		== AB7->AB7_NUMOS
							If AB7->AB7_CODPRO == cProduto
								aAdd( aAApagar, AB7->(Recno()) )
							Else
								nItensRestantes += 1
							EndIf
							AB7->(DBSkip())
						End						
					EndIf  

					// Apaga os itens que devem ser apagados					
					If Len( aAApagar ) > 0
						For nCount := 1 To Len( aAApagar )
							AB7->( DbGoTo( aAApagar[nCount] ) )
							RecLock( "AB7", .F. )
							AB7->(DbDelete())
							AB7->(MsUnLock())
						Next
					EndIf 
					
					// Se acabar os itens do ab7, apaga o cabeçalho da OS também
					If nItensRestantes == 0
						If lLJ7057
							ExecBlock( "LJ7057", .F., .F., { AB6->AB6_NUMOS } )
						EndIf
						RecLock( "AB6", .F. )
						AB6->(DbDelete())
						AB6->(MsUnLock())
					EndIf					
					AB6->(DbSkip())
				End			
			EndIf			
		EndIf
	EndIf	

	RestArea( aAreaSC5 )
	RestArea( aAreaSL2 )	
	RestArea( aArea )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7ConProCatºAutor  ³Vendas CRM          º Data ³  20/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta produtos pela Categoria de Produtos              	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nOpcao: 1 - Pesquisa de produtos na Categoria de Produtos.   º±±
±±º          ³ 		   2 - Pesquisa de produtos Equivalentes.  			    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA701                                                     	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj7ConProCat(nOpcao, aCpoGDa)      
Local aArea		 := GetArea()	   		 		
Local oCategoria := LJCProdEquiv():New()
Local aRet       := {}
Local nCont      := 1                
Local nPosItem	 := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ITEM"})][2]	    	// Posicao do Codigo do item
Local nPosProd	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]			// Posicao da codigo do produto
Local naCols     := Len(aCols)  
Local nTamaRet   := 0
Local aTmpCols   := Array( 1, Len(aHeader) + 1 )  
Local nTamItem   := TamSx3("LR_ITEM")[1]
Local nTamProd   := TamSx3("L2_PRODUTO")[1]
Local oEntProd   := Nil
Local oProduto   := Nil
Local cBkReadVar := ReadVar()																		// Backup da variavel __ReadVar

LjHeader("SLR", aCpoGDa, @aTmpCols) 
aTmpCols[1][ aScan( aHeader, {|x| IsHeadRec( x[2] ) } ) ]   := 0
aTmpCols[1][ aScan( aHeader, {|x| IsHeadAlias( x[2] ) } ) ] := "SL2"
aTmpCols[1][Len(aHeader) + 1 ] := .F.

If nOpcao == 1
	oCategoria:ConsultaCat()
Else 
	If !Empty(aCols[n][nPosProd]) 
		oEntProd := LJCEntProduto():New()                         
		oEntProd:DadosSet("B1_COD", aCols[n][nPosProd])
		oProduto := oEntProd:Consultar(1)

		oCategoria:TelaResult( aCols[n][nPosProd], oProduto:Elements(1):DadosGet("B1_GRUPO") )
	EndIf	
EndIf

aRet 	:= oCategoria:aRetProd	  
nTamaRet:= Len(aRet)

For nCont := 1 To nTamaRet            
	If nPosProd > 0  
		If !Empty(aCols[naCols][nPosProd])
			AADD( aCols, aClone(aTmpCols[1]) )
			naCols := Len(aCols)  
		EndIf	
		
	    n := naCols      
		aCols[naCols][nPosItem] := STRZERO(naCols, nTamItem)
		M->LR_ITEM		        := aCols[naCols][nPosItem]
		aCols[naCols][nPosProd]	:= PADR(aRet[nCont], nTamProd) 
		M->LR_PRODUTO	        := aCols[naCols][nPosProd]
		__ReadVar               := "M->LR_PRODUTO"
		Lj7Prod(.F.)		    
		Lj7LinOk()

	EndIf
Next nCont	

__ReadVar := cBkReadVar
RestArea( aArea )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7SugVend  ºAutor  ³Vendas CRM          º Data ³  20/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta produtos relacionados a sugestao de vendas       	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA701                                                     	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7SugVend(aCpoGDa, lSugestao,cProduto)      
Local aArea		 := GetArea()	   		 		                                                     // Area corrente
Local aRet       := {}                                                                              // Array de retorno
Local nCont      := 1                                                                               //variavel de contador
Local nPosItem	 := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ITEM"})][2]	    	// Posicao do Codigo do item
Local nPosProd	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]			// Posicao da codigo do produto
Local nPosVlItem := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]			// Posicao do Valor do item
Local nPosEntr := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_ENTREGA"})][2]			// Posicao da Entrega
Local naCols     := Len(aCols)                                                                                                          // variavel de Acols
Local nTamaRet   := 0                                                                                                                     //Variavel para tamanho do array aRet
Local aTmpCols   := Array( 1, Len(aHeader) + 1 )                                                                               //Acols Temporaria
Local nTamItem   := TamSx3("LR_ITEM")[1]                                                                                      //tamanho do campo item na tabela SX3
Local nTamProd   := TamSx3("L2_PRODUTO")[1]                                                                            //tamanho do campo produto na tabela SX3
Local cBkReadVar := ReadVar()						     												                          // Backup da variavel __ReadVar
Local lRet		 := .F.                                                                                                                    // Variavel de retorno
Default aCpoGDa	 := {}
Default lSugestao := .F.


LjHeader("SLR", aCpoGDa, @aTmpCols,lSugestao) 
aTmpCols[1][ aScan( aHeader, {|x| IsHeadRec( x[2] ) } ) ]   := 0
aTmpCols[1][ aScan( aHeader, {|x| IsHeadAlias( x[2] ) } ) ] := "SL2"
aTmpCols[1][Len(aHeader) + 1 ] := .F.

If Empty(cProduto)
	For nCont := 1 To Len(aCols)            
		If nPosProd > 0  
			If !Empty(aCols[nCont][nPosProd])
				If !Lj7VeriSug(aCols[nCont][nPosProd], @aRet)
	            	Exit
				Endif  
			EndIf	
		EndIf
	Next nCont
Else
	Lj7VeriSug(cProduto, @aRet)
EndIf

aRet := Lj7SugTela(@aRet,lSugestao) 

If Len(aRet)>0
	LjAtuAcols(aRet) 

EndIf                         

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7VeriSug  ºAutor  ³Vendas CRM          º Data ³  20/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta produtos pela Categoria de Produtos              	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nOpcao: 1 - Pesquisa de produtos na Categoria de Produtos.   º±±
±±º          ³ 		   2 - Pesquisa de produtos Equivalentes.  			    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA701                                                     	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj7VeriSug(cProd, aRet)      

Local cAlias		:= "LJVC"            	//Alias temporario para consulta SQL
Local cQuery        := ""                 	//Variavel de auxilio consulta SQL
Local cCateg 		:= RetSQLName("ACV")   	//Alias tabela de Categorias
Local cNprod 		:= RetSQLName("SB1")   	//Alias tabela de Produtos
Local cCategoria	:= ""                  	//variavel para categoria corrente
Local cPai          := ""                  	//variavel para produto pai
Local nPosaCols		:= 0                	//variavel de posicao de Acols
Local nPosaRet		:= 0              		//varialve de posicao em array de retorno
Default aRet       	:= {}
Default cProd		:= ""         

#IFDEF TOP 
	If FindFunction("LJa801ExQu")	
		cQuery:= "SELECT V.ACV_CATEGO, U.ACU_CODPAI AS CONT FROM "+RetSQLName("ACV")+" V LEFT JOIN "+RetSQLName("ACU")+" U"
		cQuery+=  " ON V.ACV_CATEGO = U.ACU_COD"                                                         
		cQuery+=  " WHERE ACV_CODPRO = '" + cProd + "' 
		cQuery+=  " AND V.D_E_L_E_T_ = ' ' AND U.D_E_L_E_T_=' '
	
		LJa801ExQu(cAlias,@cQuery)
		cPai := (cAlias)->CONT
		cQuery 	:= " SELECT DISTINCT C.ACV_CODPRO as PRODUTO,C.ACV_CATEGO AS CAT , P.B1_DESC as NOME FROM  " + cCateg  + " AS C LEFT JOIN " + cNprod
		cQuery  += " AS P on P.B1_COD = C.ACV_CODPRO" 
		cQuery	+= " WHERE C.ACV_CATEGO IN (SELECT ACV_CATEGO FROM " + cCateg + " WHERE ACV_CODPRO = '" + AllTrim(cProd)
		cQuery  += "' AND ACV_SUVEND = '1'  AND " + cCateg + ".D_E_L_E_T_ = '')  AND ACV_SUVEND = '1' AND C.D_E_L_E_T_ = ''"
	
		LJa801ExQu(cAlias,@cQuery)
		cCategoria :=(cAlias)->CAT                 
		If Empty(cPai)
			While (cAlias)->( !Eof() )
				If  AllTrim((cAlias)->Produto) <> AllTrim(cProd)
					nPosaCols := aScan(aCols, {|c| c[2] == (cAlias)->PRODUTO} )     // verifica se os produtos retornados ja estao no acols
				    nPosaRet := aScan(aRet, {|c| c[2] == (cAlias)->PRODUTO} )     // verifica se os produtos retornados ja estao na sugestão de vendas 
				    If nPosaCols ==0  .AND. nPosaRet==0 
						AAdd(aRet, {.F., 	(cAlias)->PRODUTO,(cAlias)->NOME} )
					EndIf
				EndiF
				(cAlias)->(DbSkip())
			End
		EndIf 
	
		If !Empty(cCategoria)
			cQuery 	:= " SELECT DISTINCT C.ACV_CODPRO as PRODUTO, P.B1_DESC as NOME FROM  " + cCateg  + " AS C LEFT JOIN " + cNprod
			cQuery  += " AS P on P.B1_COD = C.ACV_CODPRO" 
			cQuery	+= " WHERE ACV_CATEGO IN (SELECT ACU_COD FROM  " +RetSQLName("ACU") + " WHERE ACU_CODPAI = '"+ cCategoria+"'"
			cQuery  += " AND ACV_SUVEND = '1'  AND D_E_L_E_T_ = '')  AND  ACV_CATEGO <> '" + AllTrim(cCategoria) + "' AND ACV_SUVEND = '1' AND C.D_E_L_E_T_ = ''"
			LJa801ExQu(cAlias,@cQuery)
			While (cAlias)->( !Eof() )
				nPosaCols := aScan(aCols, {|c| c[2] == (cAlias)->PRODUTO} )	//verifica se os produtos retornados ja estao no acols
			    nPosaRet := aScan(aRet, {|c| c[2] == (cAlias)->PRODUTO} )		//verifica se os produtos retornados ja estao na sugestão de vendas
			    If nPosaCols ==0  .AND. nPosaRet==0 
					AAdd(aRet, {.F., 	LJVC->PRODUTO,LJVC->NOME} )
				EndIf                      
				LJVC->(DbSkip())
			End	
		EndIf
	EndIf 
#ENDIF

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |Lj7SugTela  ºAutor  ³Vendas CRM          º Data ³  20/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exibe tela dos produtos que tem sugestão de vendas           	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aProds: array com  a sugestão de vendas dos produtos         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Retorna um array com os produtos selecionados              	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA701                                                     	º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Lj7SugTela(aProds, lSugestao) 

Local oDlg       	:= Nil     								//objeto de tela
Local olstResul  	:= Nil     								//Lista de resultados        
Local aHeaders   	:= {"", STR0062, STR0065} 				//##"Codigo" ##"Descrição" 
Local aTamHead   	:= {20,60,150,40}     					//tamanho do cabecalho
Local oOK 			:= LoadBitmap(GetResources(),"LBOK")	//variavel de status OK
Local oNO 			:= LoadBitmap(GetResources(),"LBNO")	//variavel de status NO
Local obtnInser  	:= Nil                               	//objeto Botao de Insercao
Local aRetorno   	:= {}                               	//Array de Retorno
Default aProds   	:= {}
Default lSugestao	:= .F.
	
//Carrega o array do Grid	
If Len(aProds)>0                       
	If lSugestao              
   		DEFINE MSDIALOG oDlg TITLE STR0209 FROM 178,181 TO 361,689 PIXEL //Sugestoes de Venda
			
		// Cria o Grid de Resultado
		olstResul := TCBrowse():New( 10,10,230,60, ,aHeaders,aTamHead,;
	    		     oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,,)
	    		     
		olstResul:SetArray(aProds)          
		olstResul:bLine 		:= {||{ If(aProds[olstResul:nAt,01],oOK,oNO),aProds[olstResul:nAt,02],aProds[olstResul:nAt,03]} }
        olstResul:bLDblClick 	:= {|| aProds[olstResul:nAt][1] := !aProds[olstResul:nAt][1],olstResul:DrawSelect() }  
        
		obtnInser  := TButton():New( 77,215, STR0102,oDlg,{|| aRetorno :=LjRetProd(aProds), oDlg:End() },; //"Confirmar"
	                                  37,12,,,.F.,.T.,.F.,,.F.,,,.F. )		          		   
				          
		ACTIVATE MSDIALOG oDlg CENTERED   			  			
	Endif  			
EndIf  
	
Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjRetProd   ºAutor  ³Vendas CRM          º Data ³  20/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta produtos pela Categoria de Produtos              	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nOpcao: 1 - Pesquisa de produtos na Categoria de Produtos.   º±±
±±º          ³ 		   2 - Pesquisa de produtos Equivalentes.  			    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA701                                                     	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  LjRetProd(aGrid) 
	Local aCodProd := {}              //Array com codigo de Produto
    Local nTam     := Len(aGrid)     // variavel de tamanho de Array
    Local nCont    := 1              // variavel auxiliar de contador
    Local nCodProdu:= 2              // variavel para codigo de Produto
	
	For nCont:=1 To nTam
		
		If aGrid[nCont][1]
			AADD(aCodProd, {aGrid[nCont][nCodProdu],1})
		EndIf
	
	Next nCont    

Return aCodProd
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7Import ºAutor  ³ Vendas Cliente     º Data ³  01/10/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega um orcamento aberto na retaguarda para finalizacao  º±±
±±º          ³no PDV                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Loja701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ7Import()
Local aArray 	:= {{.F.,"",""}}                         
Local oSim		:= LoadBitmap(GetResources(), "BR_VERDE")
Local oNao		:= LoadBitmap(GetResources(), "BR_VERMELHO")
Local oDlg      := Nil
Local oNumOrc
Local lUsaDAV  	:= (SL1->(FieldPos("L1_NUMORC")) > 0) 
Local nTamDAV	:= If(lUsaDAV,TamSX3("L1_NUMORC")[1],0)
Local cNumDAV   := Space(nTamDAV)		  						// Numero do documento auxiliar de venda
Local cNumOrc  	:= Space(TamSX3("L1_NUM")[1])
Local nTamDoc   := TamSX3("L1_NUM")[1]

Local oNumDAV
Local oBtnPesq
Local oBtnOK   
Local cNumCaixa := xNumCaixa()									// Codigo do usuario ativo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario eh um caixa para poder efetuar atendimentos       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !IsCaixaLoja( cNumCaixa ) 
	Aviso( STR0056, STR0057 + Alltrim(cUserName) + ;  //"Atenção" ### "O usuário "
	STR0058, {STR0028} )  //" não poder  fazer vendas. Utilize a opção Senhas/Caixas no Menu Miscelânea para incluir um Caixa. Caso já exista um cadastrado, re-entre no sistema com uma senha de Caixa." ### "Ok"
	Return .F.
EndIf

If !(lUsaDAV)
	aArray := {{.F.,"",""}}
Else
	aArray := {{.F.,"","",""}}	
EndIf

If SuperGetMV("MV_FRTIMP",,1) == 2
	//"As funcionalidades do parâmetro MV_FRTIMP não estão implementadas no SIGALOJA."
	MsgStop(STR0195)
	Return NIL
EndIf
DEFINE MSDIALOG oDlg TITLE STR0150 FROM 0,0 TO 255,353 PIXEL	// "Carregamento de Orçamentos"
          
@00,02 To 21,44 Label STR0006 Pixel of oDlg //Orçamento
@00,47 To 21,95 Label If(lPreVenda,STR0164,STR0165) Pixel of oDlg // "Pre-Venda","DAV"
                    
@08,04 GET oNumOrc VAR cNumOrc SIZE 36,7 PIXEL PICTURE PesqPict("SL1","L1_NUM") ;
	ON CHANGE If(!Empty(cNumOrc),;
	(cNumOrc := StrZero(Val(cNumOrc),nTamDoc),oNumOrc:Refresh(),;
	 cNumDAV:= Space(nTamDAV),oNumDAV:Refresh(),;
	 LJ7VldCarrega( @oDlg, cNumOrc, cNumDAV )),.F.) 
	 
@08,49 GET oNumDAV VAR cNumDAV SIZE 44,7 PIXEL PICTURE PesqPict("SL1","L1_NUMORC");
ON CHANGE If(!Empty(cNumDAV),;
	(cNumDAV := StrZero(Val(cNumDAV),nTamDAV),oNumDAV:Refresh(),;
	cNumOrc:= Space(nTamDoc),oNumOrc:Refresh(),;
	LJ7PesqOrc(@oOrcamentos, @aArray, @oNumOrc, @cNumOrc,NIL ,.T., cNumDav ) ),.F.)


If !lUsaDAV
	oNumDAV:Disable()
ElseIf !FindFunction("U_FRTNUMORC")
	oNumOrc:Disable()
EndIf	

DEFINE SBUTTON oBtnPesq FROM 06,105 PIXEL TYPE 14 ENABLE ONSTOP STR0151 ;	// "Pesquisar..."
	ACTION LJ7PesqOrc(@oOrcamentos, @aArray, @oNumOrc, @cNumOrc )


@ 20,02 TO 128,176 LABEL STR0006 PIXEL	// "Resultado da Pesquisa"    

@ 27,04 LISTBOX oOrcamentos FIELDS HEADER "", STR0006, STR0046, If(lPreVenda,STR0164,STR0165) FIELDSIZES 7,30,70 SIZE 169,87.5 PIXEL	// "Pre-Venda","DAV","Orçamento","Cliente"

oOrcamentos:SetArray(aArray)
oOrcamentos:bLine := {|| {If(aArray[oOrcamentos:nAt,1],oSim,oNao),aArray[oOrcamentos:nAt,2],aArray[oOrcamentos:nAt,3],aArray[oOrcamentos:nAt,4]} }
oOrcamentos:bLDblClick := {|| LJ7NumClik(@oOrcamentos,@aArray,@oNumOrc,@cNumOrc,@oNumDAV,@cNumDAV)}
oOrcamentos:Disable()
oNumOrc:bLostFocus := {|| If(!Empty(cNumOrc),oBtnOK:SetFocus(),Nil) }	  
            
DEFINE SBUTTON oBtnOK FROM 115,111 PIXEL TYPE 1 ENABLE ACTION If(!Empty(cNumOrc),;
	LJ7VldCarrega( @oDlg, cNumOrc, cNumDAV ), Nil)

DEFINE SBUTTON FROM 115,141 PIXEL TYPE 2 ENABLE ACTION oDlg:End()
ACTIVATE DIALOG oDlg CENTERED

Return Nil
                   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³LJ7PesqOrc     ³ Autor ³ Vendas Clientes  ³ Data ³01/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Pesquisar os Orcamentos em Aberto no Server da Retaguarda   ³±±
±±³          ³e Exibi-los Para a Selecao.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³Loja701                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LJ7PesqOrc(oOrcamentos, aArray, oNumOrc, cNumOrc, cOrigem, lDigitou, cNumDavImp)
Local cNumero  := ""
Local cCliente := ""
Local cOrc 	   := ""
Local aRet
Local nMvFrLmOrc:= SuperGetMV("MV_FRLMORC",,300)	// Parametrização para controle do Limite de Orçamentos a serem carregados
Local nL1NUM    := TamSX3("L1_NUM")[1]				// Tamanho do campo B1_COD
Local nA1NOME   := TamSX3("A1_NOME")[1]				// Tamanho do campo B1_COD
Local lL1_NumOrc:= (SL1->(FieldPos("L1_NUMORC")) > 0)
Local lRet 		:= .T.
Local nL1NumOrc := 0                    
Local cNumDavOrc:= ""
Local aBkpArray	:= {}
Local nY := 0
Local nTamOrcDav := 0                        

DEFAULT oOrcamento := Nil
DEFAULT oNumOrc    := Nil
DEFAULT cNumOrc    := ""
DEFAULT cOrigem    := ""
DEFAULT lDigitou   := .F.
DEFAULT cNumDavImp := ""


If lL1_NumOrc
	nL1NumOrc := TamSX3("L1_NUMORC")[1]
EndIf   

If Empty(cNumOrc) .AND. cOrigem <> "LOJA160"
	// "Pesquisar os Orçamentos em aberto poderá levar alguns segundos."+Chr(13)+;
	// "Caso você já saiba o Número do Orçamento, digite-o e clique em Ok. Prosseguir com a pesquisa?"+Chr(13)+;
	// "Prosseguir com a pesquisa?", "Pesquisar Orçamentos em Aberto"
	If !(lDigitou)
		If !MsgYesNo(STR0152+Chr(13)+STR0153+Chr(13)+STR0154, STR0155)
			Return(NIL)
	  	EndIf
	EndIf
EndIf

If cOrigem == "LOJA160" .OR. lDigitou
	LJMsgRun(STR0156,,{|| aRet := FR271CMyCall("FR271CRPCOrc", {"SL1", "SA1"}, 2, nMvFrLmOrc, cOrigem,SM0->M0_CGC)})	// "Aguarde. Pesquisando os orçamentos em aberto..." 
Else
	If !Pergunte("FRT10C",.T.)
		Return(NIL)
	EndIf

	LJMsgRun(STR0156,,{|| aRet := FR271CMyCall("FR271CRPCOrc", {"SL1", "SA1"}, MV_PAR01, nMvFrLmOrc,"LOJA701",SM0->M0_CGC)})	// "Aguarde. Pesquisando os orçamentos em aberto..."
EndIf

cOrc := aRet[2]
If Empty(cOrc)
	// "Não foi encontrado nenhum Orçamento em aberto para ser carregado!", "Atenção"
	MsgStop(STR0157, STR0015)
	lRet := .F.
ElseIf Left(cOrc,4)=="ERRO"
	// "Erro ao pesquisar os Orçamentos em aberto. Tente novamente.", "Atenção"
	MsgStop(STR0158, STR0015)
Else
	aArray := {}												// Carrega os Orcamentos
	SA1->(DbSetOrder(1))
	While !Empty(cOrc)
		cNumero  := Left(cOrc, nL1NUM )
		cOrc     := Substr(cOrc, nL1NUM + 1)
		
		cCliente := Left(cOrc, nA1NOME )
		cOrc     := Substr(cOrc, nA1NOME + 1)
		
		If LjNfPafEcf(SM0->M0_CGC) 
			If !(lL1_NumOrc)
				AAdd(aArray, {.F., 	cNumero, cCliente} )
			Else
				cNumDavOrc := Left(cOrc, nL1NumOrc )
				cOrc     := Substr(cOrc, nL1NumOrc + 1)
				AAdd(aArray, {(cOrigem == "LOJA160"), cNumero, cCliente, cNumDavOrc})
			EndIf		
		Else
			AAdd(aArray, {.F., cNumero, cCliente})
		EndIf	
	End
	
    If lDigitou
    	
    	For nY := 1 To Len(aArray)
        	
        	If Len(aArray[nY][4]) <> Len(cNumDavImp)
            	nTamOrcDav := Abs(Len(aArray[nY][4]) - Len(cNumDavImp))
         	EndIf

            If Alltrim(aArray[nY][4]) == Right(cNumDavImp,Len(aArray[nY][4]) - nTamOrcDav)

            	Aadd(aBkpArray,{aArray[nY][1],aArray[nY][2],aArray[nY][3],aArray[nY][4]})

			EndIf

 		Next nY                             

        aArray := {}          

        aArray := aClone(aBkpArray)
 
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza as Informacoes na Tela... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNumOrc := Space(nL1NUM)
	If cOrigem <> "LOJA160"
		oNumOrc:Refresh()
		oOrcamentos:aArray := aArray
		oOrcamentos:Refresh()
		oOrcamentos:Enable()
		oOrcamentos:SetFocus()
	EndIf
EndIf
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o	 ³LJ7NumClik   ³ Autor ³ Vendas Clientes  ³ Data ³01/10/2009º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³Marcar o Orcamento a Ser Finalizado.                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³Loja701                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LJ7NumClik(oOrcamentos, aArray, oNumOrc, cNumOrc,;
						   oNumDAV	  , cNumDAV)
If aArray[oOrcamentos:nAt,1]
	cNumOrc := Space(TamSX3("L1_NUM")[1])  
	cNumDAV := IIF(SL1->(FieldPos("L1_NUMORC")) > 0, Space(TamSX3("L1_NUMORC")[1]), 10)
	aArray[oOrcamentos:nAt,1] := .F.
Else
	AEval(aArray, {|x| x[1]:=.F.})
	aArray[oOrcamentos:nAt,1] := .T.
	cNumOrc := aArray[oOrcamentos:nAt,2]
	cNumDAV := aArray[oOrcamentos:nAt,4] 
	oOrcamentos:Refresh()  
EndIf
oNumOrc:Refresh()
oNumDAV:Refresh() 
Return(NIL)
                                          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7VldCarrega   ºAutor  ³Vendas Clientes º Data ³  05/10/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validar e carregar o orcamento selecionado.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ oDlg 	: Dialog de importancao de orcamento				º±±
±±º		     ³ cNumOrc  : Numero do Orcamento                               º±±
±±º          ³ cNumDAV  : Numero do DAV                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Loja701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/											
Function LJ7VldCarrega( oDlg, cNumOrc, cNumDAV, cOrigem )
Local aRet       := {}						// Array de retorno
Local cRet		 := ""						// Retorno de String
Local cOrc 		 := ""						// Orcamento
Local cCliente   := "" 
Local cLojaCli   := "" 
Local cTipoCli   := "" 
Local aSL1		 := {}						// Array com os campos do SL1
Local aSL2		 := {}						// Array com os campos do SL2
Local aSL4  	 := {}						// Array com os campos do SL4
Local lL1_NumOrc 
Local cL1Filial
Local cL1Cliente := ""
Local cField     := ""
Local nI         := 0
Local nNumItem   := 0  
Local lRet       := .T.
Local nW 		:= 0 						// Contador no aRet[3]
Local cTexto    := ""						// Texto de produto 
Local oFontMsg								// Font das Menssagens
Local oDlgMsg								// Tela
Local oMemoMsg								// Objeto de tela Meno
                       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLjcFid 	:= SuperGetMv("MV_LJCFID",,.F.);
					.AND. CrdxInt() ;
					.AND. lR5				//Indica se a recarga de cartao fidelidade esta ativa
Local cNumCFid	:= ""						//Numero do cartao fidelidade
Local dDatCFid  := ""						//Data de validade da recarga do cartao fidelidade 
Local nValCFid  := 0						//Valor da recarga/pagamento do cartao fidelidade
Local cMoeda	:= SuperGetMv("MV_SIMB1")	//Simbolo da moeda principal
                       
DEFAULT oDlg     := Nil
DEFAULT cOrigem  := ""  

lL1_NumOrc := (SL1->(FieldPos("L1_NUMORC")) > 0)

If Empty(cNumDAV)                                                         
	LJMsgRun( STR0156 + cNumOrc + "...", NIL, { || aRet := FR271CMyCall( "FR271CRPCLoad", { "SA1", "SL1", "SL2", "SL4", "SF4", "SB2"}, cNumOrc, .F., cOrigem ) } )
Else
	LJMsgRun( STR0156 + cNumOrc + "...", NIL, { || aRet := FR271CMyCall( "FR271CRPCLoad", { "SA1", "SL1", "SL2", "SL4", "SF4", "SB2"}, cNumDAV, .T., cOrigem ) } )
EndIf

cRet := aRet[1]
cOrc := aRet[2]
cRet := Trim( cRet )                            

If Left( cRet, 2 ) == "OK" 
 
    If cOrigem <> "LOJA160" 
		If !(lL1_NumOrc)
			lRet := MsgYesNo(STR0011+cNumOrc+"?", STR0001) // "Confirma o carregamento do Orçamento " ### "?", "Atenção"
		Else
	  		lRet := MsgYesNo(STR0168+ If(lPreVenda,STR0166,STR0167)+"?", STR0001) // "Confirma o carregamento " ### "?", "da Pre-Venda" "do DAV" "Atenção"		
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza a gravacao do SA1 caso nao exista ou algum campo foi alterado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If Len( aRet[3] ) > 0
			If ( nI := AScan( aRet[3], { |x| x[1] == "A1_COD" } ) ) > 0
				cCliente 	:= aRet[3][nI][2]
				nI			:= AScan( aRet[3], { |x| x[1] == "A1_LOJA" } )
				cLojaCli	:= IIF( nI == 0, Space( Len( SA1->A1_LOJA ) ), aRet[3][nI][2] )
				nI			:= AScan( aRet[3], { |x| x[1] == "A1_TIPO" } )
				cTipoCli	:= IIF( nI == 0, Space( Len( SA1->A1_TIPO ) ), aRet[3][nI][2] )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se Registro do SA1 no front nao existir ou conteudo de algum campo for diferente da retaguarda atualiza registro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lNovoCliente := IIF( SA1->( DbSeek( xFilial( "SA1" ) + cCliente + cLojaCli ) ), .F. , .T. )
	
				If CrdSa1Alte( aRet[3] )
					FR271BGeraSL( "SA1", aRet[3], lNovoCliente )
				EndIf
			EndIf
		EndIf		
	      
	    //Alimenta dados SL1
	  	For nI := 1 TO SL1->(FCount())
			cField := SL1->(FieldName(nI))		//pega nome do campo
	
			If cField == "L1_NUMORIG"
				aAdd( aSL1, { cField, cNumOrc } )	//Numero do Orçamento de origem na retaguarda	  		
			ElseIf cField == "L1_NUMORC"
				aAdd( aSL1, { cField, cNumDAV } )	//Numero do Dav ou Pre-Venda
			ElseIf cField == "L1_TPORC" .AND. lPreVenda
				aAdd( aSL1, { cField, "P" } )					
			ElseIf  (cField != "L1_TIPODES")		//Nao armazena se o desconto foi antes ou depois da Forma para não recalcular no LJGRVBATCH quando possuir Reserva
				aAdd( aSL1, { cField, FR271CAField( cOrc, cField ) } )	//insere valor no array
			EndIf
		Next nI                      
		
	    //Alimenta dados SL2
	  	For nNumItem := 1 TO FR271CQtdSL2( cOrc )
		    aAdd( aSL2, {} )
		  	For nI := 1 TO SL2->(FCount())  	
				cField := SL2->(FieldName(nI))		//pega nome do campo
				
				If cField == "L2_NUMORIG"
					aAdd( aSL2[nNumItem], { cField, cNumOrc } )	// Numero do Orçamento de origem na retaguarda	  		
				Else
					aAdd( aSL2[nNumItem], { cField, FR271CAField( cOrc, cField, nNumItem ) } )	//insere valor no arra
				EndIf 
				
				  

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Release 11.5 - Cartao Fidelidade³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ														
				If lLjcFid				
					If cField == "L2_NUMCFID" .AND. !Empty(FR271CAField( cOrc, cField, nNumItem ))
						cNumCFid := FR271CAField( cOrc, cField, nNumItem )				
					Endif
					
					If cField == "L2_DTSDFID" .AND. !Empty(FR271CAField( cOrc, cField, nNumItem ))
						dDatCFid := FR271CAField( cOrc, cField, nNumItem )				
					Endif
					
					If cField == "L2_VLRCFID" .AND. FR271CAField( cOrc, cField, nNumItem ) > 0
						nValCFid := FR271CAField( cOrc, cField, nNumItem )				
					Endif	
			
				EndIf
					
			Next nI                                                   
		Next nNumItem                                                       		
		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Cartao Fidelidade³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If !Empty(cNumCFid) .AND. !Empty(dDatCFid) .AND. nValCFid > 0		
			If !MsgYesNo (STR0206 + cNumCFid + STR0207 + AllTrim(cMoeda) + " " + AllTrim(TRANSFORM(nValCFid,'@E 99,999,999.99')) + " ? " )//"Confirma a importacao da recarga do cartão fidelidade "#" no valor de "				
				MsgStop (STR0208)//"Importacao Cancelada !"					
				Return (.F.)					
			EndIf                               
		EndIf
	   
		//Alimenta dados SL4
	  	For nNumItem := 1 TO FR271CSL4Qtd( cOrc )
		    aAdd( aSL4, {} )
		  	For nI := 1 TO SL4->(FCount())
				cField := SL4->(FieldName(nI))		//pega nome do campo			
				aAdd( aSL4[nNumItem], { cField, 	FR271CAField( cOrc, cField, nNumItem ) } )	//insere valor no arra
			Next nI                                                        
		Next nNumItem                                              
	                        
		
		
		
		lGrava := Lj7GrvOrc( aSL1, aSL2, aSL4, .F., .T. )[1]
		
		If lGrava .AND. cOrigem <> "LOJA160"            
		    // Fecha janela orcamento   
   		  	oDlg:End()
   		  	
   		  	//Grava arquivo na retaguarda para nao permitir importar esse orcamento novamente
	        FR271HRPCImpOrc(SL1->L1_NUM)

			//Abre tela com orçamento importado
			Lj7Venda("SL1", SL1->(Recno()), 4) 
		EndIf
	EndIf

ElseIf Left( cRet, 8 ) == "EXPIRADO"
	Help( " ", 1, "DTVALIDADE" )
ElseIf Left( cRet, 7 ) == "VENDIDO"
	Help( " ", 1, "VENDIDO" )
ElseIf Left( cRet, 8 ) == "NOTFOUND"
	// "O Orçamento " ### " não foi encontrado na Retaguarda.", "Atenção"
	MsgStop( STR0159 + cNumOrc + STR0160, STR0001 )
ElseIf Left( cRet, 11 ) == "JAIMPORTADO"
	// "O Orçamento "###" já foi importado da Retaguarda."
	MsgStop( STR0159+ cOrc + STR0162 , STR0001 )	
ElseIf Left( cRet, 10 ) == "SEMESTOQUE" 
		If Len(aRet[3]) > 0
			//"Os produtos abaixo nao possuem estoque. O orçamento " ## " não será importado."
			cTexto := STR0191 + Alltrim(cOrc) + STR0192 + Chr(10) + Chr(10)
			For nW := 1 To Len(aRet[3])
				// "Código do Produto: "
				cTexto += STR0193 + Alltrim(aRet[3][nW][1]) + "/" + AllTrim(aRet[3][nW][2]) + Chr(10) 
			Next nX
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta tela com as informacoes da NCC nao baixada/estornada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			DEFINE FONT oFontMsg NAME "ARIAL" SIZE 08,17 BOLD
			DEFINE MSDIALOG oDlgMsg TITLE STR0194 From 3,0 to 340,417 PIXEL // "Verificacao de Estoque" 
			@ 5,5 GET oMemoMsg  VAR cTexto MEMO SIZE 200,145 OF oDlgMsg PIXEL
			oMemoMsg:oFont:=oFontMsg
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlgMsg:End() ENABLE OF oDlgMsg PIXEL
			ACTIVATE MSDIALOG oDlgMsg CENTER
		EndIf
Else
	// "Erro ao carregar o Orçamento " ### ". Tente novamente.", "Atenção"
	MsgStop(STR0015 + cNumOrc + STR0161, STR0001 )
EndIf

Return (NIL)                                                                                   

/*/                    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o	 ³LJ7CancImp   ³ Autor ³ Vendas Cliente s  ³ Data ³16/10/2009º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³Cancela o Orcamento importado e libera para nova importaçãoº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³Loja701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                       
Static Function LJ7CancImp()
Local cNumOrig 	:= SL1->L1_NUMORIG
Local cNomeCli	:= ""
Local cCgcCli	:= ""


//Verifica se Orçamento foi importado e efetua o cancelamento
If !(Empty(cNumOrig))

	//Marca Orçamento como cancelado
	RecLock("SL1", .F.)
	REPLACE SL1->L1_STORC WITH "C"
	MsUnlock()
	
	//Remove Arquivo via RPC liberando o orçamento na retaguarda para nova importação
	FR271CMyCall( "FR271HDArq", { "SL1"} , cNumOrig) 
Else  
                 
	cNomeCli := LjRetNomeC()

	If Type("M->LQ_CGCCLI") <> "U"
		cCgcCli := M->LQ_CGCCLI
	EndIf

	//Grava dados tabela MDZ
	If FindFunction("LjxGrvMdz") 
		LjxGrvMdz("R4", Nil, STR0024, cNomeCli, cCgcCli) ///CANCELAMENTO
	EndIf	
EndIf

Return(NIL)

/*/                    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o	 ³Lj7aTitSet   ³ Autor ³ Vendas Cliente s  ³ Data ³16/10/2009º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³Lj7aTitSet                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³Loja701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                       

Function Lj7aTitSet(xValue)
Default xValue := {}
	If ValType(xValue) == "A"
		aTitImp := AClone(xValue)
	EndIf
Return

/*/                    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o	 ³Lj7aTitGet   ³ Autor ³ Vendas Cliente s  ³ Data ³16/10/2009º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³Lj7aTitGet                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³Loja701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                       

Function Lj7aTitGet()
Return aTitImp


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7NFTroca      ºAutor  ³Vendas Clientes º Data ³  08/06/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permite informar qual o docto. sera emitido na venda         º±±
±±º			 ³ referente a uma operacao de troca.(Nota/Cupom)               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ lTroca : Valida se realizando rotina de troca				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Loja701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/											
Static Function LJ7NFTroca( lTroca )
Local nDocSai	:= 1     								// Variavel para controle do documento emitido: 1=Cupom;2=Nota;3=Retorna a venda         

DEFAULT lTroca	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Permite informar qual o docto. sera emitido na venda  ³
//³referente a uma operacao de troca.(Nota/Cupom )       ³		
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If lTroca
	Lj7ValCli()
EndIf

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LA701SetVp      ºAutor  ³Vendas Clientes º Data ³  29/09/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definir os atributos do movimento de venda perdida	        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ 																º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Loja701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Function LA701SetVp(cMotivo,cJust,lDisp)
Local lRet := .F.
If oMoviVp != NIL
	lRet := oMoviVp:SetItemMv(n,cMotivo,cJust,lDisp)
Endif         
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LA701RemVp      ºAutor  ³Vendas Clientes º Data ³  16/10/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Remover item de venda da colecao						        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ 																º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Loja701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Function LA701RemVp()
Local lRet := .F.
If oMoviVp != NIL
	lRet := oMoviVp:RmItem(n)
Endif         
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LA701GetVp      ºAutor  ³Vendas Clientes º Data ³  29/09/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Obter o objeto do movimento de venda perdida	   				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ 																º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Loja701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Function LA701GetVp()

Return oMoviVp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LA701KilVp      ºAutor  ³Vendas Clientes º Data ³  04/10/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Eliminar o objeto do movimento de venda perdida  				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ 																º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Loja701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Function LA701KilVp()

If oMoviVp <> Nil
	
	oMoviVp:FreeObj()
	
	FreeObj(oMoviVp) //LIBERAR OBJETO
	oMoviVp := Nil
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7VLDUS   ³ Autor ³ Vendas Cliente       ³ Data ³ 19/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica Usuario pertencente a Vendedor e valida a operacao³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1:= Lj7VLDUS()                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil														  ³±±
±±³          ³ 															  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ ExpL1 = .F.             									  ³±±
±±³          ³                                     						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7VldUs()
Local cVend      := ""                             											// Vendedor Atual do Item 
Local cCodUsVend := ""                             											// Codigo Usuario do Item
Local cIdUser    := ""																		// Variavel de Retorno da Autenticação do Usuario
Local cTpComiss	 := SuperGetMv("MV_LJTPCOM",,"1")  											// Tipo de calculo de comissao utilizado (1-Para toda a venda (padrao),2-Por item, 3-Por item + Controle Usuarios/Vendedores)
Local cVlReadVar := ""                                      								// Armazena ReadVar()
Local lRet       := .F.                            											// Variavel de Retorno
Local lR5        := GetRpoRelease("R5")            											// Verifica se esta utilizando Versao 11.5
Local aAreaSA3	 := {}              														// Armazena Posicao Atual da Tabela SA3
Local nPosVen	 := 0																	  	// Posicao do vendedor


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica Parametrizacao³
//³Verifica Release 11.5  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !((cTpComiss == "3") .AND. (lR5))
	lRet := .T.
	Return (lRet)
EndIf	

nPosVen := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VEND"})][2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida o codigo do vendedor³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If ValType(aCols) == "A" .AND. !Empty(aCols[n][nPosVen])	  	               		
	cVend := aCols[n][nPosVen]
Else
	cVend := ""                                                                                                                            
Endif                                                  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava Posicao Atual do ReadVar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cVlReadVar := __ReadVar                                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava Posicao Atual da Tabela SA3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAreaSA3 := SA3->(GetArea())                            
//
If Empty(cVend) 
	lRet := (.T.)
	Return (lRet)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona Tabela de Vendedores [SA3]³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SA3") 				       		     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta Indice SA3 (1) // Filial+Codigo Vendedor³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSetOrder(1)       				       			   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza procura do Codigo do Vendedor = "cVend" na Tabela SA3³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If DbSeek(xFilial("SA3")+cVend)            		 
		cCodUsVend := SA3->A3_CODUSR
   	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida o codigo do usuario vinculado ao Vendedor	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cCodUsVend) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso o Codigo Vendedor do Item seja = Codigo Vendedor Logado³
	//³Libera a alteracao no item								   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCodUsVend == __cUserId		       			
		lRet :=	(.T.)                      			 
   	Else                                       
  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exibe a Tela se caso o usuario responsavel digite a senha de³
		//³ usuario ele altera o item para o Vendedor Logado           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      	FWAuthUser(@cIdUser)	    	   			 
		If (cCodUsVend == cIdUser)
			lRet := (.T.)
       	Else   
           	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³	MsgAlert: Usuario/Senha Nao Confere! Sera Solicitada o Usuario/Senha de Superior.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//MsgAlert(STR0232) 						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso o Usuario nao autentique seu login/senha,                   ³
			//³Sera solicitada a Tela de Login/Senha de Autenticacao do Superior³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        	If FWAuthSuper(cCodUsVend)
				lRet := (.T.)
			EndIf		                      
			
   	   	EndIf    
   	EndIf
Else                                              
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tela de Login/Senha de Autenticacao do Administrador³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FWAuthAdmin()                                 
		lRet := (.T.)
	EndIf      	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Devolve Posicao Inicial da Tabela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaSA3)                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Devolve Posicao Inicial do ReadVar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__ReadVar := cVlReadVar                             

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LJ7VldVp   ³ Autor ³ Leandro Nogueira     ³ Data ³ 02/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se a funcionalidade de venda perdida esta ativa	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1:= LJ7VldVp()                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil														  ³±±
±±³          ³ 															  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ ExpL1 = .T.             									  ³±±
±±³          ³                                     						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LJ7VldVp ()

Local lRet := .F. 	//Retorno

If lR5 			

	// Habilita funcionalidade de movimento de venda perdida
	lRet := SuperGetMV ("MV_LJMVPE",,.F.)	.AND. FindFunction("LOJA7004") 	.AND.; 
					FindFunction("LOJA7005")		.AND. FindFunction("LOJA7006") 	.AND.;
					FindFunction("LOJA730") 		.AND. FindFunction("LOJA740") 	.AND.;
					FindFunction("LOJA750") 		.AND. AliasIndic("MBQ") 		.AND.;
					AliasIndic("MBR")	
EndIf

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Lj7AltOrc ³ Autor ³Vendas CRM            ³ Data ³ 04/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Alteracao do orcamento ja criado                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1:= Lj7AltOrc()                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Logico. Se ocorreu tudo ok com a alteracao                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGALOJA													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Lj7AltOrc() 

Local cOrcamento := SL1->L1_NUM 					 // Numero do oarçamento
Local cPedido    := ""								 // Numero do pedido
Local cReserva   := ""                               // Numero da reserva
Local nA	   	 := 0                                // Controle de loop
Local nB	     := 0                                // Controle de loop
Local nPosItem   := 0                                // Posicao do Campo LR_ITEM no aHeader
Local nPosProduto:= 0                                // Posicao do Campo LR_PRODUTO no aHeader
Local nPosEntr	 := 0                                // Posicao do Campo LR_ENTREGA no aHeader
Local aNovProd   := {}                               // Armazana os itens realmente alterados
Local aSl1Del    := {}                               // Armazena os cabecalhos dos ormanetos as serem deletados
Local aProdPed   := {}                               // Armazena os itens que sao passados para a funcao Lj7Pedido  
Local cFilialOri := ""                               // Carrega a Filial Origem do pedido
Local cOrcOri    := ""                               // Carrega o nu. orcamento de origem
Local cBkpFilial := ""                               // BKP para cFilAnt


aNovProd := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona as novas alteracoes no array para ser comprado                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosItem	:= aScan(aHeader, { |x| AllTrim(x[2]) == "LR_ITEM" } )
nPosProduto	:= aScan(aHeader, { |x| AllTrim(x[2]) == "LR_PRODUTO" } )
nPosEntr	:= aScan(aHeader, { |x| AllTrim(x[2]) == "LR_ENTREGA" } )
If (nPosProduto > 0  .AND. nPosEntr > 0)
	For nA := 1 To Len(aColsDet)
		If !aColsDet[nA][Len(aColsDet[nA])]
			AADD(aProdAlter,{aCols[nA][nPosItem],aCols[nA][nPosProduto],aCols[nA][nPosEntr]})
		EndIf
	Next nA
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Compara o array com itens original com os itens depois de alterados      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nB := 1 To Len(aProdAlter)
	For nA := 1 To Len(aProdOrig)
		If (aProdOrig[nA][1] == aProdAlter[nB][1]) .AND. (aProdOrig[nA][2] == aProdAlter[nB][2]) .AND. ;
			(aProdOrig[nA][3] <> aProdAlter[nB][3])
			If aProdAlter[nB][3] == "2"
				Alert(STR0216) //Tipo de reserva só pode ser 1 ou 3
				Return(.F.)
			EndIf
			AADD(aNovProd,{aProdAlter[nB][1],aProdAlter[nB][2],aProdAlter[nB][3],aProdOrig[nA][4]})
		EndIf
	Next nA
Next nB
  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o array estiver vazio e porque nao houve alteracao de produtos , sai  ³
//³ da funcao                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Len(aNovProd) > 0
	Return(.F.)
EndIf

For nA := 1 To Len(aNovProd)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o novo produto for do tipo 3 vai fazer a funcao abaixo do Lj7Pedido() ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aNovProd[nA][3] == "3"
		Begin Transaction

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona no item pai que vai ser alterado                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		DbSelectArea("SL2")
		DbSetOrder(1) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO
		If DbSeek(xFilial("SL2")+cOrcamento+aNovProd[nA][1]+aNovProd[nA][2])   
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Deletando as informacoes dos itens do pedido filho apatir do pai         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			cFilialOri := SL2->L2_FILRES
			cOrcOri    := SL2->L2_ORCRES
			DbSelectArea("SL2")
			DbSetOrder(1)//L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO		
			If DbSeek(cFilialOri+cOrcOri)
				RecLock("SL2",.F.)
				DbDelete()
				MsUnLock()
				DbCommit()	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Array para controlar os itens dos pedidos ja excluidos                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aScan(aSl1Del,(cFilialOri+cOrcOri)) == 0
					AADD(aSl1Del,{(cFilialOri+cOrcOri)})
				EndIf				
						
			EndIf
		EndIf
		
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alterando o tipo de entrega do item do pai apatir do filho               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SL2")
		DbSetOrder(1) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO
		If DbSeek(xFilial("SL2")+cOrcamento+aNovProd[nA][1]+aNovProd[nA][2])
			RecLock("SL2",.F.)
			REPLACE SL2->L2_ENTREGA WITH aNovProd[nA][3]
			MsUnLock()
			DbCommit()
		EndIf
		
		End Transaction  
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Finaliza o arquivo criado para bloqueio de edicao da venda				³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
 		Lj7XSL1('D')		
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela Orcamento: carrega na variavel o numero do pedido					³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SL2")
		DbSetOrder(1) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO
		If DbSeek(xFilial("SL2")+cOrcamento+aNovProd[nA][1]+aNovProd[nA][2])			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Deletando as informacoes dos itens do pedido filho apatir do pai         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			cFilialOri := SL2->L2_FILRES
			cOrcOri    := SL2->L2_ORCRES
			DbSelectArea("SL2")
			DbSetOrder(1)///L2_FILIAL+L2_NUM	
			If DbSeek(cFilialOri+cOrcOri)  
				cReserva := AllTrim(SL2->L2_RESERVA)
				cPedido  := AllTrim(SL2->L2_PEDRES) 			
		
				RecLock("SL2",.F.)
				DbDelete()
				MsUnLock()
				DbCommit()	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Array para controlar os itens dos pedidos ja excluidos                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aScan(aSl1Del,(cFilialOri+cOrcOri)) == 0
					AADD(aSl1Del,{(cFilialOri+cOrcOri)})
				EndIf								
			EndIf  
		   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona no SL2 PAI para funcao Lj7Pedido(), para gerar o ped. novamente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SL2")
			DbSetOrder(1) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO						
			DbSeek(xFilial("SL2")+cOrcamento+aNovProd[nA][1]+aNovProd[nA][2])			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tabela Pedido de Venda: posiciona no registro para funcao Lj7Pedido()	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SC5")
		DbSetOrder(1) //C5_FILIAL+C5_NUM
		If DbSeek(cFilialOri+cPedido)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tabela Itens Pedido de Venda: posiciona no registro para funcao Lj7Pedido()³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SC6")
			DbSetOrder(1) //C6_FILIAL+C6_NUM
			If DbSeek(cFilialOri+cPedido)
				
				Begin Transaction

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Faz bkp da filial atual.                   ³
				//³Carrega a Filial com a filial do Ped. Filho³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cBkpFilial := cFilAnt   
				cFilAnt    := cFilialOri

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Estorna Liberação³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("SC9")
				DbSetOrder(1) //C9_FILIAL+C9_PEDIDO
				If DbSeek(cFilialOri+SC5->C5_NUM)
					While  !Eof() .AND. SC9->C9_PEDIDO == SC5->C5_NUM 
						aArea      := GetArea()
						a460Estorna()
						RestArea(aArea)
						DbSkip()
					End
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Elimina Residuo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("SC6")
				DbSetOrder(1) //C6_FILIAL+C6_NUM
				If DbSeek(cFilialOri+SC5->C5_NUM)
					While (!Eof() .AND. cFilialOri == SC6->C6_FILIAL .AND. SC6->C6_NUM == SC5->C5_NUM)
						aArea := GetArea()
						MaResDoFat(nil, .T., .F.,)
						MaLiberOk({ SC5->C5_NUM }, .T.)
						RestArea(aArea)
						DbSkip()
					End
				EndIf
				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrega a Filial correta que foi salva no BKP³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cFilAnt    := cBkpFilial	 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Semafaro para fechamento de orcamentos filhos Elimina Residuo  ³
				//³A existencia aqui, pois quando elimia residuo esta na filial   ³
				//³de criacao do orçamento, não fechando o arquivo AUTOCOM        ³		
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				Lj7XSL1('D')
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tabela Itens do Orc: deletar os itens do orc alterado                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				DbSelectArea("SL2")
				DbSetOrder(1) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO
				If DbSeek(cFilialOri+cOrcOri)
					RecLock("SL2",.F.)
					DbDelete()
					MsUnLock()
					DbCommit()
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Alterando o tipo de entrega do item do pai apatir do filho               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("SL2")
				DbSetOrder(1) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO
				If DbSeek(xFilial("SL2")+cOrcamento)
					While !Eof() .AND. SL2->L2_NUM == cOrcamento
						If SL2->L2_PRODUTO == aNovProd[nA][2] .AND. SL2->L2_QUANT == aNovProd[nA][4]
							RecLock("SL2",.F.)
							REPLACE SL2->L2_ENTREGA WITH aNovProd[nA][3]
							MsUnLock()
							DbCommit()
						EndIf
						DbSkip()
					End
				EndIf
						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tabela Reserva: restaura o registro para reserva                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("SC0")
				
				SET DELETE OFF
				
				DbSetOrder(1) //C0_FILIAL+C0_NUM
				If DbSeek(cOrcamento+cReserva)
					While !Eof() .AND. SC0->C0_NUM == cReserva
						If SC0->C0_PRODUTO == aNovProd[nA][2] .AND. SC0->C0_QUANT == aNovProd[nA][4]
							RecLock("SC0",.F.)
							DbRecall()
							MsUnLock()
							DbCommit()
						EndIf
						DbSkip()
					End
					
				EndIf
				
				SET DELETE ON
				
				End Transaction
			EndIf
		EndIf
	EndIf
Next nA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deletando as informacoes do pedido filho                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
For nA := 1 To Len(aSl1Del)
	DbSelectArea("SL1")
	DbSetOrder(1) //L1_FILIAL+L1_NUM
	If DbSeek(aSl1Del[nA][1])
		RecLock("SL1",.F.)
		DbDelete()
		MsUnLock()
		DbCommit()
	EndIf
Next nA
End Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adciona no array somente os itens alt. para gerar ped. correto           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL2")
DbSetOrder(1) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO
If DbSeek(xFilial("SL2")+cOrcamento)
	For nA := 1 To Len(aNovProd)
		While !Eof() .AND. SL2->L2_NUM == cOrcamento
			If SL2->L2_PRODUTO == aNovProd[nA][2] .AND. SL2->L2_QUANT == aNovProd[nA][4]
				AADD(aProdPed,{SL2->L2_ITEM, SL2->L2_PRODUTO})
			EndIf
			DbSkip()
		End
	Next nA
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no registro pai que vai gerar o pedido pela Funcao Lj7Pedido() ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL1")
DbSetOrder(1) //L1_FILIAL+L1_NUM
If DbSeek(xFilial("SL1")+cOrcamento)
	If Len(aProdPed) > 0
		Lj7Pedido({},2,NIL,.F.,{},.F.,,,.T.,aProdPed)
	Else
		return(.F.)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apartir de agora tudo que for feito e nã será mais alteracao de orçametno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lAlterOrc := .F.


Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7ValidAt ³ Autor ³Vendas CRM            ³ Data ³ 04/03/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao ser poder ser feito alteracao                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³Sintaxe   ³ ExpL1:= Lj7ValidAt()                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Logico. Se permite ou nao fazer alteracao no pedido.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGALOJA													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Lj7ValidAt() 
Local lParam   	 := (SuperGetMV("MV_LJCHGTP",,2) == 1 .AND. SuperGetMV("MV_LJALTEN", NIL, .F.))	// Verificacao dos parametros de alteracao
Local cOrcamento := SL1->L1_NUM         // Numero do orcamento
Local aPedFilho  := {}                  // Dados do pedido filho
Local nA         := 0                   // Auxiliar 
Local aAreaSL1   := {}					// Array para gravacao da Area
      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
//³Validacao se pode ser alterado o orcamento                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lParam 
	Alert(STR0213) //Este campo não pode ser alterado. Verificar os parametros para habilitar esta função
	Return(.F.)
EndIf

aProdOrig  := {}   
aPedFilho  := {}
	
DbSelectArea("SL1")
DbSetOrder(1) //L1_FILIAL+L1_NUM
If DbSeek(xFilial("SL1")+cOrcamento)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
	//³Validacao se o orcamento e filho ou pai                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If !Empty(AllTrim(SL1->L1_FILRES)) .AND.  !Empty(AllTrim(SL1->L1_ORCRES))
		Alert(STR0228 + " " + STR0229 + " : " +SL1->L1_FILRES + ' - ' + SL1->L1_ORCRES)  
		//STR0228 - Alteração permitida, somente para orçametno pai.
		//STR0229 -  Alteração de ser feita em (FILIAL - OCAMENTO) 
		Return(.F.)
	EndIf 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
	//³Identificacao dos dados do orc. filho                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	aAreaSL1 := SL1->(GetArea())
	DbSelectArea("SL1")
	DbSetOrder(14)
	If DbSeek(xFilial("SL1")+cOrcamento)
    	While !Eof() .And. SL1->L1_ORCRES == cOrcamento
			AADD(aPedFilho,{SL1->L1_FILIAL, SL1->L1_NUM}) 
			DbSkip()    	
    	End
	EndIf
	RestArea(aAreaSL1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
	//³Validacao se o orc. filho ja foi finalizado com venda       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aPedFilho)  > 0
   		For nA := 1 To Len(aPedFilho)
   			DbSelectArea("SL1")	
	       	DbSetOrder(1)//L1_FILIAL+L1_NUM
    	   	If DbSeek(aPedFilho[nA][1]+aPedFilho[nA][2])//FILIAL + ORCAMENTO
       			While !Eof() .AND. (SL1->L1_NUM == aPedFilho[nA][2])
					If !Empty(AllTrim(SL1->L1_DOC)) .AND. !Empty(AllTrim(SL1->L1_SERIE)) .AND. ;
						 !Empty(AllTrim(SL1->L1_DOCPED)) .AND. !Empty(AllTrim(SL1->L1_SERPED))
						Alert(STR0214) 
						Return(.F.)
					EndIf	 
					DbSkip()	        		
        		End
        	EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Validacao se existe venda para os itens do filho³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        	DbSelectArea("SL2")
        	DbSetOrder(1) //L2_FILIAL+L2_NUM
        	If DbSeek(aPedFilho[nA][1]+aPedFilho[nA][2]) 
        		If SL2->L2_ENTREGA == '3'
	       			While !Eof() .AND. (SL2->L2_NUM == aPedFilho[nA][2])
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Tabela Pedido de Venda: posiciona no registro para funcao Lj7Pedido()	³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea("SC5")
						DbSetOrder(1) //C5_FILIAL+C5_NUM
						If DbSeek(aPedFilho[nA][1]+SL2->L2_PEDRES)
							If !Empty(AllTrim(SC5->C5_NOTA)) .AND. !Empty(AllTrim(SC5->C5_SERIE))
								Alert(STR0214) //Pedido já gerado como venda, impossivel ser alterado
								Return(.F.)
							EndIf
						EndIf	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Tabela Reserva: restaura o registro para reserva                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea("SC0")
						SET DELETE OFF
						DbSetOrder(1) //C0_FILIAL+C0_NUM
						If !DbSeek(aPedFilho[nA][1]+SL2->L2_RESERVA)
							Alert(STR0215) //Reserva de produto não encontrada, não será permitida alteração
							Return(.F.)
						EndIf
						SET DELETE ON	
						SL2->(DbSkip())
	        		End
	       		EndIf
        	EndIf
		Next nA	
	EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona no array as inf. originas de entrega de cada item  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SL2")
	DbSetOrder(1) //L2_FILIAL+L2_NUM
	If DbSeek(xFilial("SL2")+cOrcamento)
		While !Eof() .AND. SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+cOrcamento
			AADD(aProdOrig, {SL2->L2_ITEM, SL2->L2_PRODUTO, SL2->L2_ENTREGA, SL2->L2_QUANT})
			DbSkip()
		End
	EndIf  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona no SL1 e SL2 do PAI do Orc.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SL1")
	DbSetOrder(1) //L1_FILIAL+L1_NUM
	DbSeek(xFilial("SL1")+cOrcamento)	
	
	DbSelectArea("SL2")
	DbSetOrder(1) //L2_FILIAL+L2_NUM
	DbSeek(xFilial("SL2")+cOrcamento)
EndIf          

Return (.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LjGRecFo   ³ Autor ³ Vendas CRM		    ³ Data ³ 02/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o RECNO da especie de documento fiscal selecionada ³±±
±±³			 ³ no inicio da venda (SFP) - F1CHI                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1:= LjGRecFo()                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil														  ³±±
±±³          ³ 															  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ ExpN1 - Numero do RECNO posicionado na tabela SFP.		  ³±±
±±³          ³                                     						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LjGRecFo ()

Local nRecno := nRecnoFo	//Obter da variavel estatica o RECNO da tabela de controle de formularios (SFP)

Return nRecno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjDatFon  	  ºAutor  ³Vendas Clientes º Data ³  18/02/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica a data dos fontes para poder executas novas funcoes º±±
±±º          ³ da lib.                                      				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Loja701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Static Function LjDatFon()
Local lRet := .F.

If GetAPOInfo("MSGETDAD.PRW")[4] >= CTOD("17/12/2010") .AND. ;
   GetAPOInfo("APLIB170.PRW")[4] >= CTOD("18/01/2011") .AND. ;
   GetAPOInfo("MsGetDB.prw")[4] >= CTOD("24/01/2011")

	lRet := .T.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7BtnLista     ºAutor  ³Vendas Clientes º Data ³  18/02/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina que apresenta a consulta da lista de presentes	    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Loja701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Lj7BtnLista()

Local aProdLista	:= {}				   					//Array contendo todos os produtos selecionados pelo usuario para compra da lista
Local aArea			:= GetArea()		   					//Salva a Area Atual
Local nItensSel		:= 0				   					//Variavel de controle do laco
Local nTamCols		:= Len(aCols)		   					//Busca o tamanho do aCols
Local aItemLst		:= {}				   					//Itens de Lista que ja constam no aCols
Local nSeqCols		:= 0 									//Sequencia do aCols no laco
Local cTpOper		:= SuperGetMV("MV_LJLPTIV",,"")			//Tipo da Operacao para o Pedido de Venda (TES Inteligente)
Local cTESPad		:= SuperGetMV("MV_LJLPTSV",,"")			//TES padrao para o Pedido de Venda

//Variaveis de posicao do aCols e aColsDet
Local nPosProd		:= aScan(aHeader,{|x| Alltrim( Upper(x[2]) ) == "LR_PRODUTO"})			//Posicao do campo de codigo de produto
Local nPosLista		:= aScan(aHeader,{|x| Alltrim( Upper(x[2]) ) == "LR_CODLPRE"})			//Posicao do campo codigo da lista de presente
Local nPosItLista	:= aScan(aHeader,{|x| Alltrim( Upper(x[2]) ) == "LR_ITLPRE" })			//posicao do campo item da lista de presente
Local nPosEntrega	:= aScan(aHeader,{|x| Alltrim( Upper(x[2]) ) == "LR_ENTREGA"})			//posicao do campo tipo de entrega
Local nPosQuant		:= aScan(aHeader,{|x| Alltrim( Upper(x[2]) ) == "LR_QUANT"	 })			//posicao do campo quantidade
Local nPosReserva	:= aScan(aHeaderDet,{|x| Alltrim(Upper(x[2])) == "LR_RESERVA"})	//Posicao do campo Codigo da Reserva
Local nPosTES		:= aScan(aHeaderDet,{|x| Alltrim(Upper(x[2])) == "LR_TES"})		//Posicao do campo codigo do TES
Local nPosMsmLPre	:= aScan(aHeader,{|x| Alltrim( Upper(x[2]) ) == "LR_MSMLPRE"})			//Codigo da mensagem do Comprador
Local nPosMsgLPre	:= aScan(aHeader,{|x| Alltrim( Upper(x[2]) ) == "LR_MSGLPRE"})			//Mensagem do Comprador
Local nPosRemLPre	:= aScan(aHeader,{|x| Alltrim( Upper(x[2]) ) == "LR_REMLPRE"})			//Codigo da mensagem do Remetente
Local nPosRevLPre	:= aScan(aHeader,{|x| Alltrim( Upper(x[2]) ) == "LR_REVLPRE"})			//Mensagem do Remetente
Local nPosDtLocal  	:= aScan(aHeaderDet,{|x| Alltrim(Upper(x[2])) == "LR_LOCAL"})				// Posicao do local (armazem)

If nPosLista == 0 .OR. nPosItLista == 0 .OR. nPosEntrega == 0
	MsgInfo(STR0217)   //// "Para a utilizacao da lista os campos LR_CODLPRE, LR_ITLPRE e LR_ENTREGA tem que estar como usados"
	Return
EndIf

If nPosMsmLPre == 0 .OR. nPosMsgLPre == 0 .OR. nPosRemLPre == 0 .OR. nPosRevLPre == 0
	If Aviso(STR0218,STR0219,{STR0220,STR0221},2) == 2      /////"Lista de Presentes","Os campos de Mensagem da Lista de Presente nao estao visuais, continua o processo mesmo assim?"   {"Sim","Nao"}
		Return
	EndIf
EndIf

For nSeqCols := 1 to nTamCols
	If !Empty(aCols[nSeqCols][nPosLista])
		aAdd(aItemLst,{	aCols[nSeqCols][nPosLista],;		//Codigo da Lista
						aCols[nSeqCols][nPosItLista],;		//Item do Codigo da Lista 
						aCols[nSeqCols][nPosQuant]})		//Quantidade do Item
	EndIf
Next nSeqCols

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para consulta de Listas de Presentes.                      ³
//³Parametros referente a Funcao Loja845.                            ³
//³Exp01[N] : Comportamento rotina 1.Busca + Edicao 2.Busca + Retorno³
//³Exp02[N] : Disp.modo 2 define estrutura retorno de dados :        ³
//³           1.Cabecalho 2.Itens 3.Cabecalho + Itens                ³
//³Exp03[C] : Determinar o tipo de lista sera pesquisado (ME1_TIPO)  ³
//³Exp04[C] : Numero da lista                                        ³
//³		      Modo 2 + Retorno 1 : retorno dados cab. sem interface  ³
//³           Modo 2 + Retorno 2|3 : abrir componente sel.produtos   ³
//³Exp05[L] : Determina se a pesquisa eh online ou por webservice    ³
//³Exp06[L] : Abrir interface de digitacao de nomes                  ³
//³Exp07[L] : Enviar mensagem aos atores (protagonistas)             ³
//³Exp08[L] : Listar apenas itens com quantidade em aberto           ³
//³Exp09[C] : Origem a ser considerado para os itens                 ³
//³Exp10[C] : Filtro ME2                                             ³
//³Exp11[C] : Multi-selecao                                          ³
//³Exp12[C] : Marcar todos                                           ³
//³Exp13[C] : Quantidade utilizada                                   ³
//³Exp14[C] : Permite alterar quantidade?                            ³
//³Exp15[C] : Permite alterar modo de entrega?                       ³
//³Exp16[C] : Tipo de evento que a rotina devera pesquisar           ³
//³Exp17[C] : Status da lista 1.Ativa 2.Inativa                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aProdLista	:= 	Loja845(2		,3			,NIL		,NIL		,;
						.T.		,.T.		,.T.		,.T.		,;
						NIL		,NIL		,.T.		,.T.		,;
						aItemLst,.T.		,.T.		,NIL		,;
						1		)

//Verifico se o retorno foi o array
If ValType(aProdLista) == "A"
	//Percorro todos os itens que foram selecionados pelo usuario
	For nItensSel	:= 1 to Len(aProdLista[2])

		//Verifico se o ultimo item do aCols esta preenchido ou se esta deletado, nesse caso incluo uma linha nova
		If !Empty(aCols[nTamCols,nPosProd]) .OR. aTail(aCols[nTamCols])
			Eval(oGetVA:oBrowse:bAdd)
			nTamCols:= Len(aCols)
		EndIf

		//Atualizo a variavel de memoria e o acols com o codigo do produto selecionado
		M->LR_PRODUTO				:= aProdLista[2][nItensSel][2]
		aCols[nTamCols,nPosProd]	:= aProdLista[2][nItensSel][2]
		aCols[nTamCols,nPosLista]	:= aProdLista[1][1]
		aCols[nTamCols,nPosItLista]	:= aProdLista[2][nItensSel][1]
		aCols[nTamCols,nPosEntrega]	:= IIF(aProdLista[2][nItensSel][5] == "2","2","3")	//1=Retira Posterior;2=Retira;3=Entrega
		aCols[nTamCols,nPosQuant]	:= aProdLista[2][nItensSel][4]
				
		//Caso os campos de mensagem estejam visuais atualiza.
		If nPosMsmLPre > 0 .AND. nPosMsgLPre > 0 .AND. nPosRemLPre > 0 .AND. nPosRevLPre > 0
			aCols[nTamCols,nPosMsgLPre]	:= aProdLista[2][nItensSel][7]		//Mensagem do Comprador
			aCols[nTamCols,nPosRevLPre]	:= aProdLista[2][nItensSel][6]		//Mensagem do Remetente
        EndIf
        
		//Chamo a rotina que efetua todas as validacoes do campo de produto
		LJ7PROD(.T.)
		
		//Coloca "S" no campo de codigo da reserva para tratar no LjGrvTudo
		If aCols[nTamCols,nPosEntrega] == "3" .AND. nPosReserva > 0	.AND. Len(aColsDet) >= nTamCols	//Entrega
			aColsDet[nTamCols,nPosReserva]:= "S"
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o local do produto se estiver fazio.         ³
		//³Motivo: Existe validacoes no LOJA701 sendo o          ³
		//³produto digitado pelo campo LR_PRODUTO. Neste caso da ³
		//³lista, nunca sera atraves deste campo.                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aColsDet[nTamCols][nPosDtLocal])
			aColsDet[nTamCols][nPosDtLocal]	    := RetFldProd(aCols[nTamCols,nPosProd],"B1_LOCPAD") 
		EndIf
		
		//Atualizo o TES de acordo com os parametros para Tipo de Operacao e TES
		If nPosTES > 0 .AND. Len(aColsDet) >= nTamCols .AND. (!Empty(cTpOper) .OR. !Empty(cTESPad))
			//Caso o parametro do tipo de operacao esteja preenchido busco por ele
			If !Empty(cTpOper)
				cTESPad := MaTESInt(2,cTpOper,M->LQ_CLIENTE,M->LQ_LOJA,"C",M->LR_PRODUTO)
			EndIf
			//Caso o TES retornado pelo TES inteligente ou pelo parametro de TES seja diferente do contido no aColsDet
			If cTESPad <> aColsDet[nTamCols,nPosTES] .AND. !Empty(cTESPad)
				aColsDet[nTamCols,nPosTES]	:= cTESPad
				M->LR_TES					:= cTESPad
				LJ7ALTCF()
			EndIf
		EndIf
		
	Next nItensSel
	oGetVA:Refresh()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7Call003	  ºAutor  ³Vendas Clientes º Data ³  22/11/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chamadas de funcoes validadoras da delecao do item			º±±
±±º          ³ Validacao de modulos, P.E e Templates						º±±	
±±ºParametro ³                              								º±±
±±º          ³ nPosItem = posicao do codigo do item no aCols				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Loja701                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/											
Function Lj7Call003(nPositem)
Local lRet := .T.	// Retorno da funcao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao LJ7003 para Fidelizacao (CRDXFUNE)           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("LJ7003()")
	lRet := LJ7003(.F.,.F.)
	If ValType( lRet ) <> "L"
		lRet := .T.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada de Templates para validar a delecao do item   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistTemplate("LJ7003")
	lRet := ExecTemplate("LJ7003",.F.,.F.,{lRet, aCols[n][nPositem]})
	If ValType( lRet ) <> "L"
		lRet := .T.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para validar a delecao do item                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("LJ7003")
	lRet := ExecBlock("LJ7003",.F.,.F.,{lRet, aCols[n][nPositem] })
	If ValType( lRet ) <> "L"
		lRet := .T.
	EndIf
EndIf
Return lRet
