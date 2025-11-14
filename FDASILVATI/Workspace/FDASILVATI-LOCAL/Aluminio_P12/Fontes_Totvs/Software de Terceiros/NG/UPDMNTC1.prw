#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC1
Update que gera as seguintes alterações:

- Criação do campo TTH_CCUSTO (Tabela TTH)

@author Éwerton Cercal 
@since 15/04/2015
@version P11
@return
/*/
//---------------------------------------------------------------------

User Function UPDMNTC1()

	Local cModulo := "MNT"
	
	Local nVersao := 1
		
	Local bPrepar := {|| UPDMNTC1INI()}
	
	NGCRIAUPD(cModulo, bPrepar, nVersao)
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTC1INI
Função que cria e carrega as tabelas e variáveis para o dicionários.

@author Éwerton Cercal 
@since 15/04/2015
@version P11
@return
/*/
//---------------------------------------------------------------------

Static Function UPDMNTC1INI()

	aSX2 := {}
	aSX3 := {}
	aHelp := {}
	
	//------------------------
	// Preparando SX2 - Tabela
	//------------------------
	aAdd(aSX2, {"TTH"})
	
	//------------------------------------
	// Cria o campo
	//------------------------------------
	
	//------------------------------------------------
	// Campo TTH_CCUSTO (Alias: TTH)
	//------------------------------------------------
	
	aAdd(aSX3, {"TTH", Nil, "TTH_CCUSTO", "C", 9, 0,; 				//Alias, Ordem, Campo, Tipo, Tamanho, Decimais
					STR0601, STR0601, STR0601,;							//Título Português, Título Espanhol, Título Inglês 
					STR0601, STR0601, STR0601,;							//Descrição Português, Descrição Espanhol, Descrição Inglês
					"@!",;													//Picture
					"CTB105CC()",;		 								//Valid
					X3_EMUSO_USADO,;										//Usado
					"",;													//Relação
					"CTT", 1, X3_EMUSO_USADO, "", "",;					//F3, Nível, Reserv, Check, Trigger
					"S", "S", "A", "R", X3_OBRIGAT_RESERV,;			//Propri, Browse, Visual, Context, Obrigat
					"",;													//VldUser
					"",;													//Box Português
					"",;													//Box Espanhol
					"",;													//Box Inglês
					"", "MNT657WCC()", "", "", "",;						//PictVar, When, Ini BRW, GRP SXG, Folder		
					"S", "", "", "", "N", ""})							//Pyme, CondSQL, ChkSQL, IdxSrv, Ortogra, IdXFld
	
	
	//------------------------------------
	// Cria o Help do campo
	//------------------------------------
	
	//------------------------------------------------
	// Help do campo TTH_CCUSTO (Alias: TTH)
	//------------------------------------------------
	
	aAdd(aHelp, {"TTH_CCUSTO", STR0602})	//Código do Centro de Custo da Saída de Combustível.
																																			
Return