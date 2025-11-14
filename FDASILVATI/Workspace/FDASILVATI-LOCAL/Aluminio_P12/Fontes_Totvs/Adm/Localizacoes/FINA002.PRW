#INCLUDE "FINA002.CH"
#INCLUDE "PROTHEUS.CH"
                                     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ     
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINA002   ºAutor  ³Jair Ribeiro        º Data ³  03/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Manutencao cadastro de analistas financeiros				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINA002()    

Local aUser		:= {}	
Local aCodUser	:= {}
Local aAllUser	:= {}
Local cCodUser	:= ""
Local cUser		:= ""
Local nUser		:= 0
Local aArea		:= GetArea()

Local oSay		:= Nil 
Local oDlg		:= Nil
Local oList		:= Nil
Local oGroup	:= Nil
Local oButton1	:= Nil
Local oButton2	:= Nil
Local oButton3	:= Nil
Local oButton4	:= Nil
Local oButton5	:= Nil
Local oButton6	:= Nil

Private cCadastro  		:= STR0001	//"Cadastro de Analistas Financeiros"
Private bListRefresh	:= { || F002LRfr( @oList, @aUser, aAllUser, @aCodUser ) }
Private aRotina    		:= MenuDef()                                             
FIN02jSXB()

If !AliasInDic("FRO") .or. !AliasInDic("FRQ") 
	Help( " ", 1, "FIN002" )	//"Tabelas FRO e FRQ não encontradas. Atualize o sistema!"
	Return
Else
	DbSelectArea("FRO")
	DbSelectArea("FRQ")
EndIf

FRO->(DbSetOrder(1))    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Monta os Arrays estaticos contendo todos os usuarios do sistema.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa( { || F002AllUsr( @aAllUser ) }, , STR0004 )	//"Carregando Usuários..." 

Eval(bListRefresh)

oDlg := MSDialog():New(0,0,217,417,cCadastro,,,,,,,,oMainWnd,.T.)	
	oSay 	 := TSay():New(01,05,{|| STR0005 },oDlg,,,,,,.T.)	//"Usuário"
	oList 	 := TListBox():New( 10,  05, { |u| If( PCount() > 0, cUser := u, cUser ) }, aUser, 150, 85, { || nUser := oList:nAT }, oDlg, , , , .T., , { || If( !Empty(cUser), F002Processa( aCodUser[nUser], 2 ), Nil ) } )
	oButton1 := TButton():New ( 10, 160, STR0006,       oDlg, { || ( UserPesqui( , @oList:nAT, @aUser, @oList, STR0005, oDlg ) ), ( Eval(bListRefresh) ) }			, 44, 11, , , , .T. )	//"Localizar"
	oButton2 := TButton():New ( 25, 160, "&" + STR0007, oDlg, { || If( F002GetUser(aAllUser,@cCodUser,aCodUser),F002Processa(cCodUser,3), Nil), (Eval(bListRefresh))}	, 44, 11, , , , .T. )	//"Incluir"
	oButton3 := TButton():New ( 40, 160, "&" + STR0008, oDlg, { || If( nUser > 0, F002Processa( aCodUser[nUser], 2), Nil), ( Eval(bListRefresh) ) }				, 44, 11, , , , .T. )	//"Visualizar"
	oButton4 := TButton():New ( 55, 160, "&" + STR0009, oDlg, { || If( nUser > 0, F002Processa( aCodUser[nUser], 4), Nil), ( Eval(bListRefresh) ) }				, 44, 11, , , , .T. )	//"Alterar"
	oButton5 := TButton():New ( 70, 160, "&" + STR0010, oDlg, { || If( nUser > 0, F002Processa( aCodUser[nUser], 5), Nil), ( Eval(bListRefresh) ) }				, 44, 11, , , , .T. )	//"Excluir"
	oButton6 := TButton():New ( 85, 160, STR0011, oDlg, { ||oDlg:End()}  																   						, 44, 11, , , , .T. )	//"Sai&r"
oDlg:Activate(,,,.T.,,,)

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F002AllUsr ³ Autor ³ Edson Maricate       ³ Data ³ 30.09.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o array contendo tosod usuarios do sistema            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FINf002                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F002AllUsr( aAllUser ) 

ProcRegua(3)
IncProc()
IncProc()
aAllUser := AllUsers()
IncProc()

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³admin	  ³ Autor ³ Edson Maricate      ³ Data ³ 30.09.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa o refresh na lista de compradores.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FINf002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F002LRfr( oList, aUser, aAllUser, aCodUser )	

Local aArea		:= GetArea()
Local aAreaFRO	:= FRO->(GetArea())
Local nI       	:= 0
Local nPos     	:= 0

aUser		:= {}
aCodUser	:= {}

For	nI	:= 1 to Len(aAllUser)
	FRO->(DbSetOrder(3))	//FRO_FILIAL+FRO_USER
	If FRO->( DbSeek( xFilial("FRO") + aAllUser[nI][1][1] ) )
		aAdd( aUser, aAllUser[nI][1][4] )
		aAdd( aCodUser, aAllUser[nI][1][1] )
	EndIf
Next

If oList != Nil     
	nPos := oList:NAT
	oList:SetItems(aUser) 
	If Len(oList:aITems) >= nPos
		oList:NAT := nPos 
	EndIf
EndIf

RestArea(aAreaFRO)
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F002GetUser³ Autor ³ Edson Maricate       ³ Data ³ 30.09.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria uma tela com os Usuarios disponiveis.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FINf002                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F002GetUser( aAllUser, cUser, aCodUser )

Local cTitle	:= STR0012	//"Usuários do Sistema" 
Local cPesq		:= Space(50)
Local aList		:= {}
Local aGroup	:= {}
Local aCodigo	:= {}
Local lRet		:= .F.

Local nOpc		:= 0
Local cList		:= 0
Local nList		:= 0
Local nPos		:= 0
Local oDlg		:= Nil 
Local oBold		:= Nil
Local oList		:= Nil
Local oTGet		:= Nil
Local oBmp 		:= Nil
Local oSay1		:= Nil
Local oSay2		:= Nil
Local oButton1	:= Nil
Local oButton2	:= Nil
Local oButton3	:= Nil

                      
aEval( aAllUser, { |x| If( aScan( aCodUser, x[1][1]) == 0, ( aAdd( aList, x[1][2] ), aAdd( aCodigo, { x[1][2], x[1][1] } ) ), Nil ) } )
aSort( aList )
oBold := TFont():New( "Arial", , -12, , .T. )

oDlg := MSDialog():New( 114, 180, 335, 600, cTitle,,,,,,,, oMainWnd, .T. )
	oBmp     := TBitMap():New( 0, 0, 90, 255, , "PROJETOAP", .F., oDlg,,,,,,,, { || .F. } )		
	oSay1 	 := TSay():New( 4, 50, { || STR0013 }, oDlg, , oBold,,,, .T.,,, 120, 9 )	//"Selecione o Usuário: "
	oList 	 := TListBox():New( 18, 50, { |u| If( PCount() > 0, cList := u, cList ) }, aList, 150, 56, { || nList := oList:nAT }, oDlg,,,,.T.,,{ || If( !Empty(cList), ( nOpc := 1, oDlg:End() ), ) } )   	
   	oButton1 := TButton():New( 80, 140, STR0006, oDlg, { || UserPesqui( , @oList:nAT, @aList, @oList, STR0005, oDlg ) }, 60, 10,,,, .T. )
   	oButton2 := TButton():New( 95, 115, "<< " + STR0014, oDlg, { || oDlg:End() }, 40, 10, , oDlg:oFont, , .T. )	//"Ca&ncelar"
	oButton3 := TButton():New( 95, 160, STR0015 + " >>", oDlg, { || If( !Empty(cList), ( nOpc := 1, oDlg:End() ), ) }, 40, 10, , oDlg:oFont, , .T. )	//"&Confirma"
oDlg:Activate(,,,.T.,,,)

If nOpc == 1            
	cUser := aCodigo[aScan( aCodigo, { |x| x[1] == aList[nList] } )][2]
	lRet  := .T.
EndIf  

Return(lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F002Processa³ Rev.  ³ Edson Maricate      ³ Data ³13.11.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa de cadastro de Compradores.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³F002Processa(cUser,aCodUser,nOpcx)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cUser  : Codigo do Usuario                                 ³±±
±±³          ³ nOpcx  : 2 - Visualizar                                    ³±±
±±³          ³          3 - Incluir                                       ³±±
±±³          ³          4 - Alterar                                       ³±±
±±³          ³          5 - Excluir                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINf002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F002Processa( cUser, nOpcx )

Local oDlg 		:= Nil
Local oMsGet	:= Nil 
Local aArea		:= GetArea()
Local lEnchBar	:= .T.

Local lGravaOk	:= .F.
Local l002Inclui:= .F.
Local l002Exclui:= .F.
Local l002Visual:= .F.
Local l002Altera:= .F.

Local lPontoEnt	:= .F. //Retorno Ponto de Entrada MF002VLD 
Local lContinua	:= .T.

Local aButtons   	:= {} 
Local aUsrButtons	:= {}
Local aDms  		:= MsAdvSize(lEnchBar)//FWGetDialogSize(oMainWnd) 
Local nSaveSX8    	:= GetSX8Len()

Private lRefresh 	:= .T.
Private Inclui 	 	:= .F.

Do Case
	Case nOpcx == 2
		l002Visual := .T.
	Case nOpcx == 3
		l002Inclui := .T.
		Inclui	:= .T.
	Case nOpcx == 4
		l002Altera := .T.
	Case nOpcx == 5   
		l002Exclui := .T.
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Em caso de exclusao verifica se analista esta cadastrado em Grupo de Analistas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If l002Exclui .And. lContinua
	FRQ->(DbSetOrder(2))
	If FRQ->(DbSeek( xFilial() + PADR( cUser, TamSx3("FRQ_USER")[1] ) ) )
		Help( " ", 1, "F002PROC" )	//"Este Analista foi utilizado em um Grupo de Analistas Financeiros e não pode ser excluído."
		lContinua := .F.
	EndIf
EndIf

If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada que possibilita a adicao de botoes na EnchoiceBar³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("MF002BUT")
		If ValType( aUsrButtons := ExecBlock( "MF002BUT", .F., .F., {nOpcx} ) ) == "A" 
			aEval( aUsrButtons, { |x| aAdd( aButtons, x) } ) 
		EndIf 			
	EndIf 
	                                                          
	FRO->(DbSetOrder(3))	//FRO_FILIAL + FRO_USER     
	
	If FRO->(DbSeek(xFilial("FRO")+PADR(cUser,TamSx3("FRO_USER")[1]))) .or. l002Inclui 	           
	
	  //	oDlg := MSDialog():New(aDms[7],aDms[2],aDms[6]/2+100,aDms[5]/2+50,cCadastro + " - " + aRotina[nOpcx][1],,,,,,,,oMainWnd,.T.)
		DEFINE MSDIALOG oDlg TITLE cCadastro + " - " + aRotina[nOpcx][1] FROM aDms[7],aDms[2] TO aDms[6]/2,aDms[5]/2+50 PIXEL OF oMainWnd                                                        
			RegToMemory("FRO",l002Inclui)
			If l002Inclui
				M->FRO_COD	:= GetSX8Num( "FRO", "FRO_COD" )
				M->FRO_USER	:= cUser
				M->FRO_NOME	:= UsrFullName(cUser)
			Else
				M->FRO_NOME	:= UsrFullName(M->FRO_USER)
			EndIf
			
			oMsGet := Msmget():New( "FRO",, nOpcx,,,,, {18,2,210,318},,,,,, oDlg, .F., .T.,,,, )   
			oMsGet:oBox:Align := CONTROL_ALIGN_ALLCLIENT
	   //	oDlg:Activate(,,,.T.,,,EnchoiceBar(oDlg,{|| lGravaOk := .T.,oDlg:End()},{|| oDlg:End()},,aButtons))
   		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| IiF(Obrigatorio(oMsGet:aGets,oMsGet:aTela),(lGravaOk := .T.,oDlg:End()),lGravaOk := .F.)},{|| oDlg:End()},,aButtons) CENTERED
	Else
		Help( " ", 1, "F002CARRE" )	//"Erro ao tentar carregar dados!"
	EndIf
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada que possibilita a validacao dos dados a serem gravados na tabela FRO			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MF002VLD")
	lPontoEnt := ExecBlock( "MF002VLD", .F., .F., { nRecFRO, nOpcx } )
	If ValType(lPontoEnt) == "L"
		lGravaOk := lPontoEnt
	EndIf
EndIf       

If !l002Visual .And. lGravaOk
	Begin Transaction
		F002Grava( cUser, l002Exclui, l002Altera )
		EvalTrigger()
        While (GetSX8Len() > nSaveSX8 )
			ConfirmSX8()
		EndDo
	End Transaction
Else
    While ( GetSX8Len() > nSaveSX8 )
       RollBackSX8()
	EndDo
EndIf

If l002Altera .Or. l002Exclui
	FRO->(MsUnlockAll())
EndIf

RestArea(aArea)  

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F002Grava³ Autor ³ Edson Maricate         ³ Data ³ 30.09.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a gravacao do Comprador                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FINf002                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F002Grava( cUser, lExclui, lAltera )

Local bCampo   	:= { |nCpo| Field(nCpo) }
Local nI  		:= 0
Local lContinua	:= .T.

If ExistBlock("MF002GRV")
	ExecBlock("MF002GRV", .F., .F., { lExclui, lAltera } )
EndIf

If !lExclui
	If lAltera 
		FRO->(DbSetOrder(3))	//FRO_FILIAL + FRO_USER
		If FRO->(DbSeek( xFilial("FRO") + PADR( cUser, TamSx3("FRO_USER")[1] ) ) )
			FRO->(RecLock("FRO",.F.))
		Else
			lContinua:= .F.
		EndIf
	Else
		FRO->(DbSetOrder(1))
		While FRO->(DbSeek( xFilial("FRO") + M->FRO_COD ) ) .Or. !MayIUseCode( "FRO" + AllTrim(xFilial("FRO")) + M->FRO_COD )
			M->FRO_COD := Soma1( M->FRO_COD, Len(FRO_COD) )
		End
		FRO->(RecLock("FRO", .T.))
	EndIf
	
	If lContinua
		For nI := 1 To FCount()
			If "FILIAL" $ Field(nI)
				FieldPut( nI, xFilial("FRO") )
			Else
				FieldPut( nI, M->&(EVAL(bCampo,nI)) )
			EndIf
		Next nI
	Else
		Help( " ", 1, "F002GRAVA" )	//"Erro ao tentar efetuar gravação!"
	EndIf
Else
	FRO->(DbSetOrder(3))
	If FRO->(DbSeek( xFilial("FRO") + PADR( cUser, TamSx3("FRO_USER")[1] ) ) )
		If FRO->( RecLock( "FRO", .F., .T. ) )
			FRO->(dbDelete())
			FRO->(MsUnlock())
		Else
			Help( " ", 1, "F002EXCL" )	//"Erro ao tentar excluir!"
		EndIf
	Else 
		Help( " ", 1, "F002EXCL" )	//"Erro ao tentar excluir!"
	EndIf
EndIf 

Return Nil                                   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GRPFRR³ Autor ³ Eduardo Lima              ³ Data ³ 18.06.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua consulta de grupo de aprovadores                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Genérico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GRPFRR()
Local aArea	:= GetArea()
Local cRet 	:= ""
Local cCod 	:= ""     
Local cCItem:= ""     
Local aMont	:= {}
Local nPosItem
Local nPosCod
Local cQuery:= ""             

DbSelectArea("FRR") 

#IFDEF TOP     	            
        
	//Carrega informacoes para VISUALIZACAO dos tributos 
	cQuery := " SELECT "
	cQuery += " FRR_COD,"                
	cQuery += " MIN(FRR_ITEM) AS FRR_ITEM"
	cQuery += " FROM " + RetSqlName("FRR")
	cQuery += " WHERE FRR_FILIAL = '" + xFilial("FRR") + "'"
	cQuery += " AND  D_E_L_E_T_ = ' '"
	cQuery += " GROUP BY"
	cQuery += " FRR_COD"
	cQuery += " ORDER BY"
	cQuery += " FRR_COD"
	cQuery := ChangeQuery(cQuery)

	cAliasTmp := "FRRTMP"
	dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), cAliasTmp, .T., .T.)
                                                                      
	dbSelectArea(cAliasTmp)    
	(cAliasTmp)->(dbGoTop()) 
	While (cAliasTmp)->(!Eof())                   
		nPosItem :=	aScan(aMont, {|x| Alltrim(x[1]) == (cAliasTmp)->FRR_ITEM})
		If nPosItem = 0                                                 
			aAdd(aMont,{(cAliasTmp)->FRR_ITEM,(cAliasTmp)->FRR_COD})
		Else
			aAdd(aMont[nPosItem],(cAliasTmp)->FRR_COD)
		Endif 	     	
		(cAliasTmp)->(!DbSkip())					
	End	                                                                                               
	(cAliasTmp)->(DbCloseArea())
#ELSE                  
	FRR->(DbSetOrder(1))    
	FRR->(dbGoTop())
	While !FRR->( EOF() )
		If FRR_COD != cCod
			nPosItem :=	aScan(aMont, {|x| Alltrim(x[1]) == FRR->FRR_ITEM})
			If nPosItem = 0                                                 
				aAdd(aMont,{FRR->FRR_ITEM,FRR->FRR_COD})
			Else
				aAdd(aMont[nPosItem],FRR->FRR_COD)
			Endif 
			cCod  := FRR->FRR_COD
		Endif                                                                                             
		FRR->( dbSkip() )
	End             
#ENDIF              
nPosItem:=1
While nPosItem <= len(aMont)
	nPosCod:=2
	cRet:=cRet + ".OR.(FRR->FRR_COD $ '"
	While nPosCod <= len(aMont[nPosItem])
		cRet:=cRet+ aMont[nPosItem][nPosCod] +"|"
		nPosCod++
	End 
	cRet:=SUBSTRING(cRet,0,Len(AllTrim(cRet))-1) +"'"
	cRet:=cRet+" .AND. FRR->FRR_ITEM == '" + aMont[nPosItem][1] +"')
	nPosItem++
End             
If Len(AllTrim(cRet)) >2
	cRet:= AllTrim(SUBSTRING(cRet,5,Len(AllTrim(cRet))))
Endif                                                          


RestArea(aArea)

Return cRet
              


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIN02jSXB  ºAutor  ³Eduardo Ferreira  Limaº Data ³  18/06/14º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o dicionario SXB (consulta padrao), utilizando a     º±±
±±º          ³consulta GRPFRR().                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA002()                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FIN02jSXB()

SXB->(dbSetOrder(1))
If !SXB->(MsSeek("FRR   601"))
	RecLock("SXB",.T.)            
	SXB->XB_ALIAS := "FRR"
	SXB->XB_TIPO  	:= "6"
	SXB->XB_SEQ  	:= "01"
	SXB->XB_CONTEM := "#GRPFRR()"	
	MsUnlock()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef	ºAutor  ³Jair Ribeiro        º Data ³  03/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Menu                                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()

Local aRotina := { { STR0006, "AxPesqui"  , 0, 1 },;	//"Localizar"
    	           { STR0008, "AxVisual"  , 0, 2 },;	//"Visualizar"
        	       { STR0007, "AxInclui"  , 0, 3 },;	//"Incluir"
            	   { STR0009, "AxAltera"  , 0, 4 },;	//"Alterar"
                   { STR0010, "f002Deleta", 0, 5, 3 } }	//"Excluir"
                   
Return aRotina