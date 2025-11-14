
#include "PLSA150.CH"
#include "PLSMGER.CH"
#include "PROTHEUS.CH"
#include "COLORS.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSA150  Ё Autor Ё Tulio Cesar           Ё Data Ё 24.04.00 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Digitacao da Movimentacao dos Medicos/Usuarios             Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial.                              Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддедддддддддддддеддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё 25.06.01 Ё XXXX Ё Michele TataЁ Pesquisar Nome do solicitante(A150SOL)Ё╠╠╠
╠╠Ё          Ё      Ё giba        Ё                                       Ё╠╠╠
╠╠Ё 17.07.01 Ё XXXX Ё Tulio Cesar Ё Nova implementacao para possibilitar  Ё╠╠╠
╠╠Ё          Ё      Ё             Ё a divisao de custo do movimento.      Ё╠╠╠
╠╠Ё 05.10.01 Ё XXXX Ё Tulio Cesar Ё Nova implementacao para versao 6.10   Ё╠╠╠
╠╠юддддддддддаддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA150
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define aRotina...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aRotina := MenuDef()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define titulo do programa...                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private cCadastro  := "Atendimento"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Liga F12 da funcao...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetKey(VK_F12,{|a,b| Pergunte("PLA151",.T.) })
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Endereca a funcao de BROWSE                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BD5->(dbSelectArea("BD5"))
BD5->(dbSetOrder (1))
BD5->(dbGoTop())
BD5->(mBrowse(006,001,022,075,"BD5"))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desliga SetKey...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SET KEY VK_F12 TO
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLSA150MOV Ё Autor Ё Tulio Cesar         Ё Data Ё 24.04.00 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Programa de Controle das Movimentacoes                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA150MOV(cAlias,nReg,nOpc)
Local I__f := 0
Local nTrab
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis LOCAL...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL nOpcA   := 0
local AFLAGCTB := {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define dados da getdados...                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE bOK     := {|| nOpca := 1,If(Obrigatorio(aGets,aTela) .And. oGetBD6:TudoOK(),oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) }
PRIVATE bCancel := {||oDlg:End()}
PRIVATE aHeader  := {}
PRIVATE aCols    := {}
PRIVATE aVetTrab := {}
PRIVATE oGetBD6                         
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define dados da Enchoice...                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aTELA[0][0]
PRIVATE aGETS[0]
PRIVATE oEncBD5                                                               
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define dados do dialogo e enchoicebar...                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE oDlg
PRIVATE aButtons := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define dados genericos...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nOpcx    := nOpc
PRIVATE pMoeda   := "@E 99,999,999.99"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define os objetos oSay...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE oSayVTot01
PRIVATE oSayVTot02
PRIVATE oSayIte01
PRIVATE oSayIte02
PRIVATE oSayVGlo01
PRIVATE oSayVGlo02
PRIVATE oSayVLiq01
PRIVATE oSayVLiq02
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta botoes da EnchoiceBar...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aButtons,{"POSCLI"    ,{|| NaoDisp()} , "Financeiro - <F6>"})
aadd(aButtons,{"GROUP"     ,{|| NaoDisp()} , "Contrato - <F7>"})
aadd(aButtons,{"RELATORIO" ,{|| NaoDisp()} , "Glosas - <F8>"})
aadd(aButtons,{"PRODUTO"   ,{|| NaoDisp()} , "Auditoria - <F9>"})
aadd(aButtons,{"EDIT"      ,{|| NaoDisp()} , "Relacionamento - <F10>"})
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta aHeader e aCols...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BD6" TO aHeader For .T.

If nOpc == K_Incluir
	Store COLS Blank "BD6" TO aCols FROM aHeader
Else
   If nOpc <> K_Visualizar
      If ! PLMOVCRE(BD5->BD5_CODCRE,BD5->BD5_ANO,BD5->BD5_MES,.T.)
         Return
      Endif   
   Endif   

	BD6->(DbSetOrder(1))
	If	! BD6->(DbSeek(xFilial("BD6")+BD5->(BD5_ANO+BD5_MES+BD5_NUMMOV)))
	   HELP("",1,"PLA150ITN")
	   Return
   Else	
		Store COLS "BD6" TO aCols FROM aHeader VETTRAB aVetTrab While xFilial("BD6") = BD6->BD6_FILIAL .And. BD6->(BD6_ANO+BD6_MES+BD6_NUMMOV) == BD5->(BD5_ANO+BD5_MES+BD5_NUMMOV)
	
		If Len(aCols) == 0
    	   HELP("",1,"PLA150ITN")
   	   Return
      Endif 	
	Endif	
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Copia dados da enchoice de acordo com a opcao escolhida...               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpcx == K_Incluir
   Copy "BD5" To Memory Blank
Else
   Copy "BD5" To Memory
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se nao for inclusao posiciono no usuario e contrato...                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpc <> K_Incluir
   BA1->(DbSetOrder(2))
   BA1->(DbSeek(xFilial("BA1")+BD5->(BD5_CODINT+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG)))
   
   BA3->(DbSetOrder(1))
   BA3->(DbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Dialogo...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 000, 000 TO 600, 800 OF GetWndDefault() PIXEL
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Gruop de objetos...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 012, 001 GROUP oGrupo TO 097, 190 PIXEL OF oDlg
@ 012, 192 GROUP oGrupo TO 097, 394 PIXEL OF oDlg
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Operadora  ...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 017, 005 GROUP oGrupoInt TO 034, 187 PIXEL OF oDlg LABEL " Operadora "  COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(024,;
          008,;
          { || TransForm(M->BD5_CODINT,"@R !.!!!") },+;
          030,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE,;
          "oSayInst")
PLSSAYESP(024,;
          045,;
          { || M->BD5_DESINT },+;
          170,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Empresa/Grupo...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 037, 005 GROUP oGrupo TO 054, 187 PIXEL OF oDlg LABEL " Empresa "   COLOR CLR_HBLUE, CLR_HRED             
PLSSAYESP(044,;
          008,;
          { || M->BD5_CODEMP },+;
          030,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
PLSSAYESP(044,;
          045,;
          { || M->BD5_NOMEMP },+;
          170,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Usuario...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 057, 005 GROUP oGrupo TO 074, 187 PIXEL OF oDlg LABEL " Credenciado "     COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(064,;
          008,;
          { || M->BD5_CODCRE                     },+;
          030,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
PLSSAYESP(064,;
          045,;
          { || M->BD5_NOMCRE },+;
          170,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Credenciado                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 077, 005 GROUP oGrupo TO 094, 187 PIXEL OF oDlg LABEL " Local de Atendimento "         COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(084,;
          008,;
          { || M->BD5_CODLOC },+;
          030,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
PLSSAYESP(084,;
          045,;
          { || M->BD5_DESLOC },+;
          170,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Usuario...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 017, 196 GROUP oGrupo TO 035, 390 PIXEL OF oDlg LABEL " Usuario "         COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(024,;
          201,;
          { || M->BD5_MATRIC+" - "+M->BD5_TIPREG+"  "+AllTrim(M->BD5_NOMUSR) },+;
          250,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Data do Contrato...                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 037, 196 GROUP oGrupo TO 054, 237 PIXEL OF oDlg LABEL " Data Contrato "         COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(044,;
          201,;
          { || M->BD5_DTCONT },+;
          030,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Data Nascimento...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 037, 239 GROUP oGrupo TO 054, 310 PIXEL OF oDlg LABEL " Data Nascimento / Idade "         COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(044,;
          245,;
          { || dtoc(M->BD5_DATNAS)+Space(03)+AllTrim(Str(M->BD5_IDUSER))+" ano(s)" },+;
          060,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Grau de parentesco...                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 037, 312 GROUP oGrupo TO 054, 390 PIXEL OF oDlg LABEL " Grau Parentesco "         COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(044,;
          318,;
          { || M->BD5_GRAUPA },+;
          030,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Plano...                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 057, 196 GROUP oGrupo TO 074, 390 PIXEL OF oDlg LABEL " Plano/Produto "         COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(064,;
          200,;
          { || TransForm(M->BD5_CODPLA,"@R !.!!!-!!!!")+" - "+M->BD5_DESPLA },+;
          060,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Nome do Pai...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 077, 196 GROUP oGrupo TO 094, 390 PIXEL OF oDlg LABEL " Nome dos Pais "         COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(084,;
          200,;
          { || AllTrim(M->BD5_PAI)+"              "+AllTrim(M->BD5_MAE) },+;
          100,;
          006,;
          oDlg,;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Nome do Mae...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//@ 057, 196 GROUP oGrupo TO 035, 390 PIXEL OF oDlg LABEL " Nome do Mae "         COLOR CLR_HBLUE, CLR_HRED       
//PLSSAYESP(084,;
//          200,;
//          { || "MARIA DA SILVA" },+;
 //         030,;
  //        006,;
   //       oDlg,;
    //      AdvFont,;
     //     CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Folder da composicao...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 180,001 FOLDER oFolder     SIZE 390,103 OF oDlg PIXEL	PROMPTS	"Itens da Guia","Composicao do Item","Glosas"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria Enchoice e GetDados...                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
oEncBD5 := BD5->(MSMGET():New(cAlias,nReg,nOpcx,,,,,{100,001,175,392},,,,,,oDlg,,,.F.))

oGetBD6 := TPLSBRW():New(001,001,385,060,nil  ,oFolder:aDialogs[1],nil    , nil ,nil    ,nil   ,nil, .T.   , nil  ,.T.   ,nil   ,aHeader,aCols,.F.,"BD6",nOpcx,"Itens da Guias")
oGetBD6:cVldLine := 'PLSA150Tot()'
oGetBD6:cVldDel  := 'PLSA150Tot()'                                           
oGetBD6:oBrowse:cDelOK   := 'PLSA150Tot()'
oGetBD6:oBrowse:cLinhaOK := 'PLSA150Tot()'
oGetBD6:oBrowse:cTudoOK  := 'PLSA150Tot()'
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Qtd Itens da Guia...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 065, 002 GROUP oGrupo TO 084, 030 PIXEL OF oFolder:aDialogs[1] LABEL " Itens " COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(072,;
          017,;
          { || AllTrim(Str(M->BD5_ITENS)) },+;
          220,;
          006,;
          oFolder:aDialogs[1],;
          AdvFont,;
          CLR_HBLUE,;
          "oSayIte01")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valor total da guia...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 065, 033 GROUP oGrupo TO 084, 075 PIXEL OF oFolder:aDialogs[1] LABEL " Total Bruto " COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(072,;
          039,;
          { || "R$"+TransForm(M->BD5_TOTGUI,pMoeda) },+;
          220,;
          006,;
          oFolder:aDialogs[1],;
          AdvFont,;
          CLR_HBLUE,;
          "oSayVTot01")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valor das glosas...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 065, 078 GROUP oGrupo TO 084, 120 PIXEL OF oFolder:aDialogs[1] LABEL " Glosas " COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(072,;
          084,;
          { || "R$"+TransForm(M->BD5_TOTGLO,pMoeda) },+;
          220,;
          006,;
          oFolder:aDialogs[1],;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valor das glosas...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 065, 123 GROUP oGrupo TO 084, 165 PIXEL OF oFolder:aDialogs[1] LABEL " Total Liquido " COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(072,;
          129,;
          { || "R$"+TransForm(M->BD5_TOTLIQ,pMoeda) },+;
          220,;
          006,;
          oFolder:aDialogs[1],;
          AdvFont,;
          CLR_HBLUE,;
          "oSayVLiq01")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Data da Utilizacao...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 065, 210 GROUP oGrupo TO 084, 253 PIXEL OF oFolder:aDialogs[1] LABEL " Data Utilizacao " COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(072,;
          216,;
          { || M->BD5_DATPRO },+;
          220,;
          006,;
          oFolder:aDialogs[1],;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Data Base do Sistema...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 065, 255 GROUP oGrupo TO 084, 297 PIXEL OF oFolder:aDialogs[1] LABEL " DataBase " COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(072,;
          261,;
          { || dDataBase },+;
          220,;
          006,;
          oFolder:aDialogs[1],;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Operador...                                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 065, 300 GROUP oGrupo TO 084, 384 PIXEL OF oFolder:aDialogs[1] LABEL " Operador(a) " COLOR CLR_HBLUE, CLR_HRED       
PLSSAYESP(072,;
          304,;
          { || PLRETOPE() },+;
          220,;
          006,;
          oFolder:aDialogs[1],;
          AdvFont,;
          CLR_HBLUE)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Executa funcao para totalizar guia...                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSA150TOT(.T.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativa Dialogo...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOK,bCancel,.F.,aButtons)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gravacao dos dados...                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nOpca == K_OK
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Trata a inclusao ou alteracao...                                         Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If nOpc == K_Incluir .Or. nOpc == K_Alterar
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Protecao do sistema para nao gravar numeros iguais.                      Ё
      //Ё Enquanto nao gravar todos os dados nao permite que outras estacoes       Ё
      //Ё gravem tb...                                                             Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nOpc == K_Incluir
         SX6->(DbSetOrder(1))
         If SX6->(DbSeek(xFilial("SX6")+"MV_PLDIADB"))
            While ! SX6->(RecLock("SX6",.F.)) ; Enddo
            nRecSX6 := SX6->(Recno())
         Endif   
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Inicio da Transacao...                                                   Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      Begin Transaction
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Cabecalho da movimentacao...                                             Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      IF nOpc == K_Incluir
         M->BD5_NUMMOV := PLNUMMOV(M->BD5_ANO,M->BD5_MES)
      Endif

      PLUPTENC("BD5",nOpc)
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Itens da movimentacao...                                                 Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      aChave := {}
      aadd(aChave,{"BD6_MES",M->BD5_MES})         
      aadd(aChave,{"BD6_ANO",M->BD5_ANO})         
      aadd(aChave,{"BD6_NUMMOV",M->BD5_NUMMOV})
      
      If EXISTBLOCK("PLS150UPT")
         aTrab := EXECBLOCK("PLS150UPT",.F.,.F.)
         nTrab := 0
         For nTrab := 1 To Len(aTrab)
             aadd(aChave,aTrab[nTrab])
         Next
      Endif
      
      PLUPTCOLS("BD6",oGetBD6:aCols,oGetBD6:aHeader,aVetTrab,nOpc,aChave)      
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Fim da Transacao...                                                      Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      End Transaction
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Protecao do sistema para nao gravar numeros iguais.                      Ё
      //Ё Enquanto nao gravar todos os dados nao permite que outras estacoes       Ё
      //Ё gravem tb...                                                             Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nOpc == K_Incluir
         SX6->(DbGoTo(nRecSX6))
         SX6->(MsUnLock())
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Ponto de entrada apos a inclusao da guia...                              Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If nOpc == K_Incluir
         If ExistBlock("PLSA150INC")
            ExecBlock("PLSA150INC",.F.,.F.)
         Endif   
      Endif
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Contabilizacao...                                                        Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If .F.
         //__HeadProva[5] := 1
         nTotal   := 0
         cPadrao  := "001"        
         nHdlPrv  := 0
         cArquivo := ""         
         cLote    := "999999"
         lDigita  := .T.                                       
         Aglutina := .T.              
         cDoc     := "00"
         lPadrao  := VerPadrao(cPadrao)       // descobrir o LP
         __HeadProva := {1,1,1,1,1}
         If lPadrao .and. nHdlPrv == 0  		// so a primeira vez cria o Handle
            nHdlPrv:=HeadProva(cLote,"PLSA150",Substr(cUsuario,7,6),@cArquivo)
         Endif

         nTotal+=DetProva(nHdlPrv,cPadrao,"PLSA150",cLote,,,,,,,,@AFLAGCTB, RetArrCTL(cPadrao))		// Chama um LP

         RodaProva(nHdlPrv,nTotal)    // Fecha a Handle
         cA100Incl(cArquivo,nHdlPrv,3,cLote,lDigita,Aglutina)			// Executa o Lancamento Contabil
      Endif   
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Trata a Exclusao...                                                      Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   ElseIf nOpc == K_Excluir
          //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
          //Ё Grava cabecalho da movimentacao...                                       Ё
          //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          PLUPTENC("BD5",nOpc)
          //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
          //Ё Grava Itens da movimentacao...                                           Ё
          //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          PLUPTCOLS("BD6",oGetBD6:aCols,oGetBD6:aHeader,aVetTrab,nOpc)      
   Endif	
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera Sets Keys...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//???????
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina de Movimentacao...                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PL150EDT Ё Autor Ё Tulio Cesar           Ё Data Ё 24.04.00 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Valida a edicao de campo. (X3_WHEN) BD5_CODCRE,BD5_CONREG  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PL150EDT()
Return(Empty(M->BD5_CODCRE).And.Empty(M->BD5_CONREG))
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLSA150TO  | Autor Ё Tulio Cesar         Ё Data Ё 24.04.00 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Calcula totais da guia.                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA150Tot(lVisual)
LOCAL nCont   := 0
LOCAL nPosTot := PLRETPOS("BD6_VALTOT",aHeader)
LOCAL nTotAux := 0
LOCAL nQtdAux := 0

DEFAULT lVisual := .F.

For nCont := 1 To Len(aCols)
    If ! aCols[nCont,Len(aHeader)+1]
       If lVisual
          nTotAux += aCols[nCont,nPosTot]       
       Else
          If nCont <> n .Or. Type('M->BD6_VALTOT') <> "N"
             nTotAux += aCols[nCont,nPosTot]
          Else
             nTotAux += M->BD6_VALTOT
          Endif   
       Endif      
       nQtdAux ++
    Endif   
Next

M->BD5_TOTGLO := 0
M->BD5_TOTGUI := nTotAux
M->BD5_TOTLIQ := nTotAux - 0
M->BD5_ITENS  := nQtdAux

lRefresh := .T.
oEncBD5:oBox:Refresh()

oSayVLiq01:Refresh()
oSayVLiq02:Refresh()

Return(.T.)

Function PLSSAYESP(nLin,nCol,cDado,nAte,nSize,oDlg,oFonte,oCor,cObj)

If ValType(cObj) <> "C"
   @ nLin, nCol          Say oObSay01 PROMPT Eval(cDado) SIZE nAte, nSize OF oDlg PIXEL COLOR oCor
   @ nLin+0.6, nCol+0.45 Say oObSay02 PROMPT Eval(cDado) SIZE nAte, nSize OF oDlg PIXEL 
Else
   @ nLin, nCol          Say &cObj PROMPT Eval(cDado) SIZE nAte, nSize OF oDlg PIXEL COLOR oCor
   _cObj := StrTran(cObj,"01","02")
   @ nLin+0.6, nCol+0.45 Say &_cObj PROMPT Eval(cDado) SIZE nAte, nSize OF oDlg PIXEL
Endif   

Return


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLSSOL   Ё Autor Ё Michele Tatagiba      Ё Data Ё 21.06.01 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Botao para pesquisar solicitantes e credenciados por nome..Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁTulio     Ё Permitir ser reutilizado em diversos pontos no sistema.    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSSOL()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cNomSol    := Space(40)
PRIVATE oDlgSol
PRIVATE oSaySol                      
PRIVATE lConfirm   := .F.
PRIVATE cRet       := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Dados da GetDados...                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aOldCols   := aCols
PRIVATE aOldHeader := aHeader
If ValType(n) <> "U"
   PRIVATE nOldn      := n
Endif

PRIVATE aCols      := {}
PRIVATE aHeader    := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta aHeader e aCols...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Store Header "BB0" TO aHeader For Alltrim(SX3->X3_CAMPO) $ "BB0_NOME,BB0_ESTADO,BB0_NUMCR,BB0_CODSIG"

Store COLS Blank "BB0" TO aCols FROM aHeader
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define dialogo...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlgSol TITLE "Pesquisa de Solicitantes por Nome " FROM 008.2,010.3 TO 025,090 OF GetWndDefault()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta objeto que recebera o nome a ser pesquisado...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ 007,005 SAY oSaySol PROMPT "Nome do Solicitante    "  SIZE 220,010 OF oDlgSol PIXEL COLOR CLR_HBLUE 
@ 006,065 MSGET cNomSol                                 SIZE 220,010 OF oDlgSol PIXEL PICTURE "@!" VALID PLSA150Pq(AllTrim(cNomSol))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Browse...                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsGetDados():New(030,005,100,356,K_Visualizar,".T.",".T.",,.T.,,,,500,,,,,oDlgSol)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define botoes da tela...                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE SBUTTON FROM 105,005 TYPE 1  ACTION {|| lConfirm := .T., oDlgSol:End() } ENABLE OF oDlgSol
DEFINE SBUTTON FROM 105,050 TYPE 2  ACTION {|| oDlgSol:End() }                   ENABLE OF oDlgSol
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativa o Dialogo...                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ACTIVATE MSDIALOG oDlgSol CENTERED
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura dados...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSigla  := aCols[n,PLRETPOS("BB0_CODSIG")]
cCrm    := aCols[n,PLRETPOS("BB0_NUMCR")]
cEstado := aCols[n,PLRETPOS("BB0_ESTADO")]
cNomSol := aCols[n,PLRETPOS("BB0_NOME")]
aCols   := aOldCols
aHeader := aOldHeader
If ValType(n) <> "U"
   n := nOldn
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno da Funcao...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return({cEstado,cSigla,cCrm,cNomSol})


Function PLSA150Pq(cNomSol)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Limpa aCols...                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCols := {}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa no Profissional de Saude ...                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BB0->(DbSetOrder(2))

If BB0->(DbSeek(xFilial("BB0")+cNomSol))
   While ! BB0->(Eof()) .And. xFilial("BB0")+Subs(BB0->BB0_NOME,1,Len(cNomSol)) == xFilial("BB0")+cNomSol
         aadd(aCols,{BB0->BB0_ESTADO,BB0->BB0_CODSIG,BB0->BB0_NUMCR,BB0->BB0_NOME,.F.})
   BB0->(DbSkip())
   Enddo
Endif       
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa resultado da pesquisa...                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aCols) == 0
	Store COLS Blank "BB0" TO aCols FROM aHeader
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(.T.)

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁMenuDef   Ё Autor Ё Darcio R. Sporl       Ё Data Ё27/12/2006Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Utilizacao de menu Funcional                               Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠Ё          Ё                                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   ЁArray com opcoes da rotina.                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁParametros do array a Rotina:                               Ё╠╠
╠╠Ё          Ё1. Nome a aparecer no cabecalho                             Ё╠╠
╠╠Ё          Ё2. Nome da Rotina associada                                 Ё╠╠
╠╠Ё          Ё3. Reservado                                                Ё╠╠
╠╠Ё          Ё4. Tipo de Transa┤└o a ser efetuada:                        Ё╠╠
╠╠Ё          Ё		1 - Pesquisa e Posiciona em um Banco de Dados           Ё╠╠
╠╠Ё          Ё    2 - Simplesmente Mostra os Campos                       Ё╠╠
╠╠Ё          Ё    3 - Inclui registros no Bancos de Dados                 Ё╠╠
╠╠Ё          Ё    4 - Altera o registro corrente                          Ё╠╠
╠╠Ё          Ё    5 - Remove o registro corrente do Banco de Dados        Ё╠╠
╠╠Ё          Ё5. Nivel de acesso                                          Ё╠╠
╠╠Ё          Ё6. Habilita Menu Funcional                                  Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function MenuDef()
Private aRotina := {	{ STR0004 ,'AxPesqui'   , 0 , K_Pesquisar  ,0 ,.F.},; //'Pesquisar'
                      { STR0005 ,'PLSA150MOV' , 0 , K_Visualizar ,0 ,Nil},; //'Visualizar'
                      { STR0006 ,'PLSA150MOV' , 0 , K_Incluir    ,0 ,Nil},; //'Incluir'
                      { STR0007 ,'PLSA150MOV' , 0 , K_Alterar    ,0 ,Nil},; //'Alterar/Glosar'
                      { STR0008 ,'PLSA150MOV' , 0 , K_Excluir    ,0 ,Nil} } //'Excluir'
Return(aRotina)