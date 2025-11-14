#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#Include "COLORS.CH"
*
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUQDO04  ³AUTOR: ³Luiz Cesar             ³DATA: ³ 15/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Browse para Aprovacao de Melhorias.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Controle de Documentos  - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³13/02/08³ Tratamento para pendencia p/ outro Superior  ³±±
±±³Luiz Cesar     ³20/02/08³ Revisao tratamento para administradores      ³±± 
±±³ Katia (JMJ)   ³13/06/08³ Alterada a variavel cusuario p/cusername,    Ù±±
±±                ³        ³ devido a conversao para o P10.               Ù±±
±±³Luiz Cesar     ³31/10/08³ Inserir Pesquisa                             ³±± 
±±³Luiz Cesar     ³11/05/09³ Utiliza CTT para Centro de custo             ³±± 
±±³Luiz Cesar     ³19/05/09³ Criacao de Status de Melhorias Inativas      ³±± 
±±³Luiz Cesar     ³14/12/09³ Filtra os tipos de melhorias a exibir        ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

USER FUNCTION ALUQDO04()

Local _aCores    := {	{"PA8->PA8_A_ST = 'A'", "BR_AZUL"    },; 
   						{"PA8->PA8_A_ST = 'R'", "BR_VERMELHO"},;
   						{"PA8->PA8_A_ST = ' ' .AND. PA8->PA8_A_DT < _dInativas", "BR_LARANJA"	},;
   						{"PA8->PA8_A_ST = ' ' .AND. PA8->PA8_A_CSUP<>_cCodSup" , "BR_AMARELO"	},;
   						{"PA8->PA8_A_ST = ' '", "BR_VERDE"	}}

Local _cIndex
Local _cChave
Local _cFiltro

// Variaveis de Controle dos Filtros
Local _aFiltStatus := {	".T. ",;
   						"PA8->PA8_A_ST = ' ' .AND. PA8->PA8_A_CSUP=_cCodSup .AND. PA8->PA8_A_DT > _dInativas ",;
                        "PA8->PA8_A_ST = 'A'",; 
   						"PA8->PA8_A_ST = 'R'",;
   						"PA8->PA8_A_ST = ' ' .AND. PA8->PA8_A_DT < _dInativas",;
   						"PA8->PA8_A_ST = ' ' .AND. PA8->PA8_A_DT > _dInativas .AND. PA8->PA8_A_CSUP<>_cCodSup" }

Local _aDescStatus := {"TODAS",;
                       "PENDENTE",;
                       "APROVADO",;
				       "REJEITADO",;
				       "INATIVAS",;
				       "PENDENTE PARA OUTRO SUPERIOR"}

Local _nOp := 1

Local _oDlglist

//Declaracao da variaveis utilizadas no programa

Private _ctexto
Private _cSup
Private _ccusto
Private _cTipom

// Luiz Cesar - 19/05/2009 - Criacao de Melhorias inativas
Private _dInativas := ctod(GETMV("CE_INMELH"))

// Luiz Cesar - 19/05/2009 - Criacao de Data de Fechamento
Private _dfechM := ctod(GETMV("CE_FMELH"))
      
cCadastro := "MELHORIAS " 
// Monta arrays                                              
aRotina := {; 
           { "Pesquisar"  , "AxPesqui"            , 0 , 1 },;
           { "Consulta"   , "U_QDO04C"           , 0 , 2 },; 
           { "Aprova"     , "U_QDO04A"           , 0 , 3 },;
           { "Rejeita"    , "U_QDO04R"           , 0 , 4 },; 
           { "Estorna"    , "U_QDO04E"           , 0 , 5 },;
          { "Legenda"    , "U_QD004L"           , 0 , 8 }}   
*                                                         

_cADMELH := GETMV("CE_ADMELH")

/*
  Luiz Cesar - 20/02/2008 - Acrescido tratamento para administradores que nao sejam aprovadores
*/
PA6->(dbsetorder(2))
IF !PA6->(dbseek(xFilial("PA6")+__cUserID)) .and. !UPPER(alltrim(cUserName))$UPPER(_cADMELH)
    Alert("Usuario não cadastrado como Aprovador de Melhorias")    
    Return
endif                                                          

_cCodSup := PA6->PA6_A_MATR

// FILTRA MELHORIAS

DbSelectArea("PA8")
DbSetOrder(1)

// Luiz Cesar - 14/12/2009 - Filtra os tipos de melhorias para exibicao
                               
DEFINE MSDIALOG _oDlglist FROM 5, 5 TO 17, 50 TITLE  "Escolha Status da Melhoria"

@	.5, 2 LISTBOX _nOp ITEMS _aDescStatus SIZE 150 , 55 Font _oDlglist:oFont
DEFINE SBUTTON FROM 068,112	TYPE 1 ACTION (_lOk := .T.,_oDlglist:End()) ENABLE OF _oDlglist
DEFINE SBUTTON FROM 068,139.1 TYPE 2 ACTION (_lOk := .F.,_oDlglist:End()) ENABLE OF _oDlglist

ACTIVATE MSDIALOG _oDlglist CENTERED
If !_lOk
	Return Nil
Endif

_cFiltStatus := _aFiltStatus[_nop]

// USUARIOS QUE NAO SEJAM NIVEL 4 OU NAO SEJAM ADMINISTRADORES DE MELHORIAS SERAO FILTRADAS AS SUAS MELHORIAS

If !UPPER(alltrim(cUserName))$UPPER(_cADMELH) .AND. PA6->PA6_A_NIV<>"4" 
   _cIndex	:= CriaTrab(nil,.f.)
   _cChave	:= IndexKey()    

   _cFiltro := 'PA8_A_CSUP ="'+_cCodSup+'" .AND. PA8_FILIAL="'+XFILIAL("PA8")+'"'+ ' .AND. dtos(PA8_A_DT) >"'+dtos(_dFechM)+'"' 
   _cFiltro += ' .AND. '+_cFiltStatus
   IndRegua("PA8",_cIndex,_cChave,,_cFiltro,"Selecionando Registros...")


elseif UPPER(alltrim(cUserName))$UPPER(_cADMELH) .or. PA6->PA6_A_NIV="4"
   _cIndex	:= CriaTrab(nil,.f.)
   _cChave	:= IndexKey()    

   _cFiltro := 'PA8_FILIAL="'+XFILIAL("PA8")+'"'+ ' .AND. dtos(PA8_A_DT) >"'+dtos(_dFechM)+'"' 
   _cFiltro += ' .AND. '+_cFiltStatus
   IndRegua("PA8",_cIndex,_cChave,,_cFiltro,"Selecionando Registros...")
Endif   

DbGoTop()      

*
MBROWSE(06,01,22,75,"PA8",,,,,, _aCores)
*
Return                                                           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³QDO04F    ³AUTOR: ³Luiz Cesar             ³DATA: ³ 15/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ FUNCAO PARA FILTRAR  DA MELHORIA                           ³±±
±±                                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Controle de Documentos  - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
User Function QDO04F()


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³QDO04C    ³AUTOR: ³Luiz Cesar             ³DATA: ³ 15/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ FUNCAO PARA CONSULTA DA MELHORIA                           ³±±
±±                                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Controle de Documentos  - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
User Function QDO04C()

Local _nTam 
Local _aTamM  := TAMSX3("PA8_A_DSCM")
Local _aTamJ  := TAMSX3("PA8_A_VDSJ")

_nTamM := _atamM[1]                                  
_nTamJ := _atamJ[1]                                  

_cDescM := MSMM(PA8->PA8_A_CDSC,_nTamM)
_cDescJ := MSMM(PA8->PA8_A_DSCJ,_nTamJ)
_cSup   := PA8->PA8_A_CSUP
_cCusto := PA8->PA8_A_CC
_cTipom := PA8->PA8_A_TPM

U_TELAAPROV("2")

return (.t.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³QDO04I    ³AUTOR: ³Luiz Cesar             ³DATA: ³ 15/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ FUNCAO PARA ALTERACAO DA MELHORIA                          ³±±
±±                                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Controle de Documentos  - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
User Function QDO04A()

Local _nTam 
Local _aTam  := TAMSX3("PA8_A_DSCM")
Local _cStatus
Local _aTamM  := TAMSX3("PA8_A_DSCM")
Local _aTamJ  := TAMSX3("PA8_A_VDSJ")

_nTamM := _atamM[1]                                  
_nTamJ := _atamJ[1]                                  

_cDescM := MSMM(PA8->PA8_A_CDSC,_nTamM)
_cDescJ := MSMM(PA8->PA8_A_DSCJ,_nTamJ)

_cSup   := PA8->PA8_A_CSUP

/*
  Luiz Cesar - 13/02/08 - Tratamento pendencia para outro superior
*/  
                                            
if PA8->PA8_A_ST<>' ' 

   _cstatus := "MELHORIA - "+ IF(PA8->PA8_A_ST='A',"APROVADA","REJEITADA")
   Aviso(_cStatus,_cstatus + " nao podera ser efetuada a aprovacao",{"OK"})
   Return (.t.)       
Elseif PA8->PA8_A_ST=' ' .AND. PA8->PA8_A_DT<_dInativas
// Luiz Cesar 19/05/09 - Tratamento pendencias inativas       
       Aviso("MELHORIA INATIVA","Melhoria Inativa",{"OK"})
       Return (.t.)
Elseif PA8->PA8_A_ST=' ' .AND. PA8->PA8_A_CSUP<>_cCodSup   
       Aviso("MELHORIA PENDENTE","Melhoria Pendente para outro Superior",{"OK"})
       Return (.t.)           
endif

_cCusto := PA8->PA8_A_CC
_cTipom := PA8->PA8_A_TPM 
if U_TELAAPROV("3")

   if Reclock("PA8",.F.)
      PA8->PA8_A_ST := "A"
      PA8->PA8_A_DTJ  := DDATABASE
      PA8->PA8_A_CSUP := _cSup
      MSMM(PA8->PA8_A_DSCJ,_nTamJ,,_cDescJ,1,,,"PA8","PA8_A_DSCJ")
      MsUnlock()
   endif
Endif

return (.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³QDO04R    ³AUTOR: ³Luiz Cesar             ³DATA: ³ 15/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ FUNCAO PARA ALTERACAO DA MELHORIA                          ³±±
±±                                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Controle de Documentos  - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
User Function QDO04R()

Local _nTam 
Local _aTam  := TAMSX3("PA8_A_DSCM")
Local _cStatus
Local _aTamM  := TAMSX3("PA8_A_DSCM")
Local _aTamJ  := TAMSX3("PA8_A_VDSJ")

_nTamM := _atamM[1]                                  
_nTamJ := _atamJ[1]                                  

_cDescM := MSMM(PA8->PA8_A_CDSC,_nTamM)
_cDescJ := MSMM(PA8->PA8_A_DSCJ,_nTamJ)

_cSup   := PA8->PA8_A_CSUP

if PA8->PA8_A_ST<>' '

   _cstatus := "MELHORIA - "+ IF(PA8->PA8_A_ST='A',"APROVADA","REJEITADA")
   Aviso(_cStatus,_cstatus + " nao podera ser efetuada a rejeicao",{"OK"})
   Return (.t.)    
   
// Luiz Cesar 14/05/09 - Tratamento pendencias inativas       
Elseif PA8->PA8_A_ST=' ' .AND. PA8->PA8_A_DT<_dInativas
       Aviso("MELHORIA INATIVA","Melhoria Inativa",{"OK"})
       Return (.t.)
Elseif PA8->PA8_A_ST=' ' .AND. PA8->PA8_A_CSUP<>_cCodSup   
       Aviso("MELHORIA PENDENTE","Melhoria Pendente para outro Superior",{"OK"})
       Return (.t.)

endif

_cCusto := PA8->PA8_A_CC
_cTipom := PA8->PA8_A_TPM 
if U_TELAAPROV("4")

   if Reclock("PA8",.F.)
      PA8->PA8_A_ST := "R"
      PA8->PA8_A_DTJ  := DDATABASE
      PA8->PA8_A_CSUP := _cSup
      MSMM(PA8->PA8_A_DSCJ,_nTamJ,,_cDescJ,1,,,"PA8","PA8_A_DSCJ")
      MsUnlock()
   endif
Endif

return (.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³QDO04R    ³AUTOR: ³Luiz Cesar             ³DATA: ³ 15/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ FUNCAO PARA ALTERACAO DA MELHORIA                          ³±±
±±                                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Controle de Documentos  - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
User Function QDO04E()

Local _nTam 
Local _aTam  := TAMSX3("PA8_A_DSCM")
Local _cStatus
Local _aTamM  := TAMSX3("PA8_A_DSCM")
Local _aTamJ  := TAMSX3("PA8_A_VDSJ")

_nTamM := _atamM[1]                                  
_nTamJ := _atamJ[1]                                  

_cDescM := MSMM(PA8->PA8_A_CDSC,_nTamM)
_cDescJ := MSMM(PA8->PA8_A_DSCJ,_nTamJ)

_cSup   := PA8->PA8_A_CSUP

if PA8->PA8_A_ST=' '

   _cstatus := "MELHORIA nao Aprovada ou Rejeitada"
   Aviso(_cStatus,_cstatus + " nao podera ser efetuado o estorno",{"OK"})
   Return (.t.)

endif

_cCusto := PA8->PA8_A_CC
_cTipom := PA8->PA8_A_TPM 
if U_TELAAPROV("5")

   if Reclock("PA8",.F.)
      PA8->PA8_A_ST   := " "
      PA8->PA8_A_DTJ  := ctod(' ')
      PA8->PA8_A_CSUP := _cSup
      MsUnlock()
      SYP->(dbsetorder(1))
      IF SYP->(dbseek(xfilial("SYP")+PA8->PA8_A_DSCJ))
         While !SYP->(EOF()) .AND. SYP->YP_CHAVE = PA8->PA8_A_DSCJ 
               if SYP->(Reclock("SYP",.f.))
                  SYP->(dbDelete())
                  MsUnlock()         
               endif
               SYP->(dbskip())
         End      
      endif
   endif
Endif

return (.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³QDO04L    ³AUTOR: ³Luiz Cesar             ³DATA: ³ 15/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ FUNCAO PARA IDENTIFICACAO DA LEGENDA                       ³±±
±±                                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Controle de Documentos  - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
User Function QD004L()

// Luiz Cesar - 14/05/2009 - Melhorias Inativas
BrwLegenda(cCadastro,"Legenda",{	{"BR_VERDE"		,"PENDENTE"   },;
                                    {"BR_AZUL"		,"APROVADO"},;
									{"BR_VERMELHO" 	,"REJEITADO" },;
									{"BR_LARANJA" 	,"INATIVAS" },;
									{"BR_AMARELO" 	,"PENDENTE PARA OUTRO SUPERIOR" }})      

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³TELAAPROV ³AUTOR: ³Luiz Cesar             ³DATA: ³ 15/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ FUNCAO PARA DIGITACAO DOS DADOS DA MELHORIA                ³±±
±±                                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Controle de Documentos  - CROWN Embalagens                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
User Function TELAAPROV(_cOpcao)

Local _oDados 
Local _oObs
Local _lWhen := .t.                                                                   
Local _lGrava := .f.
Local _oBotaoOk
Local _oBotaoSair

Local _aDesc := {"OK","OK","Aprova","Rejeita","Estorna"}
Local _cDesc := "OK"

if Alltrim(_cOpcao) $ "25"
   _lWhen := .f.
endif

// Luiz Cesar - 11/05/2009 - Troca PA9 por CTT                                               
_cNomFunc := Posicione("PA5",2,xFilial("PA5")+PA8->PA8_A_MATR,"PA5_A_NOM")  
_cNome    := Posicione("PA6",1,xFilial("PA6")+_cSup,"PA6_A_NOM")  
_cDesctp  := Posicione("PA7",1,xFilial("PA7")+_cTipoM,"PA7_A_DESC")  
_cDescCC  := Posicione("CTT",1,xFilial("CTT")+_cCusto,"CTT_DESC01")  

_cDesc := Alltrim(_ADesc[int(val(_cOpcao))])

DEFINE MSDIALOG _oDados TITLE OemToAnsi("Dados da Melhoria "+ PA8->PA8_A_CODM) From 0,0 TO 500,400 PIXEL

@ 014,010 Say "Data   "   OF _oDados PIXEL SIZE 120 ,9
@ 014,053 SAY DDATABASE   OF _oDados PIXEL SIZE 120 ,9   
@ 024,010 Say "Nome "     OF _oDados PIXEL SIZE 120 ,9 
@ 024,053 Say _cNomFunc   OF _oDados PIXEL SIZE 120 ,9 
@ 039,010 Say "Centro de Custo  "       OF _oDados PIXEL SIZE 120 ,9
@ 051,010 Say "Superior         "       OF _oDados PIXEL SIZE 120 ,9
@ 063,010 Say "Tipo da Melhoria "       OF _oDados PIXEL SIZE 120 ,9
@ 077,010 Say "Melhoria  "              OF _oDados PIXEL SIZE 120 ,9      
@ 150,010 Say "Justificativa "          OF _oDados PIXEL SIZE 120 ,9      

@ 039,053 GET _cCusto Picture "@!" F3 "CTTRH" valid ExistCpo("CTT",_cCusto) When .f.
@ 039,105 SAY _cDescCC        of _oDados PIXEL SIZE 80,9 
@ 051,053 GET _cSup   Picture "@!" F3 "PA6" valid ExistCpo("PA6",_cSup)   When .f.
@ 051,090 SAY _cNOME   of _oDados Pixel SIZE 80,9 
@ 063,053 GET _ctipom Picture "@!" F3 "PA7" valid ExistCpo("PA7",_cTipom) When .f.
@ 063,087 SAY _cDESCTP  of _oDados Pixel SIZE 80,9  

@ 077,053 GET _oObs  VAR _cDescM OF _oDados READONLY MEMO size 130,70  PIXEL size 185,25 
_oObs:lReadOnly := (_cOpcao$'2345') 

@ 150,053 GET _oObs1 VAR _cDescJ OF _oDados READONLY MEMO size 130,70  PIXEL size 185,25 
_oObs1:lReadOnly := (_cOpcao$'25')

@ 230,085 BUTTON _oBotaoOk   prompt _cDesc      size 40,11 font _oDados:oFont ACTION Eval({ || _lGrava:= if(Alltrim(_cOpcao)$"345",.t.,.f.),Close(_oDados),.t.})   of _oDados PIXEL
@ 230,133 BUTTON _oBotaoSair prompt "Cancela" size 40,11 font _oDados:oFont ACTION Close(_oDados) of _oDados PIXEL

ACTIVATE MSDIALOG _oDados Centered ON INIT {||_oDados:End()}

return(_lgrava)
