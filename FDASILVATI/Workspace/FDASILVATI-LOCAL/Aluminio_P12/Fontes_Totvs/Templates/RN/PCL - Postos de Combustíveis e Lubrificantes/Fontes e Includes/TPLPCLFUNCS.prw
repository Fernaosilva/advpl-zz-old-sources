#INCLUDE "TPLPCLFUNCS.ch"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณVldTelaAcessoบAutor  ณThiago Honorato     บ Data ณ  10/07/07  บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Criacao da tela de validacao de senhas do usuario.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Titulo da Tela                                        บฑฑ
ฑฑบ          ณExpN1 - Indica de qual rotina esta sendo chamada:             บฑฑ
ฑฑบ          ณ        1 = Manutencao de encerrante                          บฑฑ
ฑฑบ          ณ        2 = Finalizacao da Venda                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - Verifica se pode ou nao ralizar as alteracoes.        บฑฑ
ฑฑฬออออออออออุออออออออัออออออัออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data   ณBops  ณManutencao Efetuada                       	บฑฑ
ฑฑฬออออออออออุออออออออุออออออุออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณ        ณ      ณ                                              บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function VldTelaAcesso( cTitJanela, nRotina, cUser )
Local oDlgSenha						// Objeto da Tela
Local _cSenha     	:= SPACE(20)	// Senha do usuario
Local _lSenhaOK		:= .F.			// Senha do Superior OK
Local _dData	 	:= dDataBase	// Data de Alteracao
Local _lQuit     	:= "N"			// Controle de loop
Local _lRet			:= .T.			// Retorno da funcao
Local _aInfUser		:= {}			// Array com informacoes do usuario
Local cIdUser		:= RetCodUsr()	// Codigo do Usuario no Sistema
Local aUsers		:= AllUsers()  	// Array com todos os usuarios do Sistema
Local nTamPass 		:= 20          	// Tamanho do campo da senha
Local nPos			:= 0           	// Posicao do usuario no array
Local aCodSup		:= LjRetSup()	// Codigos dos Caixas Superiores
Local cSuperSel		:= ''			// Codigo do superior selecionado
Local oSay

DEFAULT cTitJanela := ""
DEFAULT nRotina    := 1
DEFAULT cUser	   := ""


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica  no  cadastro de  usuarios,  o  tamanho  exato dos ณ
//ณcampos de identificacao/autenticacao.                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty( cIdUser )
	nPos := aScan( aUsers, { |x| AllTrim( Upper( cIdUser ) ) == AllTrim( Upper( x[1][1] ) ) } )
	If nPos > 0
		nTamPass	:= Len( aUsers[nPos][1][3] )
		_cSenha 	:= Space(nTamPass)
	EndIf
EndIf                           
                          
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso nao seja o Administrador, solicita a senha do superior ณ
//ณSe nao existir Superior, exibe mensagem e abandona a rotina ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If __cUserID <> "000000"
	//Verifica se eh usuario SUPERIOR
	If FindFunction("LjIsUsrSup") .And. LjIsUsrSup(cIdUser,aUsers)
		_lRet := .T.
	Else
		LjSelSup( aCodSup , @cSuperSel )
		If !Empty(cSuperSel)
			While _lQuit == "N"
				If nRotina == 1
					DEFINE DIALOG oDlgSenha Of GetWndDefault() FROM  12, 20 TO 20,50 TITLE cTitJanela
				   	    @ .7,1 SAY STR0001  //"Senha do Usuแrio:"
					    @ .4,7 MSGET _cSenha SIZE 40,10 VALID (VldSenha( _cSenha, @_lSenhaOK, @cSuperSel, nRotina, oSay )) PASSWORD 
			    		
						oSay:= TSay():Create(oDlgSenha,{||""},25,08,,,,,,.T.,,,200,20)
						
				   		DEFINE SBUTTON FROM 45,35 TYPE 1 ENABLE OF oDlgSenha;
				   		ACTION ( _lRet := VldBtnOk( _lSenhaOK, oDlgSenha, @_lQuit )) 
						
						DEFINE SBUTTON FROM 45,65 TYPE 2 ENABLE OF oDlgSenha;
						ACTION ( _lRet := .F. , _lQuit := "S", oDlgSenha:End() ) 
					ACTIVATE MSDIALOG oDlgSenha CENTERED
				ElseIf nRotina == 2
					DEFINE DIALOG oDlgSenha Of GetWndDefault() FROM  12, 20 TO 23,50 TITLE cTitJanela
				   	    @ .6,1 SAY STR0002  //"Data de Autoriza็ใo: "
					    @ .3,7.5 MSGET _dData  PICTURE "@D" WHEN .F.
			
				   	    @ 1.7,1 SAY STR0001  //"Senha do Usuแrio:"
					    @ 1.4,7.5 MSGET _cSenha SIZE 40,10 VALID (VldSenha( _cSenha, @_lSenhaOK, @cSuperSel, nRotina, oSay )) PASSWORD 
						
						oSay:= TSay():Create(oDlgSenha,{||""},40,08,,,,,,.T.,,,200,20)
						
				   		DEFINE SBUTTON FROM 63,40 TYPE 1 ENABLE OF oDlgSenha;
				   		ACTION ( _lRet := VldBtnOk( _lSenhaOK, oDlgSenha, @_lQuit )) 
						
						DEFINE SBUTTON FROM 63,70 TYPE 2 ENABLE OF oDlgSenha;
						ACTION ( _lRet := .F. , _lQuit := "S", oDlgSenha:End() ) 
					ACTIVATE MSDIALOG oDlgSenha CENTERED	
				Endif
			End                                                     
		Else
			MsgAlert(STR0006)	// "O usuแrio nใo possui superior cadastrado!"
			_lRet := .F.
		Endif
	EndIf
EndIf

Return( _lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณVldSenha	  บAutor  ณThiago Honorato     บ Data ณ  10/07/07  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida senha digitada                                       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGACRD - CRDXVLDUSU()                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Senha do usuario.                                    บฑฑ
ฑฑบ          ณExpc2 - Nivel de acesso do usuario.                          บฑฑ
ฑฑบ          ณExpL1 - Retorno da funcao CRDXVLSUSU()                       บฑฑ
ฑฑบ          ณExpc2 - Nome do usuario                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                             บฑฑ
ฑฑฬออออออออออุออออออออัอออออออัออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data   ณBops   ณManutencao Efetuada                         บฑฑ
ฑฑฬออออออออออุออออออออุอออออออุออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณ        ณ       ณ                                            บฑฑ
ฑฑศออออออออออฯออออออออฯอออออออฯออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VldSenha( _cSenha, _lSenhaOK, _cSuperSel, nRotina, oSay )
Local nTamPassWD   := 25 	// Tamanho Padrao da senha 

_lSenhaOK := .F.

If Len(FWSFLoadUser(AllTrim(_cSuperSel),PadR(_cSenha,nTamPassWD))) > 0
	_lSenhaOK	:= .T.
Else
	MsgAlert(STR0005)	//"Senha invแlida!"
Endif

If _lSenhaOK
	oSay:SetText(Padr(_cSuperSel, 20))
Endif         

Return _lSenhaOK
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณVldBtnOk	  บAutor  ณThiago Honorato     บ Data ณ  10/07/07  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica Nivel de Acesso do usuario                         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGACRD - CRDXVLDUSU()                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Nivel de acesso do usuario.                          บฑฑ
ฑฑบ          ณExpO1 - Objeto da Tela                                       บฑฑ
ฑฑบ          ณExpL1 - Controle para a aparica da tela                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - Verifica se pode ou nao ralizar as alteracoes.       บฑฑ
ฑฑฬออออออออออุออออออออัออออออัอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data   ณBops  ณManutencao Efetuada                      	   บฑฑ
ฑฑฬออออออออออุออออออออุออออออุอออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณ        ณ      ณ                                             บฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VldBtnOk( _lSenhaOK, oDlgSenha, _lQuit )
Local _lRet := .T.		// Retorno da funcao

If !_lSenhaOK
	MsgAlert(STR0004)	//"Usuแrio sem permissใo para esta rotina!"
	_lRet := .F.		
Endif

If _lRet
	_lQuit := "S"
	oDlgSenha:End()
Endif

Return(	_lRet )



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณTpPclVlBico	  บAutor  ณVendas & CRM    บ Data ณ  08/08/12  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo do conteudo do campo LR_BICO                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA 				                                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - nenhum						                       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณlRet - Define se permite preencher o campo LR_BICO		   บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function TpPclVlBico
Local lRet := .T.    

	If LjNfPafEcf(SM0->M0_CGC) .AND. !IsInCallStack("TpPclImpLeg")
		lRet := .F.
		MsgAlert(STR0007) //" De acordo com Requisito XXXV da Legisla็ใo PAF-ECF no Ato Cotepe 0608 : Nใo ้ permitido lan็amento manual de Abastecimento "
	EndIf
		
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTpPclIncLEHบAutor  ณVendas CRM         บ Data ณ  21/02/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a pesquisa da placa e insere no PDV	           	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTPL - Postos de Combustiveis e Lubrificantes                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function TpPclIncLEH(cCodCli,cLojaCli)
Local lRet 		:= .T.
Local aDadosLEH := {}

If	(Empty(AllTrim(cCodCli)) .OR. Empty(AllTrim(cLojaCli))) .OR. ;
	( AllTrim(cCodCli) == AllTrim(SuperGetMV("MV_CLIPAD")) .AND. AllTrim(cLojaCli) == AllTrim(SuperGetMV("MV_LOJAPAD")))
	lRet := .F.
EndIf

If lRet 
	If Len( T_TpPclPqLEH(cCodCli,cLojaCli) ) > 0 //Verifica se a placa jแ estแ cadastrada no PDV
		Conout(" TPLPCLFUNCS - Cliente jแ possui a placa cadastrada  ")
	Else
		aDadosLEH := FR271CMyCall("T_TpPclPqLEH",{"LEH"},cCodCli,cLojaCli)
		If (ValType(aDadosLEH) == "A") .AND. (Len(aDadosLEH) > 0)
			RecLock("LEH",.T.)
			REPLACE LEH->LEH_FILIAL with aDadosLEH[1]
			REPLACE LEH->LEH_PLACA	with aDadosLEH[2]
			REPLACE LEH->LEH_MODELO with aDadosLEH[3]
			REPLACE LEH->LEH_CLIENT with aDadosLEH[4]
			REPLACE LEH->LEH_LOJA 	with aDadosLEH[5]
			REPLACE LEH->LEH_NOME 	with aDadosLEH[6]
			LEH->(MsUnlock())
		EndIf

		//Verifica se estแ sendo chamado da rotina de Venda Assistida (LOJA701)
		If ValType( aCols ) == "A" .AND. Len(aDadosLEH) > 0
			M->LQ_PLACA := aDadosLEH[2]
		EndIf
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTpPclPqLEHบAutor  ณVendas CRM         บ Data ณ  21/02/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPesquisa Cliente na tabela LEH				           	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTPL - Postos de Combustiveis e Lubrificantes                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function TpPclPqLEH( cCodCli, cLojaCli )
Local aRet := {}

DEFAULT cCodCli	:= ""
DEFAULT cLojaCli:= ""

If T_TpPclVlInd("LEH",3)
	dbSelectArea("LEH")
	LEH->(DbSetOrder(3)) // LEH_FILIAL+LEH_CLIENT+LEH_LOJA - Criado pelo UDPPCL04
	If LEH->(DbSeek(xFilial("LEH")+cCodCli+cLojaCli))
		Aadd(aRet , LEH->LEH_FILIAL)
		Aadd(aRet , LEH->LEH_PLACA)
		Aadd(aRet , LEH->LEH_MODELO)
		Aadd(aRet , LEH->LEH_CLIENT)
		Aadd(aRet , LEH->LEH_LOJA)
		Aadd(aRet , LEH->LEH_NOME)
	EndIf
EndIf	

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTpPclPqLEHบAutor  ณVendas CRM         บ Data ณ  21/02/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se indice existe		 				           	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTPL - Postos de Combustiveis e Lubrificantes                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function TpPclVlInd( cTabela, nIndice )
Local lRet 	:= .T.
Local cIndPesq	:= AllTrim(cTabela) + AllTrim(cValToChar(nIndice))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))
If !SIX->(DbSeek(cIndPesq))
	lRet := .F.
	Conout("TPLPCLFUNCS - Indice :" + cValToChar(nIndice) + " nใo foi criado para a Tabela : " + cTabela)
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTpPcSped	บAutor  ณVendas CRM         บ Data ณ  16/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que gera os registros de Sped Fiscal					บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSPEDFISCAL - Sped Fiscal											บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function TpPcSped(dInicio,dFinal)
//Local aRegC171 := {}
Local aReg1300 := {}
Local aReg1310 := {}
Local aReg1320 := {}
Local aReg1350 := {}
Local aReg1360 := {}
Local aReg1370 := {}
Local aRetAux	 := {}
Local aSpedPcl := {}
Local lTop		 := .F.

DEFAULT dInicio	:= dDataBase-1
DEFAULT dFinal	:= dDataBase

#IFDEF TOP
	If !TcSrvType() == "AS/400"
		lTop 	:= .T.
	Endif
#ENDIF

//Gera o registro C171
//aRegC171 := T_TPRegC171(lTop,dInicio,dFinal)

//Gera Registros 1300,1310 e 1320
aRetAux  := T_TPReg1300(lTop,dInicio,dFinal)
aReg1300 := aRetAux[1]
aReg1310 := aRetAux[2]
aReg1320 := aRetAux[3]

//Gera Registros 1350,1360 e 1370
aRetAux  := T_TPReg1350( lTop )
aReg1350 := aRetAux[1]
aReg1360 := aRetAux[2]
aReg1370 := aRetAux[3]

aSpedPcl := {aReg1300,aReg1310,aReg1320,aReg1350,aReg1360,aReg1370}

Return aSpedPcl


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPRegC171	บAutor  ณVendas CRM         บ Data ณ  23/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.		ณFun็ใo que gera o registro C171 de Sped Fiscal				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSPEDFISCAL - Sped Fiscal											บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function TPRegC171(lTop,dInicio,dFinal)
Local aRetAux := {}
Local aTanques:= {}
Local cQuery  := ""
Local cAlias	:= "LF1"
Local cFilLF1 := ""
Local nPos		:= 0
Local nI		:= 0

DEFAULT lTop := .F.

DbSelectArea("LF1")
cFilLF1 := xFilial("LF1")

If lTop
	cAlias := "LF1TMP"
	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
	
	cQuery := " SELECT "
	cQuery += " LF1_FILIAL , LF1_DATA , LF1_TANQUE, LF1_ENTRAD "
	cQuery += " FROM " + RetSQLName("LF1")
	cQuery += " WHERE "
	cQuery += " LF1_FILIAL = '" + cFilLF1  + "'"
	cQuery += " AND LF1_DATA >= '" + Dtos(dInicio) + "' AND LF1_DATA <= '" + Dtos(dFinal) + "'"
	cQuery += " AND LF1_ENTRAD > 0 "
	cQuery += " AND D_E_L_E_T_ = '' "
	
	cQuery := ChangeQuery( cQuery )
	DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlias, .F., .T.)
	TcSetField(cAlias,"LF1_DATA","D")
	DbGoTop()
Else
	LF1->(DbSetOrder(2)) //LF1_FILIAL+DTOS(LF1_DATA)+LF1_PRODUT
	LF1->(DbSeek(cFilLF1+Dtos(dInicio)))
EndIf

While !(cAlias)->(Eof()) .AND. (cAlias)->LF1_FILIAL == cFilLF1 .AND. (cAlias)->LF1_DATA <= dFinal
	
	//**************************** REGISTRO C171 *********************************************
	//Somente pode inserir um registro por numero de tanque (LF1_TANQUE)
	//***************************************************************************************
	If LF1->LF1_ENTRAD > 0
		aTanques := StrTokArr((cAlias)->LF1_TANQUE,"/")
		
		For nI := 1 to Len(aTanques)
			nPos := Ascan( aRetAux , {|x| AllTrim(x[2]) == AllTrim(aTanques[nI]) } ) 
			If  nPos == 0
				Aadd( aRetAux , {"C171",AllTrim(aTanques[nI]),(cAlias)->LF1_ENTRAD} )
			Else
				aRetAux[nPos][3] += (cAlias)->LF1_ENTRAD
			EndIf
		Next nI
	EndIf
	
	(cAlias)->(DbSkip())
EndDo

If lTop
	(cAlias)->(DbCloseArea())
EndIf

Return aRetAux

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPReg1300	บAutor  ณVendas CRM         บ Data ณ  16/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.		ณFun็ใo que gera o registro C171,1300,1310 					บฑฑ
ฑฑบ				ณe 1320 de Sped Fiscal											บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSPEDFISCAL - Sped Fiscal											บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function TPReg1300(lTop,dInicio,dFinal)
Local aRegAux	:= {}
Local aReg1300:= {}
Local aReg1310:= {}
Local aReg1320:= {}
Local aAls1320:= {" "," "," "} //seta as posi็๕es caso nใo seja em TOP
Local aTanques:= {}
Local aBicos	:= {}
Local cAlias	:= "LF1"
Local cFilLF1	:= ""
Local cQuery	:= ""
Local cAux		:= ""
Local nI		:= 0
Local nX		:= 0
Local nReg1300:= 0
Local nReg1310:= 0
Local nPos		:= 0
Local nVolume	:= 0
Local dData	:= dDataBase

DEFAULT lTop	:= .F.

DbSelectArea("LF1")
cFilLF1 := xFilial("LF1")

If lTop
	cAlias	:=  "LF1TMP"	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
	
	cQuery := " SELECT "
	cQuery += " LF1.LF1_FILIAL, LF1.LF1_PRODUT,LF1.LF1_DATA,LF1.LF1_TANQUE,LF1.LF1_BICO, "
	cQuery	+= " LF1.LF1_ABERT,LF1.LF1_ENTRAD,LF1.LF1_VENDAS,LF1.LF1_PERDA,LF1.LF1_AFERIC,"
	cQuery	+= " LF1.LF1_GANHOS,LF1.LF1_ESTFEC "
	cQuery	+= " FROM " + RetSQLName("LF1") + " LF1 "
	cQuery += " WHERE "
	cQuery	+= " LF1.LF1_FILIAL = '" + cFilLF1 + "'"
	cQuery += " AND LF1.LF1_DATA >= '" + DtoS(dInicio) + "' AND  LF1.LF1_DATA <='" + DtoS(dFinal) + "'"
	cQuery += " AND LF1.D_E_L_E_T_ = '' "
	cQuery += " ORDER BY "
	cQuery	+= " LF1.LF1_DATA,LF1.LF1_PRODUT "
	
	cQuery := ChangeQuery( cQuery )
	DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlias, .F., .T.)
	TcSetField(cAlias,"LF1_DATA","D")
	DbGoTop()
	
	//Faz a pesquisa para gerar o registro 1320
	aAls1320 := T_TPcSQl1320( dInicio , dFinal )
	
Else
	LF1->(DbSetOrder(2)) //LF1_FILIAL+DTOS(LF1_DATA)+LF1_PRODUT
	LF1->(DbSeek(cFilLF1+Dtos(dInicio)))
EndIf

While	!(cAlias)->(Eof()) .AND. (cAlias)->LF1_FILIAL == cFilLF1 .AND. (cAlias)->LF1_DATA <= dFinal
	
	dData := (cAlias)->LF1_DATA
	
	//***************************** REGISTRO 1300 ********************************************
	//Gera uma linha por Codigo Produto e Data de Fechamento
	//****************************************************************************************
	
	cAux := DtoC((cAlias)->LF1_DATA)
	While At('/',cAux) > 0
		cAux := StrTran(cAux,'/','')
	EndDo
	
	nVolume	:= (cAlias)->LF1_ENTRAD + (cAlias)->LF1_ABERT
	nPos		:= Ascan( aReg1300, { |x| x[2]+x[3] == ((cAlias)->LF1_PRODUT + cAux) } )
	
	If nPos == 0
		AAdd(aReg1300, {	"1300"					,	(cAlias)->LF1_PRODUT	, cAux	,	(cAlias)->LF1_ABERT	, ;
							(cAlias)->LF1_ENTRAD	,	nVolume				,	(cAlias)->LF1_VENDAS	,(nVolume-(cAlias)->LF1_VENDAS),;
							(cAlias)->LF1_PERDA	,	(cAlias)->LF1_GANHOS	,	(cAlias)->LF1_ESTFEC})
		
		nReg1300	:= Len(aReg1300)
	Else
		aReg1300[nPos][4]	+= (cAlias)->LF1_ABERT
		aReg1300[nPos][5]	+= (cAlias)->LF1_ENTRAD
		aReg1300[nPos][6]	+= nVolume
		aReg1300[nPos][7]	+= (cAlias)->LF1_VENDAS
		aReg1300[nPos][8]	+= (nVolume-(cAlias)->LF1_VENDAS)
		aReg1300[nPos][9]	+=	(cAlias)->LF1_PERDA
		aReg1300[nPos][10]+= (cAlias)->LF1_GANHOS
		aReg1300[nPos][11]+=	(cAlias)->LF1_ESTFEC
		nReg1300	:= nPos
	EndIf
	
	//Verifica se existe mais de um Tanque pois o LF1_TANQUE guarda varios tanques no mesmo campo separados por "/"
	aTanques:=	StrTokArr(AllTrim((cAlias)->LF1_TANQUE),'/')
	aBicos	:=	StrTokArr(AllTrim((cAlias)->LF1_BICO),'/')
		
	For nI := 1 to Len(aTanques)		
		
		//***************************** REGISTRO 1310 ********************************************
		//inserir um registro por n๚mero de tanque
		//a Primeira posi็ใo de aReg1310 eh sempre a posi็ใo do registro pai 1300	
		//****************************************************************************************
		
		//Insere a data no array temporariamente pois deve ser inserido os 
		//registros por tanque baseado na data do 1300
		nPos := Ascan( aReg1310 , {|x| x[3]+x[12] == AllTrim(aTanques[nI])+Dtos((cAlias)->LF1_DATA)} ) 
		
		If nPos == 0
			
			Aadd(aReg1310,	{	nReg1300				, 	"1310"					,	AllTrim(aTanques[nI]),;
									(cAlias)->LF1_ABERT	,	(cAlias)->LF1_ENTRAD	,	nVolume			,;
									(cAlias)->LF1_VENDAS	,	(nVolume-(cAlias)->LF1_VENDAS)	,;
									(cAlias)->LF1_PERDA	,	(cAlias)->LF1_GANHOS	,(cAlias)->LF1_ESTFEC , Dtos((cAlias)->LF1_DATA)})
			nReg1310 := Len(aReg1310)						
		Else
			aReg1310[nPos][4]	+=	(cAlias)->LF1_ABERT
			aReg1310[nPos][5]	+=	(cAlias)->LF1_ENTRAD
			aReg1310[nPos][6]	+=	nVolume	
			aReg1310[nPos][7]	+=	(cAlias)->LF1_VENDAS
			aReg1310[nPos][8]	+=	(nVolume-(cAlias)->LF1_VENDAS)
			aReg1310[nPos][9]	+=	(cAlias)->LF1_PERDA
			aReg1310[nPos][10]+= (cAlias)->LF1_GANHOS
			aReg1310[nPos][11]+=	(cAlias)->LF1_ESTFEC
			nReg1310 := nPos
		EndIf
		
		For nX:= 1 to Len(aBicos)
			T_TpReg1320(lTop,aAls1320[1],aAls1320[2],aAls1320[3],dData,aBicos[nX],aTanques[nI],nReg1310,@aReg1320)
		Next nX
		
	Next nI
	
	(cAlias)->(DbSkip())
EndDo

For nX:= 1 to Len(aReg1310)
	aSize(aReg1310[nX], 11  )
Next nX

For nX:= 1 to Len(aReg1320)
	aSize(aReg1320[nX], 12  )
Next nX

Aadd( aRegAux , aReg1300 )
Aadd( aRegAux , aReg1310 )
Aadd( aRegAux , aReg1320 )

If lTop
	(cAlias)->(DbCloseArea())
EndIf

Return aRegAux

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPcSQL1320	บAutor  ณVendas CRM         บ Data ณ  24/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que faz a consulta no banco								บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSPEDFISCAL - Sped Fiscal											บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function TPcSQl1320(dInicio,dFinal)
Local cAlsLEG := "LEGTMP"
Local cAlsLEJ	:= "LEJTMP"
Local cAlsAfer:= "LEJAFER"
Local cQuery	:= ""

If Select(cAlsLEJ) > 0
	(cAlsLEJ)->(DbCloseArea())
EndIf	
	
If Select(cAlsLEG) > 0
	(cAlsLEG)->(DbCloseArea())
EndIf

If Select(cAlsAfer) > 0
	(cAlsAfer)->(DbCloseArea())
EndIf

//Acumula os registros referentes as aferi็๕es	
cQuery := " SELECT "
cQuery += " LEG_DATACO,LEG_LITABA,LEG_CODBIA,LEG_TANQUE "
cQuery	+= " FROM " + RetSQLName("LEG") 
cQuery	+= " WHERE "
cQuery += " LEG_FILIAL = '" + xFilial("LEG") + "'"
cQuery += " AND LEG_DATACO >= '" + Dtos(dInicio) + "' AND LEG_DATACO <= '" + Dtos(dFinal) + "'"
cQuery += " AND LEG_NUM = '0' " //Procura abastecimentos aferidos
cQuery += " AND D_E_L_E_T_ = ''"
cQuery += " ORDER BY "
cQuery += " LEG_DATACO , LEG_TANQUE , LEG_CODBIA "

cQuery := ChangeQuery( cQuery )
DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlsAfer, .F., .T.)
TcSetField(cAlsAfer,"LEG_DATACO","D")
DbGoTop()

//Acumula os registros que foram vendidos
cQuery := " SELECT "
cQuery += " LEG.LEG_FILIAL,LEG.LEG_CODBIA,LEG.LEG_DATACO,LEG.LEG_TANQUE,Sum(LEG.LEG_ENCLEF) as LEGTOTAL,"
cQuery	+= " MAX(LEG.LEG_ENCLEF) as LEGMAX, MIN(LEG.LEG_ENCLEF) as LEGMIN "
cQuery	+= " FROM " + RetSQLName("LEG") + " LEG " 
cQuery	+= " WHERE "
cQuery += " LEG.LEG_FILIAL = '" + xFilial("LEG") + "'"
cQuery += " AND LEG_DATACO >= '" + Dtos(dInicio) + "' AND LEG_DATACO <= '" + Dtos(dFinal) + "'"
cQuery += " AND LEG.LEG_NUM NOT IN ('P','PP','0') " //nao pode acumular registros pendentes nem aferidos
cQuery += " AND LEG.D_E_L_E_T_ = ''"
cQuery += " GROUP BY "
cQuery += " LEG.LEG_FILIAL,LEG.LEG_CODBIA,LEG.LEG_DATACO,LEG.LEG_TANQUE "
cQuery += " ORDER BY "
cQuery += " LEG.LEG_DATACO , LEG.LEG_TANQUE , LEG.LEG_CODBIA "

cQuery := ChangeQuery( cQuery )
DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlsLEG, .F., .T.)
TcSetField(cAlsLEG,"LEG_DATACO","D")
DbGoTop()


//Acumula as Substitui็๕es de Placa Eltr๔nica - deve-se um registro pra cada substitui็ใo
cQuery := " SELECT "
cQuery += " R_E_C_N_O_ as NUMREG , *"
cQuery	+= " FROM " + RetSQLName("LEJ") 
cQuery	+= " WHERE "	
cQuery += " LEJ_FILIAL = '" + xFilial("LEJ") + "'"
cQuery += " AND LEJ_DTSUB >=  '" + Dtos(dInicio) + "' AND LEJ_DTSUB <=  '" + Dtos(dFinal) + "'"
cQuery += " AND D_E_L_E_T_ = ''" 
cQuery += " ORDER BY "
cQuery += " LEJ_DTSUB,LEJ_TANQUE,LEJ_BICO "

cQuery := ChangeQuery( cQuery )
DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlsLEJ, .F., .T.)
TcSetField(cAlsLEJ,"LEJ_DTSUB","D")
DbGoTop()

Return {cAlsLEG,cAlsLEJ,cAlsAfer}

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPReg1320	บAutor  ณVendas CRM         บ Data ณ  16/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que gera o registro 1320 de Sped Fiscal				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSPEDFISCAL - Sped Fiscal											บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function TPReg1320(lTop,cAlsLEG,cAlsLEJ,cAlsAfer,dData,cBico,cTanque,nRegPai,aReg1320)
Local cFilLEG	:=	""
Local cQuery	:=	""
Local cIndex	:= ""
Local cChave	:= ""
Local cCond	:= ""
Local nI		:=	0
Local nIndex	:=	0
Local nPos		:=	0
Local nVolIni	:=	0
Local nVolAfer:=	0
Local nVolEnce:=	0
Local nAbAfer :=	0
Local lVolIni	:=	.F.

If lTop	
	(cAlsAfer)->(DbGoTop())
	(cAlsLEG)->(DbGoTop())
	(cAlsLEJ)->(DbGoTop())
	
	While	!(cAlsAfer)->(Eof())
		If (cAlsAfer)->LEG_DATACO == dData .AND. AllTrim((cAlsAfer)->LEG_TANQUE) == cTanque .AND.;
			AllTrim((cAlsAfer)->LEG_CODBIA) == cBico
			
			nAbAfer	+=	Val((cAlsAfer)->LEG_LITABA)/1000
		EndIf
		(cAlsAfer)->(DbSkip())
	EndDo
	
	//************************************ REGISTRO 1320 **********************************
	// Gera um registro por bico
	//************************************************************************************
	While !(cAlsLEG)->(Eof())
		
		If (cAlsLEG)->LEG_DATACO == dData .AND. AllTrim((cAlsLEG)->LEG_TANQUE) == cTanque .AND.;
			AllTrim((cAlsLEG)->LEG_CODBIA) == cBico
			
			nPos := Ascan( aReg1320 , {|x| x[3]+x[13] == (cAlsLEG)->LEG_CODBIA + Dtos((cAlsLEG)->LEG_DATACO)} )
			
			//A primeira posi็ใo se refere ao registro pai-1310
			If nPos == 0
				Aadd( aReg1320 , { nRegPai, "1320",(cAlsLEG)->LEG_CODBIA,NIL,NIL,NIL,NIL,NIL,;
									(cAlsLEG)->LEGMAX,(cAlsLEG)->LEGMIN, nAbAfer,;
									(cAlsLEG)->LEGMAX-((cAlsLEG)->LEGMIN+nAbAfer), Dtos((cAlsLEG)->LEG_DATACO) } )
			Else
				aReg1320[nPos][09] += (cAlsLEG)->LEGMAX
				aReg1320[nPos][10] += (cAlsLEG)->LEGMIN
				aReg1320[nPos][12] += (cAlsLEG)->LEGMAX-((cAlsLEG)->LEGMIN)
			EndIf
			
		EndIf
		(cAlsLEG)->(DbSkip())
	EndDo
	
	//************************************ REGISTRO 1320 **********************************
	//Gera um registro para cada interven็ใo
	//************************************************************************************
	While !(cAlsLEJ)->(Eof())
		If (cAlsLEJ)->LEJ_DTSUB == dData .AND. AllTrim((cAlsLEJ)->LEJ_TANQUE) == cTanque .AND.;
			AllTrim((cAlsLEJ)->LEJ_BICO) == cBico
		 
			Aadd( aReg1320 , {	nRegPai, "1320",	(cAlsLEJ)->LEJ_BICO,(cAlsLEJ)->NUMREG,(cAlsLEJ)->LEJ_MOTIVO,(cAlsLEJ)->LEJ_NOMTEC,;
									(cAlsLEJ)->LEJ_CNPJEM,(cAlsLEJ)->LEJ_CPFTEC,(cAlsLEJ)->LEJ_ENCFIM,;
									(cAlsLEJ)->LEJ_ENCINI, 0,;
									(cAlsLEJ)->LEJ_ENCFIM-(cAlsLEJ)->LEJ_ENCINI, ""} )
		EndIf
		(cAlsLEJ)->(DbSkip())
	EndDo
Else
	
	//Captura todas as aferi็๕es de bico
	DbSelectArea("LEG")
	cFilLEG := xFilial("LEG")
	LEG->(DbSetOrder( 3 ))  //Filial + Data + Cod Bico Ab
	LEG->(DbSeek(xFilial("LEG")+Dtos(dInicio)))
	
	While !LEG->(Eof()) .AND. AllTrim(LEG->LEG_FILIAL) == cFilLEG	.AND.	LEG->LEG_DATACO <= dFinal
		
		If AllTrim(LEG->LEG_CODBIA) == cBico .AND. AllTrim(LEG->LEG_TANQUE) == cTanque .AND. AllTrim(LEG->LEG_NUM) == "0"
			nAbAfer :=	Val(LEG->LEG_LITABA)/1000
		EndIf
		LEG->(DbSkip())
	EndDo
	
	//Acumula abastecimentos finalizados ( vendidos )
	LEG->(DbSeek(cFilLEG+Dtos(dInicio)))
	nVolIni := 0
	
	While !LEG->(Eof()) .AND. AllTrim(LEG->LEG_FILIAL) == cFilLEG .AND. LEG->LEG_DATACO == dData
	
		If !(AllTrim(LEG->LEG_NUM) $ "P|PP|0") .AND. AllTrim(LEG->LEG_CODBIA) == cBico .AND.;
			AllTrim(LEG->LEG_TANQUE) == cTanque
		
			//Captura do primeiro encerrante ( abertura )
			If !lVolIni
				nVolIni := LEG->LEG_ENCLEF
				lVolIni := .T.
			EndIf
			
			nVolEnce := LEG->LEG_ENCLEF
			nPos := Ascan( aReg1320 , {|x| x[3]+x[13] == LEG->LEG_CODBIA+Dtos(LEG->LEG_DATACO) } )
			
			If nPos == 0
				Aadd( aReg1320 , {	nRegPai, "1320",AllTrim(LEG->LEG_CODBIA),NIL,NIL,NIL,NIL,NIL,;
									nVolEnce,	nVolIni, nAbAfer,	nVolEnce-(nVolIni+nAbAfer), Dtos(LEG->LEG_DATACO)} )
			Else
				aReg1320[nPos][09] += nVolEnce
				aReg1320[nPos][10] += nVolIni
				aReg1320[nPos][12] += nVolEnce-nVolIni				
			EndIf
		EndIf
		
		LEG->(DbSkip())
	EndDo
	
	//Acumula as Substitui็๕es de Placa Eltr๔nica - deve-se um registro pra cada substitui็ใo
	DbSelectArea("LEJ")
	cIndex	:=	CriaTrab(Nil,.F.)
	cChave	:=	"LEJ_FILIAL+DTOS(LEJ_DTSUB)+LEJ_BICO"
	cCond	:=	"LEJ_FILIAL = '" + xFilial("LEJ") + "'"
	IndRegua("LEJ",cIndex,cChave,,cCond,"")
	DbSelectArea("LEJ")
	nIndex	:=	RetIndex("LEJ")
	LEJ->(DbSetIndex( cIndex + OrdBagExt()))
	LEJ->(DbSetOrder( nIndex + 1))
	LEJ->(DbSeek(xFilial("LEJ")+Dtos(dInicio)+cBico))
	
	While !LEJ->(Eof()) .AND. LEJ->LEJ_DTSUB == dData 
		
		If AllTrim(LEG->LEG_CODBIA) == cBico .AND. AllTrim(LEG->LEG_TANQUE) == cTanque

			Aadd( aReg1320 , {	nRegPai,	"1320"	,	LEJ->LEJ_BICO	,LEJ->(RecNo()),LEJ->LEJ_MOTIVO,LEJ->LEJ_NOMTEC,;
								LEJ->LEJ_CNPJEM,LEJ->LEJ_CPFTEC,LEJ->LEJ_ENCFIM,LEJ->LEJ_ENCINI,0,;
								LEJ->LEJ_ENCFIM-(LEJ->LEJ_ENCINI),""} )
		EndIf
		
		LEJ->(DbSkip())
	EndDo
	
	FErase(cIndex+OrdBagExt())
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPReg1350	บAutor  ณVendas CRM         บ Data ณ  16/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que gera o registro 1350,1360,1370 de Sped Fiscal	บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSPEDFISCAL - Sped Fiscal											บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Template Function TPReg1350(lTop)
Local aRegAux	:= {}
Local aReg1350:= {}
Local aReg1360:= {}
Local aReg1370:= {}
Local cAlsLEI	:= "LEI"
Local cFilLEI := ""
Local cQuery	:= ""
Local nRegPai := 0

If lTop
	cAlsLEI := "LEITMP"
	If Select(cAlsLEI) > 0
		(cAlsLEI)->(DbCloseArea())
	EndIf	
	
	cQuery := " SELECT "
	cQuery += " * "
	cQuery	+= " FROM " + RetSQLName("LEI") 
	cQuery	+= " WHERE "
	cQuery += " D_E_L_E_T_ = ''"
	cQuery += " ORDER BY LEI_BOMBA "
	
	cQuery := ChangeQuery( cQuery )
	DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlsLEI, .F., .T.)
	TcSetField(cAlsLEI,"LEI_DTLAC","D")
	DbGoTop()
Else
	DbSelectArea("LEI")
	LEI->(DbSetOrder(1)) //LEI_FILIAL+LEI_BICO+LEI_TANQUE
EndIf

cFilLEI := xFilial("LEI")

While !(cAlsLEI)->(Eof())
	Aadd(aReg1350 , {"1350",(cAlsLEI)->LEI_SERBOM,(cAlsLEI)->LEI_FABBOM,(cAlsLEI)->LEI_MODBOM,(cAlsLEI)->LEI_TPBOMB} )
	
	nRegPai := Len(aReg1350)
	
	//Primeira posi็ใo tem o c๓digo do registro pai (1350)
	Aadd(aReg1360 , { nRegPai , "1360",(cAlsLEI)->LEI_NUMLAC,StrTran(DtoC((cAlsLEI)->LEI_DTLAC),"/","")} )
	
	If Ascan( aReg1370 , {|x| AllTrim(x[3]) == AllTrim((cAlsLEI)->LEI_BICO) } ) == 0	
		Aadd(aReg1370 , { nRegPai , "1370",AllTrim((cAlsLEI)->LEI_BICO),(cAlsLEI)->LEI_PROD ,(cAlsLEI)->LEI_TANQUE} )
	EndIf
	
	(cAlsLEI)->(DbSkip())
EndDo

Aadd( aRegAux , aReg1350 )
Aadd( aRegAux , aReg1360 )
Aadd( aRegAux , aReg1370 )

If lTop
	(cAlsLEI)->(DbCloseArea())
EndIf

Return aRegAux

//--------------------------------------------------------
/*/{Protheus.doc}PCLRgDIEF

Retorna registros para gera็ใo da DIEF ( Estado do Parแ ) 

@param1 dInicio - data inicial
@param2 dFinal - data final
@author  	Varejo
@version 	P11.8
@since   	16/12/2015
@return  	Nil
@obs     
@sample
/*/
//--------------------------------------------------------
Template Function PCLRgDIEF(dInicio,dFinal)
Local aRegMov	:= {}
Local aRegStock	:= {}
Local aRegEntrada:= {}
Local aRegSaida	:= {}
Local aRegTanques:= {}
Local cAlsLEI	:= ""
Local cAlsLF1	:= ""
Local cAlsSD1	:= ""
Local cAux		:= ""
Local cProdPosto:= ""
Local cQuery	:= ""
Local cTpCombust:= ""
Local cCnpjFor	:= ""
Local nY		:= 0
Local nX		:= 0
Local nPos		:= 0
Local nVolume	:= 0
Local lLEI_TPCOMB:= LEI->(FieldPos("LEI_TPCOMB")) > 0

DbSelectArea("LEI")

If !lLEI_TPCOMB
	Conout("Aplique o UPDPCL04 para gera็ใo do arquivo DIEF - Campo LEI_TPCOMB nใo encontrado")
EndIf

cAlsLEI := "LEITMP"
If Select(cAlsLEI) > 0
	(cAlsLEI)->(DbCloseArea())
EndIf	

cQuery := " SELECT "
cQuery += " * "
cQuery	+= " FROM " + RetSQLName("LEI") 
cQuery	+= " WHERE "
cQuery += " D_E_L_E_T_ = ''"
cQuery += " ORDER BY LEI_BOMBA "

cQuery := ChangeQuery( cQuery )
DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlsLEI, .F., .T.)
TcSetField(cAlsLEI,"LEI_DTLAC","D")
(cAlsLEI)->(DbGoTop())

cProdPosto := ""

While !(cAlsLEI)->(Eof())

	If ! At( Alltrim((cAlsLEI)->LEI_PROD) , cProdPosto ) > 0 
		cProdPosto += "'"+ Alltrim((cAlsLEI)->LEI_PROD) + "',"
	EndIf
	
	/*
	ANEXO II - SUBSTITUIวรO TRIBUTมRIA - Combustํvel (Movimenta็ใo)
	*/
	Aadd(aRegMov,Array(7))
	nX := Len(aRegMov)

	aRegMov[nX][1]	:= (cAlsLEI)->LEI_SERBOM //S้rie da Bomba
	aRegMov[nX][2]	:= (cAlsLEI)->LEI_BICO	//Bico do Abastecimento
	cTpCombust		:= PCLTpComb() 
	aRegMov[nX][3]	:= cTpCombust
	
	cAlsLF1	:=  "LF1TMP"	
	If Select(cAlsLF1) > 0
		(cAlsLF1)->(DbCloseArea())
	EndIf
	
	cQuery	:= " SELECT "
	cQuery	+= " * "
	cQuery	+= " FROM " + RetSQLName("LF1") + " LF1 "
	cQuery	+= " WHERE "
	cQuery	+= " LF1.LF1_FILIAL = '" + xFilial("SF1") + "'"
	cQuery	+= " AND LF1.LF1_PRODUT ='" + (cAlsLEI)->LEI_PROD + "' AND LF1.LF1_BICO ='" + (cAlsLEI)->LEI_BICO + "'" 
	cQuery	+= " AND LF1.LF1_DATA >= '" + DtoS(dInicio) + "' AND  LF1.LF1_DATA <='" + DtoS(dFinal) + "'"
	cQuery	+= " AND LF1.D_E_L_E_T_ = '' "
	cQuery	+= " ORDER BY "
	cQuery	+= " LF1.LF1_DATA,LF1.LF1_PRODUT "
	
	cQuery := ChangeQuery( cQuery )
	DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlsLF1, .F., .T.)
	TcSetField(cAlsLF1,"LF1_DATA","D")
	(cAlsLF1)->(DbGoTop())
	If (cAlsLF1)->(Eof())
		aRegMov[nX][4] := 0
		aRegMov[nX][5] := 0
		aRegMov[nX][6] := 0
		aRegMov[nX][7] := 0
	Else
		aRegMov[nX][4] := (cAlsLF1)->LF1_ABERT
		aRegMov[nX][5] := (cAlsLF1)->LF1_ESTFEC
		aRegMov[nX][6] := (cAlsLF1)->LF1_VENDAS
		aRegMov[nX][7] := (cAlsLF1)->LF1_VENDAS + (cAlsLF1)->LF1_AFERIC
	EndIf	
	
	/*
	ANEXO II - SUBSTITUIวรO TRIBUTมRIA - Combustํvel (estoque)
	*/
	Aadd(aRegStock,Array(4))
	nY := Len(aRegStock)
	aRegStock[nY][1] := (cAlsLEI)->LEI_TANQUE
	aRegStock[nY][2] := cTpCombust
	aRegStock[nY][3] := (cAlsLF1)->LF1_VOLDIS
	aRegStock[nY][4] := (cAlsLF1)->LF1_ESTFEC
	
	(cAlsLEI)->(DbSkip())
End

/*
ANEXO II - SUBSTITUIวรO TRIBUTมRIA - Combustํvel (entradas)
*/
cProdPosto := Substr(cProdPosto,1,Len(cProdPosto)-1)
(cAlsLEI)->(DbCloseArea())

cAlsSD1 := "SD1TMP"
If Select(cAlsSD1) > 0
	(cAlsSD1)->(DbCloseArea())
EndIf

cQuery	:= " SELECT "
cQuery	+= " * "
cQuery	+= " FROM " + RetSQLName("SD1") + " SD1 "
cQuery	+= " WHERE "
cQuery	+= " D1_FILIAL = '" + xFilial("SD1") + "'"
cQuery	+= " AND D1_COD IN (" + cProdPosto + ")"
cQuery	+= " AND D1_DTDIGIT BETWEEN '" + DtoS(dInicio) + "' AND  '" + DtoS(dFinal) + "'"
cQuery	+= " AND D_E_L_E_T_ = '' "

cQuery := ChangeQuery( cQuery )
DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlsSD1, .F., .T.)
TcSetField(cAlsSD1,"D1_DTDIGIT","D")
(cAlsSD1)->(DbGoTop())

DbSelectArea ("SA2")    
SA2->(dbSetOrder(1)) 

Do While !(cAlsSD1)->(Eof())

	Aadd(aRegEntrada,Array(8))
	nY := Len(aRegEntrada)
	
	//Cnpj ou Cpf Fornecedor
	If SA2->(DbSeek(xFilial("SA2")+(cAlsSD1)->D1_FORNECE+(cAlsSD1)->D1_LOJA) )
		cCnpjFor := SA2->A2_CGC
	EndIf
	
	cTpCombust := PCLTpComb(.T.,(cAlsSD1)->D1_COD)	
	aRegEntrada[nY][1] := cTpCombust
	aRegEntrada[nY][2] := (cAlsSD1)->D1_DOC
	aRegEntrada[nY][3] := (cAlsSD1)->D1_DTDIGIT
	aRegEntrada[nY][4] := (cAlsSD1)->D1_LOCAL
	aRegEntrada[nY][5] := (cAlsSD1)->D1_QUANT
	aRegEntrada[nY][6] := (cAlsSD1)->D1_TOTAL / (cAlsSD1)->D1_QUANT
	aRegEntrada[nY][7] := (cAlsSD1)->D1_TOTAL
	aRegEntrada[nY][8] := cCnpjFor
	
	(cAlsSD1)->(DbSkip())
EndDo
(cAlsSD1)->(DbCloseArea())

/*
ANEXO II - SUBSTITUIวรO TRIBUTมRIA - Combustํvel (saํdas)
*/
cAlsLF1	:=  "LF1TMP"	
If Select(cAlsLF1) > 0
	(cAlsLF1)->(DbCloseArea())
EndIf

cQuery	:= " SELECT "
cQuery	+= " * "
cQuery	+= " FROM " + RetSQLName("LF1") + " LF1 "
cQuery	+= " WHERE "
cQuery	+= " LF1.LF1_FILIAL = '" + xFilial("SF1") + "'"
cQuery	+= " AND LF1.LF1_DATA >= '" + DtoS(dInicio) + "' AND  LF1.LF1_DATA <='" + DtoS(dFinal) + "'"
cQuery	+= " AND LF1.D_E_L_E_T_ = '' "
cQuery	+= " ORDER BY "
cQuery	+= " LF1.LF1_DATA,LF1.LF1_PRODUT "

cQuery := ChangeQuery( cQuery )
DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlsLF1, .F., .T.)
TcSetField(cAlsLF1,"LF1_DATA","D")
(cAlsLF1)->(DbGoTop())

While ! (cAlsLF1)->(Eof())
	cTpCombust := PCLTpComb(.T.,(cAlsLF1)->LF1_PRODUT)
	nPos := Ascan( aRegSaida , {|x| x[1] == cTpCombust} )
	If nPos == 0
		Aadd(aRegSaida,Array(3))
		nY := Len(aRegSaida)	
		
		aRegSaida[nY][1] := cTpCombust
		aRegSaida[nY][2] := (cAlsLF1)->LF1_VLRITE
		aRegSaida[nY][3] := (cAlsLF1)->LF1_VENDAS
	Else
		aRegSaida[nPos][2]	+=	(cAlsLF1)->LF1_VLRITE
		aRegSaida[nPos][3]	+=	(cAlsLF1)->LF1_VENDAS
	EndIf
	
		
	/*
		ANEXO II - SUBSTITUIวรO TRIBUTมRIA - Combustํvel (tanques)
	*/	
	nPos := Ascan( aRegTanques , {|x| x[1] == (cAlsLF1)->LF1_TANQUE} )
	If nPos == 0
		Aadd(aRegTanques,Array(4))
		nY := Len(aRegTanques)	
		
		aRegTanques[nY][1] := (cAlsLF1)->LF1_TANQUE
		aRegTanques[nY][2] := (cAlsLF1)->LF1_VTAQ01
		aRegTanques[nY][3] := 1
		aRegTanques[nY][4] := 1
	Else
		aRegTanques[nPos][3]	+=	1
		aRegTanques[nPos][4]	+=	1
	EndIf
	
	
	(cAlsLF1)->(DbSkip())
End
(cAlsLF1)->(DbCloseArea())

Return {aRegMov,aRegStock,aRegEntrada,aRegSaida,aRegTanques}


//--------------------------------------------------------
/*/{Protheus.doc}PCLTpComb

Retorna o tipo de combustivel 

@param1 dInicio - data inicial
@param2 dFinal - data final
@author  	Varejo
@version 	P11.8
@since   	16/12/2015
@return  	Nil
@obs     
@sample
/*/
//--------------------------------------------------------
Static Function PCLTpComb(lProcura , cCodProd)
Local cTpCombust:= ""
Local aArea		:= {}
Local nTpComb	:= 0
Local lLEI_TPCOMB:= LEI->(FieldPos("LEI_TPCOMB")) > 0
Local lAchou	:= .F.

Default lProcura	:= .F.
Default cCodProd	:= ""

If lLEI_TPCOMB
	/*	Tipo de Combustiveis:
		1 alcool comum
		2 alcool aditivado
		3 Diesel comum
		4 Diesel aditivado
		5 Gasolina Comum
		6 Gasolina Aditivada */

	If lProcura
		aArea := LEI->(GetArea())
		LEI->(DbSetOrder(2))
		
		If LEI->(DbSeek(xFilial("LEI")+cCodProd))
			lAchou := .T.
		EndIf
	EndIf
	
	If (lProcura .And. lAchou) .Or. !lProcura
		cTpCombust	:= LEI->LEI_TPCOMB
	Else
		cTpCombust  := ""
	EndIf
		
	If !Empty(AllTrim(cTpCombust))
		nTpComb		:= Val(cTpCombust)+1
		cTpCombust	:= "0" + cValToChar(nTpComb)
	Else
		cTpCombust := "00"
	Endif
	
	If lProcura
		RestArea(aArea)
	EndIf
			
Else
	cTpCombust := "00"
EndIf

Return cTpCombust