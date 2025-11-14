#INCLUDE "Plsm020.ch"
#include "PLSMGER.CH"
#include "PROTHEUS.CH"   
#Define __NTAM1  15
#Define __NTAM2  50
#Define __NTAM3  20
#Define __NTAM4  15
#Define __NTAM5  40
#Define __NTAM6  5
#Define __NTAM7  5
#Define __NTAM8  16
#Define __NTAM9  5
#Define __NTAM10 30
#Define _LF Chr(13)+Chr(10) // Quebra de linha.
#Define _BL 50   
#define PLSMONEY "@E 99,999,999,999.99"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³ PLPOSFIN³ Autor ³ Tulio Cesar            ³ Data ³ 13.06.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Exibe dialogo com posicao financeira de um usuario.        ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLPOSFIN(cMatric,lDlg,lDebDlg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros: cMatric - Matricula do Usuario                          ³
//³             lDlg    - .T. Exibir Sempre Dialogo com Historico       ³
//³                       .F. Somente retorna .T. ou .F.                ³
//³             lDebDlg - Exibir dialogo caso esteja em debito          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oBotao01
LOCAL oBotao02
LOCAL oBotao03
LOCAL oBotao04
LOCAL oBotao05
LOCAL oBotao06 
LOCAL nRecBA1 	:= BA1->(Recno())
LOCAL nOrdBA1 	:= BA1->(IndexOrd())
LOCAL nRecBA3 	:= BA3->(Recno())
LOCAL nOrdBA3 	:= BA3->(IndexOrd())
LOCAL aTrbSE1 	:= {}
LOCAL aCliente 	:= {}
LOCAL _cNivel  	:= ''
LOCAL _cChave 	:= ''
LOCAL cChvBBT 	:= ''
LOCAL n
LOCAL cSqlFilial:= ""
LOCAL nVlrTot := 0 
LOCAL bPonto  := { || If(ExistBLock("PLSAUTF2"),ExecBLock("PLSAUTF2",.F.,.F.),.T.) }
LOCAL nVlrToA := 0
LOCAL nVlrToB := 0
LOCAL nVlrToD := 0
LOCAL lCadTmk := FUNNAME()=="TMKA271"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oFolder
PRIVATE oL1
PRIVATE oD1
PRIVATE oL2
PRIVATE oD2
PRIVATE oTreeUsr
PRIVATE oTreeCon
PRIVATE oDlgFin
PRIVATE aCabFin := PLSCPOSSE1("A")      
PRIVATE aDadFin := {}
PRIVATE oBrwFin

PRIVATE aCabFinB := PLSCPOSSE1("A")      
PRIVATE aDadFinB := {}
PRIVATE oBrwFinB   
PRIVATE aTrbSE1B := {}
                
PRIVATE aCabFinT := PLSCPOSSE1("A")      
PRIVATE aDadFinT := {}
PRIVATE oBrwFinT   
PRIVATE aTrbSE1T := {}

PRIVATE cTitulo := STR0001 // //"Posicao Financeira"
PRIVATE lOK     := .T.
PRIVATE nOrdSE1 := GETMV("MV_PLORDE1")
PRIVATE nDiasDB := GETMV("MV_PLDIADB") 
PRIVATE aCols   := {}
PRIVATE aHeader := {}
PRIVATE aVetTrab:= {}
PRIVATE cCodCli := ""
PRIVATE cLojCli := ""
PRIVATE cNome	:= ""
PRIVATE cTxtNiv	:= ""
PRIVATE nPos1   := 005
PRIVATE nPos2   := 0
PRIVATE nPos3   := 0
PRIVATE nPos4   := 0
PRIVATE nPos5   := 0
PRIVATE nPos6   := 0
PRIVATE oFontTit                  
PRIVATE oSay
DEFAULT lDlg    := .T.
DEFAULT lDebDlg := .T.

DEFINE FONT oFontTit NAME "Arial" SIZE 000,-011 BOLD
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retina o digito verificador da matricula.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMatric := Subs(cMatric,1,14)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa funcao para validacao de usuario generica...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! PLVLDUSU(cMatric)
   Help("",1,"PLPOSFIN")
   BA1->(DbGoto(nRecBA1))
   BA1->(DbSetOrder(nOrdBA1))
   BA3->(DbGoto(nRecBA3))
   BA3->(DbSetOrder(nOrdBA3))
   Return(.F.)
Endif                                 
//Deve se remontar o matric para sempre ser pela matricula nova. Havia casos que vinha pela antiga e gerava problema
cMatric := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A consulta ira considerar o nivel de cobranca agora, ao invez da matricula da familia.  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCliente := PLSRETNCB(BA1->BA1_CODINT,BA1->BA1_CODEMP,BA1->BA1_MATRIC,NIL)
If Len(aCliente) > 0 .and. aCliente[1]
	
	_cNivel := aCliente[5]
	If _cNivel == "1" // Empresa
		_cChave := BA3->BA3_CODINT+BA3->BA3_CODEMP
		cChvBBT := "BBT->(BBT_CODOPE+BBT_CODEMP)"
	Elseif _cNivel == "2" //Nivel contrato
		_cChave := BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_CONEMP+BA3->BA3_VERCON
		cChvBBT := "BBT->(BBT_CODOPE+BBT_CODEMP+BBT_CONEMP+BBT_VERCON)"
		
	Elseif _cNivel == "3"  //Nivel subcontrato
		_cChave := BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_CONEMP+BA3->BA3_VERCON+BA3->BA3_SUBCON+BA3->BA3_VERSUB
		cChvBBT := "BBT->(BBT_CODOPE+BBT_CODEMP+BBT_CONEMP+BBT_VERCON+BBT_SUBCON+BBT_VERSUB)"
		
	Elseif _cNivel == "4" //Nivel familia
		_cChave := BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_MATRIC
		cChvBBT := "BBT->(BBT_CODOPE+BBT_CODEMP+BBT_MATRIC)"
		
	Elseif _cNivel == "5" //Usuario
		// encontrar uma chave para o usuario...
		
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Verifica a qtde Dias Inadimplencia ou Num Titulos Abertos...             ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDiasDB:= PLSDIAIN(_cNivel, cMatric)
	nVlrToA := 0
	nVlrToB := 0
	nVlrToD := 0			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se houve faturas no mes... atualiza o valor do flag...     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BBT->(DbSetOrder(Val(_cNivel)))
	If BBT->(MsSeek(xFilial("BBT")+_cNivel+_cChave))
    	nRecBBT := BBT->(Recno())

		If ExistBlock( "PLSXFILI" )
			cSqlFilial := ExecBlock( "PLSXFILI", .F., .F., {"SE1"} )
		Else
			cSqlFilial := xFilial("SE1")
		EndIf 
		
		While ! BBT->(Eof()) .and. (_cNivel+&cChvBBT) == _cNivel+_cChave
			
			SE1->(DbSetOrder(1))
			If SE1->(MsSeek(cSqlFilial+BBT->BBT_PREFIX+BBT->BBT_NUMTIT+BBT->BBT_PARCEL+BBT->BBT_TIPTIT))
				
				//Tratamento ponto de entrada PLSAUTF2
				If ! Eval(bPonto) 
					BBT->(DbSkip())
					Loop
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Salva codigo do cliente                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cCodCli := SE1->E1_CLIENTE
				cLojCli := SE1->E1_LOJA

				// Monta matriz financeira...
				If SE1->E1_SALDO > 0 // Titulos em aberto.
					Aadd( aDadFin, Array(Len(aCabFin)+1) ) 
					Aadd( aTrbSE1, SE1->(Recno()) )
					For n := 1 To Len(aCabFin)
						aDadFin[Len(aDadFin)][n] := SE1->(FieldGet(FieldPos(aCabFin[n][2])))
					Next
					// Nao deletado.				
					aDadFin[Len(aDadFin)][Len(aCabFin)+1] := .F.
					
					nVlrToA += SE1->E1_VALOR     
				Else // Titulos baixados.
					Aadd( aDadFinB, Array(Len(aCabFinB)+1) ) 
					Aadd( aTrbSE1B, SE1->(Recno()) )
					For n := 1 To Len(aCabFinB)
						aDadFinB[Len(aDadFinB)][n] := SE1->(FieldGet(FieldPos(aCabFinB[n][2])))
					Next
					// Nao deletado.				
					aDadFinB[Len(aDadFinB)][Len(aCabFinB)+1] := .F.
					nVlrToB += SE1->E1_VALOR
			
				Endif
								                                    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica inadimplencia                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nDiasVenc := dDataBase-SE1->E1_VENCREA
				If nDiasVenc >= nDiasDB .And. SE1->E1_SALDO > 0
					lOK := .F.
				Endif
			Endif
			
			BBT->( dbSkip() )
		Enddo
	         
		// Todos os titulos do cliente
		SE1->( dbSetorder(02) )
		SE1->( dbSeek(cSqlFilial+cCodCli+cLojCli))

		While !SE1->( Eof() ) .and. SE1->E1_CLIENTE+SE1->E1_LOJA == cCodCli+cLojCli
		             
			//Tratamento ponto de entrada PLSAUTF2
			If ! Eval(bPonto) 
				SE1->(DbSkip())
				Loop
			Endif

			nVlrToD +=  SE1->E1_VALOR
			
			//Adiciona no array de todos os títulos
			Aadd( aDadFinT, Array(Len(aCabFinT)+1) )
			For n := 1 To Len(aCabFinT)
				aDadFinT[Len(aDadFinT)][n] := SE1->(FieldGet(FieldPos(aCabFinT[n][2])))
			Next			
			Aadd( aTrbSE1T, SE1->(Recno()) )
					
			// Nao deletado.				
			aDadFinT[Len(aDadFinT)][Len(aCabFinT)+1] := .F.
			//Posicionado esse título, verificamos:
			//Se SALDO > 0 E o título ainda não foi incluído no browse de títulos em aberto
			If SE1->E1_SALDO > 0 .And. lCadTmk
                If aScan(aTrbSE1, SE1->(Recno())) == 0 
                    Aadd( aDadFin, Array(Len(aCabFin)+1) ) 
                    Aadd( aTrbSE1, SE1->(Recno()) )
                    
                    For n := 1 To Len(aCabFin)
                        aDadFin[Len(aDadFin)][n] := SE1->(FieldGet(FieldPos(aCabFin[n][2])))
                    Next
                    
                    // Nao deletado.                
                    aDadFin[Len(aDadFin)][Len(aCabFin)+1] := .F.
                    
                    //Adiciona o valor no total dos títulos em aberto
                    nVlrToA += SE1->E1_VALOR
                EndIf
			Else
			    // Titulos baixados.
			    If (aScan(aTrbSE1B, SE1->(Recno())) == 0) .and. SE1->E1_CODEMP = BA1->BA1_CODEMP .and. SE1->E1_SALDO <= 0 
                    Aadd( aDadFinB, Array(Len(aCabFinB)+1) ) 
                    Aadd( aTrbSE1B, SE1->(Recno()) )
                    
                    For n := 1 To Len(aCabFinB)
                        aDadFinB[Len(aDadFinB)][n] := SE1->(FieldGet(FieldPos(aCabFinB[n][2])))
                    Next
                    // Nao deletado.                
                    aDadFinB[Len(aDadFinB)][Len(aCabFinB)+1] := .F.
                    
                    //Adiciona o valor no total dos títulos em aberto
                    nVlrToB += SE1->E1_VALOR            
                Endif
			EndIf
			
			SE1->( dbSkip() )
		Enddo
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso lDlg .T. - Sempre exibe o dialogo...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lDlg
   If  lOK 
       BA1->(DbGoto(nRecBA1))
       BA1->(DbSetOrder(nOrdBA1))
       BA3->(DbGoto(nRecBA3))
       BA3->(DbSetOrder(nOrdBA3))
       Return(lOK)
   Else
       If ! lDebDlg
          BA1->(DbGoto(nRecBA1))
          BA1->(DbSetOrder(nOrdBA1))
          BA3->(DbGoto(nRecBA3))
          BA3->(DbSetOrder(nOrdBA3))
          Return(lOK)       
       Endif   
   Endif   
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Remonta titulo...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo += IF(lOK,"",STR0002) // //" - Em Debito"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Dialogo...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize()
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aObjects := {}   
AAdd( aObjects, { 100, 90, .t., .f. } )    
AAdd( aObjects, { 100, 100, .t., .t.,.f. } )
aPosObj := MsObjSize( aInfo, aObjects )     


aInfo2 := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aObjects2 := {}   
AAdd( aObjects2, { 100, 90, .t., .f. } )    
AAdd( aObjects2, { 100, 100, .t., .t.,.t. } )
aPosObj2 := MsObjSize( aInfo2, aObjects2 )     

DEFINE MSDIALOG oDlgFin TITLE cTitulo FROM aSize[7],0 To aSize[6],aSize[5] of oMainWnd Pixel
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Dados do Titular e Depedentes...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLDADUSR(cMatric,oDlgFin,oTreeUsr,oTreeCon,aCliente,aPosObj)

@ aPosObj2[2][1],aPosObj2[2][2] FOLDER oFolder SIZE aPosObj2[2][3],aPosObj2[2][4] OF oDlgFin PIXEL	PROMPTS	STR0047,STR0003,STR0004 //Tit. abertos"###### //"Tit. Baixados"###"Demais Titulos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿         
//³ Monta Browse Financeiro...                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Titulos em aberto
If ValType(aDadFin) == "A"
   If Len(aDadFin) > 0          
      oBrwFin := TPLSBRW():New(005,005,aPosObj[2][4]*0.99,aPosObj[2][3]*0.4,nil,oFolder:aDialogs[1],nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aCabFin,aDadFin,.T.,"SE1",K_Visualizar,STR0005,{{"E1_VENCREA",">=",(dDataBase-nDiasDB)}}) // //"Movimentacao Financeira"
      @ aPosObj[2][3]*0.4+15,151 SAY oSay PROMPT "Valor Total         " SIZE 220,010 OF oFolder:aDialogs[1] PIXEL         
      @ aPosObj[2][3]*0.4+15,230 SAY oSay PROMPT Round(nVlrToA,2)  PICTURE PLPMONEY_M   SIZE 220,010 OF oFolder:aDialogs[1] PIXEL FONT oFontTit COLOR CLR_HBLUE
   Endif   
Endif   
                    
// Titulos baixados.
If ValType(aDadFinB) == "A"
   If Len(aDadFinB) > 0
      oBrwFinB := TPLSBRW():New(005,005,aPosObj[2][4]*0.99,aPosObj[2][3]*0.4,nil,oFolder:aDialogs[2],nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aCabFinB,aDadFinB,nil,"SE1",K_Visualizar,STR0005,nil) // //"Movimentacao Financeira"
      @ aPosObj[2][3]*0.4+15,151 SAY oSay PROMPT "Valor Total         " SIZE 220,010 OF oFolder:aDialogs[2] PIXEL         
      @ aPosObj[2][3]*0.4+15,230 SAY oSay PROMPT Round(nVlrToB,2)  PICTURE PLPMONEY_M   SIZE 220,010 OF oFolder:aDialogs[2] PIXEL FONT oFontTit COLOR CLR_HBLUE

   Endif   
Endif

// Todos os titulos do cliente.
If ValType(aDadFinT) == "A"
   If Len(aDadFinT) > 0
      oBrwFinT := TPLSBRW():New(005,005,aPosObj[2][4]*0.99,aPosObj[2][3]*0.4,nil,oFolder:aDialogs[3],nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aCabFinT,aDadFinT,.T.,"SE1",K_Visualizar,STR0005,{{"E1_SALDO","==",0}}) // //"Movimentacao Financeira"
      @ aPosObj[2][3]*0.4+15,151 SAY oSay PROMPT "Valor Total         " SIZE 220,010 OF oFolder:aDialogs[3] PIXEL         
      @ aPosObj[2][3]*0.4+15,230 SAY oSay PROMPT Round(nVlrToD,2)  PICTURE PLPMONEY_M   SIZE 220,010 OF oFolder:aDialogs[3] PIXEL FONT oFontTit COLOR CLR_HBLUE

   Endif   
Endif  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama ponto de entrada PLSPFFOL                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLSPFFOL")
   ExecBlock("PLSPFFOL",.F.,.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Botao de OK padrao...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBotao01 := TButton():New(aPosObj[2][3]*0.95,010, STR0006, , {|| oDlgFin:End() }, 038, 013 ,,,,.T.) // //"Fechar"
oBotao01:cToolTip := STR0006 // //"Fechar"
                          
If  ValType(aDadFin) == "A" .and. ;
	Len(aDadFin) > 0
	oBotao02 := TButton():New(aPosObj[2][3]*0.95, 060, STR0007, ,{|| M020DET(oFolder:nOption,cMatric,oBrwFin,oBrwFinB,oBrwFinT,_cNivel) }, 038, 013 ,,,,.T.) // //"Composicao"
	
	oBotao02:cToolTip := STR0008 // //"Composicao de Cobranca"
Endif

If  ValType(aDadFin) == "A" .and. Len(aDadFin) > 0 
	
	If IsInCallStack('PLSCALLCENTER')
		If Len(aTrbSE1) > 0
			SE1->(DbGoto(aTrbSE1[oBrwFin:Linha()]))
	   		oBotao03 := TButton():New(aPosObj[2][3]*0.95,110, STR0009, ,{|| IF(ExistBlock("PLSBOL"),; // //"Imprimir"
	    			ExecBlock("PLSBOL",.F.,.F.,{aTrbSE1[oBrwFin:Linha()],;
	    										 oBrwFin:aCols,oBrwFin:aHeader}),;
	    			PLSR580(SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_CODINT,SE1->E1_CODINT,SE1->E1_CODEMP,SE1->E1_CODEMP,SE1->E1_CONEMP,SE1->E1_CONEMP,SE1->E1_SUBCON,SE1->E1_SUBCON,SE1->E1_MATRIC,SE1->E1_MATRIC,SE1->E1_MESBASE,SE1->E1_ANOBASE,SE1->E1_MESBASE,SE1->E1_ANOBASE)) }, 038, 013 ,,,,.T.)
	    Endif 			
    Else
   		oBotao03 := TButton():New(aPosObj[2][3]*0.95,110, STR0009, ,{|| IF(ExistBlock("PLSBOL"),; // //"Imprimir"
    			ExecBlock("PLSBOL",.F.,.F.,{aTrbSE1[oBrwFin:Linha()],;
    										 oBrwFin:aCols,oBrwFin:aHeader}),PLSR580()) }, 038, 013 ,,,,.T.)
    Endif										 
    			
    oBotao03:cToolTip := STR0010 // //"Imprimir segunda via de boleto"
Endif    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Legenda                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ValType(aDadFin) == "A" .and. ;
	Len(aDadFin) > 0
    @ 212,230 BITMAP oL2 RESNAME 'BR_VERMELHO' OF oFolder:aDialogs[1] SIZE 20,20 NOBORDER WHEN .F. PIXEL
    @ 212,240 Say    oD2 PROMPT  'vencido a mais de ' + alltrim(str(nDiasDB)) + ' dias'            OF oFolder:aDialogs[1] SIZE 120,10 PIXEL
    @ 212,330 BITMAP oL1 RESNAME 'BR_VERDE'    OF oFolder:aDialogs[1] SIZE 20,20 NOBORDER WHEN .F. PIXEL
    @ 212,340 Say    oD1 PROMPT  'vencido a menos de ' + alltrim(str(nDiasDB)) + ' dias / a vencer' OF oFolder:aDialogs[1] SIZE 120,10 PIXEL
Endif    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlgFin
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura BA1 e BA3                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbGoto(nRecBA1))
BA1->(DbSetOrder(nOrdBA1))
BA3->(DbGoto(nRecBA3))
BA3->(DbSetOrder(nOrdBA3))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lOK)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³ PLDEMTIT³ Autor ³ Angelo Sperandio       ³ Data ³ 16.10.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Exibe demais titulos                                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLDEMTIT(cCodCli,cLojCli,nTit,cMatric)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL saCols    := aCols
LOCAL saHeader  := aHeader
LOCAL saVetTrab := aVetTrab
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros: cCodCli - Codigo do Cliente                             ³
//³             cLojCli - Loja do Cliente                               ³
//³             nTit    - tipo de titulo: 1-Titulos Baixados            ³
//³                                       2-Demais Titulos Em Aberto    ³
//³                                       3-Demais Titulos Baixados     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oBotao01
LOCAL oBotao02

LOCAL oBotao03
LOCAL oBotao04
LOCAL oBotao05
LOCAL oBotao06
LOCAL oBotao07
LOCAL oBotao08
Local cFor
LOCAL cSqlFilial:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oDlgFin1
PRIVATE aCabFin1 := PLSCPOSSE1("A")      
PRIVATE aDadFin1 := {}
PRIVATE oBrwFin1   
PRIVATE aCols    := {}
PRIVATE aHeader  := {}
PRIVATE aVetTrab := {}
PRIVATE cTitulo1
PRIVATE cTitulo2

If ExistBlock( "PLSXFILI" )
	cSqlFilial := ExecBlock( "PLSXFILI", .F., .F., {"SE1"} )
Else
	cSqlFilial := xFilial("SE1")
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta titulo do dialogo                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
   Case nTit == 1
        cTitulo1 := STR0011 // //"Titulos Baixados"
        cFor     := 'SE1->(E1_FILIAL+E1_CODINT+E1_CODEMP+E1_MATRIC) == "' + cSqlFilial + cMatric + '" .and. SE1->E1_SALDO == 0'
   Case nTit == 2
        cTitulo1 := STR0012 // //"Demais Titulos em Aberto"
        cFor     := 'SE1->(E1_FILIAL+E1_CODINT+E1_CODEMP+E1_MATRIC) <> "' + cSqlFilial + cMatric + '" .and. SE1->E1_SALDO >  0'
   Case nTit == 3
        cTitulo1 := STR0013 // //"Demais Titulos Baixados"
        cFor     := 'SE1->(E1_FILIAL+E1_CODINT+E1_CODEMP+E1_MATRIC) <> "' + cSqlFilial + cMatric + '" .and. SE1->E1_SALDO == 0'
EndCase
If  nTit <> 1
    cTitulo1 += " - Cliente: " + cCodCli + "-" + cLojCli + " " + SA1->(Posicione("SA1",1,xFilial("SA2")+cCodCli+cLojCli,"A1_NOME"))
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aCols e aHeader dos Dados Financeiros...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->(dbSetOrder(2))
If  SE1->(MsSeek(cSqlFilial+cCodCli+cLojCli))
    Store COLS "SE1" TO aDadFin1 FROM aCabFin1 While SE1->(E1_FILIAL+E1_CLIENTE+E1_LOJA) == cSqlFilial+cCodCli+cLojCli For &(cFor)
Endif   
If  len(aDadFin1) == 0
    msginfo(STR0014) // //"Titulos nao encontrados"
    Return()
Endif    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Dialogo...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgFin1 TITLE cTitulo1 FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿         
//³ Monta Browse Financeiro...                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TGroup():New(003,003,176,355,STR0015,, , ,.T.)  // //"Titulo(s)"
If  nTit == 2
    oBrwFin1 := TPLSBESP():New(013,008,340,160,nil,oDlgFin1,nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aCabFin1,aDadFin1,.T.,"SE1",K_Visualizar,STR0005,{{"E1_VENCREA",">=",(dDataBase-nDiasDB)}}) //"Movimentacao Financeira"
Else
    oBrwFin1 := TPLSBESP():New(013,008,340,160,nil,oDlgFin1,nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aCabFin1,aDadFin1,.T.,"SE1",K_Visualizar,STR0005,{{"E1_VENCREA",">=","E1_BAIXA","A"}}) //"Movimentacao Financeira"
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Botao de OK padrao...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBotao01 := SButton():New(180, 005, 1, {|| oDlgFin1:End() },,.T.)
oBotao01:cToolTip := STR0006 // //"Fechar"

If  nTit == 2
    oBotao02 := SButton():New(180, 035, 6, {|| IF(ExistBlock("PLSBOL"),ExecBlock("PLSBOL",.F.,.F.),PLSR580()) },,.T.)
    oBotao02:cToolTip := STR0010 // //"Imprimir segunda via de boleto"
Endif    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Legenda                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nTit == 2
    @ 180,230 BITMAP oL2 RESNAME 'BR_VERMELHO' OF oDlgFin1 SIZE 20,20 NOBORDER WHEN .F. PIXEL
    @ 180,240 Say    oD2 PROMPT  'vencido a mais de ' + alltrim(str(nDiasDB)) + ' dias'             OF oDlgFin1 SIZE 120,10 PIXEL
    @ 190,230 BITMAP oL1 RESNAME 'BR_VERDE'    OF oDlgFin1 SIZE 20,20 NOBORDER WHEN .F. PIXEL
    @ 190,240 Say    oD1 PROMPT  'vencido a menos de ' + alltrim(str(nDiasDB)) + ' dias / a vencer' OF oDlgFin1 SIZE 120,10 PIXEL
Else    
    @ 180,230 BITMAP oL2 RESNAME 'BR_VERMELHO' OF oDlgFin1 SIZE 20,20 NOBORDER WHEN .F. PIXEL
    @ 180,240 Say    oD2 PROMPT  'pago com atraso' OF oDlgFin1 SIZE 120,10 PIXEL
    @ 190,230 BITMAP oL1 RESNAME 'BR_VERDE'    OF oDlgFin1 SIZE 20,20 NOBORDER WHEN .F. PIXEL
    @ 190,240 Say    oD1 PROMPT  'pago no prazo'   OF oDlgFin1 SIZE 120,10 PIXEL
Endif    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlgFin1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura variaveis                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols    := saCols
aHeader  := saHeader
aVetTrab := saVetTrab
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lOK)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³ PLDADUSR³ Autor ³ Tulio Cesar            ³ Data ³ 19.06.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Exibe dados resumidos de um contrato.                      ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "DBTREE.CH"

Function PLDADUSR(cMatric,oDlg,oTreeUsr,oTreeCnt,aCliente,aPosObj)
LOCAL aRetCli 	 := {}
LOCAL cCodCli               
LOCAL cLoja
Local nInd  
LOCAL nCont   	 := 1
LOCAL aRetPto
LOCAL aSize 	 := {}
LOCAL aInfo 	 := {}
LOCAL aObjects 	 := {}
LOCAL cMvPLCDTGP := GETMV("MV_PLCDTGP")
DEFAULT aCliente := {}   
DEFAULT aPosObj	 := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa funcao para validacao de usuario generica...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! PLVLDUSU(cMatric)
   Return
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Informacoes do Titular e seus depedentes...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aPosObj) == 0
	aSize := MsAdvSize()
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aObjects := {}   
	AAdd( aObjects, { 100, 90, .t., .f. } )    
	AAdd( aObjects, { 100, 100, .t., .t.,.f. } )
	aPosObj := MsObjSize( aInfo, aObjects )     
Endif
	
TGroup():New(aPosObj[1][1],aPosObj[1][2],aPosObj[1][3],aPosObj[1][4]*0.60,STR0016,, , ,.T.) // //"Usuario(s)"

DEFINE DBTREE oTreeUsr FROM aPosObj[1][1]+10,aPosObj[1][2]+5 TO aPosObj[1][3]-10,aPosObj[1][4]*0.58 CARGO OF oDlg ON RIGHT CLICK M100Edit(oTreeUsr:GetCargo())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta DbTree para o titular e seus depedentes...                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbSetOrder(2))
                                 
If BA1->(MsSeek(xFilial("BA1")+cMatric))
   While ! BA1->(Eof()) .And. BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC) == cMatric
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Monta DbTree de acordo com bloqueio/desbloqueio...                  ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If Empty(BA1->BA1_MOTBLO)
            IF BA1->BA1_TIPREG == cMvPLCDTGP
               DBADDTREE oTreeUsr PROMPT BA1->BA1_NOMUSR+"("+AllTrim(Str(Calc_Idade(dDataBase,BA1->BA1_DATNAS),3))+")"+Space(150) RESOURCE "GROUP" CARGO "BA1/"+StrZero(BA1->(Recno()),6)+STR0017 // //"/Usuario"
            Else
               DBADDTREE oTreeUsr PROMPT BA1->BA1_NOMUSR+"("+AllTrim(Str(Calc_Idade(dDataBase,BA1->BA1_DATNAS),3))+")"+Space(150) RESOURCE "DEPENDENTES" CARGO "BA1/"+StrZero(BA1->(Recno()),6)+STR0017 // //"/Usuario"
            Endif  
         Else
            DBADDTREE oTreeUsr PROMPT BA1->BA1_NOMUSR+"("+AllTrim(Str(Calc_Idade(dDataBase,BA1->BA1_DATNAS),3))+")"+Space(150) RESOURCE "GROUP" CARGO "BA1/"+StrZero(BA1->(Recno()),6)+STR0017 // //"/Usuario"
         Endif   
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Monta opcionais do plano para o usuario...                          ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         aRet := PLOPCUSR(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG))
         If Len(aRet) > 0
            DBADDTREE oTreeUsr PROMPT STR0018+Space(300) RESOURCE "PLNPROP" CARGO "BA1/"+StrZero(BA1->(Recno()),6)+STR0017          //### //"Opcionais "###"/Usuario"
            For nInd := 1 To Len(aRet)
                DBADDITEM oTreeUsr PROMPT PLVALSTR(aRet[nInd,1])+" - "+PLVALSTR(aRet[nInd,2])+" - "+PLVALSTR(aRet[nInd,3]) CARGO " "         
            Next           
            DBENDTREE oTreeUsr
         Endif   
         DBENDTREE oTreeUsr
   BA1->(DbSkip())
   Enddo             
   
Endif

BA1->(DbSetOrder(2))
BA1->(MsSeek(xFilial("BA1")+cMatric))

BA3->(DbSetOrder(1))
BA3->(MsSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Informacoes do Contrato.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TGroup():New(aPosObj[1][1],aPosObj[1][4]*0.61,aPosObj[1][3],aPosObj[1][4],STR0019,, , ,.T.) // //"Informacoes do Contrato"

//DEFINE DBTREE oTreeCon FROM 013,170 TO 070,345 CARGO OF oDlg ON RIGHT CLICK M100Edit(oTreeCon:GetCargo())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta DbTree para o plano de saude...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BI3->(DbSetOrder(1))

IF BI3->(MsSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)))
//   DBADDTREE oTreeCon PROMPT LEFT("PRODUTO PRINCIPAL - "+BA3->BA3_CODPLA+" - "+BI3->BI3_DESCRI+Space(100),100) RESOURCE "EDITABLE","EDITABLE" CARGO "BI3/"+StrZero(BI3->(Recno()),6)+"/Produto Saude"
//   DBENDTREE oTreeCon
   @ (aPosObj[1][1]+10),aPosObj[1][4]*0.62 Say oD2 PROMPT  'Produto Principal: ' OF oDlg SIZE 200,10 PIXEL 
   If ! ExistBlock("PLM020PR") 
	  @ (aPosObj[1][1]+10),(aPosObj[1][4]*0.62)+70 Say oD2 PROMPT  BA3->BA3_CODPLA+" - "+BI3->BI3_DESCRI OF oDlg SIZE 200,10 PIXEL 
   Else
      aRetPto := ExecBlock("PLM020PR",.F.,.F.,{BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)}) 
      If Len(aRetPto) >= 1
	     @ (aPosObj[1][1]+10),(aPosObj[1][4]*0.62)+70 Say oD2 PROMPT  aRetPto[1] OF oDlg SIZE 200,10 PIXEL 
	  Endif   
   Endif	  
Endif      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta DbTree para o cliente...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//aRetCli := PLSAVERNIV(BA3->BA3_CODINT,BA3->BA3_CODEMP,BA3->BA3_MATRIC,IF(BA3->BA3_TIPOUS=="1","F","J"),BA3->BA3_CONEMP,BA3->BA3_VERCON,BA3->BA3_SUBCON,BA3->BA3_VERSUB)

If Len(aCliente) > 0 .and. aCliente[1]
	//   DBADDTREE oTreeCon PROMPT Left("RESPONSAVEL/CLIENTE"+Space(050),050) RESOURCE "RESPONSA","RESPONSA" CARGO strzero(nCont,12)
	
	cCodCli := aCliente[2]
	cLoja   := aCliente[3]
	cNome   := aCliente[4]
	_cNivel	:= aCliente[5]

	If _cNivel == "1" // Empresa
		cTxtNiv := STR0020 // //"Empresa"
		
	Elseif _cNivel == "2" //Nivel contrato
		cTxtNiv := STR0021 // //"Contrato"
		
	Elseif _cNivel == "3"  //Nivel subcontrato
		cTxtNiv := STR0022 // //"Subcontrato"
		
	Elseif _cNivel == "4" //Nivel familia
		cTxtNiv := STR0023 // //"Familia"
		
	Endif	
		
	@ (aPosObj[1][1]+20),aPosObj[1][4]*0.62 Say oD2 PROMPT	'Resp. Financeiro : ' OF oDlg SIZE 100,10 PIXEL
	@ (aPosObj[1][1]+20),(aPosObj[1][4]*0.62)+70 Say oD2 PROMPT 	cCodCLi+"."+cLoja+" - "+cNome OF oDlg SIZE 200,10 PIXEL
	
	@ (aPosObj[1][1]+30),aPosObj[1][4]*0.62 Say oD2 PROMPT	'Nivel de cobrança: ' OF oDlg SIZE 100,10 PIXEL
	@ (aPosObj[1][1]+30),(aPosObj[1][4]*0.62)+70 Say oD2 PROMPT	cTxtNiv OF oDlg SIZE 200,10 PIXEL
	     

	If _cNivel < '4'
		BG9->( dbSetorder(01) )
		BG9->( dbSeek(xFilial("BG9")+BA1->BA1_CODINT + BA1->BA1_CODEMP) )
		
		BQC->( dbSetorder(01) )
		BQC->( dbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)) )
				
		@ (aPosObj[1][1]+40),aPosObj[1][4]*0.62 Say oD2 PROMPT	'Empresa          : ' OF oDlg SIZE 100,10 PIXEL
		@ (aPosObj[1][1]+40),(aPosObj[1][4]*0.62)+70 Say oD2 PROMPT	BG9->BG9_CODIGO+" - "+BG9->BG9_DESCRI OF oDlg SIZE 200,10 PIXEL
		
		@ (aPosObj[1][1]+50),aPosObj[1][4]*0.62 Say oD2 PROMPT	'Contrato / Versao: ' OF oDlg SIZE 100,10 PIXEL
		@ (aPosObj[1][1]+50),(aPosObj[1][4]*0.62)+70 Say oD2 PROMPT	BA1->BA1_CONEMP +"."+ BA1->BA1_VERCON OF oDlg SIZE 200,10 PIXEL		
		
		@ (aPosObj[1][1]+60),aPosObj[1][4]*0.62 Say oD2 PROMPT	'Subcontrato      : ' OF oDlg SIZE 100,10 PIXEL
		@ (aPosObj[1][1]+60),(aPosObj[1][4]*0.62)+70 Say oD2 PROMPT	BQC->BQC_SUBCON +"."+ BQC->BQC_VERSUB+" - "+BQC->BQC_DESCRI   OF oDlg SIZE 200,10 PIXEL		

	Endif	
	
	//   DBADDITEM oTreeCon PROMPT cCodCli+"-"+cLoja+"   -   "+cNome RESOURCE "RESPONSA" CARGO "SA1/"+StrZero(SA1->(Recno()),6)+"/Cliente"
	//   DBENDTREE oTreeCon
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³ PLHISMOV³ Autor ³ Tulio Cesar            ³ Data ³ 19.06.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Exibe historico de movimentacoes de procedimentos.         ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLHISMOV(cMatric,cFilBD6,cFilBE4,lAllFami,aRecnosBD6)
LOcal aArea	  := GetArea()
LOCAL bEdit   := { || nil }
LOCAL bEdit2  := { || nil }
LOCAL oFolder
LOCAL _aTela  := {}
LOCAL _aGets  := {}
LOCAL aRetPtoEn        

LOCAL nOrdBD6 := BD6->(IndexOrd())
LOCAL nRecBD6 := BD6->(Recno())

LOCAL nOrdBE4 := BE4->(IndexOrd())
LOCAL nRecBE4 := BE4->(Recno())
LOCAL nCnt	  := 0
LOCAL bRest   := { || BD6->(DbSetOrder(nOrdBD6)), BD6->(DbGoTo(nRecBD6)), BE4->(DbSetOrder(nOrdBE4)), BE4->(DbGoTo(nRecBE4)) }

LOCAL cCpoBD6 := "BD6_FASE,BD6_SITUAC,BD6_SEQUEN,BD6_CODPRO,BD6_QTDPRO,BD6_CODPAD,BD6_DESPRO,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_NOMRDA,BD6_DATPRO,BD6_CODRDA,BD6_NOMUSR,BD6_CID,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_VLRPAG,BD6_VLRTPF"
LOCAL cCpoBE4 := "BE4_FASE,BE4_SITUAC,BE4_CODLDP,BE4_CODPEG,BE4_NUMERO,BE4_NOMRDA,BE4_CODRDA,BE4_NOMUSR,BE4_CID,BE4_CODEMP,BE4_MATRIC,BE4_TIPREG,BE4_VLRPAG,BE4_VLRPF,BE4_CODLDP,BE4_CODPEG,BE4_NUMERO"
LOCAL cStatGuia := GetNewPar("MV_PLSGHIS","2,3,4")
                  
LOCAL cCposSer := GetNewPar("MV_PLSCPMS","BD6_FASE,BD6_SITUAC,BD6_SEQUEN,BD6_CODPRO,BD6_QTDPRO,BD6_CODPAD,BD6_DESPRO,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_NOMRDA,BD6_DATPRO,BD6_CODRDA,BD6_NOMUSR,BD6_CID,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_VLRPAG,BD6_VLRTPF")+","
LOCAL cCposInt := GetNewPar("MV_PLSCPMI","BE4_FASE,BE4_SITUAC,BE4_CODLDP,BE4_CODPEG,BE4_NUMERO,BE4_NOMRDA,BE4_CODRDA,BE4_NOMUSR,BE4_CID,BE4_CODEMP,BE4_MATRIC,BE4_TIPREG,BE4_VLRPAG,BE4_VLRPF,BE4_CODLDP,BE4_CODPEG,BE4_NUMERO")

//LOCAL cCposInt := GetNewPar("MV_PLSCPMI","BD6_NOMUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_SEQUEN,BD6_CODPAD,BD6_CODPRO,BD6_DESPRO,BD6_QTDPRO,BD6_DATPRO,BD6_FASE,BD6_SITUAC,BD6_NOMRDA,BD6_CODRDA,BD6_CID,BD6_VLRPAG,BD6_VLRTPF")
//LOCAL cCposSer := GetNewPar("MV_PLSCPMS","BE4_NOMUSR,BE4_CODEMP,BE4_MATRIC,BE4_TIPREG,BE4_CODLDP,BE4_CODPEG,BE4_NUMERO,BE4_FASE,BE4_SITUAC,BE4_NOMRDA,BE4_CODRDA,BE4_CID,BE4_VLRPAG,BE4_VLRPF,BE4_CODLDP,BE4_CODPEG,BE4_NUMERO")
LOCAL aSize 	 := {}
LOCAL aInfo 	 := {}
LOCAL aObjects 	 := {}
LOCAL aPosObj 	 := {} 

LOCAL aHeaderAux 	:= {}         
LOCAL cStrAt 	:= ""
LOCAL cStrCpo 	:= ""
LOCAL nPos 		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oTreeUsr
PRIVATE oTreeCon
PRIVATE oDlgMov                                                          
PRIVATE aUserInfo
PRIVATE aCabMov  := {}
PRIVATE aDadMov  := {}
PRIVATE oBrwMov   
PRIVATE cTitulo  := STR0024 // //"Historico de Movimentacoes de Procedimentos"
PRIVATE aCols    := {}
PRIVATE aHeader  := {}               
PRIVATE aVetTrab := {}

PRIVATE aCabInt  := {}
PRIVATE aDadInt  := {}
PRIVATE aVetInt  := {}
PRIVATE oBrwInt         

DEFAULT cFilBE4  := "(BE4->BE4_FASE $ '"+cStatGuia+"' .And. BE4->BE4_SITUAC = '1')"
DEFAULT cFilBD6  := "(BD6->BD6_FASE $ '"+cStatGuia+"' .And. ( ( BD6->BD6_SITUAC = '1' ) .Or. ( BD6->BD6_SITUAC = '3' .And. BD6->BD6_LIBERA = '1' )  )  )"
DEFAULT lAllFami := .F.
DEFAULT aRecnosBD6 := {}


cCposSer := "BD6_FASE,BD6_SITUAC,BD6_SEQUEN,BD6_CODPRO,BD6_QTDPRO,BD6_CODPAD,BD6_DESPRO,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_NOMRDA,BD6_DATPRO,BD6_CODRDA,BD6_NOMUSR,BD6_CID,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_VLRPAG,BD6_VLRTPF,"+cCposSer

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa funcao para validacao de usuario generica...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! PLVLDUSU(cMatric)
   Eval(bRest)
   Return(.F.)
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retina o digito verificador da matricula.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAllFami
   cMatric := Subs(cMatric,1,14)
Else
   cMatric := Subs(cMatric,1,16)
Endif   


If Type('aTela') == "A"
   _aTela := aClone(aTela)
   aTela  := {}
Endif

If Type('aGets') == "A"
   _aGets := aClone(aGets)
   aGets  := {}
Endif
  
xPto := GetNewPar("MV_PLSCPBE","")
If !Empty(xPto)
	cCpoBD6 += If(substr(xPto,1,1) <> ',',','+xPto+",",xPto+",")
	cCposSer+= If(substr(xPto,1,1) <> ',',','+xPto+",",xPto+",")
Endif

xPto := GetNewPar("MV_PLSCPBI","") 
If !Empty(xPto)
	cCpoBE4 += If(substr(xPto,1,1) <> ',',','+xPto+",",xPto+",")
	cCposInt+= If(substr(xPto,1,1) <> ',',','+xPto+",",xPto+",")                                         
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aCols e aHeader dos Dados das movimentacoes...               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
If SX3->(DbSeek("BD6"))
	While ! SX3->(Eof()) .And. SX3->X3_ARQUIVO == "BD6"
		If AllTrim(SX3->X3_CAMPO) $ cCposSer
			aadd(aCabMov,{trim(X3TITULO()),SX3->X3_CAMPO,;
			SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,;
			SX3->X3_TIPO,nil,SX3->X3_CONTEXT})
		Endif
		SX3->(DbSkip())
	Enddo
Endif   

aHeaderAux := {}         
cStrAt := ""
cStrCpo := ""
nPos := 0
For nCnt := 1 To Len(cCposSer)
	cStrAt := Substr(cCposSer,nCnt,1)
	
	If cStrAt == "," .Or. cStrAt == '"' .Or. cStrAt == "'"
		nPos := Ascan(aCabMov, {|x| Alltrim(x[2]) == Alltrim(cStrCpo)} )
		
		If nPos > 0 
			Aadd(aHeaderAux, aCabMov[nPos])
		Endif
		
		cStrCpo := ""
	Else
		cStrCpo += cStrAt
	Endif
Next

aCabMov := {}
aCabMov := aClone(aHeaderAux)

If Len(aRecnosBD6) == 0
   BD6->(DbSetOrder(5))
   If BD6->(MsSeek(xFilial("BD6")+cMatric))
      Inclui := .F.
      If ! lAllFami
         Store COLS "BD6" TO aDadMov FROM aCabMov VETTRAB aVetTrab While BD6->BD6_FILIAL  == xFilial("BD6") .And. ;
         BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) = cMatric For &cFilBD6
      Else
         Store COLS "BD6" TO aDadMov FROM aCabMov VETTRAB aVetTrab While BD6->BD6_FILIAL  == xFilial("BD6") .And. ;
         BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC) = cMatric For &cFilBD6
      Endif   
   Endif             
Else
   BD6->(DbSetOrder(5))
   If BD6->(MsSeek(xFilial("BD6")+cMatric))
      Inclui := .F.
      If ! lAllFami
         Store COLS "BD6" TO aDadMov FROM aCabMov VETTRAB aVetTrab While BD6->BD6_FILIAL  == xFilial("BD6") .And. ;
         BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) = cMatric For ascan(aRecnosBD6,BD6->(Recno())) > 0
      Else
         Store COLS "BD6" TO aDadMov FROM aCabMov VETTRAB aVetTrab While BD6->BD6_FILIAL  == xFilial("BD6") .And. ;
         BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC) = cMatric For ascan(aRecnosBD6,BD6->(Recno())) > 0
      Endif   
   Endif             
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aCols e aHeader dos Dados das internacoes...                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
If SX3->(DbSeek("BE4"))
   While ! SX3->(Eof()) .And. SX3->X3_ARQUIVO == "BE4"
         If AllTrim(SX3->X3_CAMPO) $ cCpoBE4
            aadd(aCabInt,{trim(X3TITULO()),SX3->X3_CAMPO,;
            SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,;
            SX3->X3_TIPO,nil,SX3->X3_CONTEXT})
         Endif   
   SX3->(DbSkip())
   Enddo
Endif   

aHeaderAux := {}         
cStrAt := ""
cStrCpo := ""
nPos := 0
For nCnt := 1 To Len(cCposInt)
	cStrAt := Substr(cCposInt,nCnt,1)
	
	If cStrAt == ","
		nPos := Ascan(aCabInt, {|x| Alltrim(x[2]) == Alltrim(cStrCpo)} )
		
		If nPos > 0 
			Aadd(aHeaderAux, aCabInt[nPos])
		Endif
		
		cStrCpo := ""
	Else
		cStrCpo += cStrAt
	Endif
Next

aCabInt := {}
aCabInt := aClone(aHeaderAux)

If Len(aRecnosBD6) == 0
   BE4->(DbSetOrder(4))
   If BE4->(MsSeek(xFilial("BE4")+cMatric))
      Inclui := .F.
      If ! lAllFami
         Store COLS "BE4" TO aDadInt FROM aCabInt VETTRAB aVetInt While BE4->BE4_FILIAL  == xFilial("BE4") .And. ;
         BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG) = cMatric For &cFilBE4
      Else
         Store COLS "BE4" TO aDadInt FROM aCabInt VETTRAB aVetInt While BE4->BE4_FILIAL  == xFilial("BE4") .And. ;
         BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC) = cMatric For &cFilBE4
      Endif   
   Endif   
Endif   

If ExistBlock("PLSHSMOV")
   aRetPtoEn := ExecBlock("PLSHSMOV",.F.,.F.,{aCabMov,cFilBD6,aDadMov,aVetTrab})
   aDadMov   := aRetPtoEn[1]
   aVetTrab  := aRetPtoEn[2]
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Dialogo...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo += " - "+AllTrim(BA1->BA1_NOMUSR)

aSize := MsAdvSize()
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aObjects := {}   
AAdd( aObjects, { 100, 90, .t., .f. } )    
AAdd( aObjects, { 100, 100, .t., .t.,.f. } )
aPosObj := MsObjSize( aInfo, aObjects )     


aInfo2 := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aObjects2 := {}   
AAdd( aObjects2, { 100, 90, .t., .f. } )    
AAdd( aObjects2, { 100, 100, .t., .t.,.t. } )
aPosObj2 := MsObjSize( aInfo2, aObjects2 )     

DEFINE MSDIALOG oDlgMov TITLE cTitulo FROM aSize[7],0 To aSize[6],aSize[5] of oMainWnd Pixel

@ aPosObj2[2][1],aPosObj2[2][2] FOLDER oFolder SIZE aPosObj2[2][3],aPosObj2[2][4] OF oDlgMov PIXEL	PROMPTS	STR0048,STR0025 //"SADT/Consultas"### //"Internacoes"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Dados do Titular e Depedentes...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLDADUSR(BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC),oDlgMov,oTreeUsr,oTreeCon,nil,aPosObj)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Browse Movimentacao...                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aDadMov) > 0
   oBrwMov := MsNewGetDados():New(005,005,aPosObj[2][3]*0.4,aPosObj[2][4]*0.99,0,,,,,,9999,,,,oFolder:aDialogs[1],aCabMov,aDadMov)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Browse Internacoes...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aDadInt) > 0
   oBrwInt := MsNewGetDados():New(005,005,aPosObj[2][3]*0.4,aPosObj[2][4]*0.99,0,,,,,,9999,,,,oFolder:aDialogs[2],aCabInt,aDadInt)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Botao de OK padrao...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SButton():New(aPosObj[2][3]*0.95, 015, 1, {|| oDlgMov:End() },,.T.)

@ aPosObj[2][3]*0.95, 050 BUTTON oBotAde PROMPT "Busca" ACTION { || If(oFolder:nOption == 1,If(Len(aDadMov)>0,GdSeek(oBrwMov,OemtoAnsi("Busca "+STR0048),aCabMov,aDadMov,.F.),nil),If(Len(aDadInt)>0,GdSeek(oBrwInt,OemtoAnsi("Busca "+STR0025),aCabInt,aDadInt,.F.),nil)) } SIZE 45, 11 OF oDlgMov PIXEL 

@ aPosObj[2][3]*0.95, 100 BUTTON oBotAde PROMPT "Imprimir" ACTION { || xImpMov(aCabMov,aDadMov,aCabInt,aDadInt,cMatric) } SIZE 45, 11 OF oDlgMov PIXEL 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada ...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLS20DLG")
   ExecBlock("PLS20DLG",.F.,.F., {oFolder} )
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("BA1")  // colocado por Eduardo Motta porque no Protheus 8 dava ALIAS DOES NOT EXIST depois de fechar a dialog
ACTIVATE MSDIALOG oDlgMov

If Len(_aTela) > 0
   aTela := aClone(_aTela)
Endif   

If Len(_aGets) > 0
   aGets := aClone(_aGets)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bRest)
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Alexander			 ³ Data ³ 23.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CriaSX1(cPerg)
LOCAL aRegs	:=	{}

aadd(aRegs,{cPerg,"01","Operadora        ?","","","mv_ch1","C",4	,0,0,"G","","mv_par01",""			,"","","","",""				,"","","","",""		,"","","","","","","","","","","","","","B89PLS"	,""})			

PlsVldPerg( aRegs )
     
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³ xImpMov 	³ Autor ³ Daher          		³ Data ³ 30.06.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ 															  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Right CLick do Dbtree                                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function xImpMov(aCabMov,aDadMov,aCabInt,aDadInt,cMatric)
PRIVATE cTitulo 	:= "Relatorio de Movimentações"
PRIVATE cPerg       := Padr("PLRCONUS",Len(SX1->X1_GRUPO))
PRIVATE oReport     := nil              
PRIVATE cFileName	:= lower("movtusr"+CriaTrab(NIL,.F.))
PRIVATE nTweb		:= 1
PRIVATE nLweb		:= 0    
PRIVATE aRetWeb		:= {}
PRIVATE aRet		:= {} 
PRIVATE nLeft		:= 40  
PRIVATE nRight		:= 4000
PRIVATE nCol0  		:= nLeft 
PRIVATE nTop		:= 100
PRIVATE nTopInt		:= nTop
PRIVATE nPag		:= 1
                
CriaSX1(cPerg)
oReport	:= TReport():New("PLSM020", cTitulo, cPerg, {|oReport| x2ImpMo(oReport,aCabMov,aDadMov,aCabInt,aDadInt,cMatric) }, cTitulo)
oReport:SetLandscape()					//--Modo paisagem
oReport:PrintDialog()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³ x2ImpMo 	³ Autor ³ Daher          		³ Data ³ 30.06.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ 															  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Right CLick do Dbtree                                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function x2ImpMo(oReport,aCabMov,aDadMov,aCabInt,aDadInt,cMatric)
LOCAL cbcont
LOCAL cbtxt
LOCAL nTipo
LOCAL cSQL	
LOCAL lTitulo
LOCAL cCodRDA

LOCAL nPos4  := PLRETPOS("BD6_VLRPAG",aCabMov)
LOCAL nPosA4 := PLRETPOS("BE4_VLRPAG",aCabInt)
       
LOCAL nPos5  := PLRETPOS("BD6_CID",aCabMov)  
LOCAL nPosA5 := PLRETPOS("BE4_CID",aCabInt)

LOCAL nPos7  := PLRETPOS("BD6_CODRDA",aCabMov)      
LOCAL nPosA7 := PLRETPOS("BE4_CODRDA",aCabInt)      

LOCAL nPos8  := PLRETPOS("BD6_DATPRO",aCabMov)
//LOCAL nPosA8  := PLRETPOS("BE4_DATPRO",aCabInt)
  
LOCAL nPos9  := PLRETPOS("BD6_NOMRDA",aCabMov)  
LOCAL nPosA9  := PLRETPOS("BE4_NOMRDA",aCabInt)  

LOCAL nPos10 := PLRETPOS("BD6_CODPEG",aCabMov)                       
LOCAL nPosA10 := PLRETPOS("BE4_CODPEG",aCabInt)                       

LOCAL nPos11 := PLRETPOS("BD6_NUMERO",aCabMov)                       
LOCAL nPosA11 := PLRETPOS("BE4_NUMERO",aCabInt)                       

LOCAL nPos12 := PLRETPOS("BD6_DESPRO",aCabMov)                       
//LOCAL nPosA12 := PLRETPOS("BE4_DESPRO",aCabInt)                       

LOCAL nPos13 := PLRETPOS("BD6_CODPAD",aCabMov)   
//LOCAL nPosA13 := PLRETPOS("BE4_CODPAD",aCabInt) 

LOCAL nPos14 := PLRETPOS("BD6_CODPRO",aCabMov)   
//LOCAL nPosA14 := PLRETPOS("BE4_CODPRO",aCabInt)  

LOCAL nPos15 := PLRETPOS("BD6_QTDPRO",aCabMov)   
//LOCAL nPosA15 := PLRETPOS("BE4_QTDPRO",aCabInt)   

LOCAL cCodGlo   := ""
LOCAL lConsult  := .F. 
LOCAL nQtd		:= 0
LOCAL nTotal	:= 0
LOCAL nI		:= 1
LOCAL lRet		:= .T.     
LOCAL cCodInt	:= PlsIntPad()
PRIVATE oFnt9		:= TFont():New("Courier New"		,,9,,.F.,,,,,.F.,.F.)
PRIVATE oFnt10		:= TFont():New("Arial"		,,10,,.F.,,,,,.F.,.F.)
PRIVATE oFnt10c		:= TFont():New("Lucida Console",,10,,.F.,,,,,.F.,.F.)
PRIVATE oFnt10N		:= TFont():New("Arial"		,,10,,.T.,,,,,.F.,.F.)
PRIVATE oFnt10cN	:= TFont():New("Courier New",,10,,.T.,,,,,.F.,.F.)
PRIVATE oFnt14N		:= TFont():New("Arial"		,,14,,.T.,,,,,.F.,.F.)
PRIVATE oFnt32N		:= TFont():New("Courier New",,32,,.T.,,,,,.F.,.F.)                             

oReport:HideHeader()
oReport:HideFooter()		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata se nao existir registros...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nQtd += Len(aDadMov)
nQtd += Len(aDadInt)


ProcRegua(nQtd)

If Len(aDadMov) <> 0 .or. Len(aDadInt) <> 0
    
    BA1->(DbSetOrder(2))
    BA1->(MsSeek(xFilial("BA1")+cMatric))
    
	If Len(aDadMov) > 0

		nTotal := 0 
		lFirst := .T.
		nLi    := 1
		nTop   := 100
	
		For nI:=1 to Len(aDadMov)
	     	
	     	If lFirst
		        lFirst := .F.
				xCabPGR(oReport,STR0048)
				lTitulo  := .T.
			Endif
				
			If nLi > 32
				nLi := 1                                                                            	
				oReport:EndPage()
				oReport:StartPage()	
				xCabPGR(oReport,STR0048)
			EndIf
			nTop += 10
			            		              
			//Data Proc. 	Prestador 	Num Guia	Procedimento	QTD. 	CID	
			cMsg := PADR(dtoc(aDadMov[nI][nPos8]),__NTAM1)
			cMsg += PADR(aDadMov[nI][nPos7]+' - '+aDadMov[nI][nPos9],__NTAM2)			
			cMsg += PADR(aDadMov[nI][nPos10]+'.'+aDadMov[nI][nPos11],__NTAM3)			
			cMsg += PADR(aDadMov[nI][nPos13]+'.'+aDadMov[nI][nPos14],__NTAM4)
			cMsg += PADR(aDadMov[nI][nPos12],__NTAM5)+SPACE(10)
			cMsg += PADR(aDadMov[nI][nPos15],__NTAM6)
			cMsg += PADR(aDadMov[nI][nPos5],__NTAM7)+SPACE(10)
			cMsg += PADR('R$ '+alltrim(TransForm(aDadMov[nI][nPos4],PLSMONEY)),__NTAM8)
			nTotal+=aDadMov[nI][nPos4]
			nTop += _BL
			oReport:Say(nTop/nTweb, nLeft/nTweb, cMsg, oFnt10c)
			If nLi >= 32
				nLi := 1
				oReport:EndPage()
				oReport:StartPage()							
				xCabPGR(oReport,STR0048)
			EndIf
			nLi++		
		Next
	Endif
		
	If Len(aDadMov) > 0       
		oReport:EndPage()
		oReport:StartPage()	
	
		nTotal := 0 
		lFirst := .T.
		nLi    := 1
		nTop   := 100
		For nI:=1 to Len(aDadInt)
	     	
	     	If lFirst
		        lFirst := .F.
				xCabPGR(oReport,STR0025,.T.)
				lTitulo  := .T.
			Endif
				
			If nLi > 32
				nLi := 1                                                                            	
				oReport:EndPage()
				oReport:StartPage()	
				xCabPGR(oReport,STR0025,.T.)
			EndIf
			nTop += 10
			            		              
			cMsg := PADR(aDadInt[nI][nPosA7]+' - '+aDadInt[nI][nPosA9],__NTAM2)			
			cMsg += PADR(aDadInt[nI][nPosA10]+'.'+aDadInt[nI][nPosA11],__NTAM3)			
			cMsg += PADR(aDadInt[nI][nPosA5],__NTAM7)+SPACE(10)
			cMsg += PADR('R$ '+alltrim(TransForm(aDadInt[nI][nPosA4],PLSMONEY)),__NTAM8)
			nTotal+=aDadInt[nI][nPosA4]
			nTop += _BL
			oReport:Say(nTop/nTweb, nLeft/nTweb, cMsg, oFnt10c)
			If nLi >= 32
				nLi := 1
				oReport:EndPage()
				oReport:StartPage()							
				xCabPGR(oReport,STR0025,.T.)
			EndIf
			nLi++		
		Next
	
		nTop += _BL
		oReport:Line(nTop/nTweb, nLeft/nTweb, nTop/nTweb, nRight/nTweb)
		cMsg := PADR('',__NTAM2)			
		cMsg += PADR('',__NTAM3)			
		cMsg += PADR('',__NTAM7)+SPACE(10)
		cMsg += PADR('R$ '+alltrim(TransForm(nTotal,PLSMONEY)),__NTAM8)
		nTop += _BL
		oReport:Say(nTop/nTweb, nLeft/nTweb, cMsg, oFnt10c)
	Endif				
Else
	 MsgStop("Nenhum dado encontrado para os parametros informados.")
     lRet := .F.
Endif   


Return  lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³ x2ImpMo 	³ Autor ³ Daher          		³ Data ³ 30.06.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ 															  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Right CLick do Dbtree                                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function xCabPGR(oReport,cTitulo,lInter)
DEFAULT lInter := .F.

nTop		:= 100
nTopInt		:= nTop 
nLeft		:= 40

nTop	+= _BL
nTopAux := nTop


nRight	:= 4000

aBMP:={"lgrl.bmp"}
If File("lgrl" + FWGrpCompany() + FWCodFil() + ".bmp")
	aBMP := { "lgrl" + FWGrpCompany() + FWCodFil() + ".bmp" }
ElseIf File("lgrl" + FWGrpCompany() + ".bmp")
	aBMP := { "lgrl" + FWGrpCompany() + ".bmp" }
EndIf

oReport:SayBitmap(nTop/nTweb, nLeft/nTweb, aBMP[1], 400/nTweb, 123/nTweb)
           
cMsg := "Relatorio de Movimentacoes - "+cTitulo 
nTop += 125
oReport:Say(((nTop)/nTweb)+nLweb, (nLeft + 1000)/nTweb, cMsg, oFnt14N)
cMsg := "Data: "+dToc(dDataBase)
nTop += 35
oReport:Say(((nTop)/nTweb)+nLweb, nLeft/nTweb, cMsg, oFnt10c)
cMsg := "Hora: "+time()
nTop += 35
oReport:Say(((nTop)/nTweb)+nLweb, nLeft/nTweb, cMsg, oFnt10c)
cMsg := "Beneficiario: "+BA1->BA1_NOMUSR
nTop += 35
oReport:Say(((nTop)/nTweb)+nLweb, nLeft/nTweb, cMsg, oFnt10c)
cMsg := "Pagina: "+alltrim(str(nPag))+"" 
nTop += 35
oReport:Say(((nTop)/nTweb)+nLweb, nLeft/nTweb, cMsg, oFnt10c)
nTop += _BL
oReport:Line(((nTop)/nTweb)+nLweb, nLeft/nTweb, (nTop/nTweb)+nLweb, nRight/nTweb)
nTop += _BL
nPag++


nTop += 60
If !lInter
	cMsg := PADR("Data ",__NTAM1)
	cMsg += PADR("Prestador",__NTAM2)
	cMsg += PADR("Protocolo",__NTAM3)
	cMsg += PADR("Procedimento",__NTAM4+__NTAM5+10)
	cMsg += PADR("QTD",__NTAM6)
	cMsg += PADR("CID",__NTAM7+10) 
	cMsg += PADR("Valor Pago",__NTAM8) 
Else                                          
	cMsg := PADR("Prestador",__NTAM2)
	cMsg += PADR("Protocolo",__NTAM3)
	cMsg += PADR("CID",__NTAM7+10) 
	cMsg += PADR("Valor Pago",__NTAM8) 
Endif	
oReport:Say(nTop/nTweb, nCol0/nTweb, cMsg, oFnt10c)

nTop += _BL
oReport:Line((nTop/nTweb)-nLweb, nLeft/nTweb, (nTop/nTweb)-nLweb, nRight/nTweb)



Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³ M100EDIT ³ Autor ³ Tulio Cesar           ³ Data ³ 30.06.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Edita registro clicado no Dbtree.                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Right CLick do Dbtree                                      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M100Edit(cCargo)
LOCAL cAlias
LOCAL nRecno
LOCAL cOldCad := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa conteudo do parametro...                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cCargo)
   Return
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do cCargo...                          ³
//³ 1,3  -> Alias do Arquivo...                     ³
//³ 4,6  -> Numero do registro...                   ³
//³ 8,30 -> Titulo...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias  :=Subs(cCargo,1,3)
nRecno  := Val(Subs(cCargo,5,6))
If Type('cCadastro') == "C"
   cOldCad := cCadastro
Endif   

DbSelectArea(cAlias)
DbGoTo(nRecno)

cCadastro := Subs(cCargo,12,30)

AxVisual(cAlias,nRecno,K_Visualizar)

If ! Empty(cOldCad)
   cCadastro := cOldCad
Endif   

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLVALBAI ³ Autor ³ Tulio Cesar       ³ Data ³ 28.08.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna o valor da movimentacao bancaria de um titulo  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLVALBAI(dDataIni,dDataFin,lPorData)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros default...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT lPorData := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aRetorno[1] - Valor dos Descontos                              ³
//³ aRetorno[2] - Valor dos Juros                                  ³
//³ aRetorno[3] - Valor da Multa                                   ³
//³ aRetorno[4] - Valor da Correcao                                ³
//³ aRetorno[5] - Valor total das baixas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetorno := {0,0,0,0,0} 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Por enquando vou voltar o do titulo mesmo...                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetorno[1] := SE1->E1_DESCONT
aRetorno[2] := SE1->E1_JUROS
aRetorno[3] := SE1->E1_MULTA
aRetorno[4] := SE1->E1_CORREC
aRetorno[5] := SE1->E1_VALLIQ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRetorno)   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLMOVMAN ³ Autor ³ Tulio Cesar       ³ Data ³ 08.08.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Trata codigo do procedimento da digitacao da guia...   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLMOVMAN(cMatric,dDataPro)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva dados...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nRecBA1 := BA1->(Recno())
LOCAL nOrdBA1 := BA1->(IndexOrd())

LOCAL nRecBA3 := BA3->(Recno())
LOCAL nOrdBA3 := BA3->(IndexOrd())

LOCAL lRet    := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no contrato...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA3->(DbSetOrder(1))

If BA3->(MsSeek(xFilial("BA3")+Subs(cMatric,1,13)))
   If ! Empty(BA3->BA3_MOTBLO) .And. dtos(dDataPro) >= dtos(BA3->BA3_DATBLO)
      lRet := .F.
   Endif
   
   If lRet
      BA1->(DbSetOrder(2))
      
      If BA1->(MsSeek(xFilial("BA1")+cMatric))
         If ! Empty(BA1->BA1_MOTBLO) .And. dtos(dDataPro) >= dtos(BA1->BA1_DATBLO)
            lRet := .F.
         Endif
      Endif
   Endif
Endif          

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BG3_MOVTO")) .And. ! lRet
   BG3->(DbSetOrder(1))
   If BG3->(MsSeek(xFilial("BG3")+BA3->BA3_MOTBLO))
      If BG3->BG3_MOVTO == "S"
         lRet := .T.
      Endif
   Endif      
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso esteja bloqueado no dia gloso automatico...               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lRet
   nPos := PLRETPOS("BE2_CODGLO",aHeader)
   aCols[n,nPos] := GETMV("MV_PLUSUDE")
   nPos := PLRETPOS("BE2_MOTGLO",aHeader)
   aCols[n,nPos] := Posicione("SX5",1,xFilial("SX5")+"B2"+GETMV("MV_PLUSUDE"),"X5_DESCRI")
   
   MsgInfo(STR0028+Chr(13)+Chr(13)+STR0029) //### //"Usuario Bloqueado."###"O Sistema vai glosar automaticamente"
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura dados salvados...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbGoto(nRecBA1))
BA1->(DbSetOrder(nOrdBA1))

BA3->(DbGoto(nRecBA3))
BA3->(DbSetOrder(nOrdBA3))
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLVINCPAR³ Autor ³ Tulio Cesar       ³ Data ³ 08.08.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Vincula primeira parcela do contrato...                ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLVincPar(cMatric)
LOCAL nI
LOCAL lOK := .F.
LOCAL cSqlFilial:= ""

If ExistBlock( "PLSXFILI" )
	cSqlFilial := ExecBlock( "PLSXFILI", .F., .F., {"SE1"} )
Else
	cSqlFilial := xFilial("SE1")
EndIf 

BA3->(DbSetOrder(1))

If BA3->(MsSeek(xFilial("BA3")+cMatric))
   SA1->(DbSetOrder(1))
   If SA1->(MsSeek(xFilial("SA1")+BA3->(BA3_CODCLI+BA3_LOJA)))
      SE1->(DbSetOrder(1))
                                                                                           
      SX5->(DbSetOrder(1))
      
      If SX5->(MsSeek(xFilial("SX5")+"BG"))
      	aSX5    := FWGetSX5("BG")
      	nLenSX5 := LEN(aSX5)
		FOR nI := 1 TO nLenSX5			
			If AllTrim( aSX5[nI][1] + aSX5[nI][2] ) == xFilial("SX5")+"BG"
			   If SE1->(MsSeek(cSqlFilial+Subs(aSX5[nI][3],1,3)+BA3->BA3_NUMCON))
                  If VAL(SE1->E1_CPFCLI) == VAL(SA1->A1_CGC) .And. Empty(SE1->E1_MATRIC)
                     SE1->(RecLock("SE1",.F.))
                     
                     If SE1->E1_PREFIXO == "REC"
                        SE1->E1_MESBASE := StrZero(Month(BA3->BA3_DATBAS),2)
                        SE1->E1_ANOBASE := Subs(dtos(BA3->BA3_DATBAS),1,4)
                     Endif   
                     SE1->E1_CODINT  := BA3->BA3_CODINT
                     SE1->E1_CODEMP  := BA3->BA3_CODEMP
                     SE1->E1_MATRIC  := BA3->BA3_MATRIC
                     SE1->(MsUnLock())
                     lOK := .T.
                  Endif
               Endif
			EndIf
		NEXT      
     Endif
   Endif
Endif

Return(lOK)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLCUSUSR ³ Autor ³ Tulio Cesar       ³ Data ³ 26.12.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Avalida o lucro ou prejuizo de um usuario              ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLCUSUSR(cMatric,cAno,cMes)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Avalia o custo de toda a sua movimentacao...                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCusto := 0

BE2->(DbSetOrder(3))
If BE2->(MsSeek(xFilial("BE2")+cMatric+cAno+cMes))
   While ! BE2->(Eof()) .And. BE2->(BE2_FILIAL+BE2_CODINT+BE2_CODEMP+BE2_MATRIC+BE2_TIPREG+BE2_ANO+BE2_MES) == xFilial("BE2")+cMatric+cAno+cMes
         nCusto += (BE2_VALTOT-BE2_VLRGLO)
   BE2->(DbSkip())
   Enddo
Endif   

Return(nCusto)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³ PLSMSGCA³ Autor ³ Tulio Cesar            ³ Data ³ 05.08.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Exibe dialogo com msg de cartao magnetico ...              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSMSGCA(cMatric)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros: cMatric - Matricula do Usuario                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aDados
LOCAL aCabec  := { {STR0030,"@!",70},{STR0031,"@!",150},{STR0032,"@D",040},{STR0033,"@C",080}} //######### //"Codigo Grupo de Carencia"###"Descricao"###"Data Carencia"###"Situacao"
LOCAL cTitulo := ""
LOCAL cTipo	  := "1"
                           
BA1->(DbSetOrder(2)) 
BA1->(MsSeek(xFilial("BA1")+cMatric))

If  !BA1->(Found())           
	BA1->(DbSetOrder(5))
	BA1->(MsSeek(xFilial("BA1")+cMatric))
	cTipo	  := "2"
Endif                                      

If BA1->(Found())                                                                                                  

   cTitulo := STR0034+ dtoc(BA1->BA1_DATCAR)+Space(02)+ AllTrim(BA1->BA1_NOMUSR)  // //"GRUPO DE CARENCIA  Data Base Carencia "
   BA3->(DbSetOrder(1))
   BA3->(MsSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
   aDados := PLSLISMSGC(cMatric,BA3->(BA3_CODINT+BA3_CODPLA),BA3->BA3_VERSAO,BA1->BA1_DATCAR,BA1->BA1_SEXO,cTipo)

	aCdCores  	:= { 	{ 'BR_VERDE'    ,OemtoAnsi('Carencia Cumprida')},; 
						{ 'BR_VERMELHO' ,OemtoAnsi('Em Carencia')} } 	
						
	aCores   := {	{ 'aDados[oCritica:nAt, 4] == "Carencia Cumprida"'	,aCdCores[1,1] },;
					{ 'aDados[oCritica:nAt, 4] == "Em Carencia"'		,aCdCores[2,1] }}

   PLSCRIGEN(aDados,aCabec,cTitulo,,,,,,,,,,,,,,,,,aCores,aCdCores)
//   PLSCRIGEN(aDados,aCabec,cTitulo)
Else
   Help("",1,"PLSMSGCA")
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³PLSLISMSGC³ Autor ³ Tulio Cesar           ³ Data ³ 06.08.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna uma matriz com os grupos de carencia p/ um usuario ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLISMSGC(cMatric,cCodPla,cVersao,dDataCar,cSexo,cTipo)
LOCAL aDados    := {}
LOCAL nMaior    := 0
LOCAL nQtd      := 0
LOCAL lOk       := .T.
LOCAL aCarencia := array(6)
LOCAL aRet      := {}
LOCAL aDadUsr   := {}
LOCAL sMsg1		:= STR0035 // //"Carencia Cumprida"
LOCAL sMsg2		:= STR0036 // //"Em Carencia"
LOCAL aReturn   := {}
LOCAL lPLSPEMGC := ExistBlock("PLSPEMGC")
DEFAULT cTipo   := "1"
                     
aDadUsr   := PLSDADUSR(cMatric,cTipo,.F.,dDatabase)

If aDadUsr[1]
   BAY->(DbSetOrder(1))
   BAT->(dbSetOrder(1))
   BAE->(DbSetOrder(1))
   If BAY->(MsSeek(xFilial("BAY")+cCodPla+cVersao))
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Processa cada Grupo de Carencia do produto                          ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      While ! BAY->(Eof()) .And. BAY->(BAY_FILIAL+BAY_CODIGO+BAY_VERSAO) == xFilial("BAY")+cCodPla+cVersao
            
			//Ponto de entrada para mudanca das mensagens exibibas para informar se esta em carencia por grupo
			If  lPLSPEMGC
				aReturn := ExecBlock("PLSPEMGC",.F.,.F.,{BAY->BAY_CODGRU,sMsg1,sMsg2})
				sMsg1	:= aReturn[1]
				sMsg2	:= aReturn[2]
			Endif
            
            If BAE->(MsSeek(xFilial("BAE")+cCodPla+cVersao+BAY->BAY_CODGRU))
               nMaior := 0
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Processa cada Casse de Carencia deste Grupo de Carencia             ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               While ! BAE->(Eof()) .And. BAE->(BAE_FILIAL+BAE_CODIGO+BAE_VERSAO+BAE_CODGRU) == xFilial("BAE")+cCodPla+cVersao+BAY->BAY_CODGRU
            
                     aCarencia[1] := BAE->BAE_UNCAR        // unidade de carencia
                     aCarencia[2] := BAE->BAE_CARENC       // qtd de carencia
                     aCarencia[3] := ""                    // nivel da classe de carencia
                     aCarencia[4] := BAE->BAE_CLACAR       // classe de carencia
                     aCarencia[5] := substr(cMatric,1,4)   // operadora
                     aCarencia[6] := dDataCar

                     aRet := PlsClasCar(aCarencia,aDadUsr,"","",substr(cMatric,1,4),Substr(cCodPla,5),cVersao,.F.)

                     nQtd := PLSCarDias(aRet[2],aRet[1])

                     If nQtd > nMaior
                        nMaior := nQtd
                     Endif
                     
                     BAE->(DbSkip())

               Enddo    

               BAT->(MsSeek(xFilial("BAT")+Subs(BAY->BAY_CODIGO,1,4)+BAY->BAY_CODGRU))
               If  BAT->(FieldPos("BAT_SEXO")) > 0
                   If  BAT->BAT_SEXO $ " 3" .or. BAT->BAT_SEXO == cSexo
                       lOk := .T.
                   Else
                       lOk := .F.
                   Endif
               Else
                   lOk := .T.
               Endif

               If  lOk
                   aadd(aDados,{BAY->BAY_CODGRU,;
                                BAT->BAT_DESCRI,;
                                dDataCar+nMaior,;
                                If(dDataCar+nMaior<=dDataBase,sMsg1,sMsg2),;
                                nMaior})
               Endif
            Endif
         
            BAY->(DbSkip())
         
      Enddo
   Endif
Endif   

Return(aDados)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³PLSCLACAR³ Autor ³ Tulio Cesar            ³ Data ³ 06.08.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Exibe dialogo com as classes de carencia p/ um usuario     ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVSCLACAR(cMatric)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros: cMatric - Matricula do Usuario                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aDados
LOCAL aCabec  := { {STR0037,"@!",20},{STR0031,"@!",100},{STR0038,"@D",037},{STR0033,"@C",050}} //######### //"Codigo Classe de Carencia"###"Descricao"###"Final Carencia"###"Situacao"
LOCAL cTitulo := Eval({ || BA1->(DbSetOrder(2)), BA1->(MsSeek(xFilial("BA1")+cMatric)), ;
                      STR0039+ dtoc(BA1->BA1_DATCAR)+Space(02)+" - "+; // //"CLASSE DE CARENCIA  - Data Base Carencia : "
                      AllTrim(BA1->BA1_NOMUSR) })

If BA1->(Found())           
   BA3->(DbSetOrder(1))
   BA3->(MsSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
   aDados := PLSCLACAR(BA1->BA1_CODINT,cMatric,BA1->BA1_DATCAR)


   If aDados[1]
      PLSCRIGEN(aDados[2],aCabec,cTitulo)
   Else                  
      Help("",1,"PLSCLACAR")
   Endif   
Else
   Help("",1,"PLSCLACAR")
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                ³                                                          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Programa  ³ PLSRTGCUSR ³ Autor ³ Tulio Cesar         ³ Data ³ 05.11.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna os grupos de coberturas de um usuario.             ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRTGCUSR(cMatric)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros: cMatric - Matricula do Usuario                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aDados
LOCAL aCabec  := { {STR0040,"@!",20},{STR0041,"@!",100},{STR0042,"@C",050}} //###### //"Codigo"###"Grupo de Cobertura"###"Nivel"
LOCAL cTitulo := Eval({ || BA1->(DbSetOrder(2)), BA1->(MsSeek(xFilial("BA1")+cMatric)), ;
                      STR0043+AllTrim(BA1->BA1_NOMUSR)+STR0044 }) //### //"Grupos de Cobertura do Usuario ["###"]"

If BA1->(Found())           
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Define variaveis da rotina...                                       ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aDados := PLSGCOBUSR(cMatric)

   If aDados[1]
      PLSCRIGEN(aDados[2],aCabec,cTitulo)
   Else                  
      Help("",1,"PLSRTGCUSR")
   Endif   
Else
   Help("",1,"PLSRTGCUSR")
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                ³                                                          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSGCOBUSR ³ Autor ³ Tulio Cesar          ³ Data ³ 05.11.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna uma matriz com os grupos de cobertura do usuario      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSGCOBUSR(cMatricUsr)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aRet      := {.F.,{}}
LOCAL aGrupos   := {}
LOCAL bVldExist := { || nPos := Ascan(aGrupos, {|x| x[1] == BG7->BG7_CODGRU } ), (nPos == 0) } 
LOCAL cCodPla	:= ''
LOCAL cVerPla	:= ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no usuario...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbSetOrder(2))
If ! BA1->(MsSeek(xFilial("BA1")+cMatricUsr))
   Return(aRet)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no familia...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA3->(DbSetOrder(1))
If ! BA3->(MsSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
   Return(aRet)
Endif   

If !Empty(BA1->BA1_CODPLA)
	cCodPla := BA1->BA1_CODPLA
	cVerPla := BA1->BA1_VERSAO
Else
	cCodPla := BA3->BA3_CODPLA
	cVerPla := BA3->BA3_VERSAO
Endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define ordem padrao para pesquisa no arquivo de grupo de cobertura...    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BG7->(DbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa Grupos de Cobertura do Usuario...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BFE->(DbSetOrder(1))
If BFE->(MsSeek(xFilial("BFE")+cMatricUsr))
   While ! BFE->(Eof()) .And. BFE->(BFE_FILIAL+BFE_CODINT+BFE_CODEMP+BFE_MATRIC+BFE_TIPREG) == ;
                               xFilial("BFE")+cMatricUsr
         
         If BG7->(MsSeek(xFilial("BG7")+BFE->BFE_CODINT+BFE_CODGRU)) .And. Eval(bVldExist)
            aadd(aGrupos,{BG7->BG7_CODGRU,BG7->BG7_DESCRI,STR0045}) // //"Usuario"
         Endif   
                               
   BFE->(DbSkip())
   Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa Grupos de Cobertura da familia...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BFC->(DbSetOrder(1))
If BFC->(MsSeek(xFilial("BFC")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)))
   While ! BFC->(Eof()) .And. BFC->(BFC_FILIAL+BFC_CODINT+BFC_CODEMP+BFC_MATRIC) == ;
                               xFilial("BFC")+cMatricUsr
         
         If BG7->(MsSeek(xFilial("BG7")+BFC->BFC_CODINT+BFC_CODGRU)) .And. Eval(bVldExist)
            aadd(aGrupos,{BG7->BG7_CODGRU,BG7->BG7_DESCRI,STR0023}) // //"Familia"
         Endif   
                               
   BFC->(DbSkip())
   Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa Grupos de Cobertura do Grupo Empresa...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BA3->BA3_TIPOUS == "2"
   BT7->(DbSetOrder(1))
   If BT7->(MsSeek(xFilial("BFC")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+cCodPla)))
      While ! BT7->(Eof()) .And. BT7->(BT7_FILIAL+BT7_CODINT+BT7_NUMCON+BT7_VERCON+BT7_SUBCON+BT7_VERSUB+BT7_CODPLA) == ;
                                  xFilial("BFC")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+cCodPla)
         
            If BG7->(MsSeek(xFilial("BG7")+BT7->BT7_CODINT+BT7_CODGRU)) .And. Eval(bVldExist)
               aadd(aGrupos,{BG7->BG7_CODGRU,BG7->BG7_DESCRI,STR0020}) // //"Empresa"
            Endif   
                               
      BT7->(DbSkip())
      Enddo
   Endif
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa Grupos de Cobertura do Produto...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BRV->(DbSetOrder(1))
If BRV->(MsSeek(xFilial("BRV")+BA3->BA3_CODINT+cCodPla+cVerPla))
   While ! BRV->(Eof()) .And. BRV->(BRV_FILIAL+BRV_CODPLA+BRV_VERSAO) == ;
                               xFilial("BRV")+BA3->BA3_CODINT+cCodPla+cVerPla
         
         If BG7->(MsSeek(xFilial("BG7")+SUBS(BRV->BRV_CODPLA,1,4)+BRV->BRV_CODGRU)) .And. Eval(bVldExist)
            aadd(aGrupos,{BG7->BG7_CODGRU,BG7->BG7_DESCRI,STR0046}) // //"Produto"
         Endif   
                               
   BRV->(DbSkip())
   Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ monta retorno...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := {.T.,aGrupos}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return(aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSM020   ºAutor  ³Microsiga           º Data ³  05/17/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020DET(nFolder, cMatric, oBrwFin, oBrwFinB, oBrwFinT, _cNivel)
        
LOCAL oObj
LOCAL cNumero	:= ''
LOCAL cPrefix	:= ''
LOCAL cNumTit	:= ''
LOCAL cParcel	:= ''
LOCAL cSqlFilial:= ""

BA1->(DbSetOrder(2))
BA1->(MsSeek(xFilial("BA1")+cMatric))

If nFolder == 1
	oObj := oBrwFin
	
Elseif nFolder == 2
	oObj := oBrwFinB
	
Else
	oObj := oBrwFinT
	
Endif

If Valtype(oObj) <> 'O'
	Return()
Endif

cNumero	:= oObj:FieldGet("E1_PLNUCOB")
cPrefix	:= oObj:FieldGet("E1_PREFIXO")
cNumTit	:= oObj:FieldGet("E1_NUM")
cParcel	:= oObj:FieldGet("E1_PARCELA")

If ExistBlock( "PLSXFILI" )
	cSqlFilial := ExecBlock( "PLSXFILI", .F., .F., {"SE1"} )
Else
	cSqlFilial := xFilial("SE1")
EndIf 

SE1->( dbSetorder(01) )
SE1->( dbSeek(cSqlFilial+cPrefix+cNumTit+cParcel) )

PLSCobGrp(SE1->E1_ANOBASE,SE1->E1_MESBASE,Val(_cNivel),SE1->E1_CODINT,cNumero,cPrefix,cNumTit,cParcel,SE1->E1_TIPO)

Return()