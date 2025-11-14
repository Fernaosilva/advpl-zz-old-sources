#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTB8
Update que gera as seguintes alterações:

- Criação do campo TPE_STIUAC (Tabela TPE)
- População dos registros já existentes na base, alimentando o campo com
o valor padrão 1 (Ativado)

@author Éwerton Cercal 
@since 23/12/2014
@version P11
@return
/*/
//---------------------------------------------------------------------

User Function UPDMNTB8()

	Local cModulo := "MNT"
	
	Local nVersao := 2
		
	Local bPrepar := {|| UPDMNTB8INI()}
	
	Local bFinish := {|| UPDMNTB8FIM()}
	
	NGCRIAUPD(cModulo, bPrepar, nVersao, bFinish)
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTB8INI
Função que cria e carrega as tabelas e variáveis para o dicionários.

@author Éwerton Cercal 
@since 23/12/2014
@version P11
@return
/*/
//---------------------------------------------------------------------

Static Function UPDMNTB8INI()

	aSX2 := {}
	aSX3 := {}
	aHelp := {}
	
	//------------------------
	// Preparando SX2 - Tabela
	//------------------------
	aAdd(aSX2, {"TPE"})
	
	//------------------------------------
	// Cria o campo
	//------------------------------------
	
	//------------------------------------------------
	// Campo TPE_SITUAC (Alias: TPE)
	//------------------------------------------------
	
	aAdd(aSX3, {"TPE", Nil, "TPE_SITUAC", "C", 1, 0,; 				//Alias, Ordem, Campo, Tipo, Tamanho, Decimais
					STR0596, STR0596, STR0596,;							//Título Português, Título Espanhol, Título Inglês 
					STR0597, STR0597, STR0597,;							//Descrição Português, Descrição Espanhol, Descrição Inglês
					"@!",;													//Picture
					"NAOVAZIO() .AND. fValDesat()",;		 			//Valid
					X3_EMUSO_USADO,;										//Usado
					"",;													//Relação
					"", 1, X3_OBRIGAT_RESERV, "", "",;					//F3, Nível, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGATORIO,;				//Propri, Browse, Visual, Context, Obrigat
					"",;													//VldUser
					"" + STR0598 + ";" + STR0599 + "",;				//Box Português
					"" + STR0598 + ";" + STR0599 + "",;				//Box Espanhol
					"" + STR0598 + ";" + STR0599 + "",;				//Box Inglês
					"", "", "", "", "",;									//PictVar, When, Ini BRW, GRP SXG, Folder		
					"S", "", "", "", "N", ""})							//Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra, IdXFld
	
	
	//------------------------------------
	// Cria o Help do campo
	//------------------------------------
	
	//------------------------------------------------
	// Help do campo TPE_SITUAC (Alias: TPE)
	//------------------------------------------------
	
	aAdd(aHelp, {"TPE_SITUAC", STR0600})	//Indica se o Segundo Contador ficará Ativo (disponível para uso) ou Desativado (indisponível para uso).
																																			
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTB8FIM
Função que carrega os dados anteriores da TPE para drop e recriação
da tabela com novo índice e campo.

@author Éwerton Cercal 
@since 23/12/2014
@version P11
@return
/*/
//---------------------------------------------------------------------

Static Function UPDMNTB8FIM()

	DbSelectArea("TPE")
	DbSetOrder(1)
	DbGoTop()

	While TPE->(!EoF())
	
		RecLock("TPE", .F.)
		TPE->TPE_SITUAC := "1"
		TPE->(MsUnLock())
		
		DbSelectArea("TPE")
		TPE->(DbSkip())
	
	End

Return