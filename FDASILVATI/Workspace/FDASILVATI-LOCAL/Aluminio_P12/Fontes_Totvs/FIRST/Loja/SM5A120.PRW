#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM5A120.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM5A120  ³ Autor ³ Marcos Alves          ³ Data ³17/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Personalizacao do Perfil/ do caixa                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FirstLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³          ³      ³        ³                                            ³±±
±±³ 24/03/05 ³xxxxxx³Daniel  ³Convertida p/ First do fonte LOJA120        ³±±
±±³          ³      ³        ³do SIGALOJA                                 ³±±
±±³          ³      ³        ³                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM5A120()
                                 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Configura o perfil do caixa                           ³
//³    4 - Replica as informacoes do caixa para outro caixa      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina := { {OemtoAnsi(STR0001), "AxPesqui", 1},;  // Pesquisar
                      {OemtoAnsi(STR0002), "AxVisual", 2},;  // Visualizar
                      {OemtoAnsi(STR0082), "M5A120Inc",  3},;  // Incluir
                      {OemtoAnsi(STR0078), "M5A120Alt", 4},;  // Alterar
                      {OemtoAnsi(STR0086), "M5A120Exc", 5},;  // Excluir
                      {OemtoAnsi(STR0003), "M5A120CFG" , 2},;  // Configurar (Permissões do caixa)
                      {OemtoAnsi(STR0087), "M5A120ABRE" , 2},;  // Abertura do Caixa
                      {OemtoAnsi(STR0101), "M5A120FECHA" , 2},;  // Fechamento do Caixa
                      {OemtoAnsi(STR0025), "LJXRPL" , 2}}   // Replicar ->Funcao Generica no LOJXFUNA.PRX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemtoAnsi(STR0004) // Configuracao do Usuario

dbselectarea("SLF")
dbGoTop()

mBrowse("SLF",STR0104,aRotina,,,,,) //"Cadastro de Caixas" 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M5A120CFG ³ Autor ³ Marcos Alves         ³ Data ³17/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Interface dos Folder de Perfil e Permisao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FirstLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M5A120CFG()

Local oDlgPsw
Local lFrontLoja := .F.
Local oMultimidia, lMultimidia := .F.
Local oAllAcesso, lAllAcesso := .T.
Local oLogErro  , lLogErro   := .F.
Local oLogConf  , lLogConf   := .T.
Local oLogMonit , lLogMonit  := .T.
Local oLogRec   , lLogRec    := .T.
Local oDescPer  , nDescPer   := 0
Local oDescVal  , nDescVal   := 0
Local nBoxC1   := 05
Local nBoxC2   := 213
Local aAcesso  := {}
Local cCodUser	:= AllTrim(SLF->LF_COD)
Local __cUserID:= GetUserID()
Local lUserOk	:= .F.

Local nCorBox  := RGB( 17, 31, 206 )

Private oDlg, oGet3

If __cUserID=="000000"
	lUserOk:=.T.
EndIf

If lUserOk
	dbselectarea("SLF")
	dbsetorder(1)
	if dbseek(cCodUser)
	cUser       := SLF->LF_NOME
	nDescPer    := SLF->LF_DESCPER
	nDescVal    := SLF->LF_DESCVAL
	lLogErro    := Subs(SLF->LF_LOGERRO,1,1) == "S"
	lLogConf    := Subs(SLF->LF_LOGERRO,2,1) == "S"
	lLogMonit   := Subs(SLF->LF_LOGERRO,3,1) == "S"
	lLogRec     := Subs(SLF->LF_LOGERRO,4,1) == "S"
	lMultimidia := (SLF->LF_MULTIMI=="S")
	
	DEFINE MSDIALOG oDlgPsw TITLE OemtoAnsi(STR0006) FROM 0,0 TO 440,460 OF oDlg PIXEL // Configuracao do Caixa
	
	@05,05 TO 45,225 PROMPT OemtoAnsi(STR0007) PIXEL  COLOR nCorBox                                  // Caixa
	@13,10 SAY OemtoAnsi(STR0008) PIXEL                                                // Codigo
	@13,35 GET cCodUser PIXEL SIZE 20,9 // WHEN .F.
	
	@28,10 SAY OemtoAnsi(STR0009) PIXEL                                                // Nome
	@28,35 GET cUser PIXEL SIZE 140,9 // WHEN .F.
	
	@50,05 FOLDER oFolder OF oDlgPsw PROMPTS OemtoAnsi(STR0010),OemtoAnsi(STR0011)PIXEL SIZE 220,155 // Perfil, Permissao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder 1 - Perfil											³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@05,nBoxC1 TO 45,nBoxC2 PROMPT OemtoAnsi(STR0012) PIXEL OF oFolder:aDialogs[1] COLOR nCorBox   // Descontos
	@14,10 SAY OemtoAnsi(STR0013) PIXEL SIZE 50,9 OF oFolder:aDialogs[1]              // Desconto %
	@13,55 MSGET oDescPer VAR nDescPer PICTURE "99.99" VALID (nDescPer<100.and.nDescPer>=0) PIXEL SIZE 15,9 OF oFolder:aDialogs[1]
	
	@29,10 SAY OemtoAnsi(STR0075)+GetMv("MV_SIMB1") PIXEL SIZE 50,9 OF oFolder:aDialogs[1]              //Desconto
	@28,55 MSGET oDescVal VAR nDescVal PICTURE PesqPict("SLF","LF_DESCVAL") VALID nDescVal>=0 PIXEL SIZE 50,9 OF oFolder:aDialogs[1]
	
	@50,nBoxC1 TO 106,nBoxC2 PROMPT OemtoAnsi(STR0015)PIXEL OF oFolder:aDialogs[1] COLOR nCorBox     // Log's
	
	@60,10 CHECKBOX oLogErro VAR lLogErro PROMPT OemtoAnsi(STR0016) SIZE 120, 09 PIXEL;  // Erros
	OF oFolder:aDialogs[1];
	ON CHANGE {|| lj0120Muda(lLogErro,@oLogConf,@oLogMonit,@oLogRec)}
	
	@70,20 CHECKBOX oLogConf VAR lLogConf PROMPT OemtoAnsi(STR0017)SIZE 120, 09 PIXEL ;  // Confirmacao para Apagar Registros
	OF oFolder:aDialogs[1] WHEN lLogErro
	
	@80,20 CHECKBOX oLogMonit VAR lLogMonit PROMPT OemtoAnsi(STR0018)SIZE 120, 09 PIXEL ; // Monitoramento
	OF oFolder:aDialogs[1] WHEN lLogErro
	
	@90,20 CHECKBOX oLogRec VAR lLogRec PROMPT OemtoAnsi(STR0019)SIZE 120, 09 PIXEL ;     // Recuperacao
	OF oFolder:aDialogs[1] WHEN lLogErro
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder 2 - Permisao										             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAcesso := Lj120Acesso(aAcesso,SLF->LF_ACESSO,@lAllAcesso)
	
	oSim   := LoadBitmap(GetResources(), "FL_GREEN")
	oNao   := LoadBitmap(GetResources(), "FL_RED")
	oSuper := LoadBitmap(GetResources(), "FL_YELLOW")
	
	@05,05 LISTBOX oAcesso FIELDS HEADER "",OemtoAnsi(STR0022) FIELDSIZES 14,170,15 SIZE 209,100 PIXEL OF oFolder:aDialogs[2] // Processos / Sup
	oAcesso:SetArray(aAcesso)
	oAcesso:bLine := {|| {If(aAcesso[oAcesso:nAt,1]=="1",oSim,If(aAcesso[oAcesso:nAt,1]=="2",oNao,oSuper)),;
						  aAcesso[oAcesso:nAt,2]}}
	oAcesso:bLDblClick := {|| aAcesso[oAcesso:nAt,1]:=If(aAcesso[oAcesso:nAt,1]=="1","2",If(aAcesso[oAcesso:nAt,1]=="2","3","1")),;
							  oAcesso:DrawSelect(),;
							  lAllAcesso:=.T.,;
							  AEval(aAcesso, {|aLinha| lAllAcesso:=If(lAllAcesso.And.aLinha[1]=="1",.T.,.F.)}),;
							  oAllAcesso:Refresh()}
	
	@120,14 CHECKBOX oAllAcesso VAR lAllAcesso PROMPT OemtoAnsi(STR0023) SIZE 80, 09 PIXEL ; // Todos acessos
	ON CLICK  (MarkAll(lAllAcesso,@aAcesso ),oAcesso:Refresh()) ;
	OF oFolder:aDialogs[2]
	
	@112,100 BITMAP NAME "FL_GREEN"  SIZE 7,7 OF oFolder:aDialogs[2] PIXEL NO BORDER
	@120,100 BITMAP NAME "FL_RED"	    SIZE 7,7 OF oFolder:aDialogs[2] PIXEL NO BORDER
	@128,100 BITMAP NAME "FL_YELLOW" SIZE 7,7 OF oFolder:aDialogs[2] PIXEL NO BORDER
	@112,110 SAY OemToAnsi(STR0049) OF oFolder:aDialogs[2] PIXEL SIZE 100,7	// "Acesso Liberado"
	@120,110 SAY OemToAnsi(STR0050) OF oFolder:aDialogs[2] PIXEL SIZE 100,7	// "Acesso Negado"
	@128,110 SAY OemToAnsi(STR0051) OF oFolder:aDialogs[2] PIXEL SIZE 100,7	// "Liberado Mediante Autorização Superior"
	
	DEFINE SBUTTON FROM	207,168 TYPE 1 ENABLE OF oDlgPsw ACTION (LJ120OK(aAcesso,lLogErro,lLogConf,lLogMonit,lLogRec,;
	lFrontLoja,SLF->LF_COD,nDescPer,nDescVal,lMultimidia),oDlgPsw:End())
	DEFINE SBUTTON FROM 207,197 TYPE 2 ENABLE OF oDlgPsw ACTION oDlgPsw:End()
	
	ACTIVATE DIALOG oDlgPsw CENTERED
	Else
	Help(2,"NOBANCO",STR0083,STR0084) //"Código do Caixa não encontrado."###"Cadastre o caixa na tela ..."
		DbGotop()
	EndIf
Else
	Aviso(STR0105,STR0106,{'OK'}) //"Atenção"###"Usuário sem permissão para alterar configurações, Solicite ao Administrador!"
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LJ120Acesso³ Autor ³ Marcos Alves        ³ Data ³17/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta o array de acesso do Modulo do LOJ                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj120Acesso(aAcesso,cAcessoUser,lAllAcesso)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aAcesso    - Array dos acessos                             ³±±
±±³          ³ cAcessoUser- String de flags dos acessos do Usuario        ³±±
±±³          ³ lAllAcesso - Flag para setar todos os acesso do sistema    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FirstLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Lj120Acesso(aAcesso, cAcessoUser, lAllAcesso)
Local aPermissao := LJ120Permi()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Geracao do vetor de acesso com as permissoes do usuário   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lAllAcesso:=.T.
aAcesso := {}
AEval(aPermissao, {|aLinha| if(aLinha[6]=="XXX",;
							AAdd(aAcesso,{If(Subs(cAcessoUser,aLinha[1],1)==" ","3",Subs(cAcessoUser,aLinha[1],1)),;
							aLinha[4], Subs(aLinha[5],1,1), aLinha[1]}),.t.),;
							lAllAcesso:=if(lAllAcesso.and.Subs(cAcessoUser,aLinha[1],1) == "1",.T.,.F.) })
Return aAcesso

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LJ120OK    ³ Autor ³ Marcos Alves        ³ Data ³17/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava o Perfil e o acesso do usuario selecionado           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJ120OK(aAcesso,lLogErro,lLogConf,lLogMonit,lLogRec,;      ³±±
±±³          ³         lFrontLoja,cCodUser,nDescPer,nDescVal)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aAcesso  - Array dos acessos                               ³±±
±±³          ³            aAcesso[1,1] - Flag de Permissao                ³±±
±±³          ³            aAcesso[1,2] - Descricao do acesso              ³±±
±±³          ³            aAcesso[1,3] - Flag se Solicita senha Superior  ³±±
±±³          ³ lLogErro   - Flag Log de Erros                             ³±±
±±³          ³ lLojConf   - Flag Log de confirmacao para apagar registros ³±±
±±³          ³ lLogMonit  - Flag para passo a passo do processo de venda  ³±±
±±³          ³ lLogRec    - Flag para recuperacao do status de venda      ³±±
±±³          ³ lFrontLoja - Flag para acesso automatico tela de venda     ³±±
±±³          ³ cCodUser   - Codigo do caixa selecionado                   ³±±
±±³          ³ nDescPer   - Desconto em percentual configurado ao caixa   ³±±
±±³          ³ nDescVal   - Desconto em Valor configurado ao caixa        ³±±
±±³          ³ lMultimidia- Flag para acesso automatico da consulta multim³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FirstLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LJ120OK(aAcesso,lLogErro,lLogConf,lLogMonit,lLogRec,;
lFrontLoja,cCodUser,nDescPer,nDescVal,lMultimidia)

Local cAcessoUser :=repli("2",9)+SPace(191)
local nI                                           
For nI := 1 To Len(aAcesso)
	// Monta a variavel de acesso do Caixa, onde os flags
	// S -> Tem Permisao
	// N -> Nao Tem Permisao, mas caso LH_SENHA="S", Grava ""x"
	// X -> Solicita senha de pessoa que tem acesso, somente um nivel
	cAcessoUser := Stuff(cAcessoUser,aAcesso[nI,4],1,aAcesso[nI,1])
Next nI

cLog := If(!lLogErro, "N", "S")
cLog += If(!lLogErro, "N", If(lLogConf , "S", "N") )
cLog += If(!lLogErro, "N", If(lLogMonit, "S", "N") )
cLog += If(!lLogErro, "N", If(lLogRec  , "S", "N") )

dbselectarea("SLF")
dbSetorder(1)
If dbseek( cCodUser )
	Reclock( "SLF", .F. )
Else
	Reclock( "SLF", .T. )
EndIf
Replace LF_ACESSO    With cAcessoUser
Replace LF_COD       With cCodUser
Replace LF_LOGERRO   With cLog
Replace LF_MULTIMI   With If(!lMultimidia,"N","S")
Replace LF_DESCPER   With nDescPer
Replace LF_DESCVAL   With nDescVal
MsUnlock()

If cCodUser == xNumCaixa()
   cStrAcesso := cAcessoUser
   lFiscal:=LJProFile(1)
EndIf
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MarkAll    ³ Autor ³ Marcos Alves        ³ Data ³17/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca e desmarca todos as permissoes                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MarkAll(lAll,aAcesso)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lAll  - Flag de status do CHECKBOX                         ³±±
±±³          ³ aAcesso  - Array dos acessos                               ³±±
±±³          ³            aAcesso[1,1] - Flag de Permisao                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FirstLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MarkAll(lAll, aAcesso)
Local x

For x := 1 To Len(aAcesso)
  aAcesso[x][1] := If(lAll,"1","2")
Next

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ lj0120Muda | Autor ³ Marcos Alves        ³ Data ³17/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Habilita e desabilira os CHECKBOX do log de erros qdo o    ³±±
±±³          ³ usuario nao utilisa-lo                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ lj0120Muda(lLogErro,oLogConf,oLogMonit,oLogRec)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lLogErro   - Flag Log de Erros                             ³±±
±±³          ³ oLogConf   - Objeto do Flag Log de confirmacao para apagar ³±±
±±³          ³              registros                                     ³±±
±±³          ³ oLogMonit  - Objeto do Flag para passo a passo do processo ³±±
±±³          ³              de venda                                      ³±±
±±³          ³ oLogRec    - oBjeto do Flag para recuperacao do status de  ³±±
±±³          ³              venda                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FirstLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function lj0120Muda(lLogErro,oLogConf,oLogMonit,oLogRec)

If llogErro
   oLogConf :Enable()
   oLogMonit:Enable()
   oLogRec  :Enable()
Else
   oLogConf :Disable()
   oLogMonit:Disable()
   oLogRec  :Disable()
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M5A120Exc³ Autor ³ Daniel Sobreira       ³ Data ³24/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclusao do Caixa                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FirstLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M5A120Exc(cAlias,cTitle,nOpcx)

Local lExclui :=.T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario e administrador              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetUserID()=="000000"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se pode excluir o caixa                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SmCanDel(.T.,{	{"SL1",4,.T.},{"SL5",1,.T.} }, SLF->LF_COD )
		AxPrepare(cAlias,cTitle,nOpcx)
		lExclui := .F.
	EndIf 	
	
Else 	
	Aviso(STR0105,STR0106,{'OK'}) //"Atenção"###"Usuário sem permissão para alterar configurações, Solicite ao Administrador!"
	lExclui := .F.
EndIf 		
	
Return (lExclui)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M5A120Abre³ Autor ³ Daniel Sobreira       ³ Data ³ 24/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Abertura e Fechamento do Caixa da LOJA                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M5A120Abre()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FirstLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M5A120Abre(cAlias, nReg, cOpc, cSupervisor, lQuiet)

Local cNome  := ""
Local cCaixa := ""

Local dData

Local lOk         := .F.
Local lReturn     := .T.
Local lUsaDisplay := .F.

Local nOpcA := 2

Local oCaixa
Local oData
Local oNome
Local oDlg
Local oAbertura

Default cSupervisor := Space(15)
Default lQuiet := .F.

lUsaDisplay := !Empty(LjGetStation("DISPLAY"))

cCaixa := SLF->LF_COD
cNome  := Capital(SLF->LF_NOME)
dData  := dDataBase
If ValType(cSupervisor) == "A"
   cSupervisor := Space(15)   
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Caixa ja esta aberto  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Empty(SLF->LF_DATAABR) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o usuário tem permissão de abrir/fechar caixa atual ³
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	lReturn:=VerifUsu()
	
	If lReturn

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Verifica Permissao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If LJProFile(2)
		
			// Abrir o Caixa                         
			
			If lUsaDisplay
				DisplayEnv(StatDisplay(), "2C"+ Upper(STR0093) ) //"Tecle <ENTER> para confirmar"
			EndIf	
			
			DEFINE FONT oFont2 NAME "Arial" BOLD SIZE 10,20   
			
			oDlg := MSDIALOG():Create()
			oDlg:cName := "oDlg"
			oDlg:cCaption := OemToAnsi(STR0005)
			oDlg:nLeft := 0
			oDlg:nTop := 0
			oDlg:nWidth := 400
			oDlg:nHeight := 290
			oDlg:lShowHint := .F.
			oDlg:lCentered := .F.
			
			oBmpTop:= TBITMAP():Create(oDlg)
			oBmpTop:cName := "oBmpTop"
			oBmpTop:cCaption := "oBmpTop"
			oBmpTop:nLeft := 10
			oBmpTop:nTop := 10
			oBmpTop:nWidth := 0
			oBmpTop:nHeight := 0
			oBmpTop:lShowHint := .T.
			oBmpTop:lReadOnly := .F.
			oBmpTop:Align := 0
			oBmpTop:lVisibleControl := .T.
			oBmpTop:cResName := "ABRIRCX" 
			oBmpTop:lStretch := .F.
			oBmpTop:lAutoSize := .T.    
			
			oSayTop:= TSAY():Create(oDlg)
			oSayTop:cName := "oSayTop"
			oSayTop:cCaption := "Abertura do Caixa" 
			oSayTop:nLeft := 70
			oSayTop:nTop := 15
			oSayTop:nWidth := 200
			oSayTop:nHeight := 20
			oSayTop:lShowHint := .F.
			oSayTop:lReadOnly := .F.
			oSayTop:Align := 0
			oSayTop:lVisibleControl := .T.
			oSayTop:lWordWrap := .F.                                            
			oSayTop:lTransparent := .F.
			oSayTop:oFont := oFont2 
			oSayTop:nClrText := RGB( 160, 160, 160 )    
			
			oGrp1:= TGROUP():Create(oDlg)
			oGrp1:cName := "oGrp3"
			oGrp1:nLeft := 68
			oGrp1:nTop := 40
			oGrp1:nWidth := 320
			oGrp1:nHeight := 5
			oGrp1:lShowHint := .F.
			oGrp1:lReadOnly := .F.
			oGrp1:Align := 0
			oGrp1:lVisibleControl := .T.    
			
			@ 35, 08 SAY oMessage PROMPT OemToAnsi( STR0096 ) SIZE 176,30 PIXEL Of oDlg
		
			@ 70, 008 SAY OemtoAnsi(STR0007)  SIZE 18, 7 OF oDlg PIXEL	 // Caixa
			@ 70, 099 SAY OemtoAnsi(STR0095)  SIZE 48, 7 OF oDlg PIXEL	 // Data Movimento
			@ 83, 008 SAY OemtoAnsi(STR0009)  SIZE 17, 7 OF oDlg PIXEL	 // Nome
			@ 69, 031 MSGET oCaixa Var cCaixa SIZE 14, 9 WHEN .F. OF oDlg PIXEL
			@ 69, 143 MSGET oData  Var dData  SIZE 41, 9 WHEN .F. OF oDlg PIXEL
			@ 82, 031 MSGET oNome  Var cNome  SIZE 56, 9 WHEN .F. OF oDlg PIXEL
			
			DEFINE SBUTTON FROM 112, 128 TYPE 1 ACTION ( nOpcA := 1,oDlg:End() ) ENABLE OF oDlg 
			DEFINE SBUTTON FROM 112, 161 TYPE 2 ACTION ( nOpcA := 2,oDlg:End() ) ENABLE OF oDlg 
					
			ACTIVATE MSDIALOG oDlg CENTERED				
			
			If nOpcA == 2
				lReturn := .F. 
			Else
				If lUsaDisplay
					DisplayEnv(StatDisplay(), "1C"+" ")
					DisplayEnv(StatDisplay(), "2C"+" ")		
				EndIf		
			EndIf
		              
			If lReturn 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Abre o Caixa	³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cxabre_fecha(SLF->LF_COD,"A")
			EndIf	
		
		Else 	

		    // Usuário / sem permissão para Abrir/Fechar o Caixa. / Atenção
		   If lUsaDisplay
		 		DisplayEnv(StatDisplay(), "2C"+ Upper(STR0088) )		//"Senha invalida ou acesso negado"
			EndIf 
			MsgStop(OemToAnsi(STR0090) + AllTrim(cUsuario()) + OemToAnsi(STR0091), OemToAnsi(STR0089))
			lReturn := .F.
			
		EndIf
	
	EndIf 
		
Else 

	If !lQuiet
		Help(2,"CX_ABERTO",STR0107) //"Caixa já está aberto!"
	EndIf 

EndIf 	
	
Return( lReturn )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M5A120Fecha³ Autor ³ Sergio Silveira       ³ Data ³01/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fechamento do Caixa da LOJA                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M5A120Fecha()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRSTLOJA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M5A120Fecha(cAlias, nReg, cOpc)

Local cNome       := ""
Local cCaixa      := ""

Local dData       := CToD( "" )       

Local lOk         := .F.
Local lRet        := .F.
Local lUsaDisplay := .F.  

Local nOpcA       := 2       

Local oDlgTop
Local oBmpTop
Local oSayTop
Local oGrp1 
Local oCaixa
Local oData
Local oNome 

lUsaDisplay := !Empty(LjGetStation("DISPLAY"))

cCaixa := SLF->LF_COD
cNome  := Capital(SLF->LF_NOME)
dData  := SLF->LF_DATAABR

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se Cx ja esta Fechado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(SLF->LF_DATAFCH)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o usuário tem permissão de abrir/fechar caixa atual ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If VerifUsu()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica Permissao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LJProFile(2)
		
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se Cx ja esta Fechado ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(SLF->LF_DATAFCH)
				Help(2,"CX_FECHADO",STR0108) //"Caixa já está fechado!"
				Return
			Else       
			
				If lUsaDisplay
					DisplayEnv(StatDisplay(), "2C"+ Upper(STR0093) ) //"Tecle <ENTER> para confirmar"
				EndIf	
				
				DEFINE FONT oFont2 NAME "Arial" BOLD SIZE 10,20   
				
				oDlg := MSDIALOG():Create()
				oDlg:cName := "oDlg"
				oDlg:cCaption := OemToAnsi(STR0005)
				oDlg:nLeft := 0
				oDlg:nTop := 0
				oDlg:nWidth := 400
				oDlg:nHeight := 290
				oDlg:lShowHint := .F.
				oDlg:lCentered := .F.
				
				oBmpTop:= TBITMAP():Create(oDlg)
				oBmpTop:cName := "oBmpTop"
				oBmpTop:cCaption := "oBmpTop"
				oBmpTop:nLeft := 10
				oBmpTop:nTop := 10
				oBmpTop:nWidth := 0
				oBmpTop:nHeight := 0
				oBmpTop:lShowHint := .T.
				oBmpTop:lReadOnly := .F.
				oBmpTop:Align := 0
				oBmpTop:lVisibleControl := .T.
				oBmpTop:cResName := "FECHARCX" 
				oBmpTop:lStretch := .T.
				oBmpTop:lAutoSize := .T.    
				
				oSayTop:= TSAY():Create(oDlg)
				oSayTop:cName := "oSayTop"
				oSayTop:cCaption := "Fechamento do Caixa" 
				oSayTop:nLeft := 70
				oSayTop:nTop := 15
				oSayTop:nWidth := 200
				oSayTop:nHeight := 20
				oSayTop:lShowHint := .F.
				oSayTop:lReadOnly := .F.
				oSayTop:Align := 0
				oSayTop:lVisibleControl := .T.
				oSayTop:lWordWrap := .F.                                            
				oSayTop:lTransparent := .F.
				oSayTop:oFont := oFont2 
				oSayTop:nClrText := RGB( 160, 160, 160 )    
				
				oGrp1:= TGROUP():Create(oDlg)
				oGrp1:cName := "oGrp3"
				oGrp1:nLeft := 68
				oGrp1:nTop := 40
				oGrp1:nWidth := 320
				oGrp1:nHeight := 5
				oGrp1:lShowHint := .F.
				oGrp1:lReadOnly := .F.
				oGrp1:Align := 0
				oGrp1:lVisibleControl := .T.    
				
				@ 35, 08 SAY oMessage PROMPT OemToAnsi( STR0099 ) SIZE 176,30 PIXEL Of oDlg
			
				@ 70, 008 SAY OemtoAnsi(STR0007)  SIZE 18, 7 OF oDlg PIXEL	 // Caixa
				@ 70, 099 SAY OemtoAnsi(STR0095)  SIZE 48, 7 OF oDlg PIXEL	 // Data Movimento
				@ 83, 008 SAY OemtoAnsi(STR0009)  SIZE 17, 7 OF oDlg PIXEL	 // Nome
				@ 69, 031 MSGET oCaixa Var cCaixa SIZE 14, 9 WHEN .F. OF oDlg PIXEL
				@ 69, 143 MSGET oData  Var dData  SIZE 41, 9 WHEN .F. OF oDlg PIXEL
				@ 82, 031 MSGET oNome  Var cNome  SIZE 56, 9 WHEN .F. OF oDlg PIXEL
				
				DEFINE SBUTTON FROM 112, 128 TYPE 1 ACTION ( nOpcA := 1,oDlg:End() ) ENABLE OF oDlg 
				DEFINE SBUTTON FROM 112, 161 TYPE 2 ACTION ( nOpcA := 2,oDlg:End() ) ENABLE OF oDlg 
						
				ACTIVATE MSDIALOG oDlg CENTERED				
			
				If nOpcA == 1
					lRet := cxabre_fecha(SLF->LF_COD,"F")
				Else
					lRet := .F. 
				EndIf 		
				
			EndIf 	
			
		Else 
	
		    // Usuário / sem permissão para Abrir/Fechar o Caixa. / Atenção
		   If lUsaDisplay                    
		 		DisplayEnv(StatDisplay(), "2C"+ Upper(STR0088) )		//"Senha invalida ou acesso negado"
			EndIf 
			MsgStop(OemToAnsi(STR0090) + AllTrim(cUsuario()) + OemToAnsi(STR0091), OemToAnsi(STR0089))
			
			lRet := .F. 		
		
		EndIf 				
	
	Else   
	
		lRet := .F. 
			
	EndIf     

Else

	Help(2,"CX_FECHADO",STR0108) //"Caixa já está fechado!"
	lRet := .F. 

EndIf 	

Return( lRet ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³cxabre_fecha  ³ Autor ³ Ricardo Alexandre     ³ Data ³ 18/05/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Abre e ou Fecha o caixa em aberto...                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ cxabre_fecha(1,2)                                              ³±±
±±³          ³          1-  CAIXA a ser fechado ou aberto                     ³±±
±±³          ³          2-  Tipo "A" Abre ou "F" Fecha                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function cxabre_fecha(cCaixa, ctipo)
Local cAlias   := Alias()             // salvo alias atual

lUsaDisplay := !Empty(LjGetStation("DISPLAY"))

If cCaixa <> SLF->LF_NOME
   dbSelectArea("SLF")
   dbSetOrder(1)
   dbSeek(cCaixa)
	dbSelectArea(cAlias)		// restaura o ambiente anterior
Endif

If cTipo=="A"      // (A) Abertura do caixa
   RecLock("SLF",.F.)
   dDataMovto  	 :=SLF->LF_DATAFCH
   SLF->LF_DATAFCH := CtoD("  /  /  ")
   SLF->LF_HORAFCH := "  :  "
   SLF->LF_DATAABR := dDatabase
   SLF->LF_HORAABR := Substr(Time(),1,5)
   MsUnLock()
Endif

If ctipo=="F"      // (F) Fechamento do caixa
   RecLock("SLF",.F.)
   dData:=LF_DATAABR   
   SLF->LF_DATAABR := CtoD("  /  /  ")
   SLF->LF_HORAABR := "  :  "
   SLF->LF_DATAFCH := dDatabase
   SLF->LF_HORAFCH := Substr(Time(),1,5)
   MsUnLock()
Endif

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M5A120Alt³ Autor ³ Daniel Sobreira        ³ Data ³ 19-04-2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua alteração no Caixa Excessão ao CX1 (Caixa Padrão).     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³M5A120Alt                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M5A120Alt(cAlias,nReg,nOpc)

Local lRet     := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario e administrador              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetUserID()=="000000"

	If SLF->LF_COD != "CX1"
		AxAltera(cAlias,nReg,nOpc)
	Else
		If GetMv("MV_INDCXGER")=="1" // indica uso do caixa geral
			Help(2,"N0ALTERA",STR0109,"")	//"Este caixa não pode ser alterado pois é o Caixa principal da Loja" //"Este caixa não pode ser alterado pois é o Caixa principal da Loja"
			lRet := .F.
		Else
			AxAltera(cAlias,nReg,nOpc)
		EndIf
	EndIf
Else
	Aviso(STR0105,STR0106,{'OK'}) //"Atenção"###"Usuário sem permissão para alterar configurações, Solicite ao Administrador!"
EndIf

	
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M5A120Inc³ Autor ³ Daniel Sobreira        ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Inclusão do cadastro de bancos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M5A120Inc()                  								        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                      						     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³FirstLoja   												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M5A120Inc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario e administrador              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetUserID()=="000000"
	AxInclui("SLF","Inclusão",3,,,,"M5A120TudOk()")
Else
	Aviso(STR0105,STR0106,{'OK'}) //"Atenção"###"Usuário sem permissão para alterar configurações, Solicite ao Administrador!"
EndIf
	

Return(NIL)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³VerifUsu ³ Autor ³ Daniel Sobreira        ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao que ira verificar se o usuario atual=usuario do caixa³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³VerifUsu()                  								        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                      						     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³FirstLoja   												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VerifUsu()
Local lReturn :=.T.
Local __cUserID:= GetUserID()

If !(AllTrim(SLF->LF_USU) == __cUserID)
	Help(2,"N0ALTERA",STR0111,"")	//"Este caixa só pode ser aberto/fechado pelo próprio usuario do caixa" 
	lReturn := .F.
EndIf

Return(lReturn)
                                        
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M5A120TudOk³ Autor ³Sergio Silveira       ³ Data ³19.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao a ser disparada apos a inclusao do caixa             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M5A120TudOk()                								        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                      						     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³FirstLoja   												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M5A120TudOk()

Local aArea  := GetArea() 
Local cCx1	 := GetMv("MV_CXLOJA")
Local cCaixa := Substr(cCx1,1,3)+Substr(cCx1,5,5)+Substr(cCx1,11,10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para inclusao do caixa geral da loja    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMv("MV_INDCXGER")=="1" // indica uso do caixa geral

	dbSelectArea("SA6")
	dbSetOrder(1)
	If !DbSeek(cCaixa)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ O Código abaixo foi criado para incluir o Caixa CX1³
		//³ no cadastro de Bancos                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCaixaLoja := xCxLoja()
		
	EndIf
	 	
EndIf

RestArea( aArea ) 

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M5A120Val0 ³ Autor ³ Daniel Sobreira        ³ Data ³26.04.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao de validacao da digitacao do codigo do usuario          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M5A120Val0()                								           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                      						        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³FirstLoja   												                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M5A120Val0()

Local cUserId   := GetUserID()
Local lRet      := .T.       

If AllTrim(M->LF_USU)=="000000"
	lRet:=.F.
	Help(2,"NOUSU",STR0112,STR0113) //"Usuario não permitido!"###"O Administrador não pode ser usuário de Caixa" //"Usuario não permitido!"###"O Administrador não pode ser usuário de Caixa"
EndIf	

If lRet 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o usuario existe                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PswOrder(1)
	lRet := PswSeek(M->LF_USU)
		
	If !lRet 
		Help(2,"NOUSU",STR0114,STR0115) //"Nao existe o codigo de usuario informado."###"Informe um codigo de usuario valido."
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna ao usuario atual                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PswSeek(cUserID)

EndIf 

Return(lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M5A120VldLo³ Autor ³ Thiago Cachello        ³ Data ³08.09.05	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao de validacao dos locais (Armazens) definido pelo usuario³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M5A120VldLoc()       								             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                      						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³FirstLoja   												     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M5A120VldLoc()

Local cLocal    := AllTrim(M->LF_LOCAL)
Local nI		:= 0
Local lRet      := .T.
Local cChar		:= ""
Local cLocalVld := "" 

If !Empty(cLocal)
	For nI:=1 to len(cLocal)
		cChar := Substr(cLocal,nI,1)
		If (ASC(cChar) >= 48 .And. ASC(cChar) <= 57) .Or. ; 	// numeros
		   (ASC(cChar) >= 65 .And. ASC(cChar) <= 90) .Or. ; 	// minusculas
		   (ASC(cChar) >= 97 .And. ASC(cChar) <= 122) .Or. ;	// maiusculas
		   ASC(cChar) == 44 									// virgula
			cLocalVld += cChar
		Else
			lRet:=.F.
			Help(2,"NOST1",STR0118,cChar+STR0119) //"Conteúdo inválido!"###"...  não é um caracter válido, o código do armazem não deve conter caracter especial."
		EndIf 
	Next
	
	If lRet
		cSepVir := ","
		cLinha	:= cLocal+cSepVir
		nPosAnt	:= 1		
		// tratamento dos valores entre virgula		
		While (nPosAtu := At(cSepVir, cLinha)) > 0		                           
			cString := Substr(cLocal, nPosAnt, nPosAtu-1)
			If Len(cString) > 2
				lRet:=.F.
				Help(2,"NOST2",cString+STR0120,STR0121) //" é um armazem inválido!"###"O código do armazem deve conter no máximo 2 posições."
			Else
				lRet:=.F.
				SB2->(dbGoTop())
				While !SB2->(Eof())
					If SB2->B2_LOCAL == cString
						lRet:=.T.
						Exit				
					EndIf 
					SB2->(dbSkip())
				EndDo
				If !lRet
					Help(2,"NOST3",STR0122,STR0123+cString+STR0124) //"Armazem inexistente!"###"O armazem ... não existe no estoque."			
				EndIf		
			EndIf
			cLinha	:= Substr(cLinha,nPosAtu+1,Len(cLinha))
			nPosAnt += nPosAtu
		EndDo
	EndIf 
EndIf
	
Return(lRet)