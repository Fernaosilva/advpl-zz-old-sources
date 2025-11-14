#INCLUDE "plsa181.ch"
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#IFDEF TOP
	#include "TOPCONN.CH"
#ENDIF

Static bImpGuia := {|| A181PosArq(), PLSR470() }
#define  K_Imprimir 6                     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA181 ³ Autor ³ Paulo Carnelossi       ³ Data ³ 13.06.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Internacao                                                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSA181()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³04.07.2003³ xxxx ³ Tulio Cesar ³ apos alimentar diarias gravar na guia ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA181()

Local aRotAdic := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis PRIVATE...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina   := MenuDef()
                        
PRIVATE cCadastro := STR0006 //"Evolucao da GIH"

PRIVATE aCdCores  := { { 'BR_VERDE'    ,STR0031              },; //"Autorizada"
                        { 'BR_VERMELHO' ,STR0032          },; //"Autorizada Parcial"
                        { 'BR_AMARELO'  ,STR0033  },; //"Nao Autorizada"
                        { 'BR_MARRON'   ,STR0034 }} //"Aguardando finalizacao do atendimento"

PRIVATE aCores    := { { 'BE4_STATUS = "1"',aCdCores[1,1] },;
                        { 'BE4_STATUS = "2"',aCdCores[2,1] },;
                        { 'BE4_STATUS = "3"',aCdCores[3,1] },;
                        { 'BE4_STATUS = "4"',aCdCores[4,1] }}
                        
                        
If ExistBlock("PLS181ROT")
	aRotAdic := ExecBlock("PLS181ROT", .F., .F.)
	If ValType(aRotAdic) == "A"
		AEval(aRotAdic,{|x| AAdd(aRotina,x)})
	EndIf
EndIf
                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BE4->(DbSetOrder(1))
BE4->(DbSeek(xFilial("BE4")))
BE4->(mBrowse(006,001,022,075,"BE4" , , , , , Nil    , aCores, , , ,nil))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSA181Mov ³ Autor ³ Paulo Carnelossi    ³ Data ³ 14.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa de Alimentacao das diarias de internacao          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA181Mov(cAlias,nReg,nOpc)
Local I__f := 0    
Local nH   := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis de uso generico...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOpcA      := 0                                                           
LOCAL oDlg                   
LOCAL aCampos    := {}
LOCAL aCpoBQV    := {}, aAux := {}
Local aBQVCab    := {}
Local aBQVDad    := {}
Local aBQVVet    := {}

LOCAL nFor, nCtd , i
LOCAL nPos                    
LOCAL oSay
Local oGet
Local oEncInt  
Local oEncEvo
Local oBrwBQV
Local dStart := CTOD("")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Uso na enchoiceBar...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aButtons  := {}                             
LOCAL aButtonUsr:= {}
LOCAL bOK		:= {|| nOpca := 1,If( A181TudoOK(nOpc, oEncEvo, oBrwBQV, dStart) ,oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) }

LOCAL bCancel	:= {|| oDlg:End() }

LOCAL dDatInt	:= BE4->BE4_DATPRO
LOCAL cHorInt	:= BE4->BE4_HORPRO
Local lDataInt	:= .T.   
Local nDiasLib	:= nDiasInt := 0
LOCAL nI		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define fonte...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oFont
LOCAL oFontAutor
Local nLinSoma
Local oDlgSay
Local cSenhaPls		 := ''

PRIVATE aHeader      := {}
PRIVATE aCols        := {}

If ExistBlock("PLS181BT",,.T.)
	aButtonUsr := ExecBlock("PLS181BT",.F.,.F.)
	If ValType(aButtonUsr) == "A"
		For nI   := 1  To  Len(aButtonUsr)
			Aadd(aButtons,aClone(aButtonUsr[nI]))
		Next nI
	EndIf
EndIf

BEJ->(DbSetOrder(1))
BEJ->(DbSeek(xFilial("BEJ")+BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)))

BQV->(dbSeek(xFilial("BQV")+BE4->BE4_CODOPE+BE4->BE4_ANOINT+BE4->BE4_MESINT+BE4->BE4_NUMINT))

If nOpc == K_Incluir

	If BQV->(Found())       
		i := 0
		While !BQV->(EOF()) .AND. BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT) == BQV->(BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT) .AND. i < 2
		     i++
		     BQV->(DbSkip())
		enddo 
		If i > 1 
			If Aviso( "JA GRAVADO", STR0007, { STR0008, STR0009}, 2 ) 	== 2 //"já existem evoluções de diárias. Continua lançando evolução de diárias ?"###"Sim"###"Nao"
				Return
			EndIf
		Endif	
	ElseIf ! EMPTY(BE4->BE4_DTALTA)
		Aviso( STR0010, STR0011, { STR0012 }, 2 ) 	 //"USUARIO COM ALTA"###"Já cadastrado data de alta do usuário. Somente disponível para a rotina de alteração!"###"Ok"
		Return
	ElseIf EMPTY(BE4->BE4_DATPRO)
		Aviso( STR0013, STR0014, { STR0012 }, 2 ) 	 //"NAO INTERNADO"###"Não alimentado a data de internação deste usuário. Não permitido lançar evolução de diárias!"###"Ok"
		Return
	EndIf

	Copy "BQV" To Memory Blank
	STORE HEADER "BQV" TO aAux FOR .T.
	For nCtd := 1 TO LEN(aAux)
   	 aAdd(aCpoBQV, aAux[nCtd][2])
	Next
	
	If BQV->( FieldPos("BQV_DATPRO") ) > 0
		BQV->(DBEval({|| dStart := If(BQV_DATPRO>dStart,BQV_DATPRO,dStart)},,{||BQV_FILIAL+BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT ==;
							xFilial("BQV")+BE4->BE4_CODOPE+BE4->BE4_ANOINT+BE4->BE4_MESINT+BE4->BE4_NUMINT},,,.F.))
	EndIf						

Else
	
	Store Header "BQV" TO aBQVCab For .T.
   Store COLS "BQV" TO aBQVDad FROM aBQVCab VETTRAB aBQVVet ;
   While BQV->(BQV_FILIAL+BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT == ;
   		xFilial("BQV")+BE4->BE4_CODOPE+BE4->BE4_ANOINT+BE4->BE4_MESINT+BE4->BE4_NUMINT)

   If Len(aBQVDad) == 0
		Aviso( "NAO GRAVADO", STR0015, { STR0012 }, 2 ) 	 //"Não  existem evoluções de diárias. Utilize a rotina de inclusão !"###"Ok"
		Return
   EndIf

EndIf

nDiasLib := A181DiasLib()
nDiasInt := A181DiasInt()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define fontes utilizadas somente nesta funcao...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD

DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-017 BOLD
                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta dados da enchoice...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Copy "BE4" To Memory

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os campos que serao exibidos para o caso de aut. internacao...     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
STORE FIELDS "BE4" TO aCampos

For nFor := 1 To Len(__aNotCampos)
    nPos := Ascan(aCampos,{|x| x = __aNotCampos[nFor]})
    If nPos > 0
       aDel(aCampos,nPos)
    Endif   
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Dialog...                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   

aSize := MsAdvSize()
aObjects := {}       
AAdd( aObjects, { 100, 10, .t., .f. } )
AAdd( aObjects, { 100, 100, .t., .t. } )
AAdd( aObjects, { 100, 25, .t., .f. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )
                     	
DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

If nOpc == K_Incluir
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Enchoice...                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	oEncEvo  := BQV->(MSMGET():New("BQV",1,K_Incluir,,,,aCpoBQV, aPosObj[2],aCpoBQV,,,,,oDlg,,,))
Else
	oBrwBQV := TPLSBrw():New(aPosObj[2][1],aPosObj[2][2],aPosObj[2][4],aPosObj[2][3],nil,oDlg,nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aBQVCab,aBQVDad,.F.,"BQV",nOpc,STR0016,nil,nil,nil,aBQVVet,,,) //"Evolução de Diárias"
	oBrwBQV:oBrowse:oBrowse:bAdd := { || .F. } // para nao permitir inclusao na getdados
	oBrwBQV:cVldLine := 'A181LinhaOK(n)'
EndIf

@ aPosObj[3][1], aPosObj[3][2] GROUP oGrupo TO aPosObj[3][3], aPosObj[3][4] PIXEL OF oDlg LABEL " "+STR0017 +" "  COLOR CLR_HBLUE, CLR_HRED //"Dados da Internação"
@ aPosObj[3][1]+10, 010  Say oSay PROMPT STR0018+DTOC(dDatInt)+" - "+Transform(cHorInt, "@R 99:99")  SIZE 250,010 OF oDlg PIXEL FONT oFont COLOR CLR_HBLUE //"Internado em : "
@ aPosObj[3][1]+10, 170  Say oSay PROMPT STR0019+Str(nDiasLib) SIZE 250,010 OF oDlg PIXEL FONT oFont COLOR CLR_HBLUE //"Diarias Liberadas : "
@ aPosObj[3][1]+10, 280  Say oSay PROMPT STR0020+Str(nDiasInt) SIZE 250,010 OF oDlg PIXEL FONT oFont COLOR CLR_HBLUE //"Dias Internado(s) : "


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Enchoice...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oEncInt := BE4->(MSMGET():New("BE4",BE4->(Recno()),K_Visualizar,,,,aCampos,aPosObj[4],aCampos,,,,,oDlg,,,.F.))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe say...                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If VerSis() >= 8
   nLinSoma := 100
   oDlgSay  := oDlg
Else
   nLinSoma := 0
   oDlgSay  := oEncInt:oBox
EndIf

If ! Empty(BE4->BE4_SENHA)
	@ aPosObj[1][1],aPosObj[1][2] SAY oSay PROMPT STR0021  SIZE 220,010 OF oDlg PIXEL FONT oFontAutor //"Senha "
	@ aPosObj[1][1],aPosObj[1][2]+33 SAY oSay PROMPT BE4->BE4_SENHA SIZE 220,010 OF oDlg PIXEL COLOR CLR_HRED FONT oFontAutor
	
	@ aPosObj[1][1],aPosObj[1][2]+90 SAY oSay PROMPT STR0022  SIZE 220,010 OF oDlg PIXEL FONT oFontAutor //"Internacao Numero   "
	@ aPosObj[1][1],aPosObj[1][2]+180 SAY oSay PROMPT BE4->BE4_CODOPE+"."+BE4->BE4_ANOINT+"."+BE4->BE4_MESINT+"."+BE4->BE4_NUMINT SIZE 220,010 OF oDlg PIXEL COLOR CLR_HRED FONT oFontAutor
Else
	@ aPosObj[1][1],aPosObj[1][2] SAY oSay PROMPT STR0022  SIZE 220,010 OF oDlg PIXEL FONT oFontAutor //"Internacao Numero   "
	@ aPosObj[1][1],aPosObj[1][2] SAY oSay PROMPT BE4->BE4_CODOPE+"."+BE4->BE4_ANOINT+"."+BE4->BE4_MESINT+"."+BE4->BE4_NUMINT SIZE 220,010 OF oDlg PIXEL COLOR CLR_HRED FONT oFontAutor
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa Dialog...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bOK, bCancel, nOpc == K_Excluir, aButtons)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca retorno contido no aRetorno...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == K_OK                       	                  
   If nOpc <> K_Visualizar
   	
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Inicia transacao...                                                      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Begin Transaction
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Gravacao dos dados da internacao...                                      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If nOpc == K_Incluir
	      M->BQV_FILIAL := xFilial("BQV")
	      M->BQV_CODOPE := BE4->BE4_CODOPE
	      M->BQV_ANOINT := BE4->BE4_ANOINT
	      M->BQV_MESINT := BE4->BE4_MESINT
	      M->BQV_NUMINT := BE4->BE4_NUMINT
	      
			M->BQV_OPEUSR := BE4->BE4_OPEUSR
			M->BQV_CODEMP := BE4->BE4_CODEMP
			M->BQV_MATRIC := BE4->BE4_MATRIC
			M->BQV_TIPREG := BE4->BE4_TIPREG
			M->BQV_DIGITO := BE4->BE4_DIGITO
			
	      PLUPTENC("BQV",nOpc,.F.)
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³ Implementacao Tulio Cesar em 04.12.2003... gravar na guia de GIH esta lan³
          //³ camento...                                                               ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          nH := PLSAbreSem("P090SEMDEF.SMF")            
          
          	cSenhaPls := PLSSenAut(dDatInt)
          	EspBQVGIH(nOpc,cSenhaPls) //Estou pegando o BQC atual e espelhando na guia...
          
          PLSFechaSem(nH,"P090SEMDEF.SMF")               

          If BQV->(FieldPos("BQV_SEQUEN")) > 0`
             BQV->(RecLock("BQV",.F.))
             BQV->BQV_SEQUEN := BD6->BD6_SEQUEN
             BQC->(MsUnLock())
          Endif   
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³ Ponto de entrada - Inclusao                                              ³
          //³ Ponto de entrada para permitir o cliente tratar campos criados e         ³
          //³ atualizar as demais tabelas                                              ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          If  ExistBlock("PLS181GR")
              ExecBlock("PLS181GR",.F.,.F.,{"I",oBrwBQV})
          Endif 
          
          If BD6->(FieldPos("BD6_SENEVO")) > 0
          		A181Final(BE4->BE4_CODOPE,BE4->BE4_ANOINT,BE4->BE4_MESINT,BE4->BE4_NUMINT,cSenhaPls)
	      Endif
	      
	   Else

	      aChave := {}
	      
	      aAdd(aChave, {"BQV_FILIAL", xFilial("BQV")})
	      aAdd(aChave, {"BQV_CODOPE", BE4->BE4_CODOPE})
	      aAdd(aChave, {"BQV_ANOINT", BE4->BE4_ANOINT})
	      aAdd(aChave, {"BQV_MESINT", BE4->BE4_MESINT})
	      aAdd(aChave, {"BQV_NUMINT", BE4->BE4_NUMINT})
	      
			M->BQV_OPEUSR := BE4->BE4_OPEUSR
			M->BQV_CODEMP := BE4->BE4_CODEMP
			M->BQV_MATRIC := BE4->BE4_MATRIC
			M->BQV_TIPREG := BE4->BE4_TIPREG
			M->BQV_DIGITO := BE4->BE4_DIGITO
			
	      oBrwBQV:Grava(aChave)
	      
	      If BQV->(FieldPos("BQV_SEQUEN")) > 0
		      For nFor := 1 To Len(oBrwBQV:aVetTrab)                                                          
		          If oBrwBQV:aVetTrab[nFor] > 0  
		             BQV->(DbGoTo(oBrwBQV:aVetTrab[nFor]))
		             BD6->(DbSetOrder(1))
		             If BD6->(DbSeek(xFilial("BD6")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)+BQV->BQV_SEQUEN))
		                If oBrwBQV:aCols[nFor,Len(oBrwBQV:aHeader)+1]
	                       BD7->(DbSetOrder(1))
	                       While BD7->(MsSeek(xFilial("BD7")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)+BQV->BQV_SEQUEN))
	                             BD7->(RecLock("BD7",.F.))
	                             BD7->(DbDelete())
	                             BD7->(MsUnLock())    
	                       Enddo
	                       BD6->(RecLock("BD6",.F.))
	                       BD6->(DbDelete())                
		                   BD6->(MsUnLock())
		                Else                         
	   	                   BD6->(RecLock("BD6",.F.))        
   	                   	   If BQV->( FieldPos("BQV_DATPRO") ) > 0 .And. BQV->( FieldPos("BQV_HORPRO") ) > 0
		   	                   BD6->BD6_DATPRO := BQV->BQV_DATPRO
		   	                   BD6->BD6_HORPRO := BQV->BQV_HORPRO
		   	               EndIf    
	   	                   BD6->(MsUnLock())
		                Endif   
	                 Endif                               
	              Endif   
		      Next
		  Endif
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³ Ponto de entrada - Alteracao                                             ³
          //³ Ponto de entrada para permitir o cliente tratar campos criados e         ³
          //³ atualizar as demais tabelas                                              ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          If  ExistBlock("PLS181GR")
              ExecBlock("PLS181GR",.F.,.F.,{"A",oBrwBQV})
          Endif   
      	  
      EndIf
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Finaliza transacao...                                                    ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      End Transaction

   Endif   
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA181LEG ³ Autor ³ Paulo Carnelossi    ³ Data ³ 13.06.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Exibe a legenda...                                         ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA181Leg()
Local aLegenda := { { aCdCores[1,1],aCdCores[1,2] },;
                     { aCdCores[2,1],aCdCores[2,2] },;
                     { aCdCores[3,1],aCdCores[3,2] },;
                     { aCdCores[4,1],aCdCores[4,2] }}
BrwLegenda(cCadastro,STR0023 ,aLegenda) //"Status"
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ A181DiasLib³ Autor ³ Paulo Carnelossi    ³ Data ³ 13.06.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Dias liberados...                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A181DiasLib(oObj)
LOCAL   nI		
LOCAL   nDiasLib := 0
DEFAULT oObj     := Nil
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao informado pega do registro ja gravado							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(oObj) == 'U' 
    BD6->( DbSetOrder(1) )//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_SEQUEN + BD6_CODPAD + BD6_CODPRO
	BD6->( MsSeek( xFilial("BD6")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO) ) )
	While BD6->( !EOF() .And. BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO == xFilial("BD6")+BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO) )
		If BR8->( MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)) )
			If BR8->BR8_TPPROC == "4"
				nDiasLib += BD6->BD6_QTDPRO
			Endif		
		Endif
		BD6->( DbSkip() )
	EndDo
Else 
	For nI := 1 To Len(oObj:aCols)
		If BR8->( MsSeek( xFilial("BR8")+oObj:aCols[nI,PLRETPOS("BQV_CODPAD",oObj:aHeader)]+oObj:aCols[nI,PLRETPOS("BQV_CODPRO",oObj:aHeader)]) )
			If BR8->BR8_TPPROC == "4"
				nDiasLib += oObj:aCols[nI,PLRETPOS("BQV_QTDPRO",oObj:aHeader)]
			Endif		
		Endif
	Next
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(nDiasLib)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ A181DiasInt³ Autor ³ Paulo Carnelossi    ³ Data ³ 13.06.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Dias Internados...                                         ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A181DiasInt()
Local nDatRet := 0

If !Empty(BE4->BE4_DATPRO)
	If Empty(BE4->BE4_DTALTA)
	   nDatRet := dDataBase - BE4->BE4_DATPRO
	Else
	   nDatRet := BE4->BE4_DTALTA - BE4->BE4_DATPRO
	Endif 
	
	If nDatRet == 0
	   nDatRet := 1
	ElseIf nDatRet < 1
	   nDatRet := 0
	EndIf
EndIf	

Return(nDatRet)

Static Function A181TudoOK(nOpc, oEncEvo, oBrwBQV, dStart)
Local lRet := .T.
Local nCtd := 1, dInicio := CTOD(""), lDelLin

If nOpc == K_Incluir
	If !Obrigatorio(oEncEvo:aGets, oEncEvo:aTela)
	   lRet := .F.
	EndIf                                                                                           
	If BQV->( FieldPos("BQV_HORPRO") ) > 0
		If lRet .And. M->BQV_TIPDIA == "2" .And. Empty(M->BQV_HORPRO)
			MsgStop(STR0024) //"Hora da entrada obrigatório para tipo de diária igual a UTI!"
		   lRet := .F.
	   	EndIf                       
    EndIf
    
	If BQV->( FieldPos("BQV_DATPRO") ) > 0 .And. lRet .And. M->BQV_DATPRO < dStart
		MsgStop(STR0025) //"Data Informada deve ser maior que o apontamento de evolução de diária anterior!"
	   lRet := .F.
   EndIf
	oEncEvo:SetFocus()
Else
	// se primeira linha deletada nao confirma gravacao
	If oBrwBQV:aCols[1,Len(oBrwBQV:Acols[1])]
		MsgStop(STR0026) //"Primeiro apontamento gerado automaticamente.Nao pode ser alterado ou excluido!"
	   lRet := .F.
   EndIf
   
   //verifica todos os elementos para ver se existem linhas nao deletadas a partir da atual
   If lRet
	   For nCtd := 1 TO Len(oBrwBQV:Acols)-1
	       //verifica se linha posterior esta deletada
	       lDelLin := oBrwBQV:aCols[nCtd+1,Len(oBrwBQV:Acols[nCtd+1])]
	       //compara elemento atual com posterior
	       If oBrwBQV:aCols[nCtd,Len(oBrwBQV:Acols[nCtd])] .And. ! lDelLin
	       	 MsgStop(STR0027+Alltrim(Str(nCtd, 5))+STR0028) //"Linha: "###" --> inconsistente, pois exclusao somente será possível se posteriores estiverem excluidas!"
	       	 lRet := .F.
	       	 EXIT
	       EndIf
	   Next
   EndIf
   //verifica todos os elementos para ver se datas estao corretas (na sequencia)
   If lRet
	   For nCtd := 2 TO Len(oBrwBQV:Acols)
	       //leitura do elemento anterior (data entrada)                
	       If BQV->( FieldPos("BQV_DATPRO") ) > 0
		       dInicio := oBrwBQV:aCols[nCtd-1,oBrwBQV:FieldPos("BQV_DATPRO")]
		       //compara elemento atual com anterior
		       If oBrwBQV:aCols[nCtd,oBrwBQV:FieldPos("BQV_DATPRO")] < dInicio
		       	 MsgStop(STR0027+Alltrim(Str(nCtd, 5))+STR0029) //"Linha: "###" --> inconsistente com referencia a data de entrada !"
		       	 lRet := .F.
		       	 EXIT
		       EndIf	 
		   EndIf    
	   Next
   EndIf
EndIf

Return(lRet)

Function A181LinhaOK(nLinha)
Return(If(nLinha==1, (MsgStop(STR0030),.F.), .T.)) //"Primeiro apontamento gerado automaticamente.Nao pode ser alterado!"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ EspBQVGIH  ³ Autor ³ Tulio Cesar         ³ Data ³ 04.12.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Espelha um registro do BQV na guia...                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function EspBQVGIH(nOpc,cSenhaPls)
LOCAL nOrdBE4   := BE4->(IndexOrd())
LOCAL nRecBE4   := BE4->(Recno())
LOCAL nOrdBD6   := BD6->(IndexOrd())
LOCAL nRecBD6   := BD6->(Recno())
LOCAL aCposPad  := BE4->(DbStruct())
LOCAL nForCpo                            
LOCAL cField
LOCAL cSequen    
LOCAL aCodTab

LOCAL cOpeInt
LOCAL cTipGrv
LOCAL cTipRda
LOCAL cTipInt
LOCAL cTipUsr
LOCAL cAteAMB     
LOCAL cDesLoc        
LOCAL cEndLoc         
LOCAL cTipGui         
LOCAL cCodPla

LOCAL cChaveGui := BQV->(BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT)               
LOCAL cChaveInt 
LOCAL cOpeAut

DEFAULT cSenhaPls := ''

BE4->(DbSetOrder(2))
If BE4->(DbSeek(xFilial("BE4")+cChaveGui))
   cChaveInt := BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_ORIMOV)
   cSequen   := PLSA625Cd("BD6_SEQUEN","BD6",1,;
                "BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)",;
                xFilial("BD6")+cChaveInt)
                
   BD6->(DbSetOrder(1))
   BD6->(DbSeek(xFilial("BD6")+cChaveInt))
   cOpeAut := BD6->BD6_CODOPE             
   cOpeInt := BD6->BD6_OPEINT             
   cTipGrv := BD6->BD6_TPGRV
   cTipRda := BD6->BD6_TIPRDA
   cTipInt := BD6->BD6_TIPINT
   cTipUsr := BD6->BD6_TIPUSR
   cAteAMB := BD6->BD6_ATEAMB
   cDesLoc := BD6->BD6_DESLOC
   cEndLoc := BD6->BD6_ENDLOC
   cTipGui := BD6->BD6_TIPGUI
   cCodPla := BD6->BD6_CODPLA

   BCL->(DbSetOrder(1))
   BCL->(MsSeek(xFilial("BCL")+cOpeAut+cTipGui))
   
   BR8->(DbSetOrder(1))              
   BR8->(DbSeek(xFilial("BR8")+BQV->(BQV_CODPAD+BQV_CODPRO)))
   
   BAU->(DbSetOrder(1))
   BAU->(DbSeek(xFilial("BAU")+BE4->BE4_CODRDA))
   
   aCodTab := PLSRETTAB(BQV->BQV_CODPAD,BQV->BQV_CODPRO,BE4->BE4_DATPRO,;
                        BE4->BE4_CODOPE,BE4->BE4_CODRDA,BE4->BE4_CODESP,"",BE4->(BE4_CODLOC+BE4_LOCAL),;
                        BD6->BD6_DATPRO,,BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1")

   BD6->(RecLock("BD6",.T.))
   BD6->BD6_FILIAL := xFilial("BD6")
   
   For nForCpo := 1 To Len(aCposPad)
       cField := StrTran(aCposPad[nForCpo,1],"BE4","BD6")       
       If ! ("FILIAL" $ cField)
          If BD6->(FieldPos(cField)) > 0
             &("BD6->"+cField) := &("BE4->"+aCposPad[nForCpo,1])
          Endif   
       Endif   
   Next          
   
   M->BQV_CDNV01 := ""
   M->BQV_CDNV02 := ""
   M->BQV_CDNV03 := ""
   M->BQV_CDNV04 := ""
   PLSGatNiv(BQV->BQV_CODPAD,BQV->BQV_CODPRO,"BQV")
   
   BD6->BD6_SEQUEN := cSequen
   BD6->BD6_CODPAD := BQV->BQV_CODPAD
   BD6->BD6_CODPRO := BQV->BQV_CODPRO
   BD6->BD6_DESPRO := BR8->BR8_DESCRI
   BD6->BD6_QTDPRO := If( BQV->( FieldPos("BQV_QTDPRO") ) > 0,BQV->BQV_QTDPRO,  1 )
   BD6->BD6_PROCCI := If(BR8->BR8_TIPEVE$"2,3","1","0")
   BD6->BD6_OPEINT := cOpeInt
   BD6->BD6_TPGRV  := cTipGrv
   BD6->BD6_CPFRDA := BAU->BAU_CPFCGC
   BD6->BD6_TIPRDA := cTipRda                                 

   If BQV->( FieldPos("BQV_HORPRO") ) > 0
	   BD6->BD6_HORPRO := BQV->BQV_HORPRO
   EndIf	   

   BD6->BD6_CDNV01 := M->BQV_CDNV01
   BD6->BD6_CDNV02 := M->BQV_CDNV02
   BD6->BD6_CDNV03 := M->BQV_CDNV03
   BD6->BD6_CDNV04 := M->BQV_CDNV04
   BD6->BD6_NIVEL  := BR8->BR8_NIVEL
   If aCodTab[1]
      BD6->BD6_CODTAB := aCodTab[3]
      BD6->BD6_ALIATB := aCodTab[4]
   Endif   
   BD6->BD6_TIPINT := cTipInt
   BD6->BD6_TIPUSR := cTipUsr
   BD6->BD6_NIVAUT := ""
   BD6->BD6_ATEAMB := cAteAMB
   BD6->BD6_DESLOC := cDesLoc
   BD6->BD6_ENDLOC := cEndLoc
   BD6->BD6_TIPGUI := cTipGui
   BD6->BD6_CODPLA := cCodPla
   If BD6->(FieldPos("BD6_SENEVO")) > 0
   		BD6->BD6_SENEVO  := cSenhaPls
   Endif
   BD6->BD6_CODLOC := BE4->BE4_CODLOC
   BD6->BD6_LOCAL  := BE4->BE4_LOCAL

   BD6->(MsUnLock())
   
   PLS720IBD7("0",BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
              BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",;
              BD6->BD6_SEQUEN,BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO)
   
Endif   

BE4->(DbGoTo(nRecBE4))
BE4->(DbSetOrder(nOrdBE4))

Return




Function PLSA181PRO()
LOCAL lRet
LOCAL dData       := Iif( BQV->( FieldPos("BQV_DATPRO") ) > 0,IiF(Empty(M->BQV_DATPRO),dDataBase,M->BQV_DATPRO),CtoD("") )
LOCAL cHora       := Iif( BQV->( FieldPos("BQV_HORPRO") ) > 0,M->BQV_HORPRO,"")
LOCAL cCdTbPd     := M->BQV_CODPAD
LOCAL cCodPro     := M->BQV_CODPRO
LOCAL nQtd        := 1
LOCAL aDadUsr 
LOCAL nRegBD6     := 0
LOCAL aDadRda
LOCAL cTipo       := "1" //execucao
LOCAL lTratRDA    := .F.
LOCAL cCid     
LOCAL lTratUsr    := .T.
LOCAL cLOCALExec  := "1"
LOCAL lTratSolic  := .F.
LOCAL cOpeSol     := ""
LOCAL cCodPRFSol  := ""
LOCAL cAno        := BE4->BE4_ANOPAG
LOCAL cMes        := BE4->BE4_MESPAG
LOCAL cPadInt     := BE4->BE4_PADINT
LOCAL cRegAte     := "1" //Internacao
LOCAL cPadCon     := ""
LOCAL lValorGC    := .F.
LOCAL cCodPRFExe  := ""
LOCAL cProRel     := ""
LOCAL nPrPrRl     := 0
LOCAL cOpeExe     := ""
LOCAL aValAcu     := {}
LOCAL cAteRNA     := M->BQV_ATERNA
LOCAL cGuiaOpe    := ""
LOCAL cGuiaEmp    := ""
LOCAL cSequen     := ""
LOCAL cNumeroGuia := ""
LOCAL lRegPagAto  := .F.
LOCAL cTpLocExec  := "1"
LOCAL aRetFun     
LOCAL aHisCri
LOCAL lPerFor     := GetNewPar("MV_PLSPFED","1") == "1" //Permite forcar caso de falha de cobertura? 1 = sim 0 = nao

If ! BR8->(ExistCpo("BR8",M->BQV_CODPAD+M->BQV_CODPRO,1))
   lRet := .F.
Else                                          
   aRetFun := PLSDADUSR(BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO),"1",.T.,dData,nil,nil,"")
   
   lRet    := aRetFun[1]
   
   If ! lRet                                         
      aHisCri := aClone(aRetFun[2])				      
   Else          
      aDadUsr := PLSGETUSR()
      aRetFun := PLSDADRDA(BE4->BE4_OPERDA,BE4->BE4_CODRDA,"1",dData,BE4->BE4_CODLOC,BE4->BE4_CODESP,cCdTbPd,cCodPro)
     
      lRet := aRetFun[1]
      
      If ! lRet
         aHisCri := aRetFun[2]
      Else
         aDadRda := PLSGETRDA()
         
         aRetFun := PLSAUTP(dData,cHora,cCdTbPd,cCodPro,nQtd,aDadUsr,nRegBD6,aDadRDA,cTipo,;
	      		      	    lTratRDA,cCid,lTratUsr,cLOCALExec,lTratSolic,cOpeSol,cCodPRFSol,cAno,cMes,;
				            cPadInt,cPadCon,cRegAte,lValorGC,cCodPRFExe,cProRel,nPrPrRl,cOpeExe,aValAcu,cAteRNA,cGuiaOpe,cGuiaEmp,cSequen,;
				            cNumeroGuia,lRegPagAto,cTpLocExec)
				      
         lRet := aRetFun[1]
   
         If ! lRet
            aHisCri := aClone(aRetFun[2])				      
            lRet := PLSMOVCRI("1",{cCdTbPd,cCodPro,BR8->BR8_DESCRI,cSequen},aHisCri,lPerFor)
         Endif   
	  Endif
   Endif	  			      
Endif       


Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VerSis     ³ Autor ³ Eduardo Motta        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao intermediaria a PLSGETVERSAO para que nao de mensagem³±±
±±³          ³de funcao nao existe caso a PLSGETVERSAO nao esteja compilad³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/

Static Function VerSis()
Local nVersao := 7
If FindFunction("PLSGETVERSAO")
   nVersao := PlsGetVersao()
EndIf
Return nVersao


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³cSenhaPls  ³ Autor ³ Daher		        | Data ³ 20.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³	Mostra a senha gerada 									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
static Function A181Final(cCodOpe,cAnoInt,cMesInt,cNumInt,cSenhaPls)

LOCAL cNomUser
LOCAL cSIM
LOCAL nNAO
LOCAL cNomCre
LOCAL oDlg
LOCAL cNomRda
LOCAL oFontNum
LOCAL oFontAutor                                    
LOCAL oFontTit
LOCAL oSay   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define fontes utilizadas somente nesta funcao...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFontNum NAME "Arial" SIZE 000,-016 BOLD
DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-019 BOLD
DEFINE FONT oFontTit NAME "Arial" SIZE 000,-011 BOLD
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra Resumo da Internacao...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE STR0035 FROM 009,000 TO 024,070 OF GetWndDefault() //"Dados da Evolucao"

cNomUser := BE4->BE4_OPEUSR+'.'+BE4->BE4_CODEMP+'.'+BE4->BE4_MATRIC+'.'+BE4->BE4_TIPREG+" - "+BE4->BE4_NOMUSR
cNomRDA  := TransForm(BE4->BE4_CODRDA,PesqPict("BE4","BE4_CODRDA"))+" - "+BE4->BE4_NOMRDA

SButton():New(097, 005, 1, {|| oDlg:End() },,.T.)
         
@ 007,005 SAY oSay PROMPT STR0036  SIZE 220,010 OF oDlg PIXEL FONT oFontNum //"Internacao Numero   "
@ 006,095 SAY oSay PROMPT cCodOpe+"."+cAnoInt+"."+cMesInt+"."+cNumInt SIZE 220,010 OF oDlg PIXEL FONT oFontAutor COLOR CLR_HRED

@ 025,005 SAY oSay PROMPT STR0037  SIZE 220,010 OF oDlg PIXEL //"Usuario              "
@ 025,065 MSGET cNomUser                           SIZE 205,010 OF oDlg PIXEL FONT oFontTit COLOR CLR_HBLUE

@ 043,005 SAY oSay PROMPT STR0038  SIZE 220,010 OF oDlg PIXEL //"Rede Atendimento     "
@ 043,065 MSGET cNomRDA                           SIZE 205,010 OF oDlg PIXEL FONT oFontTit COLOR CLR_HBLUE

If ! Empty(cSenhaPls)
   @ 063,005 SAY oSay PROMPT STR0039  SIZE 220,010 OF oDlg PIXEL //"Senha do procedimento"
   @ 063,065 MSGET cSenhaPls                          SIZE 040,010 OF oDlg PIXEL FONT oFontTit COLOR CLR_HBLUE
Endif

ACTIVATE MSDIALOG oDlg CENTERED

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSA092IMA ³ Autor ³ Tulio               ³ Data ³ 04.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa a impressao de guias via menu                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA181Ima()
Eval(bImpGuia) 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A181PosArq ³ Autor ³ Helio F. R. Lecchi  ³ Data ³ 04.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Posiciona os arquivos para impressao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A181PosArq()

BA3->(DbSetOrder(1))
BA3->(MsSeek(xFilial("BA3")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC)))

BD5->(DbSetOrder(1))
BD5->(MsSeek(xFilial("BD5")+BE4->(BE4_OPEUSR+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)))
BD6->(DbSetOrder(1))
BD6->(MsSeek(xFilial("BD6")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)))

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³28/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotAdic  := {}
Private aRotina := {	{ STR0001		,'AxPesqui'  ,  0 , K_Pesquisar  , 0, .F.},; //"Pesquisar"
											{ STR0002		,'PLSA181Mov',  0 , K_Visualizar , 0, Nil},; //"Visualizar"
											{ STR0003		,'PLSA181Mov',  0 , K_Incluir    , 0, Nil},; //"Incluir"
											{ STR0004		,'PLSA181Mov',  0 , K_Alterar    , 0, Nil},; //"Alterar"
											{ STR0005		,"PLSA181LEG",  0 , 0            , 0, .F.},;  //"Legenda"
											{'Imprimir' ,'PLSA181Ima',  0 , K_Imprimir   , 0, Nil}} //"Imprimir"                        
If ExistBlock("PLS181ROT")
	aRotAdic := ExecBlock("PLS181ROT", .F., .F.)
	If ValType(aRotAdic) == "A"
		AEval(aRotAdic,{|x| AAdd(aRotina,x)})
	EndIf
EndIf
Return(aRotina)

// Apenas para compor pacote da fnc da procedure.