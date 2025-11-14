#INCLUDE "GACR030.ch"
#Include "MSOLE.CH"
#Include "PROTHEUS.CH"    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACR030   ºAutor  ³Andre Veiga         º Data ³  03/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a impressao das etiquetas com o numero de chamada       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACR030
Local lConfirma			:= .F.										// Informa se o usuário confirmou ou cancelou a tela
Local cPerg 			:= "GAC030"				  					// Grupo de pergunta do SX1
Local cCadastro 		:= STR0001					// Titulo da janela  //"Impressão de etiquetas"
Local aSays				:= {} 										// Descritivo da janela
Local aButtons 			:= {}										// Botoes que irao aparecer na janela 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o dicionario de dados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama o pergunte para alimentar as variaveis de trabalho                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte( cPerg, .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a interface com o usuario                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aSays, STR0002 ) //"Este programa tem o objetivo de imprimir as etiquetas com os números de chamada "
Aadd( aSays, STR0003 )  //"dos exemplares informados via parâmetro."

Aadd(aButtons, { 5, .T., { || Pergunte(cPerg,.T.) }})
Aadd(aButtons, { 1, .T., { || (lConfirma:=.T.,FechaBatch()) }})
Aadd(aButtons, { 2, .T., { || (lConfirma:=.F.,FechaBatch()) }})

FormBatch(cCadastro, aSays, aButtons)

If lConfirma
	Gacr030_01()
Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Denis               º Data ³ 31/03/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta SX1.                                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local nTam:= 0  
Local aCampos := {}     
Local nI 	  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a consulta padrao JM2003³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SXB')
SXB->(dbSetOrder(1))
if SXB->(!dbSeek('JM2003'))
	aCampos := {}
	aAdd( aCampos, {"JM2003","1","01","DB","Tp publicacao acervo" ,"Tp publicacao acervo"     ,"Tp publicacao acervo" ,"JM2"       ," "} )
	aAdd( aCampos, {"JM2003","2","01","01","Alias" 			      ,"Alias"                    ,"Alias"                ,"   "       ," "} )
	aAdd( aCampos, {"JM2003","2","02","02","Tipo Public."	      ,"Tipo Public."             ,"Tipo Public."  	      ,"   "       ," "} )
	aAdd( aCampos, {"JM2003","4","01","01","Alias"                ,"Alias" 					  ,"Alias"                ,"JM2_ALIAS" ," "} )
	aAdd( aCampos, {"JM2003","4","01","02","Tipo Public."         ,"Tipo Public."         	  ,"Tipo Public."         ,"JM2_DESCRI"," "} )
	aAdd( aCampos, {"JM2003","4","02","01","Alias"                ,"Alias"                    ,"Alias"                ,"JM2_ALIAS" ," "} )
	aAdd( aCampos, {"JM2003","4","02","02","Tipo Public."         ,"Tipo Public."         	  ,"Tipo Public."         ,"JM2_DESCRI"," "} )   
	aAdd( aCampos, {"JM2003","5","01","  "," "                    ," "                        ," "                    ,"JM2_ALIAS" ,""} )   
	
	For nI := 1 to len(aCampos)
		SXB->( Reclock("SXB", .T.) )
		SXB->XB_ALIAS   := aCampos[nI, 1]
		SXB->XB_TIPO    := aCampos[nI, 2]
		SXB->XB_SEQ     := aCampos[nI, 3]
		SXB->XB_COLUNA  := aCampos[nI, 4]
		SXB->XB_DESCRI  := aCampos[nI, 5]
		SXB->XB_DESCSPA := aCampos[nI, 6]
		SXB->XB_DESCENG := aCampos[nI, 7]
		SXB->XB_CONTEM  := aCampos[nI, 8]
		SXB->XB_WCONTEM := aCampos[nI, 9]
		SXB->( MsUnlock() )
	next nI
endif 
*/                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Consulta F3 na SX1                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
SX1->( dbSetOrder( 1 ) )
nTam:=Len(SX1->X1_GRUPO)
if SX1->( dbSeek( Padr("GAC030",nTam)+"03" ) ) .and. Alltrim( SX1->X1_F3 ) <> "JM1001"
	RecLock( "SX1", .F. )
	SX1->X1_F3 := "JM1001"
	SX1->( MsUnlock() )
EndIf

if SX1->( dbSeek( Padr("GAC030",nTam)+"04" ) ) .and. Alltrim( SX1->X1_F3 ) <> "JM1001"
	RecLock( "SX1", .F. )
	SX1->X1_F3 := "JM1001"
	SX1->( MsUnlock() )
EndIf

if SX1->( dbSeek( Padr("GAC030",nTam)+"05" ) ) .and. Alltrim( SX1->X1_F3 ) <> "JM0001"
	RecLock( "SX1", .F. )
	SX1->X1_F3 := "JM0001"
	SX1->( MsUnlock() )
EndIf

if SX1->( dbSeek( Padr("GAC030",nTam)+"06" ) ) .and. Alltrim( SX1->X1_F3 ) <> "JM0001"
	RecLock( "SX1", .F. )
	SX1->X1_F3 := "JM0001"
	SX1->( MsUnlock() )
EndIf

if SX1->( dbSeek( Padr("GAC030",nTam)+"09" ) ) .and. Alltrim( SX1->X1_F3 ) <> "JM2003"
	RecLock( "SX1",.F. )
	SX1->X1_F3 := "JM2003"
	SX1->( msUnlock() )
endif

if SX1->( dbSeek( Padr("GAC030",nTam)+"10" ) ) .and. Alltrim( SX1->X1_F3 ) <> "JM2003"
	RecLock( "SX1",.F. )
	SX1->X1_F3 := "JM2003"
	SX1->( msUnlock() )
endif

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACR030_01ºAutor  ³Andre Veiga         º Data ³  03/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz o processamento do relatorio                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GACR030                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gacr030_01()
Local cCampo 			:= ""										// Nome do campo para criar o DOCVARIABLE no documento word
Local nColunas 			:= 5				 						// Numero de colunas da tabela
Local nLabelWidth 		:= 3.82				 						// Comprimento da etiqueta (em centimetros)
Local nLabelHeight 		:= 2.12										// Altura (em centimetros) da etiqueta
Local nLeftMargin 		:= 0.45										// Margem esquerda da pagina
Local nRightMargin 		:= 0.45				   						// Margem direita da pagina
Local nBottomMargin 	:= 0				   						// Margem inferior da pagina
Local nTopMargin 		:= 1.07				   						// Margem do topo da pagina
Local nEtiquetaInicial 	:= 1										// Numero da etiqueta que comecara a impressao
Local cArqTrb			:= ""										// Nome do arquivo de trabalho
Local nNumEtiquetas		:= 0					   					// Quantidade de etiquetas
Local cArqDot 			:= "GACR030.DOT"							// Nome do arquivo modelo do Word (Tem que ser .DOT)
Local cPathDot 			:= Alltrim(GetMv("MV_DIRACA")) + cArqDot	// Path do arquivo modelo do Word
Local cPathEst			:= Alltrim(GetMv("MV_DIREST")) 				// PATH DO ARQUIVO A SER ARMAZENADO NA ESTACAO DE TRABALHO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se utilizar riaveis conforme os parametros                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If JM1->(FieldPos( "JM1_LOCACE" )) > 0 
	nColunas			:= MV_PAR13
	nLabelWidth			:= MV_PAR14
	nLabelHeight		:= MV_PAR15
	nLeftMargin			:= MV_PAR16
	nRightMargin		:= MV_PAR17
	nBottomMargin		:= MV_PAR18
	nTopMargin			:= MV_PAR19
	nEtiquetaInicial	:= MV_PAR20
Else
	nColunas			:= MV_PAR11
	nLabelWidth			:= MV_PAR12
	nLabelHeight		:= MV_PAR13
	nLeftMargin			:= MV_PAR14
	nRightMargin		:= MV_PAR15
	nBottomMargin		:= MV_PAR16
	nTopMargin			:= MV_PAR17
	nEtiquetaInicial	:= MV_PAR18
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo de trabalho                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTrb := CriaTrab( , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a query para a selecao dos registros                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select "
cQuery += " JM1.JM1_CHAMAD AS TRB_CHAMAD, JM1.JM1_DTAQUI AS TRB_DTAQUI, "
cQuery += " JM1.JM1_EXEMPL AS TRB_EXEMPL, JM0.JM0_PUBLIC AS TRB_PUBLIC, "
cQuery += " JM0.JM0_TPPUBL AS TRB_TPPUBL "
cQuery += " from "
cQuery += RetSQLName("JM0") + " JM0, "
cQuery += RetSQLName("JM1") + " JM1 "
cQuery += " where "
cQuery += " 		JM0.JM0_FILIAL = '" + xFilial("JM0") + "' "
cQuery += " 	and JM1.JM1_FILIAL = '" + xFilial("JM1") + "' "
cQuery += " 	and JM1.JM1_DTAQUI >= '" + Dtos(MV_PAR01) + "' "
cQuery += " 	and JM1.JM1_DTAQUI <= '" + Dtos(MV_PAR02) + "' "
cQuery += " 	and JM1.JM1_EXEMPL >= '" + MV_PAR03 + "' "
cQuery += " 	and JM1.JM1_EXEMPL <= '" + MV_PAR04 + "' "   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o cliente utilizar controle de local estará presente no parametro para filtro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If JM1->(FieldPos( "JM1_LOCACE" )) > 0
	cQuery += " 	and JM1.JM1_LOCACE >= '" + MV_PAR11 + "' "   
	cQuery += " 	and JM1.JM1_LOCACE <= '" + MV_PAR12 + "' "   
EndIf	

cQuery += " 	and JM0.JM0_PUBLIC >= '" + MV_PAR05 + "' "
cQuery += " 	and JM0.JM0_PUBLIC <= '" + MV_PAR06 + "' "
cQuery += " 	and JM1.JM1_CHAMAD >= '" + MV_PAR07 + "' "
cQuery += " 	and JM1.JM1_CHAMAD <= '" + MV_PAR08 + "' "
cQuery += " 	and JM0.JM0_TPPUBL >= '" + MV_PAR09 + "' "
cQuery += " 	and JM0.JM0_TPPUBL <= '" + MV_PAR10 + "' "
cQuery += " 	and JM0.JM0_PUBLIC = JM1.JM1_PUBLIC "
cQuery += " 	and JM0.D_E_L_E_T_ <> '*' and JM1.D_E_L_E_T_ <> '*' "
cQuery += " order by "
cQuery += " 	JM0.JM0_PUBLIC , JM1.JM1_CHAMAD "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
TCSetField( cArqTrb, "TRB_DTAQUI", "D", 8, 0 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa se a consulta trouxe algum dado                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( cArqTrb )
dbGoTop()
If Eof()
	MsgStop( STR0004 ) //"Não foi encontrada nenhuma informação para este relatório."
	Return Nil
Endif
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando link de comunicacao com o word                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
hWord := OLE_CreateLink()
OLE_SetProperty ( hWord, oleWdVisible, .T.) //VISUALIZAR O DOT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o diretorio local para copiar o documento Word                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MontaDir(cPathEst)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do DOT no ROOTPATH Protheus / Servidor ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(cPathDot)

	MsgStop(STR0005 + cArqDot + STR0006) //"Atenção... "###" não encontrado no servidor"
	
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso encontre arquivo ja gerado na estacao                           ³
	//³ com o mesmo nome apaga primeiramente antes de gerar a nova impressao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If File( cPathEst + cArqDot )
		Ferase( cPathEst + cArqDot )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Copia do Server para o Remote, eh necessario                                    ³
	//³ para que o wordview e o proprio word possam preparar o arquivo para impressao e ³
	//³ ou visualizacao .... copia o DOT que esta no ROOTPATH Protheus para o PATH da   ³
	//³ estacao , por exemplo C:\WORDTMP                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CpyS2T(cPathDot,cPathEst,.T.) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerando novo documento do Word na estacao                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_NewFile( hWord, cPathEst + cArqDot)

	OLE_SetProperty( hWord, oleWdVisible, .F. )
	OLE_SetProperty( hWord, oleWdPrintBack, .F. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia o conteudo das etiquetas                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nNumEtiquetas := nEtiquetaInicial-1
	dbSelectArea( cArqTrb )
	dbGoTop()
	While !Eof()
		nNumEtiquetas++
	
		cCampo := "Adv_Celula" + Alltrim(Str(nNumEtiquetas,9,0))
		OLE_SetDocumentVar( hWord, cCampo, Alltrim(TRB_CHAMAD) )
	
		dbSkip()
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia os parametros de configuracao da pagina                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_SetDocumentVar( hWord, "nLinhas"			, StrTran(Str(Int(nNumEtiquetas/nColunas)+1),",",",")  )
	OLE_SetDocumentVar( hWord, "nColunas"			, StrTran(Str(nColunas),",",",")  )
	OLE_SetDocumentVar( hWord, "nLabelWidth"		, StrTran(Str(nLabelWidth),",",",")  )
	OLE_SetDocumentVar( hWord, "nLabelHeight"		, StrTran(Str(nLabelHeight),",",",")  )
	OLE_SetDocumentVar( hWord, "nLeftMargin"		, StrTran(Str(nLeftMargin),",",",")  )
	OLE_SetDocumentVar( hWord, "nRightMargin"		, StrTran(Str(nRightMargin),",",",")  )
	OLE_SetDocumentVar( hWord, "nBottomMargin"		, StrTran(Str(nBottomMargin),",",",")  )
	OLE_SetDocumentVar( hWord, "nTopMargin"			, StrTran(Str(nTopMargin),",",",")  )
	OLE_SetDocumentVar( hWord, "nEtiquetaInicial"	, StrTran(Str(nEtiquetaInicial),",",",")  )
	OLE_SetDocumentVar( hWord, "nNumEtiquetas"		, StrTran(Str(nNumEtiquetas),",",",")  )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa macro do Word                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_ExecuteMacro(hWord,"GACR030")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando variaveis do documento                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_UpdateFields(hWord)
	
	OLE_SetProperty( hWord, oleWdVisible, .T. )
	OLE_SetProperty( hWord, oleWdWindowState, "MAX" )       
	
	OLE_CloseLink( hWord , .F. ) //Fecha o Link e mantém o Word Aberto
	
EndIf

Return Nil
