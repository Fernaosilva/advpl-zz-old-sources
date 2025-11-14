#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±                 
±±ºPrograma    ³AjSXAPD    ºAutor    ³Inovação - RH       º Data ³  29/06/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.       ³ Fonte responsávels pelos ajustas na versão p12.               º±±
±±º            ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ DATA      ³ Chamado     ³  MOTIVO DA ALTERACAO                ³±±
±±ºMatheus M.  ³ 20/09/2016³ TVWCPN      ³ Ajustes para a descrição do browse  ³±±
±±º            ³           ³             ³ na tabela de QUESTÕES não duplicar  ³±±
±±º            ³           ³             ³ os campos.                          ³±±
±±º Isabel N.  ³ 25/04/2017³ DRHPONTP-96 ³Ajuste no campo RD8_HABIL p/ trazer a³±±
±±º            ³           ³             ³RBJ ao invés da RBG na Cons.Padrão.  ³±±
±±º Willian U. ³ 08/06/2017³ DRHPONTP-59 ³Tratamento da máscara de senha       ³±±
±±º            ³           ³             ³(DRHPONTP-334) transferido para o fon³±±
±±º            ³           ³             ³te AjSXAPD.PRW por se tratar de alte ³±±
±±º            ³           ³             ³ração do dicionário e alteração na   ³±±
±±º            ³           ³             ³validação do campo RD0_PERMAD para   ³±±
±±º            ³           ³             ³aceitar vazio.                       ³±±
±±º Willian U. ³ 10/07/2017³ DRHPONTP-29 ³Ajuste no inicializador padrão e no  ³±±
±±º            ³           ³             ³inicializador do browser do campo    ³±±
±±º            ³           ³             ³QO_MEMO (Descrição Detalhada).       ³±±
±±ºIsabel N.   ³ 25/07/2017³DRHPONTP-360 ³Ajuste/Limpeza do fonte para 12.1.17.³±±
±±ºIsabel N.   ³ 02/08/2017³DRHPONTP-1214³Ajuste nos inicializadores do campo  ³±±
±±º            ³           ³             ³RBJ_DHABIL p/considerar filial certa.³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍ±±ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

Main function APDLoad()
Local lRet := .T.
Local aDados := {}

lRet := fChkConv12()
If !lRet
	Return
Endif

// Campo de Descrição Detalhada.
aAdd( aDados, { { 'QO_MEMO' }, {	{ 'X3_RELACAO', 'If(Inclui,"",MSMM(SQO->QO_CODMEM,80))', Nil },	{ 'X3_INIBRW', 'MSMM(SQO->QO_CODMEM,80)', '' } } } )

// Tratamento de máscara do campo senha
aAdd( aDados, { { 'RD0_SENHA' }, { { 'X3_PICTURE',  '@*', Nil } } } )

// Altera a validação do campo RD0_PERMAD para aceitar também vazio
aAdd( aDados, { { 'RD0_PERMAD'}, { { 'X3_VALID', 'Pertence(" /1/2")', NIL } } } )

// Campo de Descrição da Habilidade Relacionada.
aAdd( aDados, { { 'RBJ_DHABIL' }, {	{ 'X3_RELACAO', 'FDesc("RBG",RBJ->RBJ_HABIL,"RBG_DESC",,XFilial("RBG",RBJ->RBJ_FILIAL))', 'FDesc("RBG",RBJ->RBJ_HABIL,"RBG_DESC")' },;
									{ 'X3_INIBRW',  'FDesc("RBG",RBJ->RBJ_HABIL,"RBG_DESC",,XFilial("RBG",RBJ->RBJ_FILIAL))', 'FDesc("RBG",RBJ->RBJ_HABIL,"RBG_DESC")' }}} )

// Campos código de: Aprovador, Substituto e Sub.Prst.Cta no cadastro de Participantes.
aAdd( aDados, { { 'RD0_APROPC' }, { { 'X3_VALID', 'Rd0AproVld()', "Vazio() .Or. (Existcpo('RD0') .And. (M->RD0_APROPC <> M->RD0_CODIGO .OR. GetMV('MV_RESAPRT') == '1'))" } } } )
aAdd( aDados, { { 'RD0_APSUBS' }, { { 'X3_VALID', 'Rd0ApsuVld()', "Vazio() .Or. (Existcpo('RD0') .And. (M->RD0_APSUBS <> M->RD0_CODIGO .OR. GetMV('MV_RESAPRT') == '1'))" } } } )
aAdd( aDados, { { 'RD0_USRPRE' }, { { 'X3_VALID', 'Rd0UsprVld()', "Vazio() .Or. (Existcpo('RD0') .And. M->RD0_USRPRE <> M->RD0_CODIGO)" } } } )

If FindFunction("ENGSX3117")
	EngSX3117(aDados)
EndIf

Return (.T.)