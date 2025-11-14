#INCLUDE "PROTHEUS.ch"
#INCLUDE "siga.ch"
#INCLUDE "KEXA040.ch"          
/*
+---------------------------------------------------------------------------+
|                        ATUALIZACOES DESTE PROGRAMA                        |
+---------------------------------------------------------------------------+
| Autor      : TI1469 - PAULO FELIX            Data Solicitacao: 06/09/2000 |
| Solicitante: ANDERSON GUSMON                                              |
| Alteracoes : Na inclusao de um envelope faltante, deve ser verificada a   |
|              existencia de sinal deixado pelo cliente na captacao do en-  |
|              velope. Caso haja sinal, sera gerado um titulo a pagar a fa- |
|              vor do cliente em referencia.                                |
|                                                                           |
| Autor      : TI1343 - CLEBER SOUZA           Data Solicitacao: 22/09/2000 |
| Solicitante: ANDERSON GUSMON                                              |
| Alteracoes : Foi Incluido um filtro na Consulta K41 para que qparecam     |
|              apenas os envelopes que sejam R ou P.                        |
|              Alterada a tela de inlclusao do titulo NCC para cliente tipo |
|              999999 - Usuario Final                                       |
|              Inclusao de uma tela de consulta para envelopes que possuem  |
|              o mesmo numero mais sao de clientes diferentes.              |
|              Inclusao do Campo PA6_CLIENTE para identificacao do cliente  |
|              a que o envelope se refere.                                  |
|                                                                           |
| Autor      : TI1601 MARCIO DOMINGOS          Data Solicitacao: 26/09/2000 |
| Solicitante: ANDERSON GUSMON                                              |
| Alteracoes : Foi Incluido tratamento de registro de auditoria (PA5),      |
|              registrando em toda inclusao ou alteracao as informacoes     |
|              data, envelope, status = "A" e responsavel = (Usuario).      |
|                                                                           |
| Autor      : Kelly Christine Lopes           Data Solicitacao: 26/10/2000 |
| Solicitante: EDSON SANTOS                                                 |
| Alteracoes : Inclusao da Opcao de Visualizacao.                           |
|                                                                           |
| Autor      : Ronaldo Ricardo                 Data Solicitacao: 04/07/2003 |
| Solicitante: KRMS Versao 7.10                                             |
| Alteracoes : Inclusao das opcoes Alterar e Excluir, agora na opcao Regis- |
|              so poderao ser incluidos novos dias, se for incluir um enve- |
|              lope em um dia que ja exista sera utilizada a opcao Alterar. |
|                                                                           |
| Autor      : Fabio Fongaro                   Data Solicitacao: 06/08/2003 |
| Solicitante: Processo Mexico                                              |
| Alteracoes : Apresentou um error.log quando se tentava excluir os envelo- |
|              pes que tinha sinal. Antes do DBSEEK no PA6, depois do 1o.   |
|              envelope da guia, o alias() corrente ficava no PA1 e nao no  |
|              PA6 nao fazendo o SEEK correto.                              |
|              Foi incluido o DBSELECTAREA("PA6") antes do DBSEEK e comenta-|
|              do o comando DBSKIP() no PA6, que gerava o erro de fim de    |
|              arquivo EOF() = True.                                        |
+---------------------------------------------------------------------------+
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXA040  º Autor ³ Almeida            º Data ³  21/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ TELA ENTRADA DE ENVELOPES FALTANTES                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA040()    

Local   aFixe    := { { OemToAnsi(STR0001),"PA6_DATA    " },;		  //"Data
                      { OemToAnsi(STR0002),"PA6_RESPON  " },;	      //"Responsavel"
                      { OemToAnsi(STR0003),"PA6_ENVELO  " } }		  //"Envelope   "

Private cCadastro:=  OemToAnsi(STR0004)                              //"Cadastro de Envelopes Faltantes"

Private aRotina  := { 	{ OemToAnsi(STR0005),"AxPesqui" , 0 , 1},;   //"Pesquisar"
		 	            	{ OemToAnsi(STR0026),"KEXAFUN", 0 , 2},;   //"Visualizar"
		   	        		{ OemToAnsi(STR0006),"KEXAFUN", 0 , 3},;	  //"Registrar"
		   	        		{ OemToAnsi(STR0047),"KEXAFUN", 0 , 4},;	  //"Alterar"
				            { OemToAnsi(STR0048),"KEXAFUN" , 0, 5} }   //"Excluir"


mBrowse( 6, 1,22,75,"PA6",aFixe,)

DbSelectArea("PA6")
DbSetOrder(1)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXAFUN  º Autor ³ Almeida            º Data ³  21/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ FUNCAO QUE INCLUI, ALTERA E CANCELA OS ENVELOPES.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXAFUN(Alias,nRec,nOpcx)

Local nOpca       := 0
Local nLIn        := 0
LocAL nUsado      := 0
Local aArea       := GetArea()                 
Local cPerg       := "K41"

Private oGet,oDlg
Private aCampos   := {}
Private aHeader   := {}
Private aCols     := {}
Private aColsClone:= {}
Private dDtainc   := dDatabase
Private cRespon   := Upper(Subs(cUsuario,7,13))
Private cFuncao   := Alltrim(FunName())
Private aRespon   := {}  
Private lGatilho  := .T.
Private nPosEnvelo:= 0
Private nPosClient:= 0  
Private nPosRespon:= 0                        

//
// Inserido tratamento para inicializar a data caso o arquivo PA6 esteja vazio
// TI1469 - Paulo Felix em 06/09/2000
//                                                                         
/*		RETIRADO PORQUE ESTAVA ZERANDO O CAMPO dDtaInc
IF PA6->(LASTREC()) <> 0 .OR. PA6->(!EOF())
   dbGoto(nRec)
   dDtainc   := PA6_DATA
ELSE
   dDtainc   := dDataBase
ENDIF
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criar os campos de cabecalho do  aCols            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
DbSetOrder(1)
Dbseek("PA6")
While !EOF() .and. X3_ARQUIVO == "PA6"
      IF ALLTRIM(X3_CAMPO)$("PA6_ENVELO,PA6_CLIENT,PA6_LOJA" )
         nUsado := nUsado + 1
         AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
	          X3_TAMANHO, X3_DECIMAL, X3_VALID,;
		      X3_USADO, X3_TIPO, X3_ARQUIVO } )
      EndIf
  	  SX3->(DBSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Insere o Primeiro elemento do aCols                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosEnvelo:=aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "PA6_ENVELO"})
nPosClient:=aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "PA6_CLIENT"})
nPosLoja  :=aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "PA6_LOJA"})
nPosRespon:=aScan (aHeader,{|x| Upper(Alltrim(x[2])) == "PA6_RESPON"})

If Len(aCols) == 0
   AADD(aCols,Array(Len(aHeader)+1))
   nLin := Len(aCols)
   aCols[nLin,nPosEnvelo]      := space(10)
   aCols[nLin,nPosClient]      := space(6)
   aCols[nLin,nPosLoja]        := space(2)         
   aCols[nLin,Len(aHeader)+1]  := .F.
Endif

If	nOpcx <> 3 //nOpcx == 2 .Or. nOpcx == 5// Visualizar - Excluir
	dDtaInc := PA6->PA6_DATA
	Busca(@dDtainc,@cRespon,@aHeader,@aCols,@aColsClone,@oGet,@nOpcx)
Endif
 
// STR0007 "Cadastro de Envelopes Faltantes"
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0007) From 8.1,10.3 To 27.1,90.3 OF oMainWnd

// STR0008 "Data"
@ 1.4 , .8 Say OemToAnsi(STR0008) Size 41,8 
@ 1.4 ,  5 MSGET  dDtainc picture  "@E 99/99/99";
           VALID(ValReg(@dDtainc));				 
           WHEN IF(nOpcx=3,.T.,.F.); 
           SIZE 41,8
//           valid(Busca(@dDtainc,@cRespon,@aHeader,@aCols,@aColsClone,@oGet,@nOpcx));

// STR0009 "Responsavel"
@ 1.4,  18 Say OemToAnsi(STR0009) Size 41,8  
@ 1.4,  23 MSGET cRespon WHEN .F. Size 100,8       

oGet:=MsGetDados():New(34,5,128,315,nOpcx,"ValLine(.T.)","ValTudo","",.t.,{"PA6_ENVELO","PA6_LOJA"},)
oGet:oBrowse:bLostFocus :={ || ValTudo() }
oGet:oBrowse:bDelete    :={ || aCols[n,Len(aCols[n])]:=!aCols[n,Len(aCols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.F.)}
oGet:oBrowse:bEditCol   :={ || oGet:LinhaOk()}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(oGet:TudoOk(),oDlg:End(),nOpca:=0)},{||nOpca:=0,oDlg:End()})

RestArea(aArea)

If nOpca == 1 .And. nOpcx <> 2 	//(nOpcx == 3 .Or. nOpcx == 5)
   Grava(nOpcx)
Endif   

Return(.t.) 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Grava    º Autor ³ ALMEIDA            º Data ³  22/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Grava  o aCols e reinicia                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Grava(nOp)

Local nT :=  0
Local nY :=  0
Local cStatus  := Space(1)
Local nNovo

Private lNCC   := .F.             // TI1469 - Paulo Felix - 11/09/2000
Private cFinCli:= "999999"        // TI1469 - Paulo Felix - 11/09/2000
Private cFinLoj:= "99"            // TI1469 - Paulo Felix - 11/09/2000

If nOp == 5		//Exclusao
	If MsgYesNo(OemToAnsi(STR0049),OemToAnsi(STR0050))	//"Confirma exclusao da lista completa de envelopes faltantes?" ### "Exclusao"
		Apaga()
	Else
		Return(.T.)
	EndIf
EndIf

dbSelectArea("PA6")
dbSetOrder(2)
DbGotop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Muda o Usuario somente quanto for Alteracao       ³
//³ do Numero do envelope pelo Usuario                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento do Acols  - Gerando um Aclone          ³
//³ - Se houver Alteracao  -  Deleto  Registro        ³
//³                        -  Gero um Novo            | 
//³             Inclusao   -  Incluir                 ³
//³             Exclusao   -  Deleto  Registro        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
For nT = 1 to len(aColsClone)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Foi deletado o Envelope no Acols.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aCols[nT][Len(aHeader)+1]
		DbSelectArea("PA6")
		DbSetOrder(2)
		If Dbseek(xFilial("PA6")+aColsClone[nT][nPosEnvelo]+aColsClone[nT][nPosClient]+aColsClone[nT][nPosLoja])
			//
			// Verifica se foram gerados títulos NCC contra o cliente. Se existiram,
			// apaga.
			// TI1469 - Paulo Felix     -     06/09/2000
			//
			Kx040NCC(aColsClone[nT][1],aColsClone[nT][2], dDtaInc, "D",aColsClone[nT][3])
			
			//
			// Apaga o registro de envelope faltante
			//
			RecLock("PA6",.F.)
			PA6->(dbDelete())
			PA6->(MsUnLOCK())
//			PA6->(DBSKIP())

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busca Status anterior ao  ³
			//³lancto como faltante      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("PA5")
			DbSetOrder(1)
			If DbSeek(xFilial("PA5")+aColsClone[nT][nPosEnvelo]+aColsClone[nT][nPosClient]+aColsClone[nT][nPosLoja])
				While !PA5->(Eof()) .And. PA5->PA5_FILIAL == xFilial("PA5") .and. PA5->PA5_ENVELO == aColsClone[nT][nPosEnvelo] .And.;
						PA5->PA5_CLIENT == aColsClone[nT][nPosClient] .And. PA5->PA5_LOJA == aColsClone[nT][nPosLoja]
					
					If PA5->PA5_STATUS == "A"
						PA5->(DbSkip(-1))
						cStatus := PA5->PA5_STATUS
					   PA5->(DbSkip())
					EndIf
						
					DbSelectArea("PA5")
					DbSkip()		
				End
			EndIf
			
         If Empty(cStatus)		//Se por algum motivo nao tiver registro anterior de Satus no PA5 grava "R" - registrado
         	cStatus := "R"
         Endif

			DbSelectArea("PA1")
			DbSetOrder(1)
			If DbSeek(xFilial("PA1")+aColsClone[nT][nPosEnvelo]+aColsClone[nT][nPosClient]+aColsClone[nT][nPosLoja])
				RecLock("PA1",.F.)
				Field->PA1_Flgsta :=cStatus         // (Libera Envelope com o ultimo Status do PA5)
				PA1->(MsUnLOCK())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera Registro de Auditoria³
				//³          Marcio          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				GravaPA5(dDtainc,aCols[nT][nPosEnvelo],cStatus,Substr(cUsuario,7,15),aCols[nT][nPosClient],aCols[nT][nPosLoja],xFilial("PA5"),Time())								
				
			EndIF
		Endif
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Foi Alterado o Acols.                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF aCols[nT][nPosEnvelo] # aColsClone[nT][nPosEnvelo]
		DbSelectArea("PA6")
		DbSetOrder(2)	
		If Dbseek(xFilial("PA6")+aColsClone[nT][nPosEnvelo]+aColsClone[nT][nPosClient]+aColsClone[nT][nPosLoja])
			
			//
			// Gera o titulo de credito para o cliente do envelope alterado se possuir sinal
			// TI1469 - Paulo Felix     -     06/09/2000
			//
			Kx040NCC(aCols[nT][1],aCols[nT][2], dDtaInc, "I",aCols[nT][3])
			                  
			RecLock("PA6",.F.)
			Field->PA6_DATA   := dDtainc
			Field->PA6_RESPON := cRespon
			Field->PA6_ENVELO := aCols[nT][nPosEnvelo]
			Field->PA6_CLIENT := aCols[nT][nPosClient]
			Field->PA6_LOJA   := aCols[nT][nPosLoja]
			IF lNCC
				Field->PA6_NCC    := "S"       // TI1469 - Paulo Felix - 11/09/2000
				Field->PA6_FINCLI := cFinCli   // TI1469 - Paulo Felix - 11/09/2000
				Field->PA6_FINLOJ := cFinLoj   // TI1469 - Paulo Felix - 11/09/2000
			ENDIF
			PA6->(MsUnLOCK())
			
			//
			// Verifica se foram gerados títulos NCC contra o cliente. Se existiram,
			// os apagam.
			// TI1469 - Paulo Felix     -     06/09/2000
			//
			Kx040NCC(aColsClone[nT][1],aColsClone[nT][2], dDtaInc, "D",aColsClone[nT][3])
			
			//
			// Desmarca o envelope alterado no PA1, alterando seu status para registrado
			//
			DbSelectArea("PA1")
			DbSetOrder(1)
			DbSeek(xFilial("PA1")+aColsClone[nT][nPosEnvelo]+aColsClone[nT][nPosClient]+aColsClone[nT][nPosLoja])
			RecLock("PA1",.F.)
			Field->PA1_Flgsta := "R"      // REGISTRO  (Libera Envelope)
			PA1->(MsUnLOCK())
			
			//
			// Altera o status do envelope, marcando como faltante
			//
			DbSelectArea("PA1")
			DbSetOrder(1)
			DbSeek(xFilial("PA1")+aCols[nT][nPosEnvelo]+aCols[nT][nPosClient]+aCols[nT][nPosLoja])
			RecLock("PA1",.F.)
			Field->PA1_Flgsta := "A"     // FALTANTE
			PA1->(MsUnLOCK())
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera Registro de Auditoria³
			//³          Marcio          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			GravaPA5(dDtainc,aCols[nT][nPosEnvelo],"A",Substr(cUsuario,7,15),aCols[nT][nPosClient],aCols[nT][nPosLoja],xFilial("PA5"),Time())											
			
		Endif
		
	Endif
Next NT
                                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui novo  Acols.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
For nNovo = Len(aColsClone)+1 to Len(aCols)
    If !aCols[nNovo][Len(aHeader)+1]     // Nao Entra Deletados
       //
       // Verifica se foram gerados títulos NCC contra o cliente. Se existiram,
       // os apagam.
       // TI1469 - Paulo Felix     -     06/09/2000
       //
       Kx040NCC(aCols[nNovo][1],aCols[nNovo][2], dDtaInc, "I",aCols[nNovo][3])

       RecLock("PA6",.T.)
		 Field->PA6_FILIAL    := xFilial("PA6")
       Field->PA6_DATA      := dDtainc
       Field->PA6_RESPON    := cRespon
       Field->PA6_ENVELO    := aCols[nNovo][nPosEnvelo]
       Field->PA6_CLIENT    := aCols[nNovo][nPosClient]
       Field->PA6_LOJA      := aCols[nNovo][nPosLoja]
       IF lNCC
          Field->PA6_NCC       := "S"       // TI1469 - Paulo Felix - 11/09/2000
          Field->PA6_FINCLI    := cFinCli   // TI1469 - Paulo Felix - 11/09/2000
          Field->PA6_FINLOJ    := cFinLoj   // TI1469 - Paulo Felix - 11/09/2000
       ENDIF
       PA6->(MsUnLOCK()) 

       DbSelectArea("PA1")
       DbSetOrder(1)
       DbSeek(xFilial("PA1")+aCols[nNovo][nPosEnvelo]+aCols[nNovo][nPosClient]+aCols[nNovo][nPosLoja])
       RecLock("PA1",.F.)
       Field->PA1_Flgsta    := "A"        // FALTANTE
       PA1->(MsUnLOCK())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera Registro de Auditoria³
		//³          Marcio          ³		
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 GravaPA5(dDtainc,aCols[nNovo][nPosEnvelo],"A",Substr(cUsuario,7,15),aCols[nNovo][nPosClient],aCols[nNovo][nPosLoja],xFilial("PA5"),Time())											       
       
    Endif   
Next nNovo 

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Busca    º Autor ³ ALMEIDA            º Data ³  22/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta o aCols e Indica se e Alteracao                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Busca(dDtainc,cRespon,aHeader,aCols,aColsClone,oGet,nOpcx)

Local nY:=0

If Empty(dDtainc)
   MsgAlert(OemToAnsi(STR0010))   // STR0010 "A digitaçäo da Data e Obrigatória..."
   Return (.F.)
Endif

dbSelectArea("PA6")
dbSetOrder(1)
DbGotop()

IF Dbseek(xFilial("PA6")+DTOS(dDtainc))
   aCols:={}
   PESQUISA:="xFilial("+'"PA6"'+")+DTOS(PA6_DATA)"
   busca:=&Pesquisa 
   
   While &Pesquisa == Busca  .and. !EOF()
         AADD(aCols,Array(Len(aHeader)+1))
         nLin := Len(aCols)          
         aCols[nLin,nPosEnvelo]      := PA6->PA6_ENVELO  
         aCols[nLin,nPosClient]      := PA6->PA6_CLIENT 
         aCols[nLin,nPosLoja]        := PA6->PA6_LOJA                
         aCols[nLin,Len(aHeader)+1] := .F.
         PA6->(DbSkip())
   Enddo      
   aColsClone := Aclone(aCols)
Else
   aCols              :={}
   aColsClone         :={} 
   AADD(aCols,Array(Len(aHeader)+1))
   nLin               := Len(aCols)
   aCols[nLin,nPosEnvelo]      := space(10)         
   aCols[nLin,nPosClient]      := space(6)
   aCols[nLin,nPosLoja]        := space(2)         
   aCols[nLin,Len(aHeader)+1] := .F.
Endif 

If	nOpcx == 3 // Inclusao
	oGet:oBrowse:Refresh()
Endif

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValLine  º Autor ³ Almeida            º Data ³  22/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida a Tela de Inclusao de Envelopes                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValLine(lGatilho)

Local nY:=0
Local cEnvelope  := Space(10)
                                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao Considera Cancelados                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aCols[n,Len(aHeader)+1]
   return(.t.)
endif 

If lGatilho
   If Empty(aCols[N,nPosEnvelo])
      MsgAlert(OemToAnsi(STR0046))		//"E Obrigatorio a digitacao do Envelope !!"
      Return(.F.)
   EndIf   
   lGatilho := .T.
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se Envelope ja foi digitado neste aCols       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY := 1 to Len(aCols)  
    If !aCols[ny,Len(aHeader)+1]  // Nao considerar Deletados
       If  aCols[nY][nPosEnvelo] == aCols[n][nPosEnvelo] .and. aCols[nY][nPosClient] == aCols[n][nPosClient] .and. aCols[nY][nPosLoja] == aCols[n][nPosLoja] .and. ny # n      
           // STR0011 "Envelope Já foi Digitado Anteriormente..."
           MsgAlert(OemToAnsi(STR0011))
           Return (.f.)
       Endif    
    Endif
Next    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Envelope ja teve Entrada como Faltante   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PA6")
dbSetOrder(2)
DbGotop()
IF Dbseek(xFilial("PA6")+aCols[n][nPosEnvelo]+aCols[n][nPosClient]+aCols[n][nPosLoja]) 
   If PA6_DATA # dDtainc
      // STR0012 "Envelope Já foi Cadastrado como Faltante no dia "
      MsgAlert(OemToAnsi(STR0012)+DTOC(PA6_DATA))
      Return(.F.)
   Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envelope deve Existir no PA1                           ³
//³ E SER # C - Cancelado                                  ³
//³       # E - Enviado                                    ³
//³       # T - Entregue                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PA1")
dbSetOrder(1)
DbGotop()
If lGatilho
   cEnvelope := strzero(val(aCols[N,nPosEnvelo]),10)
   aCols[N,nPosEnvelo]:=cEnvelope
Else
   cEnvelope := strzero(val(M->PA6_ENVELO),10)
   M->PA6_ENVELO:=cEnvelope
EndIF
      
IF !Dbseek(xFilial()+cEnvelope+aCols[N,nPosClient]+aCols[N,nPosLoja]) 
   //STR0016 "Envelope Näo Cadastrado no Sistema..."
   MsgAlert(OemToAnsi(STR0016))
   Return (.F.)
endif

Return (.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ValTudo   ³ Autor ³ Almeida               ³ Data ³	        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia geral dos itens do oGet       				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ExpN1 = A010TudOk											  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 = Valor devolvido pela fun‡…o			     		  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³Generico													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValTudo()   
             
Local nY , nX
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se o ultimo elemento do array esta em branco		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nMaxArray := Len(aCols)

If Empty(aCOLS[nMaxArray][1])
	nMaxArray--
End

If nMaxArray == 0
	Return .T.
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Todos os itens digitados                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nMaxArray
	If !aCols[nX][Len(aHeader)+1]
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Verifica se o Item nao foi digitado em Duplicitade     ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       For nY := 1 to nMaxArray  
           If !aCols[ny,Len(aHeader)+1]  // Nao considerar Deletados
              If  aCols[nY][nPosEnvelo] == aCols[nX][nPosEnvelo] .and. aCols[nY][nPosClient] == aCols[nX][nPosClient] .and. aCols[nY][nPosLoja] == aCols[nX][nPosLoja] .and. ny # nX           
                  // STR0017 "Envelope foi Digitado em Duplicidade..."
                  MsgAlert(OemToAnsi(STR0017))
                  Return (.f.)
             Endif    
          Endif
       Next

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se o Envelope ja teve Entrada como Faltante   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      dbSelectArea("PA6")
      dbSetOrder(2)
      DbGotop()
      IF Dbseek(xFilial("PA6")+aCols[nX][nPosEnvelo]+aCols[nX][nPosClient]+aCols[nX][nPosLoja]) 
         If PA6_DATA # dDtainc 
            // STR0012 "Envelope Já foi Cadastrado como Faltante no dia "
            MsgAlert(OemToAnsi(STR0012)+DTOC(PA6_DATA))
            Return(.F.)
         Endif
      Endif

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Envelope deve Existir no PA1                           ³
      //³ E SER # C - Cancelado                                  ³
      //³       # E - Enviado                                    ³
      //³       # T - Entregue                                   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      dbSelectArea("PA1")
      dbSetOrder(1)
      DbGotop()
      IF Dbseek(xFilial("PA1")+aCols[nX][nPosEnvelo]+aCols[nX][nPosClient]+aCols[nX][nPosLoja]) 
         Do Case 
            Case  PA1_FLGSTA == "C" 
                  // STR0013 "Envelope Já foi Cancelado..."
                  MsgAlert(OemToAnsi(STR0013))
                  Return (.f.)
            Case  PA1_FLGSTA == "E"
                  // STR0014 "Envelope Já foi Enviado a Terceiros..."
                  MsgAlert(OemToAnsi(STR0014))
                  Return (.f.)
            Case  PA1_FLGSTA == "T"
                  // STR0015 "Envelope Já foi Entregue a Cliente..."
                  MsgAlert(OemToAnsi(STR0015))
                  Return (.f.)
            Case  PA1_FLGSTA == "F"
                  // STR0015 "Envelope Ja foi Faturado..."
                  MsgAlert(OemToAnsi(STR0045))
                  Return (.f.)
          Endcase          
      Else
          // STR0016 "Envelope Näo Cadastrado no Sistema..."
          MsgAlert(OemToAnsi(STR0016))
          Return (.f.)
      endif
   endif
Next nx
oGet:Refresh()

Return .T.
/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx040NCC |Autor  TI1469 - Paulo Felix | Data   06/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Verifica a existencia de nota de credito para env. faltante|
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx040NCC(cCodEnv,cCodCli,dDataEnv,cOper,cCodLoj)

LOCAL aAreaSav
LOCAL nTitNum, nOpDlg
LOCAL nDecs, nMoeda := 1  //Sinal sempre moeda 1

PRIVATE cNomeCli

aAreaSav := GetArea()
lNCC     := .F.

//
// Avalia a operação que está sendo realizada com o envelope
//
IF     cOper == "D"
	//
	// Se o registro esta sendo deletado, verifica se foi gerada nota de credito
	//
	IF PA6->PA6_NCC == "S"
		//
		// Caso tenha sido gerada nota de credito, localiza o titulo para apaga-lo
		//
		dbSelectArea("SE1")
		dbSetOrder(2)
		dbGoTop()
		dbSeek(xFilial("SE1")+PA6->PA6_FINCLI+PA6->PA6_FINLOJ+"FAL")
		
		WHILE !EOF() .AND. SE1->E1_FILIAL == xFilial("SE1") .AND. SE1->E1_CLIENTE == PA6->PA6_FINCLI .AND.;
			SE1->E1_LOJA  == PA6->PA6_FINLOJ .AND. SE1->E1_PREFIXO == "FAL"
			IF SE1->E1_ENVELO <> cCodEnv .and. SE1->E1_CLIENTE <> cCodCli
				dbSkip()
			ELSE
				IF EMPTY(SE1->E1_BAIXA)
					RecLock("SE1",.F.)
					dbDelete()
					MsUnlock()
				ENDIF
				dbSkip()
			ENDIF
		END
	ENDIF
ELSEIF cOper == "I"
	//
	// Checa se o cliente é genérico (999999) ou específico. Se for cliente especifico, cria, automaticamente,
	// o título a receber do tipo NCC para o valor do sinal
	//
	dbSelectArea("PA1")
	dbSetOrder(1)
	dbGoTop()
	dbSeek(xFilial("PA1") + cCodEnv + cCodCli)
	
	IF PA1->PA1_CODCLI == "999999"
		lNCC   := .F.
		nOpDlg := 1
		If PA1->PA1_SINAL > 0
	      		
			//
			// Se o cliente for generico, abre uma tela para que o usuario informe o codigo do cliente
			// ou faca seu cadastramento
			//
			DEFINE MSDIALOG oCDlg TITLE STR0027 From 203,185 To 440,580 OF oMainWnd PIXEL
			@ 004,004 TO 085,189  OF oCDlg PIXEL// Geracao de Titulo de Credito
		
			@ 010,009 SAY STR0029 + cCodEnv SIZE 175,8  PIXEL// Este envelope foi captado com sinal
//			@ 017,009 SAY STR0030           SIZE 175,8  PIXEL// Informe os dados do cliente para geracao da nota de credito
			
			//
			// Exibe os dados do cliente para facilitar visualizacao
			//
			@ 031,009 SAY STR0031                    SIZE 20,8  PIXEL// Cliente
			@ 031,035 SAY PA1->PA1_NOMCLI            SIZE 140,8 PIXEL
		
			@ 042,009 SAY STR0034                    SIZE 22,8  PIXEL// Telefone
			@ 042,035 SAY PA1->PA1_TELCLI            SIZE 50,8  PIXEL
		
			//@ 057,009 SAY STR0031 SIZE 20,8  PIXEL // Cliente
			//@ 057,035 MSGET cCodCli F3 "SA1" VALID Kx040Vld(cCodCli) WHEN .T. SIZE 36,8 PIXEL
		
			//@ 057,070 SAY STR0032 SIZE 15,8  PIXEL // Loja
			//@ 057,085 MSGET cCodLoj VALID Kx040Vld(cCodCli,cCodLoj)  WHEN .T. SIZE 12,8 PIXEL
			//@ 068,009 SAY STR0033 SIZE 16,8  PIXEL // Nome
			//@ 068,035 MSGET cNomeCli         WHEN .F. SIZE 140,8 PIXEL
		
			@ 060,009 SAY  STR0036  Size 170,8 PIXEL
			@ 071,009 SAY  STR0053  Size 170,8 PIXEL
		
			DEFINE SBUTTON oBut1 FROM 090, 155 TYPE 1 ENABLE OF oCDlg PIXEL ACTION (oCDlg:End(), nOpDlg := 0)
		
			ACTIVATE MSDIALOG oCDlg CENTERED
		EndIf	
	Else	
	   If PA1->PA1_SINAL > 0
	   
	      DbSelectArea("SE1")
//	      DbSetOrder(17)
			DbOrderNickName("KEXSE13")
	      If DbSeek(xFilial("SE1")+cCodEnv)
	      	While !SE1->(Eof()) .And. SE1->E1_FILIAL == xFilial("SE1") .And. SE1->E1_ENVELO == cCodEnv
	      		If SE1->E1_ENVELO == cCodEnv .And. SE1->E1_CLIENTE == cCodCli .And. ;
	      			SE1->E1_LOJA == cCodLoj .And. SE1->E1_TIPO == "NCC"
	      		   RecLock("SE1",.F.)
  		   			// Nao deve ser informado o Envelope para que a NCC seja usada em qualquer venda			
	      		   SE1->E1_ENVELO := Space(10)
	      		   MsUnlock()
	      		EndIf
	      		SE1->(DbSkip())
	      	End
	      EndIf
/*	      
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retirado porque o campo E1_ENVELO da NCC sera zerado ja que  ³
			//³o mesmo podera ser utilizado em qualquer venda.				    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	      
			nDecs := MsDecimais(nMoeda)		   
			
			dbSelectArea("SE1")
			nTitNum := GetSX8Num("SE1","E1_NUM")
			cCodNat := GetMV("MV_ENVFALT")
			cFinCli := cCodCli
			cFinLoj := cCodLoj
			
			//
			// Inicia geracao do titulo NCC
			//
			RecLock("SE1",.T.)
			SE1->E1_FILIAL  := xFilial("SE1")
			SE1->E1_PREFIXO := "FAL"
			SE1->E1_NUM     := nTitNum
			SE1->E1_TIPO    := "NCC"
			SE1->E1_CLIENTE := cCodCli
			SE1->E1_LOJA    := cCodLoj
			SE1->E1_NOMCLI  := cNomeCli
			SE1->E1_EMISSAO := dDataEnv
			SE1->E1_VENCTO  := dDataEnv
			SE1->E1_VENCREA := dDataEnv
			SE1->E1_EMIS1   := dDataEnv
			SE1->E1_VENCORI := dDataEnv
			SE1->E1_MOEDA   := nMoeda
			If cPaisLoc <> "BRA"
				SE1->E1_VALOR   := Round(PA1->PA1_SINAL,nDecs)			
				SE1->E1_SALDO   := Round(PA1->PA1_SINAL,nDecs)			
				SE1->E1_VLRREAL := Round(PA1->PA1_SINAL,nDecs)			
	         SE1->E1_VLCRUZ  := Round(xMoeda(PA1->PA1_SINAL,1,1,dDataEnv,nDecs+1),nDecs)
			Else	
				SE1->E1_VALOR   := PA1->PA1_SINAL
				SE1->E1_SALDO   := PA1->PA1_SINAL
				SE1->E1_VLRREAL := PA1->PA1_SINAL
	         SE1->E1_VLCRUZ  := xMoeda(PA1->PA1_SINAL,1,1,dDataEnv)     				
			EndIf
			SE1->E1_ORIGEM  := "KEXA040"
			SE1->E1_ENVELO  := cCodEnv
			SE1->E1_SITUACA := "0"
			SE1->E1_PORTADO := xNumCaixa()
         SE1->E1_AGEDEP  := "."
         SE1->E1_CONTA   := "."
         SE1->E1_STATUS  := Iif(SE1->E1_SALDO>0.01,"A","B")
			SE1->E1_NATUREZ := cCodNat
			MsUnlock()
			
			ConfirmSX8() 
*/			
		EndIf	
	ENDIF
ENDIF

RestArea(aAreaSav)

RETURN(.T.)
/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx360Vld |Autor  TI1469 - Paulo Felix | Data   06/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Valida digitacao do cliente                                |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx040Vld(cCodigo,cLoja)

LOCAL lRet
LOCAL aSaveArea

aSaveArea := GetArea()

dbSelectArea("SA1")
dbSetOrder(1)
dbGoTop()

IF cCodigo == "999999"
   MSGBOX(STR0035, STR0007, "ALERT")
   lRet := .F.
ELSE
   IF PCOUNT() == 1
      dbSeek(xFilial("SA1") + cCodigo)
   ELSE
      dbSeek(xFilial("SA1") + cCodigo + cLoja)
   ENDIF

   IF FOUND()
      lRet := .T.              
      cNomeCli := SA1->A1_NOME
   ELSE
      lRet := .F.
   ENDIF
ENDIF

RestArea(aSaveArea)

RETURN(.T.)    
/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx360Vld |Autor  TI1343 - Cleber Souza| Data   24/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Valida digitacao do Envelope                               |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Function AtuCliente()

Local oGet2
LOcal oDupdlg
Local cEnvAntP           := ""
Local cCliente           := ""
Local cLoja              := ""
Local aHeaderAnt         := {}
Local aColsAnt           := {}
Local NAnt               := 0
Local nLin               := 0            
Local lInc					 := .F.
Local _cFlag  := "RPCUNOIDQ"
Local oQual, nOat

Private aCampos := {}
Private cFiltro,cTrabPA1,dIndexPA1

aArea     := GetArea()
cFunName  := Alltrim(FunName())

If cFunName <> "KEXA040"
   return(.t.)
EndIF

M->PA6_ENVELO:=STRZERO(val(M->PA6_ENVELO),10)
dbSelectArea("PA1")
dbSetOrder(1)
If !dbSeek(xfilial()+ M->PA6_ENVELO)
   MsgAlert(OemToAnsi(STR0016))
   Return(.F.)
EndIF

cEnvAntP           := PA1->PA1_ENVELO
cCliente           := PA1->PA1_CODCLI
cLoja              := PA1->PA1_LOJA

aCampos    := {}
If PA1->PA1_FLGSTA $ _cFlag
	AADD(aCampos,{PA1->PA1_ENVELO,PA1->PA1_CODCLI,PA1->PA1_LOJA,PA1->PA1_NOMCLI,PA1->PA1_TELCLI,PA1->PA1_DTAINC})
EndIf

dbSkip()
If !EOF()
	If cEnvAntP == PA1->PA1_ENVELO .And. xFilial("PA1") == PA1->PA1_FILIAL
	
		dbSelectArea("PA1")
		While !PA1->(Eof()) .And. xFilial("PA1") == PA1->PA1_FILIAL .AND. PA1->PA1_ENVELO == cEnvAntP
			If PA1->PA1_FLGSTA $ _cFlag
				AADD(aCampos,{PA1->PA1_ENVELO,PA1->PA1_CODCLI,PA1->PA1_LOJA,PA1->PA1_NOMCLI,PA1->PA1_TELCLI,PA1->PA1_DTAINC})
			EndIf
			DbSkip()
		End		

		lFechaTela:=.F.
		DEFINE MSDIALOG oDupdlg FROM 010,040 To 022,108 Title OemToAnsi(STR0044) OF oMainWnd
		
		@ 001,003 To 071,267 OF oDupdlg PIXEL
		@ 006,006 LISTBOX oQual VAR cDup FIELDS HEADER OemToAnsi(STR0003),OemToAnsi(STR0038),OemToAnsi(STR0039),OemToAnsi(STR0040),;
		OemToansi(STR0041),OemToAnsi(STR0043) SIZE 257,060  PIXEL OF oDupdlg ON DBLCLICK (oDupDlg:End())
		oQual:SetArray(aCampos)
		oQual:bLine := { || {aCampos[oQual:nAT][1],aCampos[oQual:nAT][2],aCampos[oQual:nAT][3],aCampos[oQual:nAT][4],aCampos[oQual:nAT][5],aCampos[oQual:nAT][6]}}
		
		DEFINE SBUTTON FROM 074,231 TYPE 1 ENABLE OF oDupdlg PIXEL ACTION (lFechaTela:=.T.,oDupdlg:END())

		bBlock := { || nOat := oQual:nAT , .T. }
			
		Activate MSDialog oDupdlg CENTERED VALID Eval(bBlock)	//lFechaTela
		
		aCols[N,nPosEnvelo]   := aCampos[nOAT][1]	//PA1->PA1_ENVELO
		aCols[N,nPosClient]   := aCampos[nOAT][2]	//PA1->PA1_CODCLI
		aCols[N,nPosLoja]     := aCampos[nOAT][3]	//PA1->PA1_LOJA

		DbSelectArea("PA1")
		DbSetOrder(1)
		DbSeek(xFilial("PA1")+aCols[N,nPosEnvelo]+aCols[N,nPosClient]+aCols[N,nPosLoja])
		
	Else
	
		dbSelectArea("PA1")
		dbSetOrder(1)
		dbSeek(xfilial()+ cEnvAntP + cCliente + cLoja)

		Do Case
			Case  PA1->PA1_FLGSTA == "C"
				// STR0013 "Envelope Já foi Cancelado..."
				MsgAlert(OemToAnsi(STR0013))
				Return(.f.)
			Case  PA1->PA1_FLGSTA == "E"
				// STR0014 "Envelope Já foi Enviado a Terceiros..."
				MsgAlert(OemToAnsi(STR0014))
				Return(.f.)
			Case  PA1->PA1_FLGSTA == "T"
				// STR0015 "Envelope Já foi Entregue a Cliente..."
				MsgAlert(OemToAnsi(STR0015))
				Return(.f.)
			Case  PA1->PA1_FLGSTA == "F"
				// STR0045 "Envelope Já foi Faturado..."
				MsgAlert(OemToAnsi(STR0045))
				Return(.f.)
		Endcase
		aCols[N,nPosClient]       := cCliente
		aCols[N,nPosLoja]         := cLoja		
	EndIf
Else
	dbSelectArea("PA1")
	dbSetOrder(1)
	dbSeek(xfilial()+ cEnvAntP + cCliente + cLoja)
	
	Do Case
		Case  PA1->PA1_FLGSTA == "C"
			// STR0013 "Envelope Já foi Cancelado..."
			MsgAlert(OemToAnsi(STR0013))
			Return(.f.)
		Case  PA1->PA1_FLGSTA == "E"
			// STR0014 "Envelope Já foi Enviado a Terceiros..."
			MsgAlert(OemToAnsi(STR0014))
			Return(.f.)
		Case  PA1->PA1_FLGSTA == "T"
			// STR0015 "Envelope Já foi Entregue a Cliente..."
			MsgAlert(OemToAnsi(STR0015))
			Return(.f.)
		Case  PA1->PA1_FLGSTA == "F"
			// STR0045 "Envelope Já foi Faturado..."
			MsgAlert(OemToAnsi(STR0045))
			Return(.f.)
	Endcase
	aCols[N,nPosClient]       := cCliente
	aCols[N,nPosLoja]         := cLoja
EndIF	

RestArea(aArea)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Apaga    º Autor ³ Ronaldo            º Data ³  04/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Apaga a lista completa de envelopes faltantes.				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Apaga()

Local cStatus  := Space(1)

DbSelectArea("PA6")
DbSetOrder(1)
DbSeek(xFilial("PA6")+DTOS(dDtainc))
While !PA6->(Eof()) .And. PA6->PA6_FILIAL == xFilial("PA6") .And. PA6->PA6_DATA == dDtainc
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca Status anterior ao  ³
	//³lancto como faltante      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("PA5")
	DbSetOrder(1)
	If DbSeek(xFilial("PA5")+PA6->PA6_ENVELO+PA6->PA6_CLIENT+PA6->PA6_LOJA)
		While !PA5->(Eof()) .And. PA5->PA5_FILIAL == xFilial("PA5") .and. PA5->PA5_ENVELO == PA6->PA6_ENVELO .And.;
			PA5->PA5_CLIENT == PA6->PA6_CLIENT .And. PA5->PA5_LOJA == PA6->PA6_LOJA
			
			If PA5->PA5_STATUS == "A"
				PA5->(DbSkip(-1))
				cStatus := PA5->PA5_STATUS
				PA5->(DbSkip())
			EndIf
			
			DbSelectArea("PA5")
			DbSkip()
		End
	EndIf

	//Se por algum motivo nao tiver registro anterior de Satus no PA5 grava "R" - registrado	
	If Empty(cStatus)		
		cStatus := "R"
	Endif
	
	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+PA6->PA6_ENVELO+PA6->PA6_CLIENT+PA6->PA6_LOJA)
		RecLock("PA1",.F.)
		Field->PA1_FLGSTA :=cStatus         // (Libera Envelope com o ultimo Status do PA5)
		PA1->(MsUnLOCK())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera Registro de Auditoria³
		//³          Marcio          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GravaPA5(dDtainc,PA6->PA6_ENVELO,cStatus,Substr(cUsuario,7,15),PA6->PA6_CLIENT,PA6->PA6_LOJA,xFilial("PA5"),Time())
	EndIF
	
	RecLock("PA6",.F.)
	PA6->(dbDelete())
	PA6->(MsUnLOCK())
	
	PA6->(DbSkip())
End

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValReg   º Autor ³ Ronaldo            º Data ³  04/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida se ja existe registro na data informada.				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValReg(_dData)

If Empty(dDtainc)
   MsgInfo(OemToAnsi(STR0010),OemToAnsi(STR0052))   // STR0010 "A digitaçäo da Data e Obrigatória..." ### "Atencao!"	
   Return (.F.)
Endif

DbSelectArea("PA6")
DbSetOrder(1)
If DbSeek(xFilial("PA6")+DTOS(dDtainc))
	MsgInfo(OemToAnsi(STR0051),OemToAnsi(STR0052))
	//"Ja existem lancamentos nesta data. Utilize a opcao de Alteracao." ### "Atencao!"	
	Return(.F.)	
EndIf

Return(.T.)