#INCLUDE "RWMAKE.CH"                                            
#INCLUDE "TOPCONN.CH"                                                                                    
#Include "PROTHEUS.CH"                                               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Rdmake    ³          |Autor  ³M&S Consultoria        ³Data  ³01/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao |Tela  - OPERACIONAL  Vale            						  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso                                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           Atualiza‡oes sofridas desde a constru‡ao inicial            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³Data      ³Motivo da Altera‡ao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			   ³          ³ 											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
01/06/2011 EDUARDO NAKAMATU / BIALE
- COLOCADO TRATAMENTO DE VARIAVEIS DE INDETIFICACAO SOBRE OPERACOES DE INCLUIR/ALTERAR/EXCLUIR/ESTORNO
- TRATAMENTO NA ALTERACAO DE VALE COM APROVACAO, NAO PODE FAZER A OPERACAO, SERA OBRIGADO FAZER O ESTORNO
- GERACAO DE TRATAMENTO DE CAMPOS NO MOMENTO DA ALTERACAO, DIRETO NO SX3, NAO PODE ALTERAR LZ1_DEPDT, ZL1_MOTORI, ZL1_NRBV
13/06/2011 CICERO CRUZ / BIALE
- INSERIDO TUDOOK NA ROTINA, DE  FORMA QUE A ROTINA VALIDE SE O USUÁRIO ESTA COLOCANDO O VALE CONDINZENTE COM A BV
/*/                                                                                                      

User Function LOCT001()                                                       

Local aAreaZA1:=GetArea()                          // aAreaSZ5:=GetArea()  //
Local aCores := {   {'ZL1_APROVA == .F.  .AND. (EMPTY(ZL1_NRBV) .OR. LEN(ALLTRIM(ZL1_NRBV))==0 ) ',	'BR_AMARELO'},;		//Sem aprovacao sem BV
					{'ZL1_APROVA == .F.  .AND. !EMPTY(ZL1_NRBV)',	'BR_VERDE'	},;		//Sem aprovacao com BV
					{'ZL1_APROVA == .T.  .AND. (EMPTY(ZL1_NRBV) .OR. LEN(ALLTRIM(ZL1_NRBV))==0 ) ',	'BR_VERMELHO'},;	//Aprovado sem BV
					{'ZL1_APROVA == .T.  .AND. !EMPTY(ZL1_NRBV)',	'BR_AZUL'	}}  	//Aprovado com BV 
					 	
Private cCadastro := "Adiantamento Viagem"
Private aRotina := {	{"Pesquisar"	, "AxPesqui",0,1} ,;       
						{"Visualizar"	, "AxVisual",0,2} ,;
		             	{"Incluir"		, "U_AxIncZL1",0,3} ,;
		             	{"Alterar"		, "U_AxaltZL1",0,4} ,;                                    
		             	{"Excluir"		, "u_DELZL1(Recno())",0,5} ,;
		             	{"Estornar"		, "u_LOCF113()",0,5} ,;
					    {"Imp.Recibo"	, "u_Loci010('Y')" ,0,6 },; 
					 	{"Protocolo "	, "u_LOCI041a()",0,8},;  
					 	{"Legenda"		, "u_ProspLeg()",0,9}}
                                                
//-----------------------------------------------------------------------
// variaveis de controle nas rotinas de operacao
// Eduardo Nakamatu / Biale
//-----------------------------------------------------------------------

Private lInclui  := .F.
Private lAltera  := .F.
Private lEsclui  := .F.
Private lEstorna := .F.

Public _cUser	:= RetCodUsr(Subs(cUsuario,7,15))  //Retorna o código do usuário

// EDUARDO NAKAMATU / BIALE
TRATASX3()


Set Key VK_F4  to u_Loci010(ZL1->ZL1_NRVALE)
  
dbSelectArea("ZL1")
dbSetOrder(1)					 	
mBrowse(6,1,22,75,"ZL1",,,,,, aCores)                                  
Set Key VK_F4  to
RestArea(aAreaZA1)                

Return Nil
    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ManutZL1  º Autor ³ M&S Consultoria    º Data ³  01/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de Manutencao de Cadastro de Servicos               º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso                                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AxIncZL1()      
Local nItem		:= SPACE(04)
Local lRet     := .t.
//Local _cUser	:= RetCodUsr(Subs(cUsuario,7,15))  //Retorna o código do usuário
Private cMotor 
Public _cTipAd	:= ""
                      
// tratamento da operacao Eduardo/Biale
lInclui := .T.


//Valida os acessos do usuário
cMotor := ZL1->ZL1_MOTORI
If SZ5->(dbSeek(xFilial("SZ5") + _cUser + "LOCT002",.T.))	//Procura o código de usuário na tabela de usuários analizadores de promoções (SZ5)
	_cTipAd += AllTrim(SZ5->Z5_CC)							//Adiciono todos os tipos que o usuário pode aprovar
	
	If U_VldVlsPend()	
		AxInclui("ZL1", , , , , ,"U_LC001TUDOK()")
	Else
		MsgInfo("Existe Valor Pendente do Ultimo B.V para este Motorista!", "Valor Pendente")
		lRet := .f.
	EndIf
Else
	MsgAlert("Usuario Não Autorizado a Lançar Adiantamentos de Viagem.","Atenção!")
	lret := .f.
EndIf

lInclui := .F.

Return lret        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LC001TUDOK ºAutor  ³ M$S Consultoria    º Data ³  01/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a Inclusão/Alteração do Vale                          º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION LC001TUDOK()
LOCAL _lRet := .F.

ZL2->(DBSETORDER(1))
ZL2->(DBSEEK(xFilial("ZL2") + M->ZL1_NRBV))

If !ZL2->(EOF()) .AND. AllTrim(M->ZL1_TIPAD) <> AllTrim(ZL2->ZL2_DEPTO)
	MsgAlert("Não será  possivel efetuar a Inclusão / Alteração dos registros, verifique se o Caixa esta correto em relação a BV!"	)
	_lRet := .F.
Else
	_lRet := .T.
EndIf

RETURN _lRet

//----------------------------------------------------------------------------------
//----------------------------------------------------------------------------------
// processo de alteracfao
//----------------------------------------------------------------------------------
User Function AxAltZL1
Local lRet := .t.
Local nItem := SPACE(04)
Local lJatem:=.f. 
Public _cTipAd	:= ""


lAltera := .T.

dbselectArea("ZL1")

//Valida os acessos do usuário
If SZ5->(dbSeek(xFilial("SZ5") + _cUser + "LOCT002",.T.))	//Procura o código de usuário na tabela de usuários analizadores de promoções (SZ5)
	_cTipAd += AllTrim(SZ5->Z5_CC)							//Adiciono todos os tipos que o usuário pode aprovar

    IF !ZL1->ZL1_APROVA .OR. EMPTY(ZL1->ZL1_USUPRO) .OR. EMPTY(ZL1->ZL1_DTAPRO) 
	     AxAltera("ZL1",ZL1->(Recno()),4, , , ,"U_LC001TUDOK()")
    ELSE
        Msgalert("Este vale esta aprovado e o processo de alteração foi cancelado, favor realizar estorno da operação!")
        lret := .f.
    
    ENDIF
Else    

	MsgAlert("Usuario Não Autorizado a Alterar Adiantamentos de Viagem.","Atenção!")
	lRet :=  .F.
EndIf 


lAltera := .f.

Return lRet  



//----------------------------------------------------------------------------------
User Function DelZL1(nReg)                            
//Local _cUser	:= RetCodUsr(Subs(cUsuario,7,15))  //Retorna o código do usuário

If SZ5->(dbSeek(xFilial("SZ5") + _cUser + "LOCT002",.T.))	//Procura o código de usuário na tabela de usuários analizadores de promoções (SZ5)

	If ZL1->ZL1_APROVA == .T. .and. !Empty(ZL1->ZL1_NRBV)
		Msgbox("Exclusão não permitida. Adiantamento já foi aprovado!","Exclusão","INFO")
	Else           
		If MsgYesNo("Confirma exclusão do vale de n° " + ZL1->ZL1_NRVALE + "-" + AllTrim(ZL1->ZL1_NOMMOT) + " ?")
	        dbSelectArea("ZL1")    
			_cNRBV	:= ZL1->ZL1_NRBV
			_cNRVALE:= ZL1->ZL1_NRVALE
			AxDeleta("ZL1",ZL1->(Recno()),5,,,,,)
	    EndIf    
	EndIf	
Else
	MsgAlert("Usuario Não Autorizado a Excluir Adiantamentos de Viagem.","Atenção!")
	Return .F.
EndIf

return     

//-----------------------------------------------------------------------------        
Static Function fCols(cAlias,cShow)

Local nPos,nPosDesc,nPosComp
Local nOrdSx3:= SX3->(DbSetOrder(1))
aCols:={}
nUsado:=0
SX3->(dbSeek( cAlias ))
AADD(aCols,Array(Len(aHeader)+1))
		
		Do While SX3->(!EOF()) .And. SX3->X3_ARQUIVO == cAlias
			IF X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .And. Alltrim(SX3->X3_CAMPO) $ cShow
				nUsado++            
				if alltrim(SX3->X3_CAMPO) == "ZL1_NOMMOT"
					aCOLS[Len(aCols)][nUsado] := ""
				else	
					aCOLS[Len(aCols)][nUsado] := CriaVar(SX3->X3_CAMPO)
				endif	
			Endif
			SX3->(dbSkip())
		EndDo
		aCOLS[Len(aCols)][nUsado+1] := .F.
		(cAlias)->(dbSkip())
	
SX3->(DbSetOrder(nOrdSx3))
Return

//--------------------------------------------------------------------------------
Static Function fHeader(cAlias,cShow)

Local nOrdSx3:= SX3->(DbSetOrder(1))

nUsado:=0
aHeader:={}

SX3->(dbseek(cAlias))

Do While SX3->(!EOF()) .And.;
         SX3->X3_ARQUIVO == cAlias

	IF X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .And. Alltrim(SX3->X3_CAMPO) $ cShow
		nUsado++
		AADD(aHeader,{ 	TRIM(x3Titulo()), ;
		SX3->X3_CAMPO, ;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO, ;
		SX3->X3_DECIMAL, ;
		SX3->X3_VALID,;
		SX3->X3_USADO, ;
		SX3->X3_TIPO, ;
		SX3->X3_F3,;
		SX3->X3_CONTEXT , ;
		SX3->X3_CBOX, ;
		SX3->X3_RELACAO, ;
		SX3->X3_WHEN,;
		SX3->X3_VISUAL,;
		SX3->X3_VLDUSER,;
		SX3->X3_PICTVAR,;
		SX3->X3_OBRIGAT } )
	Endif

	SX3->(dbSkip())

EndDo
SX3->(DbSetOrder(nOrdSx3))
Return

//-----------------------------------------------------------------------------
//USER FUNCTION LINOK()
//Local lRet := .T.          
//Local nPosMOTORI := GdFieldPos("ZL1_MOTORI")
//Local nPosVALOR	 := GdFieldPos("ZL1_VALOR")

//do case
//	case empty(aCols[n,nPosMOTORI])
//		Alert("Codigo Motorista em branco!")
//		lRet:=.F.
		
//	case aCols[n,nPosVALOR] == 0
//		Alert("Valor de adiantamento zerado!")
//		lRet:=.F.
//end

//RETURN lRet                                                                    

//-----------------------------------------------------------------------------
User Function ProspLeg()

Local aCores2	:= {}
                                                            
aCores2 := {	{'BR_AMARELO'	, "Nao Aprovado sem B.V"},; 
				{'BR_VERDE'		, "Nao Aprovado com B.V"},; 
				{'BR_VERMELHO'	, "Aprovado sem B.V"},;
				{'BR_AZUL'		, "Aprovado com B.V."}}

BrwLegenda(cCadastro,"Legenda do Browse",aCores2)

Return                                                                         
//---------------------------------------------------------------------------

User Function AchaBanco(pCod)

Local cRet:= cBco:= cAgencia:= cDigito:= cDigcon:= cContaC:= cForne:= cLoja:=  cTipcon:= cNomef:= cContaP:= ""

cForne	:=	posicione("DA4",1,xFilial("DA4")+trim(pCod),"DA4_FORNEC")
cLoja	:=	posicione("DA4",1,xFilial("DA4")+trim(pCod),"DA4_LOJA") 
cCpf    :=  posicione("DA4",1,xFilial("DA4")+trim(pCod),"DA4_XCPFFA") 
cBco	:=  posicione("DA4",1,xFilial("DA4")+trim(pCod),"DA4_BANCO")
cAgencia:=  posicione("DA4",1,xFilial("DA4")+trim(pCod),"DA4_AGENCI")
cDigito :=  posicione("DA4",1,xFilial("DA4")+trim(pCod),"DA4_XDGAG")
cContaC :=  posicione("DA4",1,xFilial("DA4")+trim(pCod),"DA4_CTDEPS")
cDigcon :=  posicione("DA4",1,xFilial("DA4")+trim(pCod),"DA4_XDGCC")
cNomef	:=  posicione("DA4",1,xFilial("DA4")+trim(pCod),"DA4_XFAVOR")
cContaP	:=  posicione("DA4",1,xFilial("DA4")+trim(pCod),"DA4_XCONTP")
cTipcon	:=  posicione("DA4",1,xFilial("DA4")+trim(pCod),"DA4_XTPCON")

//cBco	:= 	posicione("SA2",1,xFilial("SA2")+cForne+cLoja,"A2_BANCO")
//cAgencia:= 	posicione("SA2",1,xFilial("SA2")+cForne+cLoja,"A2_AGENCIA") 
//cDigito := 	posicione("SA2",1,xFilial("SA2")+cForne+cLoja,"A2_DIG_BAE") //inclusao de digito 
//cContaC	:= 	posicione("SA2",1,xFilial("SA2")+cForne+cLoja,"A2_NUMCON")

//Caso seja depósito será usada a seguinte regra:
//Se o banco do motorista for 001-Banco do Brasil, o vale/TB será feita do banco do Brasil cadastrado nos parâmetros MV_BBBANCO, MV_BBAG, MV_BBCTA
//Se o banco do motorista não for 001-Banco do Brasil, o vale/TB será feito do Bradesco cadastrado nos parâmetros MV_BRBANCO, MV_BRAG, MV_BRCTA

//M->ZL1_BANCO := Iif(cBco=="001","1","2") //GATILHO DE ESCOLHA DO BANCO	

if cTipcon == '1'
	cRet:= 'Banco: '+cBco+' AG: '+cAgencia+' - '+cDigito+' C/Corrente: '+cContaC+ ' - ' +cDigcon+ ' CNPJ/CPF: '+cCpf+  ' Nome Favorecido: '+cNomef
else	
	cRet:= 'Banco: '+cBco+' AG: '+cAgencia+' - '+cDigito+' C/Poupanca: '+cContaP+ ' CNPJ/CPF: '+cCpf+  ' Nome Favorecido: '+cNomef
Endif


return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³DlgMoto   º Autor ³ M$S Consultoia     º Data ³  01/01/2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³Dialog Analitico Despesas Motorista                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Static Function DlgMoto()
Local aArea    	:= GetArea()  
Local cTitulo  	:= "Consulta Analitica Adiantamentos Motorista"
Local lOk	   	:= .F.
Local lCancel  	:= .F.
Local oDlg3  	:= Nil 
Local nTotal	:= 0  
Local nDiaria	:= 0
Local nPernoit	:= 0
Local nExtra	:= 0
Local nAbastec	:= 0
Local nOutros	:= 0
Local aItens	:= {}

DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD  

cCodMot:= oget:aCols[oGet:nAt][aScan(aHeader,{|x|Alltrim(x[2])=="ZL1_MOTORI"})]
if empty(cCodMot)
	MsgBox("Favor selecionar o motorista.","Motorista","ALERT") 
	RestArea(aArea)
	Return	
endif          

cQuery:= 	" SELECT * FROM " + RetSqlName("ZL1") +;
			" WHERE " +;
			" ZL1_FILIAL='"+ xFilial("ZL1") + "' AND " +;
			" ZL1_MOTORI = '"+ cCodMot +"' AND " +;
			" ZL1_APROVA='T' AND " +;
			" D_E_L_E_T_=' ' "+;
			" ORDER BY ZL1_EMISSA,ZL1_NRVALE "
                                         
If Select("TRB") > 0
	TRB->(dbCloseArea())	 
endif

TCQUERY cQuery NEW ALIAS "TRB"
TcSetField("TRB","ZL1_EMISSA","D",8)
			
dbSelectArea("TRB")     
TRB->(dbGotop())    

if ! TRB->(Eof())
	While ! TRB->(Eof())      
	    
  	    aadd(aItens, {TRB->ZL1_NRVALE,TRB->ZL1_VIAGEM,TRB->ZL1_EMISSA,TRB->ZL1_DIARIA,TRB->ZL1_PERNOIT,TRB->ZL1_EXTRA,TRB->ZL1_ABASTEC,TRB->ZL1_OUTROS,TRB->ZL1_VALOR})
		nDiaria	+= TRB->ZL1_DIARIA
		nPernoit+= TRB->ZL1_PERNOIT
		nExtra	+= TRB->ZL1_EXTRA
		nAbastec+= TRB->ZL1_ABASTEC
		nOutros	+= TRB->ZL1_OUTROS
		TRB->(DbSkip())
	End
else
	aadd(aItens, {"","","",0,0,0,0,0,0})
endif	

TRB->(DbCLoseArea())

nTotal:= nDiaria + nPernoit + nExtra + nAbastec + nOutros
Define MsDialog oDlg3 Title cTitulo From 000,000 To 500,758 Of oDlg3 Pixel
@ 005,005 Say "Motorista "+cCodMot + " - " + posicione("DA4",1,xFilial("DA4")+alltrim(cCodMot),"DA4_NOME")  of oDlg3 Pixel FONT oFont
	
@ 015,005 ListBox oLbxItens Var cVarItens Fields Header "Nr. Vale","Viagem","Data","Diaria","Pernoite","Extra","Abastecimento","Outros","Total" ;
ColSizes 30,30,30,30,30,30,30,30,30 Size 360,170 Of oDlg3 Pixel
	                                                                   
oLbxItens:SetArray(aItens)
oLbxItens:bLine := { || { 	aItens[oLbxItens:nAt,01],;
							aItens[oLbxItens:nAt,02],;
							Transform(aItens[oLbxItens:nAt,03],"@D 99/99/99"),;
							Transform(aItens[oLbxItens:nAt,04],"@E 99,999,999.99"),;
							Transform(aItens[oLbxItens:nAt,05],"@E 99,999,999.99"),;
							Transform(aItens[oLbxItens:nAt,06],"@E 99,999,999.99"),;
							Transform(aItens[oLbxItens:nAt,07],"@E 99,999,999.99"),;
							Transform(aItens[oLbxItens:nAt,08],"@E 99,999,999.99"),;
							Transform(aItens[oLbxItens:nAt,09],"@E 99,999,999.99") } } 
						
					
oLbxItens:Refresh()
oDlg3:Refresh()

//Total dos Produtos
@ 193,005 Say OemtoAnsi("Total Diaria") Of oDlg3 Pixel FONT oFont
@ 190,055 Get nDiaria picture "@E 99,999,999.99" when .F. size 60,10 Of oDlg3 Pixel FONT oFont

@ 208,005 Say OemtoAnsi("Total Pernoite") Of oDlg3 Pixel FONT oFont
@ 205,055 Get nPernoit picture "@E 99,999,999.99" when .F. size 60,10 Of oDlg3 Pixel FONT oFont

@ 193,140 Say OemtoAnsi("Total Extra") Of oDlg3 Pixel FONT oFont
@ 190,190 Get nExtra picture "@E 99,999,999.99" when .F. size 60,10 Of oDlg3 Pixel FONT oFont

@ 208,140 Say OemtoAnsi("Total Abastec.") Of oDlg3 Pixel FONT oFont
@ 205,190 Get nAbastec picture "@E 99,999,999.99" when .F. size 60,10 Of oDlg3 Pixel FONT oFont

@ 193,260 Say OemtoAnsi("Total Outros") Of oDlg3 Pixel FONT oFont
@ 190,311 Get nOutros picture "@E 99,999,999.99" when .F. size 60,10 Of oDlg3 Pixel FONT oFont
	
@ 208,260 Say OemtoAnsi("Total Motorista") Of oDlg3 Pixel FONT oFont
@ 205,311 Get nTotal picture "@E 99,999,999.99" when .F. size 60,10 Of oDlg3 Pixel FONT oFont

@ 227,345 BmpButton Type 1 Action (lCancel:=.T.,close(oDlg3))      
	
Activate MsDialog oDlg3 Centered
	
RestArea(aArea)

Return   

//Valida se o motorista informado no vale é o mesmo informado no BV
User Function Valmot(_nrbv, _moto)  
Local _lRet := .T.

ZL2->(dbsetorder(1))
If ZL2->(dbSeek(xFILIAL("ZL2") + _nrbv))
   If _moto<> ZL2->ZL2_MOTORI
      If Empty(_moto)
         MsgAlert("Favor informar o motorista!")
         _lRet := .F.         
      Else
         MsgAlert("Motorista de B.V -> "+AllTrim(ZL2->ZL2_MOTORI)+' é diferente do Motorista do Vale -> '+AllTrim(_moto))                    
         _lRet := .F.
      EndIf   
   Else                                                  
      _lRet := .T.
   EndIf 
Else
   If empty(_nrbv)
      MsgAlert("Favor informar um número de B.V!")
      _lRet := .F.      
   Else
      MsgAlert("B.V "+AllTrim(_nrbv)+" não existe na base de dados!")
      _lRet := .F.   
   EndIf   
EndIf 

Return _lRet

//Só aceita lançamento em BVs com o status aberto
User Function ValSBV(_nrbv)  
Local _lRet := .T.

ZL2->(dbsetorder(1))
ZL2->(dbSeek(xFILIAL("ZL2") + _nrbv))

If ZL2->ZL2_STATUS <> "A"
	Alert("Só é permitido lançar vales em BVs abertos, o BV " + _nrbv + ", encontra-se " +  Iif(ZL2->ZL2_STATUS=="A","Aberto",;
																							Iif(ZL2->ZL2_STATUS=="F","Fechado",;
																							Iif(ZL2->ZL2_STATUS=="C","Cancelado",;
																							Iif(ZL2->ZL2_STATUS=="P","Aprovado","Não Informado")))))
	_lRet := .F.
Else                                                  
	_lRet := .T.
EndIf 

Return _lRet


//=======================================================================================================
//-------------------------------------------------------------------------------------------------------
// TRATA SX3 PARA NAO DEIXAR ALTERAR ALGUNS CAMPOS

STATIC FUNCTION TRATASX3()

Local aArea := Getarea()
dbselectarea("SX3")
dbsetorder(2)           

IF DBSEEK("ZL1_DEPDT")
	IF EMPTY(SX3->X3_WHEN) .OR. ALLTRIM(SX3->X3_WHEN) == "M->ZL1_APROVA == .F." .OR. ALLTRIM(SX3->X3_WHEN) == 'IIF(ALLTRIM(FUNNAME())=="LOCT001",!lAltera,.T.)'    
         RECLOCK("SX3",.F.)
         SX3->X3_WHEN := 'IIF(ALLTRIM(FUNNAME())=="LOCT001",!M->ZL1_APROVA,.T.)' 
         MSUNLOCK()
         COMMIT
    ENDIF
ENDIF
IF DBSEEK("ZL1_MOTORI")
	IF EMPTY(SX3->X3_WHEN) .OR. ALLTRIM(SX3->X3_WHEN) == "M->ZL1_APROVA == .F."     
         RECLOCK("SX3",.F.)
         SX3->X3_WHEN := 'IIF(ALLTRIM(FUNNAME())=="LOCT001",!lAltera,.T.)' 
         MSUNLOCK()
         COMMIT
    ENDIF
ENDIF
IF DBSEEK("ZL1_NRBV")
	IF EMPTY(SX3->X3_WHEN) .OR. ALLTRIM(SX3->X3_WHEN) == "M->ZL1_APROVA == .F."     
         RECLOCK("SX3",.F.)
         SX3->X3_WHEN := 'IIF(ALLTRIM(FUNNAME())=="LOCT001",!lAltera,.T.)' 
         MSUNLOCK()
         COMMIT
    ENDIF
ENDIF

restarea(aArea)

RETURN 



