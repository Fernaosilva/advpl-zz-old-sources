#INCLUDE "TOTCA02.ch" 
#INCLUDE "rwmake.ch"                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º TOTCA02    º Autor º Venda CRM         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Monitor para controle de saida de produtos do estoque    º±±
±±º           º de lentes e blocos                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Template de Oticas                                       º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ALTERACOES REALIZADAS						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Thiago H.  ³13/04/06³96090 ³Correcao na gravacao da reserva           ³±±
±±³           ³        ³      ³na atualização dos campos referente a	 ³±±
±±³			  ³	 	   ³	  ³movimentação no Estoque quando eh		 ³±±
±±³			  ³		   ³	  ³processada as rotinas de Baixa de OS e    ³±±
±±³			  ³        ³	  ³Cancela Baixa OS 						 ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TOTCA02()
Private _cTM001   := SuperGetmv("MV_TM001")  // Sem baixa de Estoque (Verde)
Private _cTM002   := SuperGetmv("MV_TM002")  // Baixado Inicial - Normal (Vermelho)
Private _cTM003   := SuperGetmv("MV_TM003")  // Baixado Final - Normal (Vermelho)
Private _cTM004   := SuperGetmv("MV_TM004")  // Baixado Inicial - Erro (Preto)
Private _cTM005   := SuperGetmv("MV_TM005")  // Baixado Final - Erro  (Preto)  
Private _cTM006   := SuperGetmv("MV_TM006")  // Situacao de Pendencia  (Cinza)
Private _cTM007   := SuperGetmv("MV_TM007")  // Situacao de Surfassagem (Branco)
Private _cTM009   := SuperGetmv("MV_TM009",.F.,"904") //Cancelamento por Inclui por erro (Laranja)

Private _aCores	  := {}
Private _aLegenda := {}
Private _aCampos  := {}
Private aRotina   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Determina cores para cada status³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aCores := {	{ 'EMPTY(Posicione( "SL1",1,xFilial("SL1")+ SubStr(LF5->LF5_NUMITE,1,TamSx3("L1_NUM")[1]),"SL1->L1_DOC")) .AND. SL1->L1_DTLIM < dDataBase', "BR_MARROM" }, ;   
				{ 'LF5_TM =  SuperGetmv("MV_TM001")' , "BR_VERDE"  }                                        , ;
				{ 'LF5_TM >= SuperGetmv("MV_TM002") .AND.LF5_TM <= SuperGetmv("MV_TM003") ', "BR_VERMELHO"} , ; 
				{ 'LF5_TM >= SuperGetmv("MV_TM004") .AND.LF5_TM <= SuperGetmv("MV_TM005") ', "BR_PRETO"}    , ;
				{ 'LF5_TM =  SuperGetmv("MV_TM006")', "BR_CINZA"   }                                        , ;
				{ 'LF5_TM =  SuperGetmv("MV_TM007")', "BR_BRANCO"  } , ;
				{ 'LF5_TM =  SuperGetmv("MV_TM009")', "BR_LARANJA" } }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao que aparece na legenda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aLegenda := {	{ "BR_VERMELHO", STR0004   } , ; //"OS Baixada via NORMAL"
				{ "BR_PRETO"   , STR0001   } , ; //"OS Baixada via ERRO"
				{ "BR_CINZA"   , STR0007   } , ; //"OS Pendente"
				{ "BR_BRANCO"  , STR0008   } , ; //"OS Surfassagem" 
			    { "BR_LARANJA" , STR0086   } , ; //"OS Cancelamento de Inclusão por Erro"   
  			    { "BR_MARROM"  , STR0088   } , ; //"OS Vencida" 
				{ "ENABLE"     , STR0009   } }   //"OS Sem Baixa"
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Opcoes disponiveis no menu³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotina := MenuDef()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos utilizados no browse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aCampos := {	{ "S"    , "LF5_MOT"		}, ;
				{ STR0021, "LF5_TM"			}, ; //"Mov"
				{ STR0022, "LF5_MSFIL"		}, ; //"Filial"
				{ STR0023, "LF5_EMISSA" 	}, ; //"Emissao"
				{ STR0024, "LF5_NUMSER" 	}, ; //"Orc/Item/Gen"
				{ STR0025, "LF5_CV"			}, ; //"Num CV "
				{ STR0026, "LF5_LAB"		}, ; //"Lab"
				{ STR0027, "LF5_QUANT"		}, ; //"Qtde"
				{ STR0028, "LF5_REF"		}, ; //"Referencia"
				{ STR0029, "LF5_COD"		}, ; //"Codigo"
				{ STR0030, "LF5_TIPO"		}, ; //"Tipo"
				{ STR0031, "LF5_DOC"		}, ; //"Num Doc"
				{ STR0032, "LF5_LOCALI" 	}, ; //"Data Mov"
				{ STR0033, "LF5_LOTECT" 	}, ; //"Rec/Olho"
				{ STR0034, "LF5_CODORI"		}, ; //"Codigo Ori"
				{ STR0035, "LF5_REFORI"		}, ; //"Refer Ori"
				{ STR0037, "LF5_LOG"		} }  //"Dt/Hr/Us Mov"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("OTC")  

//Seleciona as movimentacoes de estoque
DbSelectArea("LF5")
DbSetOrder(6)
Set Filter to ALLTRIM(LF5_FILIAL)=ALLTRIM(SM0->M0_CODFIL)
DBSeek(xFilial("LF5") + DTOS(dDataBase))

cCadastro := STR0037 //"Confirmacao de Saida de LENTES/BLOCOS"

mBrowse( 01, 01, 30, 70, "LF5", _aCampos, , , , , _aCores )
DbselectArea("LF5")
dbCloseArea()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ MenuDef  ³ Autor ³ Conrado Q. Gomes      ³ Data ³ 12.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definição do aRotina (Menu funcional)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TOTCA02                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
	Local xRetorno   
	Local nX      := 0
	Local aRotina := {	{ STR0010	,'AxPesqui()'					,0	,1	,0	,.F.	}	,;	//"Pesquisar"
						{ STR0011	,'T_VerRec( LF5->LF5_LOTECT )'	,0	,2	,0	,.F.	}	,;	//"Ver Receita"
						{ STR0012	,'T_CS1()'						,0	,2	,0	,.T.	}	,;	//"Baixa de CV"
						{ STR0013	,'T_CS2()'						,0	,2	,0	,.T.	}	,;	//"Troca Lent/Bloc"   //	{ STR0014	,'T_CS3()'						,0	,2	,0	,.T.	}	,;	//"Desmembrar"
						{ STR0015	,'T_CS4()'						,0	,2	,0	,.T.	}	,;	//"Cancelar Baixa"
						{ STR0016	,'T_CS5()'						,0	,2	,0	,.T.	}	,;	//"Pendente"
						{ STR0017	,'T_CS7()'						,0	,2	,0	,.T.	}	,;	//"Surfassagem"
						{ STR0019	,'T_CS8()'			        	,0	,2	,0	,.T.	}	,;	//"Incluir por Erro"
						{ STR0020	,'T_LegVenda( _aLegenda )'		,0	,2	,0	,.F.	}	}	//"Legenda"

If FindFunction("U_OTCMDEF")
	xRetorno := U_OTCMDEF(aRotina)
	If ValType(xRetorno) == "A"
	   For nX := 1 to len(xRetorno)
         If Len(xRetorno[nX]) == 6
            AADD(aRotina,xRetorno[nX]) 
         EndIf            
       Next nX 		
	EndIf
EndIf					
Return(aRotina)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funções de atalho pois o MenuFuncional não permite itens³
//³com parâmetros.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Template Function CS1() ; T_ConfSaiD( 1 ) ; Return(.T.)
Template Function CS2() ; T_ConfSaiD( 2 ) ; Return(.T.)
Template Function CS3() ; T_ConfSaiD( 3 ) ; Return(.T.)
Template Function CS4() ; T_ConfSaiD( 4 ) ; Return(.T.)
Template Function CS5() ; T_ConfSaiD( 5 ) ; Return(.T.)
Template Function CS7() ; T_ConfSaiD( 7 ) ; Return(.T.) 
Template Function CS8() ; T_ConfSaiD( 8 ) ; Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º ConfSaiD   º Autor º Vendas CRM        º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Confirmacao da saida de lentes/blocos do Estoque         º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ALTERACOES REALIZADAS						 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Thiago H.  ³11/04/06³96092 ³Atualizar o estoque  apos a rotina de     ³±±
±±³           ³        ³      ³troca de lentes por blocos.               ³±±
±±³           ³        ³      ³Exclui a reserva do item que estah sendo  ³±±
±±³           ³        ³      ³trocado e gera uma nova reserva para o    ³±±
±±³           ³        ³      ³item novo.                                ³±±
±±³Fernando S ³07/06/06³96090 ³Correcao na rotina de cancelamento da     ³±±
±±³           ³        ³      ³baixa do C.V., o mesmo devera regerar a   ³±±
±±³           ³        ³      ³reserva.                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function ConfSaiD( _nOpc )

Local _nRepete   := 0   
Local cReserva   := ""  // numero da reserva
Local cLojaLocal := ""  // codigo da loja 
Local cChaveSL2  := ""  // codigo da chave L2
Local cChaveSC0  := ""  // codigo da chave C0
Local aRegistros := {}  // array com os registros que serao copiados
Local nX		 := 0   // variavel de loop
Local lProdIgual := .F. // verifica se o produto digitado eh o mesmo produto escolhido para troca
Local cFilSB2    := ""  // verifica a filial do Saldo em Estoque para pesquisa (deposito padrao)
Local xRet       
Local lValCanc   := .F. // Validacao de Inclusao por erro
Local  cCodigo   := Space(TamSX3("B1_COD",)[1])  //Codigo do Produto Digitado pelo usuario
Local cQtde      := "01"       // Quantidade a ser Gravada no LF5
Local cCV        := Space(6+1+FWSizeFilial())   // Campo OS + "-" + Filial
Local cMotivo                  // Variavel de uso do Combobox
Local aErro     := {}         // Array para os itens do Combobox
Local cPicGes   := Space(2) 

Private _lExec   := .F.
Private _aTipos  := {}
Private _cTM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Bloqueia orcamento vencido 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If _nOpc <> 6 .AND. EMPTY(Posicione( "SL1",1,xFilial("SL1")+ SubStr(LF5->LF5_NUMITE,1,TamSx3("L1_NUM")[1]),"SL1->L1_DOC")) .AND. SL1->L1_DTLIM < dDataBase
	MsgStop(STR0089) //"Esta acao nao pode ser executada. O orcamento referente esta OS esta vencido"                                                                                                                                                                                                                                                                                                                                                                                                                                      
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³nOpc = 1 -> BAIXA DE CV (LENTE/BLOCO)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _nOpc == 1
	//Verifica se ja houve baixa
	If !LF5->LF5_TM$(_cTM001+_cTM006+_cTM007)
		MsgBox(STR0038) //'Lente/Bloco ja saiu do estoque!'
	Else
		//Montagem das opcoes de baixa de CV
		DbSelectArea("SF5")
		DbSetOrder(1)
		Set Filter to F5_CODIGO >= _cTM002 .AND. F5_CODIGO <= _cTM003
		DBseek(xFilial("SF5"),.T.)
		DbGoTop()
		While !Eof()
			AADD(_aTipos,SF5->F5_CODIGO+" - "+SF5->F5_TEXTO)
			dbSkip()
		End
		DbSelectArea("SF5")
		dbCloseArea()
		// Valida se tem SF5-Tipo de Movimentação
		If Len(_aTipos) == 0
			MsgStop(STR0090 + _cTM002 + STR0091 + _cTM003) //"Não há Tipo de Movimentação cadastrada para esta ação. Favor cadastrar Tipo de Movimentação com código entre " " e "
		    Return
		EndIf
		
		// Interface para informacao do tipo de movimentacao para a baixa do CV
		@ 01,01 To 145,280 Dialog dlgBaixa Title (STR0039) //"Baixa de OS de LENTE/BLOCO"
		@ 12,10 Say Replicate("_",60) Size 140,10
		@ 10,10 Say (STR0040) Size 35,7 //"Tipo de Baixa"
		@ 25,10 ComboBox _cTM Items _aTipos Size 120,20
		@ 50,40 BMPBUTTON TYPE 01 ACTION (_lExec := .T.,Close(dlgBaixa))
		@ 50,87 BMPBUTTON TYPE 02 ACTION Close(dlgBaixa)
		ACTIVATE DIALOG dlgBaixa CENTERED
		
		If _lExec
			RecLock("LF5",.F.)
			LF5->LF5_TM  := Substr(_cTM,1,3)
			LF5->LF5_LOG := DTOC(DATE()) + " " + TIME() + cUserName
			LF5->LF5_MOT := "S"
			(MsUnlock())
			// Gera movimento interno com dados do controle de lentes
			T_CloneSd3("S")
			// Atualiza a quantidade atual do produto (saldo de estoque)
			T_MovQtdSb2( xFilial("SB2"), ;
						 LF5->LF5_COD  , ;
						 LF5->LF5_QUANT, ;
						 "S" )
			DbCommit()
			
			If FindFunction("U_OTCPE05")
				U_OTCPE05()
			EndIf
		EndIf
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³nOpc = 2 -> TROCA DE LENTE/BLOCO		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
ElseIf _nOpc == 2
	//Verifica se ja houve baixa
	
	If !LF5->LF5_TM$( _cTM001 + _cTM006 + _cTM007 )
		MsgBox(STR0038) //'Lente/Bloco ja saiu do estoque!'
	Else
		//Dialogo para se informar o codigo da LP/BL para ser efetivada a troca
		If Pergunte( "OTCA02", .T. )
		
			//Posicionar no registro SB1 mesmo se nao utilizar a pesquisa F3
			DbSelectArea("SB1")
			DbSetOrder(1)
			If !DbSeek(xFilial("SB1") + mv_par01)
				MsgBox(STR0041) //'Produto nao encontrado!'
			Else
				If !SB1->B1_TIPO $ SuperGetmv("MV_TROCAPR")
					MsgBox(STR0042) //'Escolha Lente ou Bloco!'
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Pega o codigo da loja local            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea("SLJ")
					DbSetOrder(3)
					If DBSeek(xFilial("SLJ") + SM0->M0_CODIGO + ALLTRIM(SM0->M0_CODFIL))
						cLojaLocal := SLJ->LJ_CODIGO
					EndIf					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Armazenando valores                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ															
					cChaveSL2 := LF5->LF5_NUMITEM // Numero de Orcamento + Item
					cCodAnt	  := LF5->LF5_COD     // Codigo do produto
					cLojaAnt  := LF5->LF5_LOCAL   // Codigo do local (armazem)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o produto que estah sendo     ³
					//³digitado eh o mesmo codigo do produto     ³
					//³escolhido p/ troco                        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ																									
					If cCodAnt = mv_par01
						MsgStop(STR0072)//Favor escolher um produto diferente do produto que está sendo trocado
						lProdIgual := .T.
					EndIf
					If !lProdIgual
						If FindFunction("U_OTCPE04")
							xRet := U_OTECPE04()
							If ValType(xRet) == "L"
								If ! xRet
									Return Nil
								EndIf
							EndIf	
						EndIf

						BEGIN TRANSACTION
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Pegando o numero da reserva			     ³ 
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
						DbSelectArea("SL2")
						DbSetOrder(1)
						If DbSeek( LF5->LF5_MSFIL + LF5->LF5_NUMITEM )
							cReserva := L2_RESERVA
						EndIf						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Pegando o codigo da loja para a reserva   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !Empty( L2_LOJARES )
					    	cLojaLocal := L2_LOJARES   //L2_FILRES    
	                    EndIf		
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//|Chama a funcao de cancelamento da         |
						//|reservar p/ o item que estah sendo trocado|
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						a430Reserv({3,"LJ","",cUserName,cFilAnt},SL2->L2_RESERVA,LF5->LF5_COD,;
						           LF5->LF5_LOCAL                ,LF5->LF5_QUANT,;
								   {LF5->LF5_COD,LF5->LF5_LOTECT,LF5->LF5_LOCALI,LF5->LF5_NUMSER},{},{})
							

						RecLock("SL2",.F.)
						SL2->L2_RESERVA   := Space(TamSX3("L2_RESERVA")[1])
						SL2->L2_CODGENE   := mv_par01
						SL2->L2_DESCRI2   := IIf(Subs(aCols[n, _nPosDesc],1,1) == "#","#"," ") + Posicione("SB1",1,xFilial("SB1")+mv_par01,"B1_DESC") // A primeira posição foi reservada para uso de flag na importação quando OS baixada
						MsUnlock()
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//|Atualiza o registro na tabela LF5         |
						//|com o produto trocado                     |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
						RecLock("LF5",.F.)
						LF5->LF5_CODORI := LF5->LF5_COD
						LF5->LF5_REFORI := LF5->LF5_REF
						LF5->LF5_NUMSER := STR0043+LF5->LF5_COD //'SUBSTITUICAO:'
						LF5->LF5_COD    := mv_par01
						LF5->LF5_REF    := SB1->B1_REFER
						LF5->LF5_LOG 	:= DTOC(DATE()) + " " + TIME() + cUserName
						MsUnlock()
						FkCommit()			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//|Posiciona no SB2 para pegar o valor da     |
						//|quantidade atual em estoque                |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

						If  FWModeAccess("SB2",3) == "E" 
							cFilSB2 := T_GetDepPad(SM0->M0_CODFIL)
						Else
							cFilSB2 := xFilial("SB2") 
						EndIf
												                    			
						DbSelectArea("SB2")
						DbSetOrder(1)
						DBSeek(cFilSB2 + LF5->LF5_COD + LF5->LF5_LOCAL )
						
						SL1->( DBSetOrder(1) )
						SL1->( DbSeek( LF5->LF5_MSFIL + SubStr(LF5->LF5_NUMITE,1,6) ))
						
						SL2->( DbSetOrder(1) )
						SL2->( DbSeek( LF5->LF5_MSFIL + LF5->LF5_NUMITE ))

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//|Chama a funcao de inclusao da reserva p/ o |
						//|novo item                                  |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
						T_OtcReserva()
						END TRANSACTION
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³nOpc = 3 -> DESMEMBRAR BAIXA 		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
ElseIf _nOpc == 3 
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Verifica se ja houve baixa           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	If !LF5->LF5_TM $ ( _cTM001 + _cTM006 + _cTM007 )
		MsgBox(STR0038) //'Lente/Bloco ja saiu do estoque!'
	Else
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Copia os dados da saida original     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_nDesmemb  := LF5->LF5_QUANT
		If _nDesmemb > 1
			_CpFILIAL  := LF5->LF5_FILIAL
			_CpTM      := LF5->LF5_TM
			_CpCOD     := LF5->LF5_COD
			_CpUM      := LF5->LF5_UM
			_CpCF      := LF5->LF5_CF
			_CpLOCAL   := LF5->LF5_LOCAL
			_CpDOC     := LF5->LF5_DOC
			_CpCV      := LF5->LF5_CV
			_CpEMISSAO := LF5->LF5_EMISSA
			_CpGRUPO   := LF5->LF5_GRUPO
			_CpLOTECTL := LF5->LF5_LOTECT
			_CpNUMSEQ  := LF5->LF5_NUMSEQ
			_CpREF     := LF5->LF5_REF
			_CpTIPO    := LF5->LF5_TIPO
			_CpLOG     := LF5->LF5_LOG
			_CpNUMSERI := LF5->LF5_NUMSER
			_CpLOCALIZ := LF5->LF5_LOCALI
			_CpCHAVE   := LF5->LF5_CHAVE
			_CpMSFIL   := LF5->LF5_MSFIL
			_CpMOT     := LF5->LF5_MOT
			
			// REGISTRO ATUAL
			RecLock("LF5",.F.)
			LF5->LF5_QUANT  := 1
			MsUnlock()
			
			// CRIACAO DOS DEMAIS
			// Repete criacao para igualar a quantidade original
			For _nRepete := 1 to _nDesmemb-1
				RecLock("LF5",.T.)
				LF5->LF5_FILIAL := _CpFILIAL
				LF5->LF5_TM     := _CpTM
				LF5->LF5_COD    := _CpCOD
				LF5->LF5_UM     := _CpUM
				LF5->LF5_QUANT  := 1
				LF5->LF5_CF     := _CpCF
				LF5->LF5_LOCAL  := _CpLOCAL
				LF5->LF5_DOC    := _CpDOC
				LF5->LF5_CV     := _CpCV
				LF5->LF5_EMISSA := _CpEMISSAO
				LF5->LF5_GRUPO  := _CpGRUPO
				LF5->LF5_LOTECT := _CpLOTECTL
				LF5->LF5_NUMSEQ := _CpNUMSEQ
				LF5->LF5_REF    := _CpREF
				LF5->LF5_TIPO   := _CpTIPO
				LF5->LF5_LOG    := _CpLOG
				LF5->LF5_NUMSER := _CpNUMSERI
				LF5->LF5_LOCALI := _CpLOCALIZ
				LF5->LF5_CHAVE  := _CpCHAVE
				LF5->LF5_MSFIL  := _CpMSFIL
				LF5->LF5_MOT    := _CpMOT
				MsUnlock()
			Next _nRepete
		Else
			MsgBox(STR0044) //'Existe apenas uma unidade!'
		EndIf
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³nOpc = 4 -> CANCELAMENTO DE BAIXA	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
ElseIf _nOpc == 4
	//Verifica se ja houve baixa 
	If LF5->LF5_TM >=_cTM004 .AND.  LF5->LF5_TM <= _cTM005
	   lValCanc := .T.
	EndIf   
	If !LF5->LF5_TM $ ( _cTM001 + _cTM006 + _cTM007 + _cTM009   ) .AND. lValCanc == .F.
		RecLock("LF5",.F.)
		LF5->LF5_TM  := _cTM001
		LF5->LF5_LOG := DTOC(DATE()) + " " + TIME() + cUserName
		LF5->LF5_MOT := "N"
		MsUnlock()
		// Grava movimento interno de estorno para compensar o canelamento da baixa
		T_CloneSD3("E")
		// Atualiza a quantidade atual do produto (saldo de estoque)
		T_MovQtdSb2( xFilial("SB2"),;
					 LF5->LF5_COD  ,;
					 LF5->LF5_QUANT,;
					 "E" )	 
	ElseIf LF5->LF5_TM >= _cTM004 .OR. LF5->LF5_TM <= _cTM005  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Cancela o DS3 adiciona a quantidade no estoque(SB2) e altera status para cancel do Inclur por Erro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				              
	            DbselectArea("SD3")   
	            DbSetorder(2) //D3_FILIAL+D3_DOC+D3_COD
	            If DbSeek(LF5->LF5_FILIAL + LF5->LF5_CV + LF5->LF5_COD) .AND. LF5->LF5_TM <> _cTM001
		       		T_CloneSd3("E")
		   	    	T_MovQtdSb2(xFilial("SB2"),LF5->LF5_COD,LF5->LF5_QUANT,"E")
		   	    	RecLock("LF5",.F.)
		   	    	LF5->LF5_TM := _cTM009
		   	    	MsUnlock()
			   		DbCommit()
		   		EndIF			 
					 
	ElseIf LF5->LF5_TM == _cTM009 
	    MsgBox(STR0087)   //"Lente ja Finalizada"
	else
		MsgBox(STR0045) //'Lente/Bloco ainda nao baixados!'
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³nOpc = 5 -> PENDENTE / FOTO SENSIVEL	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
ElseIf _nOpc = 5
	//Verifica se ja houve baixa
	If !LF5->LF5_TM $ ( _cTM001 + _cTM006 + _cTM007 )
		MsgBox(STR0038) //'Lente/Bloco ja saiu do estoque!'
	Else
		RecLock("LF5",.F.)
		If LF5->LF5_TM = _cTM006
			LF5->LF5_TM := _cTM001 
		Else     
			LF5->LF5_TM := _cTM006
		EndIf
		LF5->LF5_LOG := DTOC(DATE()) + " " + TIME() + cUserName
		MsUnlock()
		DbCommit()
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³nOpc = 6 -> EXCLUSAO					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
ElseIf _nOpc = 6
	If LF5->LF5_MOT == "S"
		MsgBox(STR0046) //'O Registro não poderá ser excluído !!! Lente/Bloco ja saiu do estoque !!!'
	Else
		RecLock("LF5",.F.,.T.)
		dbdelete()
		MsUnlock()
		DbCommit()
	EndIf 
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³nOpc = 7 -> SURFASSAGEM				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
ElseIf _nOpc = 7
	//Verifica se ja houve baixa
	If !LF5->LF5_TM $ ( _cTM001 + _cTM006 + _cTM007 )
		MsgBox(STR0038) //'Lente/Bloco ja saiu do estoque!'
	Else
		RecLock("LF5",.F.)
		If LF5->LF5_TM = _cTM007
			LF5->LF5_TM := _cTM001 
		Else     
			LF5->LF5_TM := _cTM007
		EndIf
		LF5->LF5_LOG := DTOC(DATE()) + " " + TIME() + cUserName
		MsUnlock()
		DbCommit()
	EndIf  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³nOpc = 8 -> Incluir por Erro 		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
ElseIf _nopc = 8
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem das opcoes de baixa por erro				  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SF5")
	DbSetOrder(1)
	Set Filter to F5_CODIGO >= _cTM004 .AND. F5_CODIGO <= _cTM005
	DbGoTop()
	While !Eof()
		Aadd( aErro, SF5->F5_CODIGO + " - " + SF5->F5_TEXTO )
		dbSkip()
	End
	DbSelectArea("SF5")
	DbCloseArea()
	// Valida se tem SF5-Tipo de Movimentação
	If Len(aErro) == 0
		MsgStop(STR0090 + _cTM004 + STR0091 + _cTM005) //"Não há Tipo de Movimentação cadastrada para esta ação. Favor cadastrar Tipo de Movimentação com código entre " " e "
	    Return
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface para informacao dos dados da saida de estoque³
	//³Erro [Maquina/Laboratorio]                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 01,01 to 185,280 Dialog dTipo Title (STR0059) //"Saida de Estoque por Erro"
	@ 10,10 Say (STR0060) 	 	Size  35,10 //"Lente/Bloco"
	@ 25,10 Say (STR0061)  	 	Size  35,10 //"Quantidade"
	@ 40,10 Say (STR0062)   	 	Size  35,10 //"Numero CV"
	@ 55,10 Say (STR0063)      	 	Size  35,10 //"Motivo"
	@ 10,40 Get cCodigo Picture PesqPict("SB1","B1_COD") F3 "SB1" Valid T_ValidSB1(cCodigo)
	@ 25,40 Get cQtde   Picture "@E 99" 	 	Size  20,10 VALID T_OtcValQt(cQtde)
	
	If FWSizeFilial() <= 2  //nao usa gestao de empresa
		@ 40,40 Get cCV     Picture "@E 999999-99"	Size  70,10 VALID T_OtcValOS(cCV)
	Else
	    cPicGes := "@! 999999-" + Replica("X",FWSizeFilial())                                                                             
		@ 40,40 Get cCV     Picture cPicGes	Size  70,10 VALID T_OtcValOS(cCV)
	EndIf
	
	@ 55,40 ComboBox cMotivo Items aErro 	 	Size 100,20
	@ 70,40 Bmpbutton Type 01 Action (_lExec := .T.,Close(dTipo))
	@ 70,87 Bmpbutton Type 02 Action Close(dTipo)
	Activate Dialog dTipo Centered
	
	If _lExec
		// Valida a quantidade
		If  Alltrim(cQtde) == ""
			MsgBox(STR0064) //'Quantidade invalida!'
			
			// Valida a quantidade
		ElseIf Alltrim(cCV) == ""
			MsgBox(STR0065) //'CV invalido!'
			
			//Grava movimentacao de saida de estoque por erro
		Else
		    DbselectArea("SB1")
		    DbSetorder(1)
		    If DbSeek(xFilial("SB1") + cCodigo)
				RecLock("LF5",.T.)
				LF5->LF5_FILIAL := Substr(cCV,AT("-", cCV)+1 ,FWSizeFilial())     //T_GetDepPad(SM0->M0_CODFIL)
				LF5->LF5_TM     := Substr(cMotivo,1,3)  
				LF5->LF5_COD    := cCodigo
				LF5->LF5_UM     := SB1->B1_UM
				LF5->LF5_QUANT  := Val(cQtde)
				LF5->LF5_CF     := "RE4"
				LF5->LF5_LOCAL  := SB1->B1_LOCPAD
				LF5->LF5_DOC    := ""
				LF5->LF5_CV     := cCV
				LF5->LF5_EMISSA := Date()
				LF5->LF5_GRUPO  := SB1->B1_GRUPO
				LF5->LF5_LOTECT := ""
				LF5->LF5_NUMSEQ := ""
				LF5->LF5_REF    := SB1->B1_REFER
				LF5->LF5_TIPO   := SB1->B1_TIPO
				LF5->LF5_LOG    := DTOC(Date()) + " " + TIME() + cUserName
				LF5->LF5_NUMSER := Substr(cMotivo,7,Len(cMotivo)-6)         
				LF5->LF5_LOCALI := DTOS(Date())+" "+Substr(TIME(),1,5)
				LF5->LF5_CHAVE  := ""
				LF5->LF5_MSFIL  := ALLTRIM(SM0->M0_CODFIL)
				LF5->LF5_MOT    := "S"
				MsUnlock()
			EndIf	
			// Gera movimento interno com dados do controle de lentes
			T_CloneSd3("S")
			// Atualiza a quantidade atual do produto (saldo de estoque)
			T_MovQtdSb2(xFilial("SB2"),LF5->LF5_COD,LF5->LF5_QUANT,"S")			
			DbCommitAll()
		EndIf
	EndIf 
EndIf

If FindFunction("U_OTCA02GRV")
   U_OTCA02GRV(_nOpc)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º MovQtdSb2  º Autor º Vendas CRM        º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Atualizacao do saldo de Estoque na Baixa/Cancelamento	 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function MovQtdSb2( _cFil, _cCod, _nQtd, _cTip )
Local _lApaga  := .F.
Local _cFilial := ""
Local _cFilBkp := cFilAnt
Local _aAreaM0 := SM0->( GetArea() )
Local nDiasRes := 0

If FWModeAccess("SB2",3) == "E"            
	_cFilial := T_GetDepPad(SM0->M0_CODFIL)
Else
	_cFilial := xFilial("SB2")          
EndIf

BEGIN TRANSACTION
If !SB2->(DbSeek(_cFilial + _cCod + LF5->LF5_LOCAL))
	RecLock("SB2",.T.)
	SB2->B2_FILIAL := _cFilial
	SB2->B2_COD    := LF5->LF5_COD
	SB2->B2_LOCAL  := LF5->LF5_LOCAL
Else
	RecLock("SB2",.F.)
EndIf

If _cTip == "E"
	SB2->B2_QATU  := SB2->B2_QATU + _nQtd
	SB2->B2_VATU1 := SB2->B2_VATU1 + (_nQtd * SB2->B2_CM1)
ElseIf _cTip == "S"
	SB2->B2_QATU  := SB2->B2_QATU - _nQtd
	SB2->B2_VATU1 := SB2->B2_VATU1 - (_nQtd * SB2->B2_CM1)
EndIf
// Controle de Reserva - Especifico
SL2->(DbSetOrder(1))
If SL2->(DbSeek(LF5->LF5_MSFIL+LF5->LF5_NUMITE))  // xFilial("SL2")
	If !Empty(SL2->L2_RESERVA)
		If _cTip == "S"
			SB2->B2_RESERVA := SB2->B2_RESERVA - _nQtd
		Elseif _cTip == "E"
			SB2->B2_RESERVA := SB2->B2_RESERVA + _nQtd
		EndIf
		SC0->(DbSetOrder(1))

		If FWModeAccess("SC0",3) == "E"
			_cFilial := T_GetDepPad(SM0->M0_CODFIL)
		Else
			_cFilial := xFilial("SC0")
		EndIf
		
		If _cTip == "S"
			If SC0->(DbSeek(_cFilial+SL2->L2_RESERVA))
				If SC0->C0_QUANT > _nQtd
					RecLock("SC0",.F.)
					SC0->C0_QUANT := SC0->C0_QUANT - _nQtd
					SC0->(MsUnlock())
				Else
					_lApaga := .T.
					RecLock("SC0",.F.,.T.)
					SC0->(dbdelete())
					SC0->(MsUnlock())
				EndIf
			EndIf
		ElseIf _cTip == "E"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Para que a reserva busque a sequencia da filial do deposito,   ³
			//³forco a troca da filial (para o caso da reserva ser exclusiva).³
			//³e restauro sua originalidade logo abaixo.                      ³
			//³O motivo da troca da filial e o conflito de sequencia numerica ³
			//³entre o numero da reserva para diversas filiais na filial do   ³
			//³deposito.                                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If FWModeAccess("SC0",3) = "E"
				_cFilial := T_GetDepPad( cFilAnt )
			Else
				_cFilial := xFilial("SC0")
			EndIf
			
			If !Empty( _cFilial )
				SM0->( DbSetOrder(1) )
				SM0->( DbSeek( cEmpAnt + _cFilial ) )
				
				cFilAnt := _cFilial
			EndIf
			
			nDiasRes := 1
			SLJ->(DbSetOrder(3))
			If SLJ->(DbSeek(xFilial("SLJ")+cEmpAnt + _cFilial))
				nDiasRes := SLJ->LJ_DIASRES
			EndIf
			
			DbSelectArea("SC0")
			DbSetOrder(1)
			If DbSeek(_cFilial+SL2->L2_RESERVA)
				RecLock("SC0",.F.)
			Else
				RecLock("SC0",.T.)
				SC0->C0_NUM    	:= GetSx8Num("SC0","C0_NUM")
				ConfirmSX8()
			EndIf
			SC0->C0_FILIAL	:= xFilial("SC0")
			SC0->C0_TIPO   	:= "CL"
			SC0->C0_SOLICIT	:= Subst(cUsuario,7,15)
			SC0->C0_FILRES 	:= xFilial("SC0")
			SC0->C0_QUANT	:= LF5->LF5_QUANT
			SC0->C0_VALIDA 	:= dDataBase + nDiasRes
			SC0->C0_EMISSAO	:= dDataBase
			SC0->C0_QTDORIG	:= LF5->LF5_QUANT
			SC0->C0_QTDPED	:= LF5->LF5_QUANT
			SC0->C0_DOCRES 	:= SubStr(LF5->LF5_NUMITEM,1,TamSX3("L1_NUM")[1])
			SC0->C0_PRODUTO	:= LF5->LF5_COD
			SC0->C0_LOCAL  	:= LF5->LF5_LOCAL
			SC0->C0_NUMLOTE	:= LF5->LF5_COD
			SC0->C0_LOTECTL	:= LF5->LF5_LOTECT
			SC0->C0_LOCALIZ	:= LF5->LF5_LOCALI
			SC0->C0_NUMSERI	:= LF5->LF5_NUMSER
			
			MsUnlock()
			FkCommit()
			
			DbSelectArea("SL2")
			DbSetOrder(1)
			If DbSeek( LF5->LF5_MSFIL + LF5->LF5_NUMITEM )
				RecLock("SL2",.F.)
				SL2->L2_RESERVA := SC0->C0_NUM
				MsUnlock()
			EndIf						
			
			cFilAnt := _cFilBkp
			RestArea(_aAreaM0)
		EndIf
	EndIf
EndIf

END TRANSACTION
SB2->(MsUnlock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º VerRec     º Autor º Vendas CRM        º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Exibir a receita medica com a dioptria do cliente        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function VerRec( _cFilRec ) 

Local cMemoLF4:=""
Local nLoop   := 0

DbSelectArea("LF4")
DbSetOrder(1) 				//LF4_FILIAL + LF4_RECEIT
If !LF4->(DbSeek(xFilial("LF4") + Substr(_cFilRec,1,6)))
	MsgBox(STR0047,STR0048) //'Receita nao encontrada !'###'Erro"
Else
	Define Msdialog oDlg Title (STR0049 + LF4->LF4_RECEIT) From 5,0 To 35,45 Of oMainWnd //"Receita "
	@ 10, 10  Say  (STR0050) //"LONGE"
	@ 10, 35  Say  (STR0051) //"Direito"
	@ 10, 75  Say  (STR0052)
	@ 10,100  Say  Str(LF4->LF4_LODESF,6,2) //'Esférico: '
	@ 10,120  Say  (STR0053)
	@ 10,145  Say  Str(LF4->LF4_LODCIL,6,2) //'Cilíndrico: '
	@ 20, 75  Say  (STR0066)
	@ 20,100  Say  Str(LF4->LF4_LODEIX,6) //'Eix: '
	@ 20,120  Say  (STR0067)
	@ 20,145  Say  Str(LF4->LF4_LODDNP,6) //'DNP: '
	@ 30, 75  Say  (STR0068)
	@ 30,100  Say  Str(LF4->LF4_LODALT,6) //'Alt: '
	@ 30,120  Say  (STR0069)
	@ 30,145  Say  Str(LF4->LF4_LODPEL,6) //'Pel: '
	
	@ 40, 35  Say  (STR0054) //"Esquerdo"
	@ 40, 75  Say  (STR0052)
	@ 40,100  Say  Str(LF4->LF4_LOEESF,6,2) //'Esf: '
	@ 40,120  Say  (STR0053)
	@ 40,145  Say  Str(LF4->LF4_LOECIL,6,2) //'Cil: '
	@ 50, 75  Say  (STR0066)
	@ 50,100  Say  Str(LF4->LF4_LOEEIX,6) //'Eix: '
	@ 50,120  Say  (STR0067)
	@ 50,145  Say  Str(LF4->LF4_LOEDNP,6) //'DNP: '
	@ 60, 75  Say  (STR0068)
	@ 60,100  Say  Str(LF4->LF4_LOEALT,6) //'Alt: '
	@ 60,120  Say  (STR0069)
	@ 60,145  Say  Str(LF4->LF4_LOEPEL,6) //'Pel: '
	
	@ 70, 10  Say  (Replicate("-",80))
	
	@ 80, 10  Say  (STR0055) //"PERTO"
	@ 80, 35  Say  (STR0051) //"Direito"
	@ 80, 75  Say  (STR0052)
	@ 80,100  Say  Str(LF4->LF4_PODESF,6,2) //'Esf: '
	@ 80,120  Say  (STR0053)
	@ 80,145  Say  Str(LF4->LF4_PODCIL,6,2) //'Cil: '
	@ 90, 75  Say  (STR0066)
	@ 90,100  Say  Str(LF4->LF4_PODEIX,6) //'Eix: '
	@ 90,120  Say  (STR0067)
	@ 90,145  Say  Str(LF4->LF4_PODDNP,6) //'DNP: '
	@ 100,75  Say  (STR0068)
	@ 100,100 Say  Str(LF4->LF4_PODALT,6) //'Alt: '
	@ 100,120 Say  (STR0069)
	@ 100,145 Say  Str(LF4->LF4_PODPEL,6) //'Pel: '

	
	@ 110, 35  Say  (STR0054) //"Esquerdo"
	@ 110, 75  Say  (STR0052)
	@ 110,100  Say  Str(LF4->LF4_POEESF,6,2) //'Esf: '
	@ 110,120  Say  (STR0053)
	@ 110,145  Say  Str(LF4->LF4_POECIL,6,2) //'Cil: '
	@ 120, 75  Say  (STR0066)
	@ 120,100  Say  Str(LF4->LF4_POEEIX,6) //'Eix: '
	@ 120,120  Say  (STR0067)
	@ 120,145  Say  Str(LF4->LF4_POEDNP,6) //'DNP: '
	@ 130, 75  Say  (STR0068)
	@ 130,100  Say  Str(LF4->LF4_POEALT,6) //'Alt: '
	@ 130,120  Say  (STR0069)
	@ 130,145  Say  Str(LF4->LF4_POEPEL,6) //'Pel: '
	
	@ 140,10  Say  (Replicate("-",80))

	@ 150, 10  Say  (STR0056+Str(LF4->LF4_ADICAO,6,2)) //"ADICAO"
	@ 150, 75  Say  (STR0071)
    If LF4->LF4_SERVCO == "N"
		@ 150,120  Say "Não" // Servico de Coloracao
	Else                                                                           
		@ 150,120  Say "Sim"// Servico de Coloracao	
	EndIf

	@ 160,10  Say  (Replicate("-",80))

	@ 170, 10  Say (STR0070)        
	
	// Impressao do campo MEMO
	cMemoLF4     := MSMM(LF4->LF4_CODOBS)
	nMCountLF4   := MlCount(cMemoLF4,50)
	
	If !Empty(nMCountLF4)
		@ 180, 10  Say  (Memoline(cMemoLF4,50,1))
	EndIf
	LI:=180 	

	For nLoop:= 2 to nMCountLF4                           
	
		LI:= LI + 5
		@ LI, 10  Say  (Memoline(cMemoLF4,50,nLoop))
	
	Next nLoop
	LI:= LI + 5
	
	@ LI,145  Bmpbutton Type 01 Action Close(oDlg)
	Activate Msdialog oDlg Centered
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÆÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º TOTCCA02   º Autor º Vendas CRM        º Data º 07/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Funcao :OtcValQt                                 		 º±±
±±º           º Funcao :Validar a Quantidade do item da O.S.       		 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function OtcValQt(cQtde)
Local lValQt := .F.

If Val(cQtde) == 1 
	lValQt := .T.   
Else
    MsgAlert(STR0083)   //"Quantidade Tem que ser igual a 1"
EndIf

Return(lValQt)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º LegVenda   º Autor º Vendas CRM        º Data º 07/2008  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Funcao :OtcValOS                                 		 º±±
±±º           º Funcao :Validar a O.S. para a loja                 		 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function OtcValOS(cOSLJ) 
Local lValOS  := .F.    //Retorna o VAlor do VALID
Local cOS     := Substr(cOSLJ,1,AT("-", cOSLJ) -1 ) // OS Separada da loja
Local cLoja   := Substr(cOSLJ,AT("-", cOSLJ)+1 ,FWSizeFilial()) // Loja Separada da OS    

DbSelectArea("LF5")
DbSetOrder(8)
If DbSeek(cLoja + cOS)
	lValOS  := .T.   
Else
	MsgBox(STR0084) // "Numero de O.S. Não Existe nessa Loja"
EndIf    
Return(lValOS) 

//-----
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º LegVenda   º Autor º Vendas CRM        º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Exibicao de legenda de cores                      		 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function LegVenda(aLegenda)
BrwLegenda(cCadastro,STR0020,aLegenda) //"Legenda"
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º CloneSd3   º Autor º Vendas CRM        º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Gera movimento interno com dados da baixa de lentes      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CloneSd3(_cTip)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for baixa da lente gera um movimento interno de saida,           ³
//³caso contrario, gera um movimento interno de entrada, considerando o³
//³tipo de movimento predefinido no parametro MV_ESTLEN                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SD3",.T.)
SD3->D3_FILIAL  := xFilial("SD3")
If _cTip == "S"
	SD3->D3_TM := LF5->LF5_TM
Else
	SD3->D3_TM := SuperGetmv("MV_ESTLEN")
EndIf

SD3->D3_COD     := LF5->LF5_COD
SD3->D3_UM      := LF5->LF5_UM
SD3->D3_QUANT   := LF5->LF5_QUANT
SD3->D3_CF      := LF5->LF5_CF
SD3->D3_LOCAL   := LF5->LF5_LOCAL

If  FWSizeFilial() > 2 //Se for gestão de empresa grava sem a filial     
	SD3->D3_DOC     := SUBSTR(LF5->LF5_CV,1,At("-",LF5->LF5_CV)-1)  
	SD3->D3_CV      := SUBSTR(LF5->LF5_CV,1,At("-",LF5->LF5_CV)-1)    
Else
	SD3->D3_DOC		:= LF5->LF5_CV
	SD3->D3_CV	 	:= LF5->LF5_CV 
EndIf

SD3->D3_EMISSAO := LF5->LF5_EMISSA
SD3->D3_GRUPO   := LF5->LF5_GRUPO
SD3->D3_LOTECTL := LF5->LF5_LOTECT
SD3->D3_NUMSEQ  := LF5->LF5_NUMSEQ
SD3->D3_REF     := LF5->LF5_REF
SD3->D3_TIPO    := LF5->LF5_TIPO
SD3->D3_LOG     := LF5->LF5_LOG
SD3->D3_LAB     := LF5->LF5_LAB
SD3->D3_NUMSERI := LF5->LF5_NUMSER
SD3->D3_LOCALIZ := LF5->LF5_LOCALI
SD3->D3_CHAVE   := LF5->LF5_CHAVE
SD3->D3_MSFIL   := LF5->LF5_MSFIL
SD3->D3_CODORI  := LF5->LF5_CODORI
SD3->D3_REFORI  := LF5->LF5_REFORI
SD3->D3_MOT     := LF5->LF5_MOT
MsUnLock()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º Verprod    º Autor º Vendas CRM        º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Seleciona-se o produto para verificar estoque            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function ValidSB1(cCodigo)
Local _lValid := .F.
DbSelectArea("SB1")
DbSetOrder(1)
If !DbSeek(xFilial("SB1")+cCodigo)
	MsgBox(STR0041) //'Produto nao encontrado!'
ElseIf	!SB1->B1_TIPO $ SuperGetmv("MV_TROCAPR")
	MsgBox(STR0042) //"Escolha Lente ou Bloco!"
Else
	_lValid := .T.
EndIf

Return _lValid
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OtcReservaºAutor  ³Vendas CRM          º Data ³  04/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera reserva na rotina de Troca Lent/Bloco                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8 - Tempalte Opticas                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada   ³ Funcao ConfSaiD(2)                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function OtcReserva( )
Local cFilDep  := "" 
Local cFilBkp  := cFilAnt
Local aAreaM0  := SM0->( GetArea() )
Local aArea    := GetArea()
Local nDiasres := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se deve pegar o conteudo da Acols NLOTE ou PRODUTO.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SB1->( DbSetOrder(1))
SB1->( DBSeek(xFilial("SB1") + LF5->LF5_COD ))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciono no arquivo de Ident. de Lojas para retirar o dias de validade da reserva³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SLJ->( DbSetOrder(3) )
If SLJ->( DbSeek( xFilial("SLJ") + cEmpAnt + ALLTRIM(cFilAnt)))
	nDiasRes := SLJ->LJ_DIASRES
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para que a reserva busque a sequencia da filial do deposito,   ³
//³forco a troca da filial (para o caso da reserva ser exclusiva).³
//³e restauro sua originalidade logo abaixo.                      ³
//³O motivo da troca da filial e o conflito de sequencia numerica ³
//³entre o numero da reserva para diversas filiais na filial do   ³
//³deposito.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If FWModeAccess("SC0",3) = "E"
	cFilDep := T_GetDepPad( cFilAnt )
Else
	cFilDep := xFilial("SC0") 
EndIf

If !Empty( cFilDep )
	SM0->( DbSetOrder(1) )
	SM0->( DbSeek( cFilDep ))
	
	cFilAnt := cFilDep
EndIf

DbSelectArea("SC0")
DbSetOrder(1)
BEGIN TRANSACTION
RecLock("SC0",.T.)
SC0->C0_FILIAL	:= xFilial("SC0")
SC0->C0_NUM     := GetSx8Num("SC0","C0_NUM")
SC0->C0_TIPO    := "CL"
SC0->C0_SOLICIT := Subst(cUsuario,7,15)
SC0->C0_FILRES  := xFilial("SC0")
SC0->C0_QUANT	:= LF5->LF5_QUANT
SC0->C0_VALIDA  := dDataBase + nDiasres
SC0->C0_EMISSAO := dDataBase
SC0->C0_QTDORIG := LF5->LF5_QUANT
SC0->C0_QTDPED  := LF5->LF5_QUANT
SC0->C0_DOCRES  := SL1->L1_NUM
SC0->C0_PRODUTO := LF5->LF5_COD
SC0->C0_LOCAL   := LF5->LF5_LOCAL
SC0->C0_NUMLOTE := LF5->LF5_COD
SC0->C0_LOTECTL := LF5->LF5_LOTECT
SC0->C0_LOCALIZ := LF5->LF5_LOCALI
SC0->C0_NUMSERI := LF5->LF5_NUMSER
MsUnlock()
ConfirmSX8()
SC0->(FkCommit())
                   
DbSelectArea("SL2")
RecLock("SL2",.F.)
SL2->L2_RESERVA := SC0->C0_NUM
MsUnlock()

If FWModeAccess("SC0",3) = "E"
	cFilDep := T_GetDepPad(cFilAnt)
Else
	cFilDep := xFilial("SC0")
EndIf

DbSelectArea("SB2")
SB2->(DbSetOrder(1))
If SB2->(DbSeek( cFilDep + LF5->LF5_COD + LF5->LF5_LOCAL ))
	RecLock("SB2",.F.)
	SB2->B2_RESERVA += LF5->LF5_QUANT
	SB2->(MsUnlock())
Else
	SB2->(RecLock("SB2",.T.))
	SB2->B2_FILIAL  := cFilDep
	SB2->B2_COD     := LF5->LF5_COD
	SB2->B2_LOCAL   := LF5->LF5_LOCAL
	SB2->B2_RESERVA += LF5->LF5_QUANT
	MsUnlock()
EndIf
END TRANSACTION
                   
cFilAnt := cFilBkp
RestArea( aAreaM0 )
RestArea( aArea )
Return Nil
