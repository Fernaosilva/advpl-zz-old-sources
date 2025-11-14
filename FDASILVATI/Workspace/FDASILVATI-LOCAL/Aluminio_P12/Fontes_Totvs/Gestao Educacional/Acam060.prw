#INCLUDE "ACAM060.CH" 
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAM060   ºAutora ³Solange Zanardi     º Data ³  26/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela para a selecao dos segmentos a serem utilizados pelo  º±±
±±º          ³ usuario Protheus                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAM060()
Local aArea		:= GetArea()					//Salva area de trabalho atual do Protheus
Local aRetSeg	:= {}							//Array com os segmentos liberados para o usuário e/ou grupo de usuários (1=CodSeg 2=DesSeg 3= 1 (ligado) ou 2 (desligado))
Local aRetSel	:= {}							//Array com os segmentos selecionados pelo usuário (1=CodSeg 2=DesSeg 3= 1 (ligado) ou 2 (desligado))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

CursorWait()
aRetSeg := Acm060Gera()
CursorArrow()

If Len(aRetSeg) == 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se não existir segmento exibir a mensagem³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aviso( STR0001, STR0002 , { STR0003 } )		//##Atenção##"Não existem segmentos configurados para este usuário!"##OK

ElseIf Len(aRetSeg) == 1 .And. AllTrim(FunName()) == "GELOAD"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se existir somente um segmento para o usuário já trazer selecionado sem exibir a tela no login ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd ( aRetSel , { aRetSeg[1,1] , aRetSeg[1,2] , "1" } )

ElseIf Len(aRetSeg) == 1 .And. AllTrim(FunName()) == "ACAM060"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ao invés de abrir a tela só exibir uma mensagem qdo o usuario utilizar a selecao de segmentos |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If AllTrim(FunName()) == "ACAM060"
		Aviso( STR0004, aRetSeg[1,2] , { STR0003 } )		//## Seleção de Segmentos ## Nome do Segmento ## OK	
	EndIf

Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se existirem varios segmentos abrir a tela para seleção ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRetSel := Acm060Sele()
	TRB->( dbCloseArea() )

EndIf

RestArea(aArea)

Return(aRetSel)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm060GeraºAutora ³Solange Zanardi     º Data ³  23/06/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetua a geracao dos dados para efetuarmos as trocas       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³23/06/05  |Eduardo Souza                                    º±±
±±º          ³          |Colocada a verific. cArqTrab                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³22/11/05  |Solange Zanardi                                  º±±
±±º          ³          |Inserido parametro cTipAce                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAM060                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm060Gera(cGruUsu,cCodUsu,cArqTrab,cTipAce)
Local aArea		:= GetArea()		//Salva area de trabalho atual do Protheus
Local cQuery	:= ""				//Armazena Query a ser processada
Local aRetSeg	:= {}				//Array com os dados dos segmentos que o usuário possui acesso
Local aGrupos	:= ""				//Grupos ao qual o usuário pertence

Default cCodUsu	:= __cUserId		//Codigo do usuario logado no Protheus
Default cGruUsu	:= ""				//Codigo do grupo do usuario logodo no Protheus
Default cTipAce := "1"				//1- Acesso a manunentacao 2-Acesso a manutencao ou movimentação
                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Vou verificar se o usuário pertence a algum grupo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PswOrder(1)
If PswSeek(cCodUsu)
	aGrupos := PswRet()[1][10]
	If Len(aGrupos) > 0
		aEval( aGrupos , {|x| cGruUsu += "'"+x+"'," } )
		cGruUsu := Left( cGruUsu , Len(cGruUsu) -1 )
	EndIf		
EndIf	

If !Empty(cGruUsu)
	cQuery := " SELECT DISTINCT JHC_CODSEG, JHC_DESSEG "
	cQuery += " FROM " 
	cQuery += RetSQLName( "JHC" ) + " JHC , "
	cQuery += RetSQLName( "JHN" ) + " JHN   "
	cQuery += " WHERE "
	cQuery += " JHC_FILIAL = '" + xFilial( "JHC" ) + "' AND "
	cQuery += " JHN_FILIAL = '" + xFilial( "JHN" ) + "' AND "
	cQuery += " JHC_CODSEG = JHN_CODSEG AND "
	cQuery += " JHN_CODGRU IN (" + cGruUsu + ") AND "
	If cTipAce == "1"
		cQuery += " JHN_ACEMAN = '1' AND "     
	Else
		cQuery += " (JHN_ACEMAN = '1' OR JHN_ACEMOV = '1') AND "
	EndIf		
	cQuery += " JHC.D_E_L_E_T_ <> '*' AND "
	cQuery += " JHN.D_E_L_E_T_ <> '*' "
	cQuery += " UNION " 
EndIf	

cQuery += " SELECT DISTINCT JHC_CODSEG, JHC_DESSEG "
cQuery += " FROM "
cQuery += RetSQLName( "JHC" ) + " JHC , "
cQuery += RetSQLName( "JHE" ) + " JHE   "
cQuery += " WHERE "
cQuery += " JHC_FILIAL = '" + xFilial( "JHC" ) + "' AND "
cQuery += " JHE_FILIAL = '" + xFilial( "JHE" ) + "' AND "
cQuery += " JHC_CODSEG = JHE_CODSEG AND "
cQuery += " JHE_CODUSU IN ('" + cCodUsu + "') AND "
If cTipAce == "1"
	cQuery += " JHE_ACEMAN = '1' AND "     
Else
	cQuery += " (JHE_ACEMAN = '1' OR JHE_ACEMOV = '1') AND "
EndIf		
cQuery += " JHC.D_E_L_E_T_ <> '*' AND "
cQuery += " JHE.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY JHC_DESSEG, JHC_CODSEG "
	
cQuery := ChangeQuery( cQuery )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o arquivo estiver em aberto fechar o alias pois a função e chamada de varios pontos em alguns casos fecha o alias e em outros nao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRBSEG") > 0
	TRBSEG->( dbCloseArea() )
EndIf

dbUseArea( .T. , "TOPCONN" , TCGENQRY(,,cQuery) , "TRBSEG" , .F. , .T. )

If TRBSEG->( Eof() )
	TRBSEG->( dbCloseArea() )
	aRetSeg	:= {}
Else
	//Gravo os itens marcados na array para devolução dos itens marcados
	TRBSEG->( dbGoTop() )
	While TRBSEG->( !Eof() )
		If aScan(aRetSeg,{|x| x[1] == JHC_CODSEG }) == 0
			Aadd( aRetSeg , { JHC_CODSEG , JHC_DESSEG, "1" } )
		EndIf			
		TRBSEG->( dbSkip() )
	End
EndIf

RestArea(aArea)

Return(aRetSeg)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acm060SeleºAutora ³Solange Zanardi     º Data ³  23/06/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Exibe os dados para seleção no processo de transferencia   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACM060Sele                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acm060Sele()
Local aArea		:= GetArea()					// Salva area de trabalho atual do Protheus
Local oMark                     				// Objeto da MarkBrowse
Local oDlg                     					// Janela de Dados
Local nOpca		:= 0  							// Recebe o valor de saida da DIALOG - Quando "1"
Local cArqTRB   := ""							// Nome do arquivo temporário	
Local aCampoTRB	:= {}							// Array com os dados do arquivo dbF
Local aCampoMKB	:= {}							// Array com o cabeçalho da MarkBrowse
Local cMarca    := GetMark()					// Campo que indica a marcação dos dados 
Local aRet		:= {}							// Retorno da funcao

Private aTela[0][0],aGets[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do arquivo de trabalho com os segmentos para selecao    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampoTRB := {	{ "TRB_OK"    , "C", 2, 0					  }	,;
				{ "TRB_CODSEG", "C", TamSX3("JHC_CODSEG")[1],0}	,;
				{ "TRB_DESSEG", "C", TamSX3("JHC_DESSEG")[1],0}	}

cArqTRB := CriaTrab(aCampoTRB,.T.)
dbUseArea(.T.,,cArqTRB,"TRB",.F.)

TRBSEG->( dbGoTop() )
While TRBSEG->( !Eof() )
	RecLock("TRB",.T.)
		TRB_OK	   	:= If(Acm060Car(TRBSEG->JHC_CODSEG),cMarca,"  ")
		TRB_CODSEG	:= TRBSEG->JHC_CODSEG
		TRB_DESSEG	:= TRBSEG->JHC_DESSEG
	TRB->( MsUnlock() )
	TRBSEG->( dbSkip() )
End            

//Apagando a query pois meu TRB já está carregado
TRBSEG->( dbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as colunas que serão exibidas na MarkBrowse                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampoMKB := {	{ "TRB_OK"     , , " "            			 , " " 					    	 } ,;
				{ "TRB_CODSEG" , , Acm060TitX3("JHC_CODSEG") , PesqPict("JHC", "JHC_CODSEG"	)} ,;
				{ "TRB_DESSEG" , , Acm060TitX3("JHC_DESSEG") , PesqPict("JHC", "JHC_DESSEG"	)} }

//Posicionando no início do arquivo
TRB->( dbGoTop() )

DEFINE MSDIALOG oDlg TITLE STR0004 FROM 00,00 TO 350,700 PIXEL STYLE DS_MODALFRAME //Seleção de Segmentos

//Não permite que a tela seja fechada ao pressionar <ENTER>
oDlg:lEscClose := .F.  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com os segmentos a serem selecionados                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMark := MsSelect():New("TRB","TRB_OK",,aCampoMKB,,cMarca,{ 0, 0, 0, 0 },,,)

oMark:oBrowse:Refresh()
oMark:bAval               := { || Acm060Marc(cMarca,oMark) }
oMark:oBrowse:lHasMark    := .T.
oMark:oBrowse:lCanAllMark := .T.
oMark:oBrowse:nFreeze     := 1

b400Refresh := { || oMark:oBrowse:Refresh() }

ACTIVATE MSDIALOG oDlg CENTERED ON INIT ( EnchoiceBar ( oDlg , {|| aRet:=Acm060OK(),oDlg:End() } , {|| aRet:=Acm060Canc(),oDlg:End() } ) ,;
		  								  AlignObject(oDlg,{oMark:oBrowse},1,,{055}))
		  								  
b400Refresh := { || .T. }

RestArea(aArea)

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acm060Marc     ³Autora ³Solange Zanardi  ³Data  ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a marca no Arquivo de Trabalho do MsSelect.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAM060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acm060Marc(cMarca,oMark)
Local lMarca := Iif( TRB->TRB_OK <> cMarca , .T. , .F. )		//Verifica se o item foi marcado para selecao
Local nRecno := TRB->( Recno() )								//Registro onde esta posicionado no TRB

If TRB->( !EoF() )
	TRB->( dbGoTo(nRecno) )
	RecLock( "TRB", .F. )
		TRB->TRB_OK := Iif( lMarca, cMarca, "  " )
	TRB->( MsUnlock() )
	oMark:oBrowse:Refresh(.T.)
Endif

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acm060TitX3    ³Autora ³Solange Zanardi  ³Data  ³ 29/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica o título utilizado para o campo no SX3            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAM060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acm060TitX3(cCampo)
Local cTituCampo 	:= " "		//Armazena o titulo do campo atraves de consulta ao SX3

Default cCampo 		:= " "		//Nome do campo a ser localizado

If !Empty(cCampo)
	SX3->( dbSetOrder(2) )
	If SX3->(dbSeek(AllTrim(cCampo)))
		cTituCampo := X3Titulo()
	EndIf
EndIf		

Return(AllTrim(cTituCampo))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acm060Ok       ³Autora ³Solange Zanardi  ³Data  ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ao pressionar OK o sistema armazena os segmentos marcados  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAM060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acm060Ok()
Local lMarcou	:= .F.	//Verifica se algum segmento foi selecionado
Local aRet		:= {}	//Armazena os segmentos marcados pelo operador

TRB->( dbGoTop() )

While TRB->( !Eof() )
	If !Empty(TRB->TRB_OK)
		lMarcou := .T.
	EndIf
	TRB->( dbSkip() )
End

//Gravo os itens marcados na array para devolução dos itens marcados
TRB->( dbGoTop() )
While TRB->( !Eof() )
	aAdd( aRet , { TRB_CODSEG , TRB_DESSEG, if(Empty(TRB_OK),"2","1") } )
	TRB->( dbSkip() )
End		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando o usuário não selecionar nenhum segmento manter todos marcados e avisá-lo,             ³
//³pois qdo utilizado o controle de visibilidade não devemos permitir que nenhum seja selecionado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lMarcou .And. AllTrim(FunName()) $ "ACAM060#GELOAD"
	Aviso( STR0001, STR0005 , { STR0003 } )		//##Atenção##Quando nenhum segmento for selecionado, automaticamente serao considerados todos os que o usuario possui acesso.##Ok
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a rotina for chamada do menu miscelâneas devemos atualizar o conteudo da array estatica ³
//³que será utilizada para montar novamente os filtros do sistema com os novos segmentos      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aRet) > 0 .And. AllTrim(FunName()) == "ACAM060"
	AcAtuSeg(aRet)
EndIf

TRB->( dbGoTop() )

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acm060Canc     ³Autora ³Solange Zanardi  ³Data  ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ao pressionar Cancelar o sistema deve validar se foram     ³±±
±±³          ³ selecionados segmentos                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAM060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acm060Canc()                  	
Local lMarcou	:= .F.							//Verifica se algum segmento foi selecionado
Local aRet		:= {}							//Armazena os segmentos marcados pelo operador

TRB->( dbGoTop() )

While TRB->( !Eof() )
	If !Empty(TRB->TRB_OK)
		lMarcou := .T.
	EndIf
	TRB->( dbSkip() )
End

TRB->( dbGoTop() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando o usuário não selecionar nenhum segmento manter todos marcados e avisá-lo,             ³
//³pois qdo utilizado o controle de visibilidade não devemos permitir que nenhum seja selecionado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lMarcou .And. AllTrim(FunName()) $ "ACAM060#GELOAD"
	Aviso( STR0001, STR0005 , { STR0003 } )		//##Atenção##Quando nenhum segmento for selecionado, automaticamente serao considerados todos os que o usuario possui acesso.##Ok
EndIf

lMarcou := .T.
TRB->( dbGoTop() )
While TRB->( !Eof() )
	aAdd( aRet , { TRB_CODSEG , TRB_DESSEG, "1" } )
	TRB->( dbSkip() )
End

TRB->( dbGoTop() )

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acm060Car      ³Autora ³Solange Zanardi  ³Data  ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta funcao traz as telas com os segmentos ja marcados     ³±±
±±³          ³ de acordo com inf. gravadas na base ou com os segmentos    ³±±
±±³          ³ pré-selecionados no login                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAM060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acm060Car(cCodSeg)
Local aArea			:= GetArea()					//Area de trabalho Atual	
Local lMarca	  	:= .T.							//Campo que indica a marcação dos dados
Local cFuncao		:= AllTrim(Upper(FunName()))	//Funcao que esta chamando a rotina
Local aSegs			:= {}							//Array com os segmentos selecionados		

Default cCodSeg		:= ""

If !Empty(cCodSeg)

	Do Case
		Case cFuncao == "ACAA260" .And. Type("M->JBJ_COD") <> "U"			//Cadastro de Departamentos
			//No cadastro mostro somente os segmentos aos quais ja pertencem o grupo de documentos
			dbSelectArea("JHF")	
			dbSetOrder( 1 )
			lMarca := JHF->(dbSeek(XFilial("JHF")+cCodSeg+M->JBJ_COD))
		Case cFuncao == "ACAA010" .And. Type("M->JAK_CODIGO") <> "U"		//Cadastro de Grupos de Documentos
			//No cadastro mostro somente os segmentos aos quais ja pertencem o grupo de documentos
			dbSelectArea("JHG")	
			dbSetOrder( 1 )
			lMarca := JHG->(dbSeek(XFilial("JHG")+cCodSeg+M->JAK_CODIGO))
		Case cFuncao == "ACAA660" .And. Type("M->JCR_RG") <> "U" 			//Cadastro de Aluno Externo
			//No cadastro mostro somente os segmentos aos quais ja pertencem o aluno externo
			dbSelectArea("JHH")	
			dbSetOrder( 1 )
			lMarca := JHH->(dbSeek(XFilial("JHH")+cCodSeg+M->JCR_RG))
		Case cFuncao == "ACAA090" .And. Type("M->JAE_CODIGO") <> "U"		//Cadastro de Disciplinas
			//No cadastro mostro somente os segmentos aos quais ja pertencem a disciplina
			dbSelectArea("JHJ")	
			dbSetOrder( 1 )
			lMarca := JHJ->(dbSeek(XFilial("JHJ")+cCodSeg+M->JAE_CODIGO))
		Case cFuncao $ "GPEA010#GPEA265".And. Type("M->RA_MAT") <> "U"				//Cadastro de funcionários
			//No cadastro mostro somente os segmentos aos quais ja pertencem o funcionario
			dbSelectArea("JHI")	
			dbSetOrder( 1 )
			lMarca := JHI->(dbSeek(XFilial("JHI")+cCodSeg+M->RA_MAT))
		OtherWise
			aSegs := aClone(AcRetSeg("1"))
			//Se a tela já foi acionada e os segmentos se encontram em memoria mostro os que estão selecionados
		    If Len(aSegs) > 0
				lMarca := Ascan( aSegs, {|x|  x[1] == cCodSeg } ) > 0
		    EndIf
   		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Acionar a montagem dos filtros³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CursorWait()
			AcMonFil()  
			CursorArrow()
	EndCase

EndIf
	
RestArea(aArea)

Return(lMarca)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acm060Grv      ³Autor  ³Eduardo de Souza ³Data  ³ 03/11/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a gravação de todas as informações provenientes dos ³±±
±±³          ³ cadastros acessorios do controle de visibilidade           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAM060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acm060Grv(nOpc,aSegMentos,cDescrCamp,cConteudo)
Local aArea			:= GetArea()				//Salva area de trabalho atual do Protheus
Local nCont			:= 0 						//Contador para loop no array de segmentos selecionados
Local cTabela		:= SUBSTR(cDescrCamp,1,3) 	//Tabela de amarracao
Local cCpoFilial	:= cTabela + "_FILIAL" 		//Campo fixo
Local cCpoCodSeg	:= cTabela + "_CODSEG" 		//Campo fixo
Local lIncl			:= If(nOpc==3,.T.,.F.) 		//Verifica qual o tipo de operacao (inclusao=3;alteracao=4)

(cTabela)->(dbSetOrder(1))
If nOpc <> 5 //Inclusao ou Alteracao
	For nCont = 1 to Len(aSegmentos)
		//Se a posicao [3] do array for "1", significa que o segmento foi selecionado,
		//bastando verificar se o mesmo ja se encontra cadastrado na tabela
		if aSegmentos[nCont][3]=="1" //Significa que o item foi selecionado
			if (cTabela)->(!dbSeek(xFilial(cTabela) + aSegmentos[nCont][1] + cConteudo))
				RecLock(cTabela,.T.) //Adiciona o novo registro
				&(cTabela + '->' + cCpoFilial) := xFilial(cTabela)
				&(cTabela + '->' + cCpoCodSeg) := aSegmentos[nCont][1]//Codigo do Segmento
				&(cTabela + '->' + cDescrCamp) := cConteudo //Codigo de ligacao (departamento, funcionario, grupo de documentos, etc)
				(cTabela)->(MsUnlock())
			endif
		else //item desmarcado - realiza a pesquisa e caso o encontre, deleta-o
			if (cTabela)->(dbSeek(xFilial(cTabela) + aSegmentos[nCont][1] + cConteudo))	//localizou
				RecLock(cTabela,.F.) //Como o segmento existe e foi desmarcado, apaga-o do bd.
				dbDelete()
				(cTabela)->(MsUnlock())
			endif
		endif
	Next
Endif

RestArea(aArea)

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACm060ExclºAutor  ³Eduardo de Souza    º Data ³  04/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a exclusao de itens relacionados a tabela de       º±±
±±º          ³ segmentos                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACM060Excl(cTabela,cConteudo)
Local aArea			:= GetArea()				//Salva area de trabalho atual do Protheus
Local aSegmentos	:= ACM060Gera(,,"1") 		//Recebe os itens da tabela 
Local nCont			:=0                         //Contador de laco

For nCont=1 to Len(aSegmentos)
	if (cTabela)->(dbSeek(xFilial(cTabela) + aSegmentos[nCont][1] + cConteudo))	//localizou
		RecLock(cTabela,.F.) //Como o segmento existe e foi desmarcado, apaga-o do bd.
		dbDelete()
		(cTabela)->(MsUnlock())
	endif
Next

RestArea(aArea)

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACM060GPE ºAutor  ³Microsiga           º Data ³  10/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Esta rotina foi desenvolvida para utilizacao de segmentos   º±±
±±º          ³em rotinas que nao sao proprietarias do GE, como Cadastro deº±±
±±º          ³Funcionario (GPEA010.PRX). Desta forma, a partir do         º±±
±±º          ³parametro MC_ACATIVO no fonte original, esta rotina eh      º±±
±±º          ³acionada, gravando os segmentos a determinada tabela        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function ACM060GPE( nOpc, aSegmentos, cAlias, cCampo, cChave )
Local cParVisib := GetNewPar("MV_ACVISIB", "222222")

If SubStr(cParVisib,1,1) == "1"
	//Verifica a opcao do usuario
	If nOpc==3 .OR. nOpc==4 //Inclusao ou Alteracao
		Acm060Grv( nOpc, aSegmentos, cCampo, cChave ) //Grava os segmentos selecionados
	Else //Exclusao
		Acm060Excl( cAlias, cChave )
	Endif
Endif

Return