#include "tdrogpls.ch"
#include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSTMatr	ºAutor  ³Luciano Aparecido   º Data ³  19/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se ha algum registro com a matricula informada.	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Matrícula Beneficiário                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada   ³TPLDROPE                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integração PLS x Template Drogaria                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PLSTMatr(cMatric)
Local aRetFun   := {}
Local lOK       := .F.
Local lOpc      := .F.
Local aDadUsr   := {}
Local dData     := ""
Local aRetCli	:= {}
Local cCodCli   := ""
Local cLoja     := ""
Local lRet 		:= .F.
Local cCodPro   := "" 
Local nProd     := 0
Local nI        := 0 
Local nFor      := 0
Local aProd     := {}
Local lForcou   :=.F.
Local lForcar   :=.F.
Local aCritica  := {}
Default cMatric	:= ""

dData   := dDataBase
aRetFun := PLSA090USR(cMatric,dData,NIL,NIL,.F.,.T.,.F.) //PLSDADUSR(cMatric,"1",.T.,dData)
lOK     := aRetFun[1]

If lOK
	aDadUsr := PLSGETUSR()
	cMatric := aDadUsr[2]    
Else
	aCritica := aClone(aRetFun[2]) 
	//Matricula Invalida , Dig Verif. Invalido nao deixar forçar.
  	If aScan( aCritica, {|x| x[1] $ "508,530" } ) > 0 
 		lForcar:=.F.
 	Else
 		If Len(aRetFun) >= 2 
		   BCT->(DbSetOrder(1))
		   For nFor := 1 To Len(aRetFun[2])
		       If ! Empty(aRetFun[2][nFor][1]) 
		          If BCT->(DbSeek(xFilial("BCT")+PlsIntPad()+aRetFun[2][nFor][1])) .AND. BCT->BCT_PERFOR == "1"
		             lForcar := .T.    
		          Else
		             lForcar := .F.
		             Exit
		          Endif     
		       Endif
		   Next nFor
		Endif
 	Endif
	lForcou := PLSMOVCRI("2",{},aCritica,lForcar)      
    If lForcou
    	aDadUsr := PLSGETUSR()
		cMatric := aDadUsr[2]
	Else
		Return({lRet,cCodCli,cLoja,cMatric})
	Endif
Endif

// Verifica se Tem o Opcional Habilitado para Drogaria
lOpc	:=T_PLSTOpUS(cMatric)[1]    

// Verifica se está Bloqueado nos Niveis Usuario e Produto
If lOpc
	aProd:=T_PLSTOpUS(cMatric)[2]
	nProd:=Len(aProd)
	For nI:=1 To nProd
		If !Empty(aProd[nI,3]) 
			If aProd[nI,3] == "O"
				Aviso(STR0001,STR0002,{'Ok'})	 //'Negado'###'O Opcional do Cliente está Bloqueado no Cadastro Familia/Usuário do Plano de Saúde!'
				Return({lRet,cCodCli,cLoja,cMatric})
			ElseIf aProd[nI,3] == "P"
				Aviso(STR0001,STR0003,{'Ok'})	 //'Negado'###'O Opcional do Cliente está Bloqueado no Cadastro de Produto do Plano de Saúde!'
				Return({lRet,cCodCli,cLoja,cMatric})
			Endif
		Endif
	Next nI
Else
	Aviso(STR0001,STR0004,{'Ok'}) //'Negado'###'O Cliente não possui Produto Opcional cadastrado com opção para Compra na Drogaria!'
	Return({lRet,cCodCli,cLoja,cMatric})
Endif	

//Traz o Cliente
aRetCli := PLSAVERNIV(subs(cMatric,1,4),Subs(cMatric,5,4),Subs(cMatric,9,6),aDadUsr[8],;
					   BA3->BA3_CONEMP,BA3->BA3_VERCON,BA3->BA3_SUBCON,BA3->BA3_VERSUB,;
					   nil,Subs(cMatric,15,2),)

If Len(aRetCli) > 0
	cCodCli := aRetCli[1,1]
	cLoja   := aRetCli[1,2]
	
	If BA3->BA3_TIPOUS == "2" 
	   	
	   	cCodPro:=Posicione("BT6",1,xFilial("BT6")+BA1->(BA1_CODINT+BA1_CODEMP)+BA3->(BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB),"BT6->BT6_CODPRO+BT6->BT6_VERSAO")
		
		BHS->(DbSetOrder(1))
		If !BHS->(DbSeek(xFilial("BHS")+BA1->(BA1_CODINT+BA1_CODEMP)+BA3->(BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)+cCodPro))
			cCodCli := SuperGetMv("MV_CLIPAD",.F.,"999999") 
			cLoja   := SuperGetMv("MV_LOJAPAD",.F.,"01")
		Endif
		
	Endif
    //Posiciona no Cliente
	DbselectArea("SA1")
	SA1->(DbSetOrder(1))
	lRet  := SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja))
	// Verifica se o Cliente está Bloqueado ou se irá pegar o Cliente Padrão.
	If lRet 
		If SA1->(FieldPos("A1_MSBLQL"))> 0 .And. SA1->A1_MSBLQL == "1"
			Aviso(STR0005,STR0006+ cCodCli+ STR0007,{"Ok"}) //"Atenção"###"O Cliente "###" está bloqueado no Cadastro de Clientes 'SA1'!"
			lRet :=.F.
		Endif 
	Else
		Aviso(STR0008,STR0009+ cCodCli,{'Ok'}) //'Atenção'###'Não existe Cliente Parametrizado!, irá trazer o Cliente Padrão '
		lRet :=.T.
	Endif
Else
	Aviso(STR0008,STR0010,{'Ok'}) //'Atenção'###'Problemas na deteccao do cliente...'
	Return({lRet,cCodCli,cLoja,cMatric})
Endif

Return({lRet,cCodCli,cLoja,cMatric}) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSTOpUS	ºAutor  ³Luciano Aparecido   º Data ³  20/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe Opcional do usuário com Opção Drogaria.  º±±
±±º		     ³Traz os Opcionais com Opção Drogaria encontrado.			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³cMatric ( Matricula do Usuário )  	                      º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada	 ³TDROGPLS						                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integração PLS x Template Drogaria                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PLSTOpUS(cMatric)
Local cQuery 	:= ""
Local aArea     := GetArea()
Local lRet      := .F.
Local aProdOp   := {}
Local cBloq     := ""
Default cMatric := ""

//Verifica o Opcional na Família.
cQuery := "SELECT BF1.BF1_CODINT,BF1.BF1_CODEMP,BF1.BF1_MATRIC,BF1.BF1_CODPRO PRODUTO, "
cQuery += "BF1.BF1_DATBLO DATBLO,BF1.BF1_MOTBLO MOTBLO,BI3.BI3_STATUS STATUSBI3,BI3.BI3_DATBLO DATBLOBI3,BI3.BI3_GRUPO,BI3.BI3_DESCRI DESCRICAO, "
cQuery += "BI3.BI3_DROGAR,BE5.BE5_CODGRU,BE5.BE5_TIPO FROM "
cQuery += RetSQLName("BF1")+" BF1, " +RetSQLName("BI3")+" BI3, " +RetSQLName("BE5")+" BE5 WHERE "
cQuery += "BF1.BF1_FILIAL = '"+xFilial("BF1")+"' AND "
cQuery += "BI3.BI3_FILIAL = '"+xFilial("BI3")+"' AND "
cQuery += "BE5.BE5_FILIAL = '"+xFilial("BE5")+"' AND "
cQuery += "BF1.BF1_CODINT = BI3.BI3_CODINT AND "
cQuery += "BF1.BF1_CODPRO = BI3.BI3_CODIGO AND "
cQuery += "BI3.BI3_GRUPO = BE5.BE5_CODGRU AND "
cQuery += "BF1.BF1_CODINT = '"+Subs(cMatric,1,4)+"' AND "
cQuery += "BF1.BF1_CODEMP = '"+Subs(cMatric,5,4)+"' AND "
cQuery += "BF1.BF1_MATRIC = '"+Subs(cMatric,9,6)+"' AND "	
cQuery += "BI3.BI3_DROGAR = '1' AND " // SIM PARA DROGARIA (HABILITADO)
cQuery += "BE5.BE5_TIPO = '2' AND "	// PLANO TEM QUE SER OPCIONAL
cQuery += "BF1.D_E_L_E_T_ = ' ' AND "
cQuery += "BI3.D_E_L_E_T_ = ' ' AND "
cQuery += "BE5.D_E_L_E_T_ = ' ' "  

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QryOpc",.F.,.T.)

//Verifica se não encontrou Opcional habilitado para Drogaria na Família
If QryOpc->(EOF())
	// Fecha o Alias da consulta
	QryOpc->(dBCloseArea())
    
    // Verifica Opcional no Usuário.
    cQuery := "SELECT BF4.BF4_CODINT,BF4.BF4_CODEMP,BF4.BF4_MATRIC,BF4.BF4_CODPRO PRODUTO,BF4.BF4_TIPREG, "
	cQuery += "BF4.BF4_DATBLO DATBLO,BF4.BF4_MOTBLO MOTBLO,BI3.BI3_STATUS STATUSBI3,BI3.BI3_DATBLO DATBLOBI3,BI3.BI3_GRUPO,BI3.BI3_DESCRI DESCRICAO, "
	cQuery += "BI3.BI3_DROGAR,BE5.BE5_CODGRU,BE5.BE5_TIPO FROM "
	cQuery += RetSQLName("BF4")+" BF4, " +RetSQLName("BI3")+" BI3, " +RetSQLName("BE5")+" BE5 WHERE "
	cQuery += "BF4.BF4_FILIAL = '"+xFilial("BF4")+"' AND "
	cQuery += "BI3.BI3_FILIAL = '"+xFilial("BI3")+"' AND "
	cQuery += "BE5.BE5_FILIAL = '"+xFilial("BE5")+"' AND "
	cQuery += "BF4.BF4_CODINT = BI3.BI3_CODINT AND "
	cQuery += "BF4.BF4_CODPRO = BI3.BI3_CODIGO AND "
	cQuery += "BI3.BI3_GRUPO = BE5.BE5_CODGRU AND "
	cQuery += "BF4.BF4_CODINT = '"+Subs(cMatric,1,4)+"' AND "
	cQuery += "BF4.BF4_CODEMP = '"+Subs(cMatric,5,4)+"' AND "
	cQuery += "BF4.BF4_MATRIC = '"+Subs(cMatric,9,6)+"' AND "	
	cQuery += "BF4.BF4_TIPREG = '"+Subs(cMatric,15,2)+"' AND "	
	cQuery += "BI3.BI3_DROGAR = '1' AND " // SIM PARA DROGARIA (HABILITADO)
	cQuery += "BE5.BE5_TIPO = '2' AND "	// PLANO TEM QUE SER OPCIONAL
	cQuery += "BF4.D_E_L_E_T_ = ' ' AND "
	cQuery += "BI3.D_E_L_E_T_ = ' ' AND "
	cQuery += "BE5.D_E_L_E_T_ = ' ' "   
    
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QryOpc",.F.,.T.)
 
Endif

//Verifica se encontrou Opcional habilitado para Drogaria
While !QryOpc->(EOF())
	If !Empty(QryOpc->DATBLO)
		cBloq:="O"// Bloqueado Opcional  
	ElseIf !Empty(QryOpc->DATBLOBI3).OR. QryOpc->STATUSBI3 =="2"//Bloqueado 
		cBloq:="P"// Bloqueado Produto  
	Endif
	aAdd(aProdOp,{QryOpc->PRODUTO,QryOpc->DESCRICAO,cBloq,QryOpc->DATBLO,;
				   QryOpc->MOTBLO,QryOpc->DATBLOBI3}) 
	lRet := .T. 
	QryOpc->(dBSkip())
End	

// Fecha o Alias da consulta
QryOpc->(dBCloseArea())
// Retorna o Alias corrente
RestArea(aArea)

//Retorna na 1a.Pos. -True se encontrou Opcional, 2a.Pos - Produtos encontrados
Return {lRet,aProdOp}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSTGrOp	ºAutor  ³Luciano Aparecido   º Data ³  20/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o Grupo escolhido no Produto é Opcional. Com 	  º±±
±±º		     ³isso, Habilita o campo de escolha da Drogaria.(BI3_DROGAR). º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada	 ³WHEN do campo (BI3_DROGAR)	                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integração PLS x Template Drogaria                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PLSTGrOp()
Local lRet   	:= .F.
Local cQuery 	:= ""
Local aArea     := GetArea()

// Verifica se Habilito o campo BI3_DROGAR, para compra na Drogaria qdo Opcional
cQuery := "SELECT COUNT(BE5_CODGRU) QTDE FROM "
cQuery += RetSQLName("BE5") + " WHERE "
cQuery += "BE5_FILIAL = '"+xFilial("BE5")+"' AND "
cQuery += "BE5_CODGRU = '"+M->BI3_GRUPO+"' AND "
cQuery += "BE5_TIPO = '2' AND "	// Opcional
cQuery += "D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QryBI3",.F.,.T.)

If QryBI3->QTDE > 0
	lRet := .T.
Endif  

// Fecha o Alias da consulta
QryBI3->(dBCloseArea())

// Retorna o Alias corrente
RestArea(aArea)

Return lRet    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSTF3	ºAutor  ³Luciano Aparecido   º Data ³  26/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a Tela da procura da Matricula e chama Validação PLS  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada	 ³ FRTA010A(FrontLoja)			                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integração PLS x Template Drogaria                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PLSTF3US() 
Local cMatricula := Space(TamSX3("BA1_CODINT")[1]+TamSX3("BA1_CODEMP")[1]+TamSX3("BA1_MATRIC")[1]+;
						 TamSX3("BA1_TIPREG")[1]+TamSX3("BA1_DIGITO")[1])
Local aArea		 := GetArea() 
Local aCli 		 := {}  
Local cCodCli 	 := ""
Local cLoja   	 := ""
Private oDlg                 

//Montagem da Tela 
DEFINE MSDIALOG oDlg TITLE  STR0011 FROM 13,21 TO 20,64 OF GetWNDDefault()	 //"Consulta Matrícula Plano Saúde"
@ 06,12 SAY		STR0012	SIZE 130,10 OF oDlg PIXEL  //"Matrícula para consulta:"
@ 06,88 MSGET	cMatricula SIZE 062,10 OF oDlg PIXEL PICTURE "@!" F3 "BY2PLS" VALID !Empty(cMatricula)
DEFINE SBUTTON FROM 35,090 TYPE 1 PIXEL ACTION ( IIf(T_PLSTMatr(cMatricula)[1],(nSel:=1,oDlg:End()),NIL) ) ENABLE OF oDlg
DEFINE SBUTTON FROM 35,120 TYPE 2 PIXEL ACTION ( nSel:=2,oDlg:End() ) ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTERED

If nSel == 1 
	aCli := T_PLSTMatr(cMatricula)
	cCodCli	:=aCli[2]
	cLoja   :=aCli[3]
Endif
	
RestArea(aArea)
 
Return ({cCodCli,cLoja})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSGERCOB	ºAutor  ³Luciano Aparecido   º Data ³  26/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera a cobrança no PLS (debito no Faturamento)			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada	 ³ 								                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integração PLS x Template Drogaria                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PLSGERCOB(cMatric)
Local aArea      := GetArea() 
Local _cNivel  	 := ""
Local aCliente 	 := {}
Local nSaveSX8   := GetSX8Len()
Default cMatric  := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lanca um debito para o Usuário ... 			                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Posiciona no Usuário
DbSelectArea("BA1")
BA1->(DbSetOrder(2))
BA1->(DbSeek(xFilial("BA1")+SE1->E1_CODINT+SE1->E1_CODEMP+SE1->E1_MATRIC))

// Posiciona no Lançamento
DbSelectArea("BSP")
BSP->(DbSetOrder(1))
BSP->(DbSeek(xFilial("BSP")+SuperGetMv("MV_PLSLDR",.F.,"")))

// Posiciona no na Empresa
DbSelectArea("BG9")
BG9->(DbSetorder(01) )
BG9->(DbSeek(xFilial("BG9")+BA1->BA1_CODINT + BA1->BA1_CODEMP) )

aCliente := PLS770NIV(BA1->BA1_CODINT,BA1->BA1_CODEMP,;
						  BA1->BA1_MATRIC,If( BG9->BG9_TIPO=="1","F","J"),;
						  BA1->BA1_CONEMP,BA1->BA1_VERCON,BA1->BA1_SUBCON,;
						  BA1->BA1_VERSUB,1)

If Len(aCliente) > 0 
	_cNivel := aCliente[1][18]
Endif
		
Begin Transaction	
	BSQ->( Reclock("BSQ",.T.) )
	BSQ->BSQ_FILIAL := xFilial("BSQ")
	BSQ->BSQ_CODSEQ := GETSX8NUM("BSQ","BSQ_CODSEQ")  
	BSQ->BSQ_USUARI := ALLTRIM(cMatric)
	BSQ->BSQ_CODINT := SE1->E1_CODINT
	BSQ->BSQ_CODEMP := SE1->E1_CODEMP
	BSQ->BSQ_MATRIC := SE1->E1_MATRIC
	BSQ->BSQ_CONEMP := BA1->BA1_CONEMP
	BSQ->BSQ_VERCON := BA1->BA1_VERCON
	BSQ->BSQ_SUBCON := BA1->BA1_SUBCON
	BSQ->BSQ_VERSUB := BA1->BA1_VERSUB
	BSQ->BSQ_ANO	:= Substr(dtos(SE1->E1_VENCTO),1,4)
	BSQ->BSQ_MES	:= Substr(dtos(SE1->E1_VENCTO),5,2)
	BSQ->BSQ_CODLAN	:= BSP->BSP_CODSER
	BSQ->BSQ_TIPO	:= BSP->BSP_TIPSER 
	BSQ->BSQ_VALOR	:= SE1->E1_VALOR
	BSQ->BSQ_PREORI := SE1->E1_PREFIXO
	BSQ->BSQ_NUMORI := SE1->E1_NUM
	BSQ->BSQ_PARORI := SE1->E1_PARCELA
	BSQ->BSQ_TIPORI := SE1->E1_TIPO			
	BSQ->BSQ_SEQ	:= SE5->E5_SEQ
	BSQ->BSQ_TIPEMP := BG9->BG9_TIPO // Pessoa Fisica/Juridica			
	BSQ->BSQ_AUTOMA := '1'
	BSQ->BSQ_COBNIV := _cNivel
	BSQ->BSQ_OBS	:= STR0013 //"LANÇAMENTO GERADO ATRAVÉS DA INTEGRAÇAO SIGAPLS x TEMPLATE DROGARIA"
	BSQ->( MsUnlock() ) 
	
	While (GetSx8Len() > nSaveSX8)
		BSQ->(ConfirmSx8())
    End
    
End Transaction

RestArea(aArea)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSTBXDRO ºAutor  ³Luciano Aparecido   º Data ³  29/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa baixa de titulos da Drogaria para gerar debito no   º±±
±±º          ³PLS.											              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ O titulo deve estar posicionado...                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function PLSTBXDRO()
Local aCols1  	:= {}
Local lCtbBaixa := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis devem ser privates para chamar a rotina automatica de baixa...   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cNumTit   := SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA
PRIVATE dBaixa    := If(dDataBase < SE1->E1_EMISSAO, SE1->E1_EMISSAO, dDatabase)
PRIVATE cTipo     := SE1->E1_TIPO
PRIVATE cNsNum    := " "
PRIVATE dDataCred := SE1->E1_EMISSAO
PRIVATE nDespes   := 0
PRIVATE nDescont  := 0
PRIVATE nValRec   := SE1->E1_SALDO
PRIVATE nJuros    := 0
PRIVATE nMulta    := 0
PRIVATE nCM       := 0
PRIVATE nAcresc   := 0
PRIVATE nDescresc := 0
PRIVATE nTotAbat  := 0
PRIVATE cLoteFin  := ""
PRIVATE cMarca    := ""
PRIVATE cMotBx    := SuperGetMv("MV_PLDROBX",.F.,"PLS")// Motivo de Baixa da Drogaria para o PLS
PRIVATE cHist070  := STR0014 //"Título Baixado pagamento via SIGAPLS."
PRIVATE cBanco    := ""
PRIVATE cAgencia  := ""
PRIVATE cConta    := ""
PRIVATE nValEstrang

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³NAO RETIRAR ESSA VARIAVEL DAQUI,ELA EH USADA DENTRO DO FINA070...           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
nValEstrang := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa integridade do titulo...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If !SE1->( Deleted() ) .AND. SE1->( !Eof() )
	// Devido ao Acols do Atendimento Loja ter somente 13 posições e o finaceiro ter mais posições
	aCols1:= aClone(aCols)
  	aCols:={}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Baixa titulo no Contas a Receber                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	fA070Grv(.F.,.F.,lCtbBaixa,cNsNum,.F.,dDataBase,.F.,"","",nil)
	//Volta o aCols utilizado pelo Atendimento Loja
	aCols := aCLone(aCols1)
EndIf  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |PLVLDMAT  ºAutor  ³Luciano Aparecido   º Data ³  29/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação campo Matrícula									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integração PLS						                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Template Function PLVLDMAT()
Local lRet		:= .T.
Local cReadVar	:= alltrim(ReadVar())

If SuperGetMv("MV_PLSATIV",.F.,.F.) .AND. cReadVar == "M->LQ_CLIENTE"
   If Empty(M->LQ_MATRIC)
    	If Aviso(STR0015,STR0016, { STR0017,STR0018 },2) <> 1  //"INTEGRAÇÃO PLS"###"Para gerar Cobrança no PLS necessita informar a Matricula, selecione F3, se prosseguir não irá gerar no PLS!"###"Prosseguir"###"Cancelar"
   			lRet:=.F.
   		Endif
   Endif
Endif

Return lRet  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |PLSBXDRO  ºAutor  ³Luciano Aparecido   º Data ³  22/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida o Cancelamento da Baixa							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integração PLS Drogaria				                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function  PLSBXDRO()
Local cSql  := ""
Local lRet  := .T. 
Local cMsg  := "" 
Local aArea := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Débito no faturamento ..
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := "SELECT COUNT(BSQ_NUMCOB) CONTA FROM "+RetSqlName("BSQ")+" WHERE " 
cSql += "BSQ_FILIAL = '"+xFilial("BSQ")+"' "
cSql += "AND BSQ_PREORI = '"+SE1->E1_PREFIXO+"' "
cSql += "AND BSQ_NUMORI = '"+SE1->E1_NUM+"' " 
cSql += "AND BSQ_PARORI = '"+SE1->E1_PARCELA+"' "  
cSql += "AND BSQ_TIPORI = '"+SE1->E1_TIPO+"' "  
cSql += "AND BSQ_NUMCOB <> ' ' " 
cSql += "AND D_E_L_E_T_ = ' ' "
PlsQuery(cSql, "TRBAIXA")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conta os registros obtidos... permitido no maximo 1 registro...     ³
//³ Verifica se o retorno eh valido...                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TRBAIXA->CONTA == 0 
	cMsg:= STR0019 + Chr(13)+Chr(10) //"A baixa do Título será cancelada. "
	cMsg+= STR0020 + SE1->E1_NUM //"Para excluir o débito gerado no PLS deverá excluir a nota Fiscal Numero: "
	MsgAlert(cMsg)
 
Elseif TRBAIXA->CONTA > 1
	MsgAlert(STR0021) //"Existe mais de um Débito do PLS amarrado ao mesmo título! Nao foi possível cancelar a Baixa."
	lRet := .F.

Else
	MsgAlert(STR0022) //"A baixa do titulo não pode ser cancelada, pois o Débito gerado no PLS foi Faturado."
	lRet := .F.
Endif

TRBAIXA->(dbClosearea()) 
	
RestArea(aArea)

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |PLSDELVE  ºAutor  ³Luciano Aparecido   º Data ³  22/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui debito no PLS										  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integração PLS Drogaria				                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function  PLSDELVE(cDoc,cMatric)
Local cSql  	:= ""
Local aArea 	:= GetArea()  
Local cSqlDel  	:= ""
Default cDoc 	:= ""
Default cMatric := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe Débito no faturamento ..
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := "SELECT COUNT(BSQ_NUMCOB) CONTA FROM "+RetSqlName("BSQ")+" WHERE " 
cSql += "BSQ_FILIAL = '"+xFilial("BSQ")+"' "
cSql += "AND BSQ_NUMORI = '"+Alltrim(cDoc)+"' " 
cSql += "AND BSQ_TIPORI = 'PS' "
cSql += "AND BSQ_USUARI = '"+Alltrim(cMatric)+"' " 
cSql += "AND BSQ_NUMCOB = ' ' "  
cSql += "AND D_E_L_E_T_ = ' ' "
PlsQuery(cSql, "TRBDEL")

If TRBDEL->CONTA > 0 
	MsgAlert(STR0023) //"O débito gerado no módulo SIGAPLS foi exluido!"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ DELETA o Débito no faturamento ..
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSqlDel := "UPDATE  "+RetSqlName("BSQ")+" SET D_E_L_E_T_ ='*' " 
	cSqlDel += "WHERE BSQ_FILIAL = '"+xFilial("BSQ")+"' "
	cSqlDel += "AND BSQ_NUMORI = '"+Alltrim(cDoc)+"' " 
	cSqlDel += "AND BSQ_TIPORI = 'PS' "
	cSqlDel += "AND BSQ_USUARI = '"+Alltrim(cMatric)+"' " 
	cSqlDel += "AND BSQ_NUMCOB = ' ' "  
	cSqlDel += "AND D_E_L_E_T_ = ' ' "
	TCSQLEXEC(cSqlDel) 
	
Endif

TRBDEL->(dbClosearea()) 
	
RestArea(aArea)

Return 
