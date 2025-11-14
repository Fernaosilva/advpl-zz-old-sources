#INCLUDE "GACA100.ch"
#Include "Protheus.ch"
#INCLUDE "MSMGADD.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACA100   ºAutor  ³Andre Veiga         º Data ³  02/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Manutencao das reservas                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACA100

                                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabe‡alho da tela de atualiza‡oes                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro	:= STR0006                  //"Reservas"
Private aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o dicionario de dados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

mBrowse( 6, 1,22,75,"JMN")

Return Nil 

/*                                                       

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca100_01ºAutor  ³Andre Veiga         º Data ³  02/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para manutencao das reservas                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca100                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_01( cAlias, nReg, nOpc )
Local aSizeAut 		:= MsAdvSize()				// Variavel para montagem da tela 
Local aObjects1 	:= {}						// Variavel para montagem da tela
Local aInfo1		:= {}						// Variavel para montagem da tela
Local aPosObj1		:= {}						// Variavel para montagem da tela
Local aCamposGD		:= {}						// Campos da GetDados
Local aCamposEnc	:= {}						// Campos da Enchoice
Local aCampos		:= {}						// Variavel para a montagem da enchoice
Local aColsAux		:= {}						// aCols Auxiliar
Local aHeaderAux	:= {}						// aHeader Auxiliar
Local aHeader1		:= {}	    				// aHeader 1
Local cCodReserva	:= ""						// Codigo da reserva
Local lConfirma		:= .F.						// Escolha do usuário na enchoice bar (confirma ou cancela)
Local lRet	        := .F.						// Retorno da função de gravação da reserva
Local aButtons		:= {}						// Botoes da enchoicebar
Local nSaveSx8		:= GetSx8Len()				// Controle de semaforo
Local cX3Valid		:= ""						// Validacoes dos campos da enchoice
Local nX,nY,nW		:= 0						// Controle do loop
Local cTombo		:= ""						// Tombo da publicacao
Local cTitulo		:= ""						// Titulo da publicacao                       

Private oEncReserva								// Objeto da enchoice da tela de reservas
Private oGDReserva 								// Objeto da GetDados da tela de reservas

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as posicoes dos objetos na tela (Enchoice superior)             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aObjects1, {100,30,.T.,.T.} )
AADD( aObjects1, {100,70,.T.,.T.} )

aInfo1    := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }
aPosObj1  := MsObjSize( aInfo1, aObjects1, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos que aparecerão na enchoice                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCamposEnc := { "JMN_RESERV", "JMN_DTMOV", "JMN_TPUSR" , "JMN_TPDESC" , "JMN_IDENTI" , "JMN_CLIENT", "JMN_LOJA", "JMN_NOME" }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa as variaveis para a enchoice                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( cAlias, (nOpc==3) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a array aCampos para a enchoice                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SX3" )
dbSetOrder( 2 )  // X3_CAMPO
For nX := 1 to Len( aCamposEnc )

	If dbSeek(PadR(aCamposEnc[nX],10))
	
		If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Alimenta a array aCampos                                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ADD FIELD aCampos TITULO SX3->X3_TITULO CAMPO SX3->X3_CAMPO ;
			TIPO SX3->X3_TIPO TAMANHO SX3->X3_TAMANHO DECIMAL SX3->X3_DECIMAL ;
			PICTURE PesqPict(SX3->X3_ARQUIVO,SX3->X3_CAMPO) ;
			NIVEL 1 F3 SX3->X3_F3 BOX SX3->X3_CBOX 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Define a validacao do campo                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCampos[Len(aCampos)][7] := &("{ || GACA100_02( '" + Alltrim(SX3->X3_VALID) +"') }")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa se o campo eh visual                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SX3->X3_VISUAL == "V" 
				aCampos[Len(aCampos)][13] := .T.
            Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa se o campo eh obrigatorio                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   			If x3uso(SX3->X3_USADO) .and. ((SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x") .or. VerByte(SX3->X3_RESERV,7))
				aCampos[Len(aCampos)][8] := .T.
			Endif
            
	    Endif
	    
	Endif
	
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da FillGetDados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega os campos que serao exibidos no aHeader da FillGetDados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea( "SX3" )
dbSetOrder( 1 )		// X3_ARQUIVO+X3_ORDEM
dbSeek( "JMN" )
While !Eof() .And. SX3->X3_ARQUIVO == "JMN"

	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. aScan(aCamposEnc,Alltrim(SX3->X3_CAMPO))==0

    	aAdd( aCamposGD, SX3->X3_CAMPO )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Checa as validacoes                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Alltrim(SX3->X3_CAMPO) == "JMN_DTLIM"
			cX3Valid := "(Empty(&(ReadVar())).Or.&(ReadVar()) >= M->JMN_DTMOV)" + If(!Empty(SX3->X3_VALID),".And."+SX3->X3_VALID,"")
		ElseIf Alltrim(SX3->X3_CAMPO) == "JMN_EXEMPL"
			cX3Valid := If(!Empty(Alltrim(SX3->X3_VALID)),SX3->X3_VALID + " .And. ","") + " Gaca100_07()"
		Else
			cX3Valid := SX3->X3_VALID
		Endif
		// Caso seja o Campo JMN_EXEMPL, Gravo na primeira posição do aHeaderAux
    	If Alltrim(SX3->X3_CAMPO) == "JMN_EXEMPL"
			aAdd( aHeaderAux,{	x3titulo(),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								cX3Valid,;
								SX3->X3_USADO,; 
								SX3->X3_TIPO,;
								SX3->X3_F3,;
								SX3->X3_CONTEXT,;
								SX3->X3_CBOX,;
								SX3->X3_RELACAO,;
								"(SX3->X3_VISUAL<>'V')"	})
		Else  //Caso Contrário gravo no aHeader1 Auxiliar.
			aAdd( aHeader1,{	x3titulo(),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								cX3Valid,;
								SX3->X3_USADO,; 
								SX3->X3_TIPO,;
								SX3->X3_F3,;
								SX3->X3_CONTEXT,;
								SX3->X3_CBOX,;
								SX3->X3_RELACAO,;
								"(SX3->X3_VISUAL<>'V')"	})
   	    EndIf
	Endif
	dbSkip()
End 
//Inclusão do outros campos do aHeader1 Auxiliar ao aHeaderAux
For nY:= 1 to Len(aHeader1)
	aAdd( aHeaderAux,{}) 
	For nW:=1 to Len(aHeader1[nY])
		aAdd( aHeaderAux[nY+1],aHeader1[nY,nW])
	Next
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o aCols                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3    
	aColsAux := Array( 1, Len(aHeaderAux)+1 )
	aColsAux[1][Len(aHeaderAux)+1] := .F.
	For nX := 1 to Len( aHeaderAux )
		If aHeaderAux[nX][8] == "C"
			aColsAux[1][nX] := Space(TamSx3(aHeaderAux[nX][2])[1])
		ElseIf aHeaderAux[nX][8] == "D"
			aColsAux[1][nX] := Ctod(Space(8))
		ElseIf aHeaderAux[nX][8] == "N"
			aColsAux[1][nX] := 0
		Endif
	Next nX
Else
	
	cCodReserva := JMN->JMN_RESERV
	dbSelectArea( "JMN" )
	dbSetOrder( 1 )		// JMN_FILIAL+JMN_RESERV
	dbSeek( xFilial("JMN")+cCodReserva )
	While !Eof() .And. xFilial("JMN")+cCodReserva == JMN->JMN_FILIAL+JMN->JMN_RESERV
		aAdd( aColsAux, Array( Len(aHeaderAux)+1 ) )
		For nX := 1 to Len( aHeaderAux )
			If aHeaderAux[nX][10] <> "V"
				aColsAux[Len(aColsAux)][nX] := &("JMN->"+aHeaderAux[nX][2])
				If Alltrim(aHeaderAux[nX][2]) == "JMN_EXEMPL"
					If !Empty(&("JMN->"+aHeaderAux[nX][2]))
						cTitulo := Gaca180_11( &("JMN->"+aHeaderAux[nX][2]), "JM0_TITULO" )
						cTombo	:= Posicione( "JM1",1,xFilial("JM1")+&("JMN->"+aHeaderAux[nX][2]),"JM1_TOMBO" )
					Endif
				Endif
				If Alltrim(aHeaderAux[nX][2]) == "JMN_PUBLIC"
					If !Empty(&("JMN->"+aHeaderAux[nX][2]))
						cTitulo := Posicione( "JM0",1,xFilial("JM0")+&("JMN->"+aHeaderAux[nX][2]),"JM0_TITULO" )
					Endif
				Endif
			Else
				aColsAux[Len(aColsAux)][nX] := CriaVar(aHeaderAux[nX][2])
			Endif
		Next nX
		aColsAux[Len(aColsAux)][aScan(aHeaderAux,{|x| Alltrim(x[2])=="JMN_TOMBO"})] := cTombo
		aColsAux[Len(aColsAux)][aScan(aHeaderAux,{|x| Alltrim(x[2])=="JMN_TITULO"})] := cTitulo
		aColsAux[Len(aColsAux)][Len(aHeaderAux)+1] := .F.
		dbSelectArea("JMN")
		dbSkip()
	Enddo
Endif
          
          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da interface com o usuario                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgReserva TITLE STR0006 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] of oMainWnd PIXEL //"Reservas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Enchoice principal                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Msmget():New(cAlias,nReg,nOpc,aCRA,cLetras,cTexto,aACho,aPos,aCpos,nModelo,nColMens,cMensagem, cTudoOk,oWnd,lF3,lMemoria,lColumn,caTela,lNoFolder,lProperty,aField,aFolder,lCreate)
oEncReserva := MsMGet():New( cAlias,,nOpc,,,,,aPosObj1[1],,,,,,oDlgReserva,,,,,,.T.,aCampos )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GetDados dos itens                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// MsNewGetDados():New(nTop,nLeft,nBottom,nRight,nStyle,uLinhaOk,uTudoOk,cIniCpos,aAlter,nFreeze,nMax,cFieldOk,uSuperDel,uDelOk,oWnd,aParHeader,aParCols,uChange)
oGDReserva := MsNewGetDados():New(aPosObj1[2,1], aPosObj1[2,2], aPosObj1[2,3], aPosObj1[2,4], If(nOpc==2.Or.nOpc==5,0,GD_INSERT+GD_UPDATE+GD_DELETE),"Gaca100_12"/*linok*/,"Gaca100_12"/*tudok*/,/*cInitCpo*/,aCamposGD,/*freeze*/,100,/*fieldok*/,/*superdel*/,"Gaca100_09"/*delok*/,oDlgReserva,aHeaderAux,aColsAux)

ACTIVATE MSDIALOG oDlgReserva ON INIT ;
				  EnchoiceBar(oDlgReserva,;
				  {|| If( Gaca100_15(nOpc) .And. Gaca100_12() .And. Gaca100_03(nOpc) , (lConfirma := .T., lRet := .T., oDlgReserva:End()),Nil)},;
				  {||lConfirma:=.F.,oDlgReserva:End()},,aButtons)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se confirmou ou nao a tela de movimentacao                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc <> 2
	If lConfirma
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama a funcao de gravacao                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			While (GetSx8Len() > nSaveSx8)
				ConfirmSx8()
			End
		Else
			While (GetSx8Len() > nSaveSx8)
				RollBackSx8()
			End
		Endif
	Else
		While (GetSx8Len() > nSaveSx8)
			RollBackSx8()
		End
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao for inclusao volta o recno p/ o correto posicionamento na mBrose ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc <> 3
	&(cAlias+"->(dbGoTo("+Str(nReg)+"))")
Endif

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Gaca100_02ºAutor  ³Andre Veiga         º Data ³  21/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa gatilhos e validacoes da enchoice da JMN           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ lExp1 := Gaca100_02( cExp2 )                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ lExp1 - Logico. Valid do campo digitado na Enchoice        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cExp2 - Valid do campo digitado na Enchoice                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gaca100                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_02( cValid )
Local lRet		:= .T.	 			// Retorno da funcao 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa a validacao do campo                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( cValid )
	lRet := &( cValid )
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa os gatilhos do campo se houver                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If ExistTrigger(SubStr(ReadVar(),4))
		RunTrigger( 1,,,oEncReserva )
	EndIf
Endif

Return lRet 

           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Gaca100_03ºAutor  ³Andre Veiga         º Data ³  21/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gravacao das reservas                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gaca100                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_03( nOpc )
Local lRet			:= .F.						// Controle para o retorno da função
Local aRet			:= {}						// Array com os dados do retorno da função
Local aColsAux		:= {}						// aColsAux
Local aReservas		:= {}						// Informacoes da publicacao
Local nX			:= 0						// Controle do loop
Local nPosDtLim		:= 0						// Posicao da data limite da reserva na aCols
Local nPosExempl 	:= 0						// Posicao do numero do codigo do exemplar na aCols
Local nPosPublic 	:= 0						// Posicao do numero do codigo da publicacao na aCols
Local aHeaderAux	:= {}						// aHeader Auxiliar

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta as variaveis para chamar a rotina de gravacao                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsAux 	:= aClone(oGDReserva:aCols)
aHeaderAux	:= aClone(oGDReserva:aHeader)
nPosDtLim	:= aScan( aHeaderAux, { |x| Alltrim(x[2])=="JMN_DTLIM" } )
nPosExempl 	:= aScan( aHeaderAux, { |x| Alltrim(x[2])=="JMN_EXEMPL" } )
nPosPublic 	:= aScan( aHeaderAux, { |x| Alltrim(x[2])=="JMN_PUBLIC" } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as linhas ativas para a inclusao / alteracao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aColsAux)
	If !aColsAux[nX][Len(aHeaderAux)+1] .And. (!Empty(aColsAux[nX][nPosExempl]) .Or. !Empty(aColsAux[nX][nPosPublic]) .OR. !Empty(aColsAux[nX][nPosDtLim]))
	   If aColsAux[nX][nPosDtLim]==Ctod("  /  /  ")
	      MsgStop(STR0012)
	      lRet := .F.
	   Else	
		aAdd( aReservas, { aColsAux[nX][nPosExempl],;
						   aColsAux[nX][nPosPublic],;
						   M->JMN_DTMOV,;
						   aColsAux[nX][nPosDtLim] } )
	   EndIf
	Endif
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a funcao para a manutencao da base JMN                            ³
//³                                                                         ³
//³ aRet(nExp1,cExp2,cExp3)                                                 ³
//³      nExp1 = 0(.T.) OU 1(.F.)                                           ³
//³      cExp2 = Expressão a ser exibida na barra do MsgStop                ³
//³      cExp3 = Mensagem de Retorno                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := Gaca100_04( nOpc, M->JMN_RESERV, M->JMN_CLIENT, M->JMN_LOJA, aReservas )

If Len(aRet) > 0 .And. aRet[1][1] == 1
   MsgStop(aRet[1][3],aRet[1][2])
   lRet := Iif(aRet[1][1]==1,.F.,.T.)   
Else
   lRet := .T.
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Gaca100_04ºAutor  ³Andre Veiga         º Data ³  21/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a gravacao das reservas                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ lExp1 := Gaca100_04( nExp2, @cExp3, cExp4, cExp5, aExp6 )  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cExp2 - nOPC                                  (Obrigatorio)º±±
±±º          ³         3 - Inclusao                                       º±±
±±º          ³         4 - Alteracao                                      º±±
±±º          ³         5 - Exclusao                                       º±±
±±º          ³ cExp3 - Codigo da reserva                     (opcional)   º±±
±±º          ³         Pode ser enviado como referencia (@) para pegar    º±±
±±º          ³         o retorno do codigo                                º±±
±±º          ³ aExp4 - Codigo do cliente                     (obrigatorio)º±±
±±º          ³ aExp5 - Codigo da loja do cliente             (obrigatorio)º±±
±±º          ³ aExp6 - Array contendo                        (obrigatorio)º±±
±±º          ³         [1] - Codigo do exemplar                           º±±
±±º          ³         [2] - Codigo da publicacao                         º±±
±±º          ³         [2] - Data da movimentacao                         º±±
±±º          ³         [3] - Data do limite da reserva                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ lExp1 - Efetuou ou nao a movimentacao                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gaca100                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_04( nOpc, cCodReserva, cCliente, cLoja, aReservas )
Local aRet  		:= {}						// Array com as mensagens de retorno das reservas	
Local nSaveSx8		:= 0						// Controle do semaforo
Local nX			:= 0						// Controle do loop
Local cMsgErro		:= ""						// Msg de erro da rotina
Local aRecnoJMN		:= {}						// Variavel utilizada na alteracao para validar as linhas que precisam ser deletadas
Local lAppend 		:= .F.						// Controle na alteracao
Local nPos 			:= 0 						// Variavel auxiliar
Local lConfirmaSx8	:= .F.						// Controle do semaforo caso o Codigo da reserva nao tenha sido informado
Local cTipUsu		:= Space(06)				// Tipo de usuário do acervo
Local cTipPub		:= Space(03)				// Tipo de Publicação
Local aQtdRes		:= {}						// Array com totais de reservas efetuadas por tipo de publicação
Local nPosPub		:= 0						// Guarda a posição da array com a qtde reservada para cada tipo de publicação
Local nPosCodLoc	:= 0						// Guarda a posica do codigo da locacao na aCols
Local cMens			:= ""						// Mensagem para o usuario confirmar a exclusao
Local cQuery		:= ""						// Query para excluir reservas de acordo com a alcada do usuario

Default cCodReserva	:= ""
Default cCliente 	:= ""
Default cLoja 		:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Msg de erro default da funcao                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMsgErro			:= STR0008 + STR0026 + Chr(10) 					//"Parâmetros inválidos para a função Gaca100_04."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida os parametros                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType( aReservas ) <> "A"
	AADD( aRet , {1,cMsgErro,STR0011} ) 							//"Erro no parâmetro com as informações das publicações."
	Return(aRet)
Else
	If Empty( aReservas )
		AADD( aRet , {1,cMsgErro,STR0012} ) 						//"Não foi informado os dados das publicações."
		Return(aRet)
	Endif
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Msg de erro default da funcao                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMsgErro			:= STR0026 + " - " + Alltrim(Upper(FunName())) 		//"Não será possível efetuar a reserva."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida os parametros                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SA1" )		// LOCALIZANDO CLIENTE
dbSetOrder( 1 )				// A1_FILIAL+A1_COD+A1_LOJA
If Empty(cCliente+cLoja) .Or. !dbSeek(xFilial("SA1")+cCliente+cLoja)
	AADD( aRet , { 1 , cMsgErro , STR0009+cCliente+cLoja+STR0010 } ) 	//"Cliente: "###" não encontrado na base de dados."
	Return(aRet)
EndIf

dbSelectArea( "JMO" )      	// LOCALIZANDO USUÁRIO DO ACERVO
dbSetOrder( 1 )				// JMO_FILIAL+JMO_CLIENT+JMO_LOJA
If Empty(cCliente+cLoja) .Or. !dbSeek(xFilial("JMO")+cCliente+cLoja)
	AADD( aRet , { 1 , cMsgErro , STR0028+cCliente+cLoja+STR0010 } ) 	//"Usuário: "###" não encontrado na base de dados."
	Return(aRet)
Else
	If JMO->JMO_STATUS <> "1"
		AADD( aRet , { 1 , cMsgErro , STR0028+cCliente+cLoja+STR0027 } ) //"Usuário: "###" suspenso!"
		Return(aRet)
	Else
		cTipUsu	 := JMO->JMO_TPUSR
	EndIf
Endif

nPosCodLoc := aScan( oGDReserva:aHeader, { |x| Alltrim(x[2])=="JMN_LOCACE" } )

If nOpc == 3 .Or. nOpc == 4
	//Verifica se ha exemplares selecionados que nao sejam do local do operador
	For nX := 1 To Len(oGDReserva:aCols)
		If !oGDReserva:aCols[nX][Len(oGDReserva:aHeader)+1] //Se nao estiver Deletado
			nPosCodLoc := aScan( oGDReserva:aHeader, { |x| Alltrim(x[2])=="JMN_LOCACE" } )
			If GacxGetLoc() = Nil
				GACA220()
			EndIf
			If oGDReserva:aCols[nX][nPosCodLoc] != GacxGetLoc() //cLocalLog
				If !MsgYesNo(STR0032) //"Há exemplares selecionados de outros locais do usuario logado. Confirma a reserva?"
				   	AADD( aRet , { 1 , cMsgErro , STR0033 } )  //"Selecione os exemplares corretos para efetuar a gravação."
				   	Return(aRet)
				Else
					Exit 
				EndIf
			EndIf
		EndIf
	Next
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o codigo da reserva nao for informado pega o numero do semaforo      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3 .And. Empty(cCodReserva)
	nSaveSx8	:= GetSx8Len()
	cCodReserva := CriaVar( "JMN_RESERV" )
	lConfirmaSx8:= .T.
Endif
        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a gravacao do JMN                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "JMN" )
dbSetOrder( 1 ) 													// JMN_FILIAL+JMN_RESERV+JMN_EXEMPL+JMN_CLIENT+JMN_LOJA

If nOpc == 3

	Begin Transaction 
	For nX := 1 to Len( aReservas )
		RecLock("JMN",.T.)
		JMN->JMN_FILIAL	:= xFilial("JMN")
		JMN->JMN_RESERV	:= cCodReserva
		JMN->JMN_CLIENT	:= cCliente
		JMN->JMN_LOJA	:= cLoja
		JMN->JMN_EXEMPL	:= aReservas[nX][1]
		JMN->JMN_PUBLIC	:= aReservas[nX][2]
		JMN->JMN_DTMOV	:= aReservas[nX][3]
		JMN->JMN_DTLIM	:= aReservas[nX][4]
		JMN->JMN_CODUSU := __cUserID //Codigo do Usuario corrente
		MsUnlock()
	Next nX
	End Transaction 

ElseIf nOpc == 4
               
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a alteracao                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta a array com os recnos para o controle da alteracao             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSeek( xFilial("JMN")+cCodReserva )
	While !Eof() .And. JMN->JMN_FILIAL+JMN->JMN_RESERV == xFilial("JMN")+cCodReserva
		aAdd( aRecnoJMN, JMN->(Recno()) )
		dbSkip()
	Enddo

	Begin Transaction 
	For nX := 1 to Len( aReservas )
		lAppend := !dbSeek( xFilial("JMN")+cCodReserva+aReservas[nX][1]+cCliente+cLoja )
			RecLock("JMN",lAppend)
			JMN->JMN_FILIAL	:= xFilial("JMN")
			JMN->JMN_RESERV	:= cCodReserva
			JMN->JMN_CLIENT	:= cCliente
			JMN->JMN_LOJA	:= cLoja
			JMN->JMN_EXEMPL	:= aReservas[nX][1]
			JMN->JMN_PUBLIC	:= aReservas[nX][2]
			JMN->JMN_DTMOV	:= aReservas[nX][3]
			JMN->JMN_DTLIM	:= aReservas[nX][4]
			MsUnlock()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Limpa o array com os recnos para o controle da alteracao                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			nPos := aScan( aRecnoJMN, JMN->(Recno()) )
			If nPos > 0
				aDel( aRecnoJMN, nPos )
				aSize( aRecnoJMN, Len(aRecnoJMN)-1 )
			Endif
	Next nX
	
	For nX := 1 to Len( aRecnoJMN )
		dbGoTo( aRecnoJMN[nX] )
		RecLock( "JMN", .F. )
		dbDelete()
		MsUnlock()
	Next nX
	
	End Transaction 
                  
ElseIf nOpc == 5

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui a reserva                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSeek( xFilial("JMN")+cCodReserva )
	If JMN->JMN_CODUSU == __cUserID //Permite exclusao total para o mesmo usuario que incluiu a reserva
		Begin Transaction
		While !Eof() .And. JMN->JMN_FILIAL+JMN->JMN_RESERV == xFilial("JMN")+cCodReserva
			RecLock( "JMN", .F. )
			dbDelete()
			MsUnlock()
			dbSkip()
		Enddo
		End Transaction
	Else
		cQuery := "Delete " + RetSQLName("JMN") + " From " + RetSQLName("JMN") + " JMN, "
		cQuery += RetSQLName("JM1") + " JM1, "
		cQuery += RetSQLName("JMT") + " JMT "
		cQuery += "Where JMN.JMN_FILIAL = '" + xFilial("JMN") + "' And "
		cQuery += "JM1.JM1_FILIAL = '" + xFilial("JM1") + "' And "
		cQuery += "JMT.JMT_FILIAL = '" + xFilial("JMT") + "' And "
		cQuery += "JMN.JMN_EXEMPL = JM1.JM1_EXEMPL And "
		cQuery += "JM1.JM1_LOCACE = JMT.JMT_CODLOC And "
		cQuery += "JMT.JMT_CODUSR = '" + __cUserID + "' And "
		cQuery += "JMN.JMN_RESERV = '" + cCodReserva + "' And "
		cQuery += "JMN.D_E_L_E_T_ = '' And JM1.D_E_L_E_T_ = '' And JMT.D_E_L_E_T_ = ''"
		   
        TCSQLEXEC(cQuery)
			
		DbSelectArea("JMN")
		DbSetOrder(1)
		If (DbSeek(xFilial() + cCodReserva))
			cMens := STR0034 + Chr(10) //"Não foi possível excluir todos os itens. "
			cMens += STR0035 //"Para poder excluir totalmente a reserva é necessário que o usuário possua acesso aos locais de origem dos exemplares reservados."
			MsgInfo(cMens)
		EndIf
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o codigo da reserva nao for informado pega o numero do semaforo      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3 .And. lConfirmaSx8
	While (GetSx8Len() > nSaveSx8)
		ConfirmSx8()
	End
Endif

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca100_05ºAutor  ³Andre Veiga         º Data ³  28/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mostra as reservas efetuadas para determinada publicacao e  º±±
±±º          ³para determinado cliente                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_05( oJanela, cCliente, cLoja, cCodExemplar, cPublic )
Local aSizeAut 		:= {}											// Variavel para montagem da tela 
Local nTamWinCol	:= oMainWnd:nRight-(oMainWnd:nRight/4)			// Tamanho da tela em colunas 
Local nTamWinLin	:= oMainWnd:nBottom-(oMainWnd:nBottom/3)		// Tamanho da tela em linhas
Local aObjects1 	:= {}											// Variavel para montagem da tela (Folders)
Local aInfo1		:= {}											// Variavel para montagem da tela (Folders)
Local aPosObj1		:= {}											// Variavel para montagem da tela (Folders)
Local aCamposGetD	:= {}						// Campos da GetDados
Local aCamposEnc	:= {}						// Campos que serao tratados na enchoice
Local aCampos 		:= {}						// Campos que serao tratados na enchoice. Utilizada na MSMGET
Local aHeaderAux	:= {}						// aHeader
Local aColsAux		:= {}						// aCols
Local nX			:= 0						// Variavel para controle de loop
Local oMainDlg		:= If(ValType(oJanela)=="O",oJanela,oMainWnd)
Local oDlgReserva													// Objeto da Dialog
Local oGDJMN														// Objeto GetDados das reservas
Local oEncJMN														// Objeto Enchoice das reservas
Local lIncluiOld	:= Inclui					// Variavel para o controle da visualizacao

Default cCliente	:= ""						// Deve ser inicializado vazio 
Default cLoja 		:= ""						// Deve ser inicializado vazio 
Default cCodExemplar:= ""						// Deve ser inicializado vazio 
Default cPublic 	:= ""						// Deve ser inicializado vazio 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida os parametros                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( cCliente+cLoja ) .And. Empty( cCodExemplar ) .And. Empty(cPublic)
	MsgStop(STR0014) //"Operação inválida. Não há informações à pesquisar."
	Return Nil
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a variavel com as dimensoes da tela                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSizeAut := {0, 12, (nTamWinCol/2)+3, (nTamWinLin)/2, nTamWinCol, nTamWinLin, 0}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as posicoes dos objetos na tela                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aObjects1, {100,30,.T.,.T.} )
AADD( aObjects1, {100,70,.T.,.T.} )

aInfo1    := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }
aPosObj1  := MsObjSize( aInfo1, aObjects1, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o cliente foi infomado para montar a tela de pesquisa por   ³
//³ cliente ou por publicacao                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cCliente + cLoja)	// Pesquisa das reservas POR CLIENTE
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos que serão tratados na enchoice                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCamposEnc := { "JMN_CLIENT", "JMN_LOJA", "JMN_NOME", "JMO_STATUS" }
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o cliente e inicializa as variaveis da enchoice                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SA1" )
	dbSetOrder( 1 )	// A1_FILIAL+A1_COD+A1_LOJA
	If !dbSeek( xFilial("SA1")+cCliente+cLoja )
		MsgStop(STR0015) //"O cliente informado não foi encontrado na base de dados."
		Return Nil
	Else
		M->JMN_CLIENT 	:= SA1->A1_COD
        M->JMN_LOJA 	:= SA1->A1_LOJA
        M->JMN_NOME		:= SA1->A1_NOME
		dbSelectArea( "JMO" )
		dbSetOrder( 1 )	// JMO_FILIAL+JMO_CLIENT_JMO_LOJA
		If dbSeek( xFilial("JMO")+M->JMN_CLIENT+M->JMN_LOJA )
			M->JMO_STATUS := JMO->JMO_STATUS
		Endif
	Endif

Else // Pesquisa das reservas POR EXEMPLAR ou POR PUBLICACOES

	If !Empty(cCodExemplar)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos que serão tratados na enchoice                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCamposEnc := { "JMN_EXEMPL", "JMN_PUBLIC", "JMN_TOMBO", "JMN_TITULO" }
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa a publicacao e inicializa as variaveis da enchoice             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M->JMN_TITULO 	:= Gaca180_11( cCodExemplar, "JM0_TITULO" )
		If M->JMN_TITULO == Nil
			MsgStop(STR0016) //"O código do exemplar informado não foi encontrado na base de dados."
			Return Nil
		Else
			M->JMN_EXEMPL 	:= cCodExemplar
			M->JMN_PUBLIC	:= Gaca180_11( cCodExemplar, "JM0_PUBLIC" )
			M->JMN_TOMBO	:= Posicione( "JM1", 1, xFilial("JMN")+cCodExemplar, "JM1_TOMBO" )
		Endif
			
	Else          

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos que serão tratados na enchoice                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCamposEnc := { "JMN_PUBLIC", "JMN_TITULO" }
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa a publicacao e inicializa as variaveis da enchoice             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JM0->(dbSetOrder(1))
		If ! JM0->(dbSeek(xFilial("JM0")+cPublic))
			MsgStop(STR0017) //"O código da publicação informado não foi encontrado na base de dados."
			Return Nil
		Else
			M->JMN_PUBLIC	:= cPublic
			M->JMN_TITULO	:= JM0->JM0_TITULO
		Endif

	Endif		

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array aCampos com os campos que serao tratados na enchoice      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SX3" )
dbSetOrder( 2 )  // X3_CAMPO
For nX := 1 to Len( aCamposEnc )

	If dbSeek(PadR(aCamposEnc[nX],10))
	
		If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
            
			ADD FIELD aCampos TITULO SX3->X3_TITULO CAMPO SX3->X3_CAMPO ;
			TIPO SX3->X3_TIPO TAMANHO SX3->X3_TAMANHO DECIMAL SX3->X3_DECIMAL ;
			VALID GACA180_02(SX3->X3_VALID) PICTURE PesqPict(SX3->X3_ARQUIVO,SX3->X3_CAMPO) ;
			NIVEL 1 VISUAL F3 SX3->X3_F3 BOX SX3->X3_CBOX 
            
	    Endif
	    
	Endif
	
Next nX
dbSelectArea( "SX3" )
dbSetOrder( 1 )	// X3_ARQUIVO+X3_ORDEM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos que aparecerão na GetDados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SX3" )
dbSetOrder( 1 )		// X3_ARQUIVO+X3_ORDEM
dbSeek( "JMN" )
While !(SX3->(Eof())) .And. SX3->X3_ARQUIVO == "JMN"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pega os campos que estao em uso e ainda nao foram selecionados para     ³
	//³ entrar na GetDados                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. aScan(aCamposEnc,Alltrim(SX3->X3_CAMPO))==0
		aAdd( aHeaderAux,{	x3titulo(),;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							SX3->X3_VALID,;
							SX3->X3_USADO,; 
							SX3->X3_TIPO,;
							SX3->X3_F3,;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX,;
							SX3->X3_RELACAO,;
							.F. /*Nao permite alteracao*/	})
	Endif
	SX3->(dbSkip())
End
SX3->(dbSetOrder( 1 ))	// X3_ARQUIVO+X3_ORDEM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a funcao para alimentar o aCols                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Inclui := .F.	// Define o valor da lInclui como .F. para a correta visualizacao da publicacao
aColsAux := Gaca100_06( aHeaderAux,cCliente,cLoja,cCodExemplar,cPublic )
Inclui := lIncluiOld	// Volta o valor original da lInclui

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da interface com o usuario                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgReserva TITLE STR0006 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] of oMainDlg PIXEL //"Reservas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Enchoice                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Msmget():New(cAlias,nReg,nOpc,aCRA,cLetras,cTexto,aACho,aPos,aCpos,nModelo,nColMens,cMensagem, cTudoOk,oWnd,lF3,lMemoria,lColumn,caTela,lNoFolder,lProperty,aField,aFolder,lCreate)
oEncJMN := MsMGet():New( "JMN",,2,,,,,aPosObj1[1],,,,,,oDlgReserva,,,,,,.T.,aCampos)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GetDados                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MsNewGetDados():New(nTop,nLeft,nBottom,nRight,nStyle,uLinhaOk,uTudoOk,cIniCpos,aAlter,nFreeze,nMax,cFieldOk,uSuperDel,uDelOk,oWnd,aParHeader,aParCols,uChange)
oGDJMN := MsNewGetDados():New(aPosObj1[2,1], aPosObj1[2,2], aPosObj1[2,3], aPosObj1[2,4], 0 /*GD_INSERT+GD_UPDATE+GD_DELETE*/,/*linok*/,/*tudok*/,/*cInitCpo*/,/*aCamposAltera*/,/*freeze*/,100,/*fieldok*/,/*superdel*/,/*delok*/,oDlgReserva,aHeaderAux,aColsAux)

ACTIVATE MSDIALOG oDlgReserva CENTERED ON INIT (EnchoiceBar(oDlgReserva,{||(oDlgReserva:End())},{||(oDlgReserva:End())}))

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca100_06ºAutor  ³Andre Veiga         º Data ³  28/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alimenta o aCols com as reservas                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca100_05                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_06( aHeaderAux,cCliente,cLoja,cCodExemplar,cPublic )
Local aColsAux			:= {}								// aCols
Local lPorCliente 		:= .F.								// Identifica se a consulta e por cliente, por exemplar ou por publicacao
Local lPorExemplar		:= .F.								// Identifica se a consulta e por cliente, por exemplar ou por publicacao
Local cChave 			:= ""								// Chave de pesquisa no JMN (Controle de reservas)
Local nOrdem			:= 0								// Numero da ordem do indice para busca no JMN
Local nX				:= 0								// Variavel para controle de Loop
Local nY				:= 0								// Variavel para controle de Loop

Default cCliente		:= ""
Default cLoja 			:= ""
Default cCodExemplar	:= ""
Default cPublic			:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identifica a Chave e a ordem de busca no arquivo de reservas            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPorCliente 		:= (!Empty(cCliente+cLoja))
lPorExemplar		:= !lPorCliente .And. (!Empty(cCodExemplar))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identifica a Chave e a ordem de busca no arquivo de reservas            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPorCliente
	cChave 	:= xFilial('JMN')+cCliente+cLoja+cCodExemplar
	nOrdem	:= 3 	// JMN_FILIAL+JMN_CLIENT+JMN_LOJA+JMN_EXEMPL
ElseIf lPorExemplar
	cChave := xFilial('JMN')+cCodExemplar+cCliente+cLoja
	nOrdem 	:= 2	// JMN_FILIAL+JMN_EXEMPL+JMN_CLIENT+JMN_LOJA
Else
	cChave := xFilial('JMN')+cPublic+cCodExemplar+cCliente+cLoja
	nOrdem 	:= 6	// JMN_FILIAL+JMN_PUBLIC+JMN_EXEMPL+JMN_CLIENT+JMN_LOJA
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca as reservas no JMN e carrega o aCols                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "JMN" )
dbSetOrder( nOrdem ) 
dbSeek( cChave )
While JMN->JMN_FILIAL == xFilial("JMN") .And. ;
		If(lPorCliente, JMN->JMN_CLIENTE+JMN_LOJA==cCliente+cLoja,;
		If(lPorExemplar,JMN->JMN_EXEMPL==cCodExemplar,JMN->JMN_PUBLIC==cPublic))

	aAdd( aColsAux, Array( Len(aHeaderAux)+1 ) )
	For nX := 1 to Len( aHeaderAux )
		If aHeaderAux[nX][10] == "V"
			aColsAux[Len(aColsAux)][nX] 	:= CriaVar(aHeaderAux[nX][2])
		Else
			M->&(aHeaderAux[nX][2])		:= &("JMN->"+aHeaderAux[nX][2])	// Inicializa as variaveis de memoria para o tratamento dos campos virtuais
			aColsAux[Len(aColsAux)][nX] 	:= &("JMN->"+aHeaderAux[nX][2])
		Endif
	Next nX
	aColsAux[Len(aColsAux)][Len(aHeaderAux)+1] := .F.
		
	dbSelectArea("JMN")
	dbSkip()
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao houve movimento para o cliente cria uma linha em branco a aCols  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aColsAux) = 0
	aColsAux := Array( 1, Len(aHeaderAux)+1 )
	For nX := 1 to Len( aHeaderAux )
		aColsAux[1][nX] := " "
	Next nX
	aColsAux[1][Len(aColsAux[1])] := .F.
Endif
               
Return aColsAux


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca100_07ºAutor  ³Andre Veiga         º Data ³  03/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao do campo JMN_EXEMPL                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca100                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_07()
Local aArea			:= GetArea() 							// Salva a area de trabalho
Local lRet 			:= .T.									// Retorno da funcao 
Local cCliente 		:= M->JMN_CLIENT						// Codigo do cliente
Local cLoja 		:= M->JMN_LOJA							// Loja do cliente
Local cCodExempl	:= &(ReadVar())		     				// Codigo do exemplar
Local aColsAux		:= {}									// aCols Auxiliar
Local aHeaderAux	:= {}									// aHeader Auxiliar
Local nPosExempl	:= 0									// Posicao do codigo do exemplar na GetDados
Local dDate 		:= CtoD("")									
Local nDiasBloque   := 0
Local nDiasAtraso   := 0
Local nCont         := 0
Local cTipoPublic   := ""  
Local cTitulo       := ""
Local nCnt          := 0						
Local nPosDtLim     := 0									// Podicao da data limite do acols
Local nLinha		:= oGDReserva:nAt						// n - Linha da aCols
Local nPosPublic	:= 0									// Posicao do campo publicação	
Local cCodPublic	:= Posicione("JM1",1,xFilial("JM1")+cCodExempl,"JM1_PUBLIC" ) //Cod. da publicacao relacionado a este exemplar

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A variavel lPassou foi criada devido a um bug na funcao de               ³
//³delecao que estah sendo chamada 2 vezes.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lPassou		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta as variaveis para a funcao                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsAux 	:= aClone(oGDReserva:aCols)
aHeaderAux	:= aClone(oGDReserva:aHeader)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o objeto ja foi criado para entao fazer a validacao         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lPassou
	
	//Deixo a tabela ordenada para efetuar a verificação de existencia de reservas para uma mesma publicacao
	JMN->(DbSetOrder( 7 ))	// JMN_FILIAL+JMN_PUBLIC+JMN_CLIENT+JMN_LOJA
	
	nPosDtLim	:= aScan( aHeaderAux, {|x| Alltrim(x[2]) == "JMN_DTLIM"  } )
	nPosExempl	:= aScan( aHeaderAux, {|x| Alltrim(x[2]) == "JMN_EXEMPL" } )
	nPosPublic	:= aScan( aHeaderAux, {|x| Alltrim(x[2]) == "JMN_PUBLIC" } )

	cTipoUser   := Posicione( "JMO",1,xFilial("JMO")+cCliente,"JMO_TPUSR" )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o exemplar ja foi digitado na getdados                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aScan( aColsAux, { |x| x[nPosExempl] == cCodExempl .And. !x[Len(aHeaderAux)+1] } ) > 0
		MsgStop( STR0018 ) //"Operação inválida. Este exemplar já foi informado anteriormente."
		lRet  := .F.
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o ja reservou algum exemplar da mesma publicação            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf aScan( aColsAux, { |x| x[nPosPublic] == cCodPublic .And. !x[Len(aHeaderAux)+1] } ) > 0
		MsgStop( STR0031 ) //"Operação inválida. Já existe reserva de um exemplar relacionado a mesma publicação para este usuário do acervo."
		lRet  := .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o usuário ja reservou algum exemplar da mesma publicacao    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf JMN->(dbSeek( xFilial("JMN")+cCodPublic+cCliente+cLoja )) .And. (JMN->JMN_DTLIM >= dDataBase .Or. Empty(JMN->JMN_DTLIM))
		MsgStop( STR0031 ) 	//"Operação inválida. Já existe reserva de um exemplar relacionado a mesma publicação para este usuário do acervo."
		lRet := .F.

	Else
		
		For nCont := 1 to Len( aHeaderAux )
			If Alltrim(aHeaderAux[nCont][2]) == "JMN_EXEMPL"
				cTipoPublic := Posicione( "JM1",1,xFilial("JM1")+cCodExempl ,"JM1_PUBLIC" ) 	// Tipo de publicacao
				cTitulo     := Gaca100_14( cCodExempl, "JM0_TPPUBL" ) 								// Titulo = JM3, JM4 etc
			Endif
		Next nCont
		
		JML->(dbSetOrder( 1 ))									// JML_FILIAL+JML_TPUSR+JML_TPPUBL

		If JML->(dbSeek( xFilial("JML")+cTipoUser+cTitulo ))
			nDiasBloque  := JML->JML_BLQPRZ  					// Dias Bloqueio
			nDiasAtraso	 := JML->JML_BLQATR  					// Dias Atraso
			nPrazo	     := JML->JML_RESERV   					// Prazo
			dDate        := Gaca100_16(nPrazo)  				// Funcção que retorna o dia real de reserva considerando regra de emprestimo,
																// calendario e dia de exceção de calendario. 
			
			For nCnt := 1 to Len( aHeaderAux )
				If Alltrim(aHeaderAux[nCnt][2])  == "JMN_DTLIM"
					If aColsAux[nLinha][nPosExempl] <> cCodExempl
						GDFieldPut("JMN_DTLIM",dDate,nLinha) 	// Inclui Data conforme regra
					EndIf
				EndIf
			Next nCnt
			
		Else
			
			For nCnt := 1 to Len( aHeaderAux )
				If (Alltrim(aHeaderAux[nCnt][2])  == "JMN_DTLIM")
					If aColsAux[nLinha][nPosExempl] <> cCodExempl
						GDFieldPut("JMN_DTLIM",Date(),nLinha) // Se não existir regra cadastrada, inclui data atual
					EndIf
				EndIf
			Next nCnt
			
		Endif

	Endif
	
EndIf // lPassou

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a publicacao esta reservada                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	lRet := Gaca180_13( cCodExempl )
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a area de trabalho                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Gaca100_09ºAutor  ³Andre Veiga         º Data ³  22/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a validacao na delecao da linha no aCols                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GACA100                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_09()
Local lRet 			:= .T.							// Retorno da funcao
Local aColsAux		:= aClone(oGDReserva:aCols)		// aCols Auxiliar
Local aHeaderAux	:= aClone(oGDReserva:aHeader)	// aHeader Auxiliar
Local nLinha		:= oGDReserva:nAt				// n - Linha da aCols
Local nPosExempl	:= 0							// Posicao do codigo do exemplar na GetDados
Local nPosLocal		:= 0							// Posicao do Local do exemplar na GetDados
Local cCodLocal	 	:= Space(06)					// Codigo do local do exemplar na GetDados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A variavel lPassou foi criada devido a um bug na funcao de               ³
//³delecao que estah sendo chamada 2 vezes.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lPassou		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o objeto ja foi criado para entao fazer a validacao         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lPassou

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida a volta da linha                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosExempl	:= aScan( aHeaderAux, {|x| Alltrim(x[2]) == "JMN_EXEMPL" } )
	nPosLocal	:= aScan( aHeaderAux, {|x| Alltrim(x[2]) == "JMN_LOCACE" } )
	cCodExempl	:= aColsAux[nLinha][nPosExempl]
	cCodLocal	:= aColsAux[nLinha][nPosLocal]

	If aColsAux[nLinha][Len(aColsAux[nLinha])]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a publicacao ja foi digitada na getdados                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aScan( aColsAux, { |x| x[nPosExempl] == cCodExempl .And. !x[Len(aHeaderAux)+1] } ) > 0
			MsgStop( STR0018 ) //"Operação inválida. Este exemplar já foi informado anteriormente."
			lRet := .F.
		EndIf
	EndIf

	If lRet
		If ! INCLUI
			If M->JMN_CODUSU != __cUserID //Permite exclusao total para o mesmo usuario que incluiu a reserva
				//Verificar se o usuario possui acesso no local do exemplar e permitir ou nao a exclusao
				If ! (cCodLocal $ GACVFLoc())
					lRet := .F.
					MsgStop( STR0037 ) //"Usuario sem acesso para deletar a linha."
				EndIf
			EndIF
		EndIf
	Endif
Endif

lPassou := !lPassou
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Gaca100_10ºAutor  ³Andre Veiga         º Data ³  08/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe uma reserva para o cliente               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracao ³Somente podera ser efetuada reservar por exemplar           º±±
±±º          ³nao existe controle de fila de reservas                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GACA100                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_10( cCodExemplar, cPublicacao, cCliente, cLoja , lRenovacao )
Local lRet 				:= .F.						// Retorno da funcao
Local nReserv := 0  // quantidade de exemplares reservados
Local lReservou := .F. // indica se o cliente que solicita o livro solicitou reserva
Local cQuery	:= ""
Local nTotExempl := 0 // Total de exemplares da mesma publicacao
Local nTotAlugad := 0 // Total de exemplares da mesma publicacao alugados
Local aArea 	:= GetArea()				// Area de utilização antes da entrada na Função
Local aAreaJMN 	:= {}  						// salvar a posição original da tabela de reservas

Default cCodExemplar 	:= ""
Default cPublicacao		:= ""
Default cCliente		:= ""
Default cLoja			:= ""
Default lRenovacao		:= .F.

DbSelectArea("JMN")
aAreaJMN := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o exemplar ja esta reservado                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
If !Empty(cCodExemplar)
	JMN->(dbSetOrder( 4 ))		// JMN_FILIAL+JMN_EXEMPL+JMN_RESERV
	If JMN->(dbSeek( xFilial("JMN")+cCodExemplar )) .And. (JMN->JMN_DTLIM >= dDataBase .Or. Empty(JMN->JMN_DTLIM))
		lRet := JMN->JMN_CLIENT+JMN->JMN_LOJA == cCliente+cLoja
		If !lRet
			If ExistBlock("GC100REN")
				lRet := ExecBlock("GC100REN",.F.,.F.,{cCliente,cLoja,cCodExemplar,cPublicacao,lRenovacao})
			Else
				MsgStop( STR0019 ) 	//"Ja existe uma reserva deste exemplar para outro usuario."
			EndIf
		Endif
	Endif
Endif
*/


//Localiza o codigo da publicacao e o total de exemplares ativos
cQuery := " SELECT COUNT(*) TOTAL, JM1_PUBLIC "
cQuery += " FROM " + RetSqlName("JM1")
cQuery += " WHERE JM1_FILIAL = " + ValToSql( xFilial("JM1") )
cQuery += " AND JM1_PUBLIC = " + ValToSql(cPublicacao)
cQuery += " AND JM1_STATUS = '1' "
cQuery += " AND D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY JM1_PUBLIC "
cQuery := ChangeQuery(cQuery)
if select("TOTJM1") > 0                                                                                                                                 
	TOTJM1->(dbCloseArea())
endif
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TOTJM1",.F.,.T.)                                                                                           
If TOTJM1->(!Eof())
	nTotExempl :=  TOTJM1->TOTAL
EndIf                                        
TOTJM1->(dbCloseArea())

// Verifica quantidade de exemplares alugados
cQuery := " SELECT COUNT(*) ALUGADO, JMM_PUBLIC "
cQuery += " FROM " + RetSqlName("JMM")
cQuery += " WHERE JMM_FILIAL = " + ValToSql( xFilial("JMM") )
cQuery += " AND JMM_PUBLIC = " + ValToSql(cPublicacao)
cQuery += " AND JMM_DTENT = ' ' "
cQuery += " AND D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY JMM_PUBLIC "
cQuery := ChangeQuery(cQuery)
if select("TOTJMM") > 0                                                                                                                                 
	TOTJMM->(dbCloseArea())
endif
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TOTJMM",.F.,.T.)                                                                                           
If TOTJMM->(!Eof())
	nTotAlugad :=  TOTJMM->ALUGADO
EndIf                                        
TOTJMM->(dbCloseArea())

//Verifica se existe reserva de algum exemplar de mesma publicacao
JMN->(dbSetOrder( 7 )) //JMN_FILIAL, JMN_PUBLIC, JMN_CLIENT, JMN_LOJA, R_E_C_N_O_, D_E_L_E_T_
If JMN->(dbSeek( xFilial("JMN")+ cPublicacao ))
	While JMN->( !Eof() ) .and. JMN->(JMN_FILIAL + JMN_PUBLIC)  == xFilial("JMN")+ cPublicacao
		If JMN->JMN_CLIENT+JMN->JMN_LOJA == cCliente+cLoja .and. (JMN->JMN_DTLIM >= dDataBase .Or. Empty(JMN->JMN_DTLIM))
			lReservou := .T.
		ElseIf !Empty(JMN->JMN_DTLIM)
			If JMN->JMN_DTLIM >= dDataBase
				nReserv++
			EndIf
		EndIf			     
		JMN->( DBSkip() )
	EndDo
EndIf


If lReservou
	// Se cliente reservou o exemplar desta publicacao permite alugar
	lRet := .T.
Elseif nReserv < (nTotExempl - nTotAlugad)                          
	//Se nã houver exemplares disponiveis e cliente nao reservou nao permite alugar
	lRet := .T.
Elseif lRenovacao .and. nReserv <= (nTotExempl - nTotAlugad)                          
	//Se nã houver exemplares disponiveis e cliente nao reservou nao permite alugar
	lRet := .T.
EndIf	

If !lret
	If ExistBlock("GC100REN")
		lRet := ExecBlock("GC100REN",.F.,.F.,{cCliente,cLoja,cCodExemplar,cPublicacao,lRenovacao})
	Else
		MsgStop( STR0019 ) 	//"Ja existe uma reserva deste exemplar para outro usuario."
	EndIf	
EndIf

// Restauro a área da JMN
RestArea( aAreaJMN )

// Restauro última área de trabalho
RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca100_11ºAutor  ³Andre Veiga         º Data ³  18/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Envia e-mail ao usuario do acervo indicando que a publicacaoº±±
±±º          ³que estava reserva jah foi devolvida ao acervo              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³void     Gaca100_11( aExp2 )                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Array contendo:                                             º±±
±±º          ³   [1] - Codigo do cliente                                  º±±
±±º          ³   [2] - Codigo da loja do cliente                          º±±
±±º          ³   [3] - Codigo do exemplar                                 º±±
±±º          ³   [4] - Data limite da reserva                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObservacao³Jah deverah estar posicionado no codigo da reserva          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_11( aEmailReserva )
Local lRet			:= .F. 									// Retorno da funcao
Local cMensagem	 	:= ""									// Mensagem do corpo do e-mail
Local cAssunto		:= ""									// Assunto do e-mail
Local cEmail 		:= ""									// E-mail do usuario do acervo
Local aRetMail		:= ""									// Retorno do ponto de entrada do envio de e-mails
Local cAttach		:= ""									// Anexo do e-mail 
Local nX 			:= 1									// Variavel para controle de loop
Local cClienteOld 	:= ""									// Codigo+loja do cliente
Local cPublicacoes 	:= ""									// Controle das publicacoes por cliente
Local aEmailAux		:= {}									// Array auxiliar para o ponto de entrada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena o array por cliente para enviar um unico e-mail para cada cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSort( aEmailReserva,,, { |x,y| x[1]+x[2] > y[1]+y[2] } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre o array e monta os e-mails por cliente                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nX <= Len( aEmailReserva )
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Controle se o cliente eh o mesmo                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cClienteOld := aEmailReserva[nX][1] + aEmailReserva[nX][2]
	cPublicacoes := ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o cliente                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SA1->(dbSetOrder(1))	// A1_FILIAL+A1_COD
	SA1->(dbSeek(xFilial("SA1")+cClienteOld))
	cEmail := Alltrim(SA1->A1_EMAIL)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o cliente tem e-mail cadastrado                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( cEmail )	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o corpo do e-mail                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAttach		:= ""
		cAssunto 	:= STR0021 //"Reservas de publicações"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicio da mensagem                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMensagem	:= "<html><body><font face='Verdana' size=2>
		cMensagem 	+= Capital(Alltrim(SA1->A1_NOME)) + "," + Replicate("<br>",2)
		cMensagem 	+= STR0030 + Replicate("<br>",2)
		cMensagem 	+= '<table width="500" border="1" cellspacing="1" cellpadding="4"><tr><td colspan="3" bgcolor="#2B2C7C" width=80%>'
		cMensagem 	+= '<Font face="Verdana" size="2" color="white">'
		cMensagem 	+= STR0022  //"Publicação"
		cMensagem	+= '</font></td><td colspan="3" bgcolor="#2B2C7C" width=20%>'
		cMensagem 	+= '<Font face="Verdana" size="2" color="white">'
		cMensagem 	+= STR0023 //"Data limite da reserva"
		cMensagem	+= '</font></td></tr>' 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Relacao das publicacoes                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While nX <= Len( aEmailReserva ) .And. cClienteOld == aEmailReserva[nX][1] + aEmailReserva[nX][2]
			aAdd ( aEmailAux, aClone( aEmailReserva[nX] ) )
			cMensagem	+= 	'<tr><td colspan="3"><Font face="Verdana" size="2">'
			cMensagem	+= 	Gaca180_11( aEmailReserva[nX][3], "JM0_TITULO" )
			cMensagem	+= 	'</font></td><td colspan="3"><Font face="Verdana" size="2">
			cMensagem	+= 	Dtoc( aEmailReserva[nX][4] )
			cMensagem	+= 	'</font></td></tr>'
			nX++
		End
		
		cMensagem 	+= '</table>' + Replicate("<br>",2) 
		cMensagem 	+= STR0024 //"Atenciosamente, "
		cMensagem 	+= Replicate("<br>",2)
		cMensagem 	+= SM0->M0_NOMECOM
		cMensagem 	+= "</font></body></html>" 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada para a customizacao do e-mail                          ³
		//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
		//³ Nome do ponto: GAC10001                                                 ³
		//³ Chamada      : No envio do e-mail indicando que o exemplar reservado    ³
		//³                anteriormente esta disponivel                            ³
		//³ Parametros   : Array contendo                                           ³
		//³                [1] - Corpo da mensagem                                  ³
		//³                [2] - Assunto                                            ³
		//³                [3] - E-mail do destinatario                             ³
		//³                [4] - Array contendo                                     ³
		//³                      [1] - Codigo do cliente                            ³
		//³                      [2] - Codigo da loja do cliente                    ³
		//³                      [3] - Codigo do exemplar                           ³
		//³                      [4] - Data limite da reserva                       ³
		//³ Retorno      : Array contendo                                           ³
		//³                [1] - Corpo da mensagem                                  ³
		//³                [2] - Assunto                                            ³
		//³                [3] - E-mail do destinatario                             ³
		//³ Observacao   : Nenhuma                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("GAC10001")
			aRetMail 	:= ExecBlock( "GAC10001",.F.,.F., { cMensagem, cAssunto, cEmail, aEmailAux } )
			If ValType( aRetMail ) <> "A"
				MsgStop(STR0025) //"Retorno inválido do Rdmake 'GAC18001'. O e-mail não será enviado."
				cMensagem := ""
			Else
				If Len(aRetMail) < 3
					MsgStop(STR0025) //"Retorno inválido do Rdmake 'GAC18001'. O e-mail não será enviado."
					cMensagem := ""
				Else
					cMensagem 	:= aRetMail[1]
					cAssunto	:= aRetMail[2]
					cEmail		:= aRetMail[3]
				Endif
			Endif
		Endif

	Else
		While nX <= Len( aEmailReserva ) .And. cClienteOld == aEmailReserva[nX][1] + aEmailReserva[nX][2]
			nX ++ 
		End
	Endif
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia o e-mail                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( cMensagem )
		ACSendMail(,,,,cEmail,cAssunto,cMensagem,cAttach)
	Endif

End

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca100_12ºAutor  ³Andre Veiga         º Data ³  18/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a validacao da linha da aCols                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³lExp1 := Gaca100_12()                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Logico. Permite ou nao mudar de linha                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObservacao³Quando o campo JMN_EXEMPL (Cod.exemplar) estiver vazio,     º±±
±±º          ³o campo JMN_DTLIM (Data limite da reserva) DEVE estar em    º±±
±±º          ³branco.                                                     º±±
±±º          ³Isto porque enquanto nao for informado o codigo do exemplar º±±
±±º          ³nao pode ser definido um limite para a reserva.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC - Gaca100                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_12()
Local lRet	 			:= .T. 								// Retorno da funcao
Local nPosExempl		:= 0								// Posicao do exemplar na getdados
Local nPosDtLim			:= 0								// Posicao da data limite da getdados
Local aHeaderAux		:= aClone(oGDReserva:aHeader)		// aHeader Auxiliar
Local nLinha			:= oGDReserva:nAt					// Linha da GetDados onde esta posicionado o cursor
Local dDate2
Local nCnt              := 0
Local nCnt2             := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as posicoes dos campos na GetDados                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosExempl	:= aScan(aHeaderAux, {|x| Alltrim(x[2]) == "JMN_EXEMPL" } )
nPosDtLim	:= aScan(aHeaderAux, {|x| Alltrim(x[2]) == "JMN_DTLIM" } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o exemplar nao for informado o campo data de limite DEVERA estar em  ³
//³ branco                                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(oGDReserva:aCols[nLinha][nPosExempl])
	oGDReserva:aCols[nLinha][nPosDtLim] := Ctod(Space(8)) 
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca100_13ºAutora ³Solange Zanardi     º Data ³  01/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica quantidade de reservas existentes para o usuário   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³lExp1 := Gaca100_13( cExp1, cExp2 )                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³lExp1 - Numerico. Identifica quantos exemplares estão reser-º±±
±±º          ³        vados para determinado usuário do acervo            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cExp1 - Codigo do cliente                                   º±±
±±º          ³cExp2 - Codigo da loja do cliente                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GACA100                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_13( cCliente, cLoja, cTipPub )

Local nQtde 	:= 0						// Quantidade de reservas existentes para o cliente
Local cSeek 	:= ""						// Variácel para localização
Local aArea 	:= GetArea()				// Area de utilização antes da entrada na Função
Local aAreaJMN 	:= {}  						// Irei salvar a posição original da tabela de reservas

DbSelectArea("JMN")
aAreaJMN := GetArea()

cSeek := xFilial("JMN") + cCliente + cLoja

DbSelectArea("JMN")
DbSetOrder(3) //JMN_FILIAL+JMN_CLIENT+JMN_LOJA+JMN_EXEMPL
If DbSeek( cSeek )
   While !Eof() .And. JMN_FILIAL + JMN_CLIENT + JMN_LOJA == cSeek
		DbSelectArea("JM0")
		DbSetOrder(1) //JM0_FILIAL+JM0_PUBLIC
		If DbSeek( xFilial("JM0") + JMN->JMN_PUBLIC ) .And. Alltrim(Upper(JM0->JM0_TPPUBL)) == Alltrim(Upper(cTipPub))
		   If JMN->(JMN_DTLIM) >= dDataBase
		   	nQtde += 1
		   EndIf	
		EndIf
		DbSelectArea("JMN")
		DbSkip()
   Enddo
Endif

// Restauro a área da JMN
RestArea( aAreaJMN )

// Restauro última área de trabalho
RestArea( aArea )

Return(nQtde) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca100_14ºAutor  ³Andre Veiga         º Data ³  20/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Informa o codigo do exemplar e retorna um campo do JM0      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_14( cCodExemplar, cCampo )
Local aArea		:= GetArea()
Local uRetorno	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o arquivo de exemplares                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JM1")
dbSetOrder( 1 )	// JM1_FILIAL+JM1_EXEMPL
If dbSeek(xFilial("JM1")+cCodExemplar)
	dbSelectArea("JM0")
	dbSetOrder(1)	// JM0_FILIAL+JM0_PUBLIC
	If dbSeek(xFilial("JM0")+JM1->JM1_PUBLIC)
		uRetorno := &( If(At("->",cCampo)>0,cCampo,"JM0->"+cCampo ) )
	Endif
Endif

RestArea( aArea )
Return uRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca100_15ºAutora ³Solange Zanardi     º Data ³  08/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se os limites de emprestimos foram excedidos       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_15(nOpc)
Local aArea			:= GetArea()
Local lRet			:= .T.
Local nCont			:= 0
Local nTotPub		:= 0
Local aToTPub		:= {}
Local cTipoPub		:= ""
Local aRegra		:= {}
Local cCliente 		:= M->JMN_CLIENT						
Local cLoja 		:= M->JMN_LOJA							
Local cTipoUsr		:= ""
Local aHeaderAux	:= {}
Local aColsAux		:= {}
Local aReservas		:= {}
Local nPosDtLim		:= 0
Local nPosExempl 	:= 0
Local nPosPublic 	:= 0
Local cQuery		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somente efetuar a validação se existir o novo campo de controle para maximo de emprestimos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpc == 3 .Or. nOpc == 4)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta as variaveis para chamar a rotina de gravacao                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsAux 	:= aClone(oGDReserva:aCols)
	aHeaderAux	:= aClone(oGDReserva:aHeader)
	nPosDtLim	:= aScan( aHeaderAux, { |x| Alltrim(x[2])=="JMN_DTLIM" } )
	nPosExempl 	:= aScan( aHeaderAux, { |x| Alltrim(x[2])=="JMN_EXEMPL" } )
	nPosPublic 	:= aScan( aHeaderAux, { |x| Alltrim(x[2])=="JMN_PUBLIC" } )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as linhas ativas para a inclusao / alteracao                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCont := 1 to Len(aColsAux)
		If !aColsAux[nCont][Len(aHeaderAux)+1] .And. (!Empty(aColsAux[nCont][nPosExempl]) .Or. !Empty(aColsAux[nCont][nPosPublic]) .OR. !Empty(aColsAux[nCont][nPosDtLim]))
		   If aColsAux[nCont][nPosDtLim]==Ctod("  /  /  ")
			  Loop	
		   Else	
			aAdd( aReservas, { aColsAux[nCont][nPosExempl],;
							   aColsAux[nCont][nPosPublic],;
							   M->JMN_DTMOV,;
							   aColsAux[nCont][nPosDtLim] } )
		   EndIf
		Endif
	Next nCont

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Vou efetuar a contagem de todos os itens emprestados para validar o se o limite foi excedido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCont := 1 To Len(aReservas)

		//Tipo de Ususario para procurar a regra
		cTipoUsr := Posicione("JMO",1,xFilial("JMO")+cCliente+cLoja,"JMO_TPUSR")
                                 
		//Tipo de Publicacao para procurar a regra
		cTipoPub := Posicione("JM0",1,xFilial("JMO")+aReservas[nCont][2],"JM0_TPPUBL")

		//Pega as reservas gravadas na Base de Dados
		nTotPub := Gaca100_13( cCliente, cLoja, cTipoPub )

		//Soma as reservas encontradas com as digitadas
		aEval( aTotPub , { |x| If(x[1]==cTipoPub,nTotPub+=1,NIL) } )
		nPos := Ascan( aTotPub , { |x| x[1] == cTipoPub } ) 

		//Se já existir substituo o valor pois foi recontado	
		If nPos > 0
			aTotPub[nPos,2] := nTotPub
		//Se não existir inicializo pois e o primeiro
		Else
		    Aadd(aTotPub,{cTipoPub,nTotPub})
		EndIf
		
	Next nCont
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se foi excedido o limite para algum tipo de publicacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotPub := 0

	For nCont := 1 To Len(aTotPub)
		aRegra := Gaca180_22(cTipoUsr,aTotPub[nCont,1])
		If Len(aRegra) > 0
			//Se existir regra por tipo de publicação validar cada a qtde para cada tipo
			cQuery := "SELECT count(*) QTD "
   			cQuery += "	 FROM " + RetSqlName("JMN")+ " JMN,"  + RetSqlName("JM0")+ " JM0 "
			cQuery += " WHERE JMN.JMN_FILIAL = '" + xfilial("JMN") + "' and" 
			cQuery += " JM0.JM0_FILIAL = '" + xfilial("JM0") + "' and"
   			cQuery += " JMN.JMN_PUBLIC = JM0.JM0_PUBLIC and "
   			cQuery += " JMN.JMN_CLIENT = '" + cCliente + "' and "
   			cQuery += " JM0.JM0_TPPUBL = '" + aTotPub[nCont,1] + "' "
   			cQuery += " and JMN.D_E_L_E_T_ <> '*' "
   			cQuery += " and JM0.D_E_L_E_T_ <> '*' "
  	
   			cQuery := ChangeQuery(cQuery)
   			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYJMN",.F.,.T.)
			If QRYJMN->QTD >= aRegra[8,2]
				lRet := .F.
				QRYJMN->(Dbclosearea())
				Exit
			EndIf
			QRYJMN->(Dbclosearea())	
			If aRegra[1,3] == "PUB"
				If (aRegra[8,2] > 0 .And. aTotPub[1,2] > aRegra[8,2]) .or. (aRegra[2,2] > 0 .And. aTotPub[1,2] > aRegra[2,2])
					lRet := .F.
					Exit
				EndIf
			//Somar o total de publicações pq nao existe separacao na regra
			Else
				nTotPub += aTotPub[nCont,2]
			EndIf
		else
			//Caso nao exista regra de emprestimo, a rotina nao deve continuar.
			Return (.F.)
		EndIf
	Next nCont
	
  	nTotPub += Len(aReservas)  
  	If 	Len(aReservas) > 0  .and. !Empty(aColsAux[oGDReserva:nAt][nPosExempl])
   		nTotPub += (aTotPub[1,2] - 1)
  	Else
  		//Caso nao exista itens a reservar, a rotina nao deve continuar.
        MsgStop(STR0012) // "Não foram informados os dados das publicações"
		Return (.F.)
  		//nTotPub += (aTotPub[1,2])
  	EndIf	
  	
	
	If nTotPub > 0 .And. (aRegra[8,2] > 0 .or. aRegra[2,2] > 0 ).And. (nTotPub > aRegra[8,2] .or. nTotPub > aRegra[2,2])
		lRet := .F.
	EndIf
	
EndIf      

If !lRet
	MsgInfo(STR0029,STR0036) //"Quantidade máxima de reservas excedida!"###"Atenção"
	//Se existir o controle de permissoes de usuarios verificar se o mesmo possui acesso de liberação  

   	If  TCCanOpen(RetSQLName("JMT")) .and. JMT->(FieldPos( "JMT_TIPPER" )) >0

	   	cQuery := "SELECT JMT_TIPPER  FROM " + RetSqlName("JMT") 
		cQuery += " WHERE JMT_FILIAL = '" + xfilial("JMT") + "' "
		cQuery += " and JMT_CODUSR ='" + __cUserId + "' "
		cQuery += " and D_E_L_E_T_ <> '*' "
   
   		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYJMT",.F.,.T.)                                                                                           
    
    	lRet := Iif(QRYJMT->JMT_TIPPER =="1", .T., .F.)
    
	    QRYJMT->(Dbclosearea())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de Entrada para que o cliente possa efetuar algum processo de validação que queira efetuar³
		//³como por exemplo solicitar senha de algum usuario que ja possua permissao                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	If ExistBlock( "GC100LIB" )
			lRet := ExecBlock( "GC100LIB", .F. , .F. )
		EndIf
	EndIf   
	 
EndIf

Return(lRet)    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca100_16ºAutor  ³Luis Gustavo        º Data ³  18/12/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcção que retorna o dia real de reserva considerando	  º±±
±±º			 ³ regra de emprestimo,calendario e dia de exceção de 		  º±±
±±º			 ³ calendario. 												  º±±
±±º          ³ 															  º±±
±±º			 ³ 															  º±±
±±º  		   															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca100_16(nPrazo)
Local aArea		:= GetArea()
Local cDtres	:= dtos(DataValida(DATE() + nPrazo))
Local lSeek1	:= .T.
Local lSeek2	:= .T.
dbSelectArea("SH9")
SH9->(dbSetOrder(4))   // H9_FILIAL+H9_TIPO+DTOS(H9_DTINI)+H9_FERRAM  
SH9->(DBGOTOP())

while lSeek1 
	while lSeek2
		If dbSeek( xFilial("SH9")+"E"+cDtres) 
			cDtres := dtos(stod(cDtres)+ 1 )			
		Else
			lSeek2 := .F.		
		Endif
	end
	cDtres	:= dtos(DataValida(STOD(cDtres)))
    If SH9->(dbSeek( xFilial("SH9")+"E"+cDtres))
		lSeek1 := .T.
		lSeek2 := .T.
    Else
		lSeek1 := .F.    	            
    Endif

End	
RestArea(aArea)
Return STOD(cDtres)
            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAC100VldUsr  ºAutor ³Cesar Bianchi    º Data ³  10/31/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o se o campo tipo usuario existe na tabela JMN      º±±
±±º            e retorna a descrição do tipo de usuario (JMJ)             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ X3_RELACAO do campo JMN_TPUSR                              º±±
±±º          ³ Removida a validacao por funcao Posicione, pois algumas    º±± 
±±º          ³ falhas ocorriam ao passar parametros do tipo M->			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function gac100VldUsr(dDtaLim,cCodPubl,cCodExempl)   
Local cRet := ""
    
dbSelectArea('JMN')
JMN->(dbSetOrder(5))
if JMN->(dbSeek(xFilial('JMN')+DTOS(dDtaLim)+cCodPubl+cCodExempl))
	dbSelectArea('JMO')
	JMO->(dbSetOrder(2))
	if JMO->(dbSeek(xFilial('JMO')+JMN->JMN_CODUSU))
		cRet  :=  alltrim(JMO->JMO_TPUSR)
	endif
endif
         
Return(cRet)      
      

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³gac100VlDesUs  ºAutor ³Cesar Bianchi   º Data ³  11/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna a descricao do tipo de usuario relacionado ao      º±±
±±º          ³ usuario a qual a reserva esta associada                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ X3_RELACAO do campo JMN_TPDESC                             º±±
±±º          ³ Removida a validacao por funcao Posicione, pois algumas    º±± 
±±º          ³ falhas ocorriam ao passar parametros do tipo M->			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function gac100VlDesUs(dDtaLim,cCodPubl,cCodExempl)
Local cRet := ''
	
dbSelectArea('JMN')
JMN->(dbSetOrder(5))
if JMN->(dbSeek(xFilial('JMN')+DTOS(dDtaLim)+cCodPubl+cCodExempl))
	dbSelectArea('JMO')
	JMO->(dbSetOrder(2))
	if JMO->(dbSeek(xFilial('JMO')+JMN->JMN_CODUSU))
		dbSelectArea('JMJ')
		JMJ->(dbSetOrder(1))
		if JMJ->(dbSeek(xFilial('JMJ')+JMO->JMO_TPUSR))
			cRet := alltrim(JMJ->JMJ_DESCRI)
		endif
	endif
endif

return(cRet)  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Cristina Santana Souza³ Data ³18/01/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Utilizacao de menu Funcional para o Gestão de Acervos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef()

Local aRotina :=   {{ 	STR0001,	"AxPesqui", 	0 , 1},;	 //"Pesquisar"
					{ 	STR0002,	"Gaca100_01", 	0 , 2},;	 //"Visualizar"
					{ 	STR0003,	"Gaca100_01", 	0 , 3},;	 //"Incluir"
					{ 	STR0004,	"Gaca100_01", 	0 , 4},;	 //"Alterar"
					{ 	STR0005, 	"Gaca100_01", 	0 , 5}} 	 //"Excluir"

Return aRotina


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ajustsx() ºAutor  ³Luis Gustavo        º Data ³  05/22/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajuste no dicionario de dados                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
             
Static Function AjustaSX()
Local aArea		:= GetArea()

DbSelectArea("SX7")
DbSetOrder(1)
If SX7->(DbSeek("JMN_LOJA  002")) .AND. ALLTRIM(SX7->X7_REGRA) <> 'Posicione("JMO",1,xFilial("JMO")+M->JMN_CLIENT+M->JMN_LOJA,"JMO->JMO_STATUS")'
	RecLock("SX7", .F.)
	SX7->X7_REGRA:= 'Posicione("JMO",1,xFilial("JMO")+M->JMN_CLIENT+M->JMN_LOJA,"JMO->JMO_STATUS")'
	SX7->(MSUNLOCK())
Endif
        
DbSelectArea("SX3")
DbSetOrder(2)   
If SX3->( DbSeek("JMN_DTLIM") .and. Alltrim(X3_RELACAO) <> 'ctod("  /  /    ")')
	RecLock("SX3", .F.)
	SX3->X3_RELACAO:= 'ctod("  /  /    ")'
	SX3->(MSUNLOCK())
EndIf
RestArea(aArea)
Return 

