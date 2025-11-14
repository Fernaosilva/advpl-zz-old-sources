#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TCFA130.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TCFA130()
Manutencao senhas portal

@author Marcelo Faria
@since 30/04/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function TCFA130()
	Local oMBrowse := FWMBrowse():New()	
	oMBrowse:SetAlias("RD0")
	oMBrowse:Activate()	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Menu Funcional

@return aRotina - Estrutura
            [n,1] Nome a aparecer no cabecalho
            [n,2] Nome da Rotina associada            
            [n,3] Reservado
            [n,4] Tipo de Transação a ser efetuada:
                1 - Pesquisa e Posiciona em um Banco de Dados
                2 - Simplesmente Mostra os Campos
                3 - Inclui registros no Bancos de Dados
                4 - Altera o registro corrente
                5 - Remove o registro corrente do Banco de Dados
                6 - Alteração sem inclusão de registros
                7 - Copia
                8 - Imprimir
            [n,5] Nivel de acesso
            [n,6] Habilita Menu Funcional
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE "Pesquisar"  				ACTION "PESQBRW"       		OPERATION 1 ACCESS 0 DISABLE MENU
	ADD OPTION aRotina TITLE "Visualizar" 				ACTION "VIEWDEF.TCFA130"		OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Gerenciar Usuarios"	ACTION "GerenciarUsuarios"	OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Imprimir"   				ACTION "VIEWDEF.TCFA130"		OPERATION 8 ACCESS 0	
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do modelo da regra de negocios
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
	Local oModel     := MPFormModel():New("TCFA130", NIL, NIL, {|oModel| TCFA130Commit(oModel)})
	Local oStructRD0 := FWFormStruct(1, "RD0")
	oStructRD0:RemoveField("RD0_FILIAL")

	oModel:AddFields("TCFA130_RD0", NIL, oStructRD0)
	oModel:SetPrimaryKey({"RD0_CODIGO"})
Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	Local oView		:= FWFormView():New()	
	Local oModel 	:= FWLoadModel("TCFA130")	
	Local oStructRD0	:= FWFormStruct(2,"RD0")
	oStructRD0:RemoveField("RD0_FILIAL")
		
	oView:SetModel(oModel)
	
	oView:AddField("TCFA130_RD0", oStructRD0)   	
	oView:CreateHorizontalBox("FIELDS", 100)	
	oView:SetOwnerView("TCFA130_RD0", "FIELDS")
Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} CommitTCFA130
/*/
//-------------------------------------------------------------------
Static Function TCFA130Commit(oModel)
	Local oWSConteudo, oConteudo
	Local nOldSet := SetVarNameLen(255)	
	SetVarNameLen(nOldSet)	
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GerarSenhas
/*/
//-------------------------------------------------------------------
Function GerenciarUsuarios()
Local aArea		:= GetArea()
Local aAreaSRA	:= {}
Local aSays		:= {}
Local aButtons	:= {}
Local nOpca		:= 0.00
Local cGCHSDoc	:= SuperGetMv( "MV_GCHSDOC" , .F. , "1" ) // '1' = RD0_CIC  '2'= RD0_DOCID
Local oDlg

Private cCadastro := OemtoAnsi( STR0001 ) //"Gerenciador de Acessos"

IF ( ChkVazio("SRA") )
	aAreaSRA := SRA->( GetArea() )
	
	aAdd(aSays,OemToAnsi( STR0002 ) ) //"Este processo gerencia o acesso de pessoas ao Portal Web RH Protheus."
	aAdd(aSays,OemToAnsi( STR0003 ) ) //"A senha é formada da seguinte forma: "

	If cPaisLoc == "BRA"
			aAdd(aSays,OemToAnsi( STR0004 ) ) //"Ano de Nascimento do Funcionário + Dia Admissäo + Dígito do CPF."
			aAdd(aSays,OemToAnsi( STR0006 ) ) //"Ex.: Um funcionário nascido em 20/11/66, admitido em 14/09/90 e"
			aAdd(aSays,OemToAnsi( STR0005 ) ) //"com CPF 123732768-55, a senha gerada será: ** 661455 ** "
	Else
		If cGCHSDoc = "1"	
			aAdd(aSays,OemToAnsi( STR0004 ) ) //"Ano de Nascimento do Funcionário + Dia Admissäo + Dígito do CPF."
			aAdd(aSays,OemToAnsi( STR0006 ) ) //"Ex.: Um funcionário nascido em 20/11/66, admitido em 14/09/90 e"
			aAdd(aSays,OemToAnsi( STR0005 ) ) //"com CPF 123732768-55, a senha gerada será: ** 661455 ** "
		Else
			aAdd(aSays,OemToAnsi( STR0010 ) ) //"Ano de Nascimento do Funcionário + Dia Admissäo + 2 ultimos dígitos do Documento padrão."
			aAdd(aSays,OemToAnsi( STR0011 ) ) //"Ex.: Um funcionário nascido em 20/11/66, admitido em 14/09/90 e"
			aAdd(aSays,OemToAnsi( STR0012 ) ) //"com Documento 12373276855, a senha gerada será: ** 661455 ** "
		EndIf			
	EndIf

	aAdd(aButtons, { 5,.T.,{|| Pergunte("TCF130A",.T. ) } } )
	aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF( gpconfOK() , FechaBatch() , nOpca := 0 ) } } )
	aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons,,, If(cPaisLoc<>"BRA",580,) )
	IF ( nOpcA == 1 )
		Processa( { || TCFA130Processa() } )
	EndIF
	RestArea( aAreaSRA )
	
EndIF

RestArea( aArea )
Return( NIL )

//----------------------------------------------------------------------
Static Function TCFA130Processa()
//----------------------------------------------------------------------
Local nProcReg	:= 0
Local bEval		:= { |e| &(e) }
Local cExclui	:= "" 
Local cFim			:= ""
Local cSenha		:= ""
Local lRet			:= .T.
Local cDocOfic	:= ""
Local cDtAdm		:= ""
Local cGCHSDoc	:= SuperGetMv( "MV_GCHSDOC" , .F. , "1" ) // '1' = RD0_CIC  '2'= RD0_DOCID
Local cDescSDoc	:= AllTrim( RetTitle( If( cGCHSDoc=="2", "RD0_DOCID", "RD0_CIC" ) ) )

Private cInicio:= ""

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Carrega Pergunte																												³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Pergunte("TCF130A",.F.)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Carregando mv_par para variaveis do Sistema.                           ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private cFilDe			:= mv_par01					//Filial De
Private cFilAte		:= mv_par02					//Filial Ate
Private cCodDe			:= mv_par03					//Codigo De
Private cCodAte		:= mv_par04					//Codigo Ate
Private cSituacao		:= mv_par05					//Situacao (1=Todos /2=Ativos)
Private lClearPassW	:= (mv_par06 == 2)	//Gerar ou Limpar

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Bloco que definira a Consistencia da Parametrizacao dos Intervalos sele³
³cionados nas Perguntas De? Ate?.                                       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cExclui 	:= cExclui + "(RD0_FILIAL  < cFilDe .or. RD0_FILIAL  > cFilAte    ).or."
cExclui  := cExclui + "(RD0_CODIGO 	< cCodDe .or. RD0_CODIGO  > cCodAte    )"
If cSituacao == 2
	cExclui	:= cExclui + ".or. (RD0_MSBLQL='1')"
EndIf

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carrega a Regua de Processamento									   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
ProcRegua( RD0->(RecCount() ) )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Posiciona no Primeiro Registro Selecionado nos Parametros De/Ate     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
dbSelectArea("RD0")
RD0->( dbSetOrder(1) )

IF Empty( xFilial("RD0") )
	cFilDe := xFilial("RD0")
EndIF

RD0->( dbSeek( cFilDe + cCodDe , .T. ) )
cInicio	:= "RD0_FILIAL + RD0_CODIGO"
cFim		:= cFilAte + cCodAte

While RD0->( !Eof() .and. Eval( bEval , cInicio ) <= cFim )
    /*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Aborta o Processamento                            ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IncProc()

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Consiste Intervalo das Perguntas De? Ate?                              ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF RD0->( Eval( bEval , cExclui ) )
		RD0->( dbSkip() )
		Loop
	EndIF
	
  	IF !lClearPassW .And. Empty(RD0->RD0_SENHA)
		//Gerar senha padrao
		nProcReg++

		IF Empty(RD0_DTADMI)
			cDtAdm := "00"
		Else
			cDtAdm := Dtos( RD0->RD0_DTADMI )
		EndIf

		If cGCHSDoc == "1"
			cDocOfic := RD0->RD0_CIC
		Else
			cDocOfic := RD0->RD0_DOCID
		EndIf
		IF Empty(cDocOfic)
			cDocOfic := "00"
		EndIf

		cSenha	:= RD0->( Substr( Dtos( RD0_DTNASC ) , 3 , 2 ) + Substr( cDtAdm , -2 ) + Substr( AllTrim( cDocOfic ) , -2 ) )
		cSenha	:= Embaralha(cSenha, 0) 
		
		If RD0->( Reclock("RD0", .F.) )
			RD0->RD0_SENHA := cSenha
			RD0->( MsUnlock() )
		EndIf
		
		dbSelectArea('RDZ')
		RDZ->(dbSetOrder(2))
		If RDZ->( dbSeek( xFilial("RDZ", RD0->RD0_FILIAL) + RD0->RD0_CODIGO) )
			While RDZ->( !EoF() .And. RDZ->RDZ_FILIAL + RDZ->RDZ_CODRD0 == xFilial("RDZ", RD0->RD0_FILIAL) + RD0->RD0_CODIGO )			
				If RDZ->RDZ_EMPENT == cEmpAnt
					dbSelectArea('SRA')
					SRA->(dbSetOrder(1))
					If dbSeek(RDZ->RDZ_CODENT)
						If 	SRA->(RecLock('SRA',.F.))
							SRA->RA_SENHA := cSenha
							SRA->( MsUnlock() )
						EndIf
					EndIf
				EndIf
				RDZ->( dbSkip() )
			End While
		EndIf
		
	ElseIF ( lClearPassW )
		//Inicializa usuarios
		nProcReg++

		If RD0->( Reclock("RD0", .F.) )
			RD0->RD0_LOGIN := Space( Len( RD0->RD0_LOGIN ) )
			RD0->RD0_SENHA := Space( Len( RD0->RD0_SENHA ) )
			RD0->( MsUnlock() )
		EndIf 
		
		dbSelectArea('RDZ')
		RDZ->(dbSetOrder(2))
		If RDZ->( dbSeek( xFilial("RDZ", RD0->RD0_FILIAL) + RD0->RD0_CODIGO) )
			While RDZ->( !EoF() .And. RDZ->RDZ_FILIAL + RDZ->RDZ_CODRD0 == xFilial("RDZ", RD0->RD0_FILIAL) + RD0->RD0_CODIGO )			
				If RDZ->RDZ_EMPENT == cEmpAnt
					dbSelectArea('SRA')
					SRA->(dbSetOrder(1))
					If dbSeek(RDZ->RDZ_CODENT)
						If 	SRA->(RecLock('SRA',.F.))
							SRA->RA_SENHA := Space( Len( SRA->RA_SENHA ) )
							SRA->( MsUnlock() )
						EndIf
					EndIf
				EndIf
				RDZ->( dbSkip() )
			End While
		EndIf
	EndIf			

	RD0->( dbSkip() )

End While

If nProcReg > 0
	ApMsgInfo( AllTrim( Str( nProcReg ) ) + ' ' + OemToAnsi( STR0013 ) )
Else
	ApMsgInfo( OemToAnsi( STR0014 ) )
EndIf

Return( NIL )

