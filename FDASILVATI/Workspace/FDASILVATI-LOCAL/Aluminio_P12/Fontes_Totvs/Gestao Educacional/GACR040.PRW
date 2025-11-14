#INCLUDE "GACR040.ch"
#Include "MSOLE.CH"
#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACR040   ºAutor  ³Andre Veiga         º Data ³  03/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a impressao das etiquetas das carteirinhas dos usuarios º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACR040
Local lConfirma			:= .F.										// Informa se o usuário confirmou ou cancelou a tela
Local cPerg 			:= "GAC040"				  					// Grupo de pergunta do SX1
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
Aadd( aSays, STR0002 ) //"Este programa tem o objetivo de imprimir as etiquetas das carteirinhas dos "
Aadd( aSays, STR0003 )  //"usuarios do acervo, conforme os parâmetros informados."

Aadd(aButtons, { 5, .T., { || Pergunte(cPerg,.T.) }})
Aadd(aButtons, { 1, .T., { || (lConfirma:=.T.,FechaBatch()) }})
Aadd(aButtons, { 2, .T., { || (lConfirma:=.F.,FechaBatch()) }})

FormBatch(STR0001, aSays, aButtons)

If lConfirma
	GACR040_01()
Endif

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Denis               º Data ³ 31/03/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta SX1.                                                 º±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºAlteracao ³AjustaSX  ºAutora ³Solange Zanardi     º Data ³ 21/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.Alt. ³Alterada a consulta padrao de clientes                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºUso       ³ GACR040                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local nTam:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Consulta F3 na SX1                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
SX1->( dbSetOrder( 1 ) )
nTam:=Len(SX1->X1_GRUPO)
if SX1->( dbSeek( Padr("GAC040",nTam)+"05" ) ) .and. Alltrim( SX1->X1_F3 ) <> "JA2"
	RecLock( "SX1",.F. )
	SX1->X1_F3 := "JA2"
	SX1->( msUnlock() )
endif

if SX1->( dbSeek( Padr("GAC040",nTam)+"06" ) ) .and. Alltrim( SX1->X1_F3 ) <> "JA2"
	RecLock( "SX1",.F. )
	SX1->X1_F3 := "JA2"
	SX1->( msUnlock() )
endif

if SX1->( dbSeek( Padr("GAC040",nTam)+"07" ) ) .and. Alltrim( SX1->X1_F3 ) <> "J2B"
	RecLock( "SX1",.F. )
	SX1->X1_F3 := "J2B"
	SX1->( msUnlock() )
endif

if SX1->( dbSeek( Padr("GAC040",nTam)+"08" ) ) .and. Alltrim( SX1->X1_F3 ) <> "J2B"
	RecLock( "SX1",.F. )
	SX1->X1_F3 := "J2B"
	SX1->( msUnlock() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera a consulta padrão de usuários          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
SXB->( DbSetOrder(1) )
If SXB->( DbSeek( "JMO002101DB" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00240101" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO_CLIENT"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO_CLIENT"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00240102" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO_LOJA"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO_LOJA"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00240103" ) ) .And. AllTrim(SXB->XB_CONTEM) <> 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_NOME")'
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_NOME")'
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00240201" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO_CLIENT"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO_CLIENT"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00240202" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO_LOJA"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO_LOJA"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00240203" ) ) .And. AllTrim(SXB->XB_CONTEM) <> 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_NOME")'
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_NOME")'
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00240301" ) ) .And. AllTrim(SXB->XB_CONTEM) <> 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_CGC")'
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_CGC")'
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00240302" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "Substr(SA1->A1_NOME,1,30)"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "Substr(SA1->A1_NOME,1,30)"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO002501" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO->JMO_CLIENT"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO->JMO_CLIENT"
    SXB->(MsUnlock())
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACR040_01ºAutor  ³Andre Veiga         º Data ³  03/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz o processamento do relatorio                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GACR040                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACR040_01()
Local cCampo 			:= ""										// Nome do campo para criar o DOCVARIABLE no documento word
Local nColunas 			:= 5				 						// Numero de colunas da tabela
Local nLabelWidth 		:= 5				 						// Comprimento da etiqueta (em centimetros)
Local nLabelHeight 		:= 8										// Altura (em centimetros) da etiqueta
Local nLeftMargin 		:= 1										// Margem esquerda da pagina
Local nRightMargin 		:= 0.45				   						// Margem direita da pagina
Local nBottomMargin 	:= 0				   						// Margem inferior da pagina
Local nTopMargin 		:= 1.07				   						// Margem do topo da pagina
Local nEtiquetaInicial 	:= 1										// Numero da etiqueta que comecara a impressao
Local cArqTrb			:= ""										// Nome do arquivo de trabalho
Local nNumEtiquetas		:= 0					   					// Quantidade de etiquetas
Local cArqDot 			:= "GACR040.DOT"							// Nome do arquivo modelo do Word (Tem que ser .DOT)
Local cPathDot 			:= Alltrim(GetMv("MV_DIRACA")) + cArqDot	// Path do arquivo modelo do Word
Local cPathEst			:= Alltrim(GetMv("MV_DIREST")) 				// PATH DO ARQUIVO A SER ARMAZENADO NA ESTACAO DE TRABALHO
Local lMSSQL		    := "MSSQL"$Upper(TCGetDB())						//Variaveis para tratamento de Banco de dados
Local lMySQL		    := "MYSQL"$Upper(TCGetDB())						//Variaveis para tratamento de Banco de dados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as variaveis conforme os parametros                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If JMO->( FieldPos("JMO_LOCACE") > 0 )
	nColunas			:= MV_PAR11
	nLabelWidth			:= MV_PAR12
	nLabelHeight		:= MV_PAR13
	nLeftMargin			:= MV_PAR14
	nRightMargin		:= MV_PAR15
	nBottomMargin		:= MV_PAR16
	nTopMargin			:= MV_PAR17
	nEtiquetaInicial	:= MV_PAR18
Else	
	nColunas			:= MV_PAR09
	nLabelWidth			:= MV_PAR10
	nLabelHeight		:= MV_PAR11
	nLeftMargin			:= MV_PAR12
	nRightMargin		:= MV_PAR13
	nBottomMargin		:= MV_PAR14
	nTopMargin			:= MV_PAR15
	nEtiquetaInicial	:= MV_PAR16
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo de trabalho                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTrb := CriaTrab( , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a query para a selecao dos registros                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery := "select "
cQuery += " JMO.JMO_CLIENT AS TRB_CLIENT, JMO.JMO_LOJA AS TRB_LOJA, SA1.A1_NOME AS TRB_NOME, "
cQuery += " JMO.JMO_NUMRA AS TRB_NUMRA, JMO.JMO_MAT AS TRB_MAT "
cQuery += " from "
cQuery += RetSQLName("JMO") + " JMO, "
cQuery += RetSQLName("SA1") + " SA1 "
cQuery += " where "
cQuery += " 		JMO.JMO_FILIAL = '" 	+ xFilial("JMO") + "' "
cQuery += " 	and SA1.A1_FILIAL = '" 		+ xFilial("SA1") + "' "
cQuery += " 	and JMO.JMO_CLIENT >= '" 	+ MV_PAR01 + "' "
cQuery += " 	and JMO.JMO_CLIENT <= '" 	+ MV_PAR02 + "' "
cQuery += " 	and JMO.JMO_LOJA >= '" 		+ MV_PAR03 + "' "
cQuery += " 	and JMO.JMO_LOJA <= '" 		+ MV_PAR04 + "' "
cQuery += " 	and	JMO.JMO_NUMRA >= '" 	+ MV_PAR05 + "' "
cQuery += " 	and	JMO.JMO_NUMRA <= '" 	+ MV_PAR06 + "' "
cQuery += " 	and JMO.JMO_MAT >= '" 		+ MV_PAR07 + "' "
cQuery += " 	and JMO.JMO_MAT <= '" 		+ MV_PAR08 + "' "
If JMO->( FieldPos("JMO_LOCACE") > 0 )
	cQuery += " 	and JMO.JMO_LOCACE >= '" 	+ MV_PAR09 + "' "
	cQuery += " 	and JMO.JMO_LOCACE <= '" 	+ MV_PAR10 + "' "
EndIf	

If lMSSQL
	cQuery += " 	and	SA1.A1_COD + SA1.A1_LOJA = JMO.JMO_CLIENT + JMO.JMO_LOJA " 
Elseif lMySQL        
	cQuery += " 	and concat	(SA1.A1_COD, SA1.A1_LOJA = JMO.JMO_CLIENT, JMO.JMO_LOJA) "
Else
	cQuery += " 	and	SA1.A1_COD || SA1.A1_LOJA = JMO.JMO_CLIENT || JMO.JMO_LOJA " 
EndIf
 
cQuery += " 	and JMO.D_E_L_E_T_ <> '*' "
cQuery += " 	and SA1.D_E_L_E_T_ <> '*' "
cQuery += " order by "
cQuery += " 	SA1.A1_NOME "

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
	
		cCampo := "Adv_Codigo" + Alltrim(Str(nNumEtiquetas,9,0))
		OLE_SetDocumentVar( hWord, cCampo, Alltrim(TRB_CLIENT+TRB_LOJA) )

		cCampo := "Adv_Nome" + Alltrim(Str(nNumEtiquetas,9,0))
		OLE_SetDocumentVar( hWord, cCampo, Alltrim(Upper(TRB_NOME)) )
	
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
	OLE_ExecuteMacro(hWord,"GACR040")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizando variaveis do documento                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	OLE_UpdateFields(hWord)
	
	OLE_SetProperty( hWord, oleWdVisible, .T. )
	OLE_SetProperty( hWord, oleWdWindowState, "MAX" )
	
	OLE_CloseLink( hWord , .F. ) //Fecha o Link e mantém o Word Aberto
	
EndIf

Return Nil
