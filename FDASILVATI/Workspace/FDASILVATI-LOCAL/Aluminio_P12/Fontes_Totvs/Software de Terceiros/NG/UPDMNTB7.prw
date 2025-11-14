#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

#Define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTB7()

Programa(s) : UPDMNTB7 – Criação dos campos TT_FORNECE e TT_LOJA.
Tabela(s)	: STT - Tabela De Historico Detalhes da Manutencao.
Definição	: Criar o campos campos de fornecedor e loja

@author Lucas Guszak
@since 27/08/2014
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNTB7()

	Local cModulo	:= "MNT"
	Local nVersao	:= UPDVERSAO
	Local bPrepar := {|| UPDMNTB7INI()}
	Local bFinish := {|| }
	Local bVerEmp := {|| UPDMNTB7VER()}
	
	NGCRIAUPD( cModulo , bPrepar , nVersao , bFinish , bVerEmp )	

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTB7INI
Função que carrega as variáveis para alteração do dicionario.

@author Lucas Guszak
@since 27/08/2014
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTB7INI()

	aHelp	:= {}
	aSX2	:= {{"STT"}}
	aSX3	:= {}
	
	aAdd(aSX3,{"STT",Nil,"TT_FORNEC","C",TAMSX3("TL_FORNEC")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0456,STR0456,STR0456,; //"Fornecedor"
				STR0457,STR0457,STR0457,;//"Código do Fornecedor"
				"@!",;//Picture
				"",;//Valid 
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","001","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{"STT",Nil,"TT_LOJA","C",TAMSX3("TL_LOJA")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0087,STR0087,STR0087,; //"Loja"
				STR0456,STR0456,STR0456,;//"Código da Loja"
				"@!",;//Picture
				"",;//Valid 
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				"","","",;//Box Port.,Box Esp.,Box Ing.
				"","","","002","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aHelp,{"TT_FORNEC",STR0457,Nil,Nil}) //"Código do fornecedor da empresa. É complementado pelo código da loja."
	aAdd(aHelp,{"TT_LOJA",STR0458,Nil,Nil}) //"Código da loja do fornecedor. Permite o controle individual de cada estabelecimento a nivel de transações."
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMNTB7VER
Funcao que valida se precisa executar o update.

@author Lucas Guszak
@since 27/08/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPDMNTB7VER()

	Local lOk := NGCADICBASE('TG_FORNEC','A','STG',.F.)
	
	If IsInCallStack("NGCRIAUPD") .and. !lOk
		NGUpdObserv( STR0535 , .F. ) //" Antes deste update ser aplicado, deverá ser executado o UPDMNT95. Para mais informações consulte o boletim técnico de código TQFBSD. "
	EndIf

Return lOk