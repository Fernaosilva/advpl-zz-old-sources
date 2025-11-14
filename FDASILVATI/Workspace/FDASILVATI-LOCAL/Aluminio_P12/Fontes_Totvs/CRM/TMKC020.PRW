#INCLUDE "TMKC020.CH" 
#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC020      ºAutor  ³Armando M. Tessaroliº Data ³  28/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta uma consulta com todos os titulos negociados em atendi- º±±
±±º          ³mentos do telecobranca do call center. Para cada titulo nego- º±±
±±º          ³ciado, exibe os atendimentos que foram realizados.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FINC010                                                       º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                           º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±³Andrea F. ³06/04/04³811   ³- Compatibilizacao do layout da DIALOG com as º±±
±±³          ³        ³      ³outras opcoes de consulta da rotina.          º±±
±±³Hanna C.  ³14/02/07³811   ³- BOPS 119268 - Inclusao do ponto de entrada  º±±
±±³          ³        ³      ³TKC20Hist, que sera acionado ao clicar no bo- º±±
±±³          ³        ³      ³tao historico de cobranca, substituindo a telaº±±
±±³          ³        ³      ³consulta posição do cliente 					º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMKC020()

Local aSize     := MsAdvSize( .F. )					// Array para dimensionar a tela de posicao do cliente
Local lTKC20Hist:= ExistBlock( "TKC20Hist" ) 		// VAlida se existe o ponto de entrada criado

If FunName() $ "TMKC020/TMKA380"
	If FunName() == "TMKC020" .OR. ( FunName() == "TMKA380" .AND. IsInCallStack('TK271SITUAC') ) .OR.;
	 ( FunName() == "TMKA380" .AND. Type("MV_PAR03") <> "C" .AND. type("MV_PAR04") <> "C")
		If .NOT. Pergunte("TMKC20", .T.)
			Return(.F.)
		Endif
	EndIf
	DbSelectArea("SA1")
	DbSetOrder(1)
	If !DbSeek(xFilial("SA1") + MV_PAR03 + MV_PAR04)
		Help(" ", 1, "TMKCSEMCLI")
		Return(.F.)
	Endif
Else
	Pergunte("FIC010", .F.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PE para possivel personalizacao do historico de cobranca caso³
//³contrario apresenta a tela de consulta posicao do cliente    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTKC20Hist
	DEFINE MSDIALOG oDlg FROM aSize[7],0 TO aSize[6],aSize[5] TITLE STR0001 OF oMainWnd PIXEL //"Consulta negociações do Telecobranças"
	MsgRun(STR0002,"",{|| CursorWait(), TKC020Tela(oDlg) ,CursorArrow()}) //'Gerando Visualização, Aguarde...'
	ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg, {|| oDlg:End()}, {|| oDlg:End()}))
Else
	ExecBlock( "TKC20Hist", .F., .F. )
Endif
Return(.F.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKC020Tela  ºAutor  ³Armando M. Tessaroliº Data ³  28/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria todos os objetos da dialog da funcao principal           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FINC010                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TKC020Tela(oDlg)

Local aArea		:= GetArea()			//Seleciona a area para ser restaurada ao final
Local nHeight	:= oDlg:nHeight / 2		//Define tamanho da tela
Local nWidth	:= oDlg:nWidth / 2		//Define tamanho da tela
Local oLB01				   				//Listbox do Cabecalho 			- contem todos os titulos da empresa - ACG
Local aCabeca	:= {}					//Array com os registros do ACG - representa os titulos cobrados
Local oLB02				   				//Listbox dos Itens da consulta - contem todas os atendimentos de um titulo - ACF
Local aItens	:= {}					//Array com os registros do ACF - representa os atendimentos(cobranca) de cada titulo
Local oObs								//Objeto para as observacoes
Local cObs								//Observacao digitada



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o cabecalho desta consulta, neste caso os itens do telecobranca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCabeca := TK020ListBox("ACG")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Listbox do Cabecalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ (nHeight*.08),(nWidth*.02) ListBox oLB01 Fields;
		Header	STR0005,; //"Prefixo"
				STR0006,; //"Titulo"
				STR0007,; //"Parcela"
				STR0008,; //"Tipo"
				STR0009,; //"Natureza"
			 	STR0010,; //"Vencimento"
				STR0011,; //"Venc.Real"
				STR0012,; //"Valor"
				STR0013,; //"Acrescimo"
				STR0014,; //"Desconto"
				STR0015,; //"Status"
				STR0016,; //"Responsável"
				STR0017,; //"Nome"
				STR0032; //"Histórico"
		Size (nWidth*.95),(nHeight*.45) NoScroll Of oDlg Pixel

oLB01:SetArray(aCabeca)
oLB01:bLine:={||{	aCabeca[oLB01:nAt,1],;
					aCabeca[oLB01:nAt,2],;
					aCabeca[oLB01:nAt,3],;
					aCabeca[oLB01:nAt,4],;
					aCabeca[oLB01:nAt,5],;
					aCabeca[oLB01:nAt,6],;
					aCabeca[oLB01:nAt,7],;
					aCabeca[oLB01:nAt,8],;
					aCabeca[oLB01:nAt,9],;
					aCabeca[oLB01:nAt,10],;
					aCabeca[oLB01:nAt,11],;
					aCabeca[oLB01:nAt,12],;
					aCabeca[oLB01:nAt,13],;
					aCabeca[oLB01:nAt,14];
					}}
oLB01:nAt := 1

oLB01:bChange := {||	aItens := TK020ListBox("ACF", aCabeca[oLB01:nAt][len(aCabeca[1])]),;
						oLB02:SetArray(aItens),;
						oLB02:bLine:={||{	aItens[oLB02:nAt,1],;
											aItens[oLB02:nAt,2],;
											aItens[oLB02:nAt,3],;
											aItens[oLB02:nAt,4],;
											aItens[oLB02:nAt,5],;
											aItens[oLB02:nAt,6],;
											aItens[oLB02:nAt,7],;
											aItens[oLB02:nAt,8],;
											aItens[oLB02:nAt,9],;
											aItens[oLB02:nAt,10],;					
											aItens[oLB02:nAt,11]}},;											
						oLB02:nAt := 1,;
						oLB02:Refresh(),;
						ACF->( DbSetOrder(1) ),;
						ACF->( DbSeek(xFilial("ACF") + Eval(oLB02:bLine)[1]) ),;
						cObs := MSMM(ACF->ACF_CODOBS,80),;
						oObs:Refresh();
					}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta um browser tipo MSGetDados Read Only dos itens³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ (nHeight*.55),(nWidth*.02) ListBox oLB02 Fields;
  			Header	STR0018,;	//"Atendimento"
					STR0019,;	//"Data"
					STR0020,;	//"Retorno"
					STR0021,;	//"Hora"
					STR0022,;	//"Ligação"
					STR0023,;	//"Operador"
					STR0017,;	//"Nome"
					STR0024,;	//"Ocorrencia"
					STR0025,;	//"Descrição"
					STR0033,;	//"Ultimo Operador"
					STR0017;	//"Nome"					
			Size (nWidth*.7),(nHeight*.35) NoScroll Of oDlg Pixel

oLB02:SetArray(aItens)
oLB02:bLine:={||{	aItens[oLB02:nAt,1],;
					aItens[oLB02:nAt,2],;
					aItens[oLB02:nAt,3],;
					aItens[oLB02:nAt,4],;
					aItens[oLB02:nAt,5],;
					aItens[oLB02:nAt,6],;
					aItens[oLB02:nAt,7],;
					aItens[oLB02:nAt,8],;
					aItens[oLB02:nAt,9],;
					aItens[oLB02:nAt,10],;					
					aItens[oLB02:nAt,11];					
					}}
oLB02:nAt := 1

oLB02:bChange := {||	ACF->( DbSetOrder(1) ),;                                             
						ACF->( DbSeek(xFilial("ACF") + Eval(oLB02:bLine)[1]) ),;
						cObs := MSMM(ACF->ACF_CODOBS,80),;
						oObs:Refresh();
						}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria um campo memo na tela para mostrar o historico das negociacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TSay():New((nHeight*.55),nWidth*.75,{|| STR0026 },oDlg,,,,,,.T.,CLR_HBLUE,CLR_WHITE) //"Observações"

@ (nHeight*.6),nWidth*.75 GET oObs VAR cObs MEMO SIZE (nWidth*.22),(nHeight*.30) WHEN .T. OF oDlg PIXEL READONLY

RestArea(aArea)

Return(.F.)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TK020ListBox     ³Autor  ³Armando M. Tessaroli³ Data ³ 29/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os valores que serao impressos pelo painel             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³cExp1: Alias para realizar a                                    ³±±
±±³          ³aExp2: Array com os codigos dos atendimentos realizados         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CALL CENTER						                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo K ³20/08/01³609   ³- Revisao do fonte                              ³±±
±±³Andrea F. ³13/05/04³710   ³- Exibicao de todos os titulos NEGOCIADOS na    ³±±
±±³          ³        ³      ³Telecobranca no cabecalho e os atendimentos     ³±±
±±³          ³        ³      ³correspondentes nos itens.                      ³±±
±±³Andrea F. ³17/05/04³710   ³- BOPS 71528 Exibicao do campo ACG_HIST         ³±±
±±³          ³        ³      ³(Historico) do titulo.                          ³±±
±±³Norbert W.³02/04/07³912   ³Bops 121340 - Correcao do indice de pesquisa da ³±±
±±³          ³        ³      ³descricao da ocorrencia na tabela SU9.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TK020ListBox(cAlias, aFiltro)

Local aArea			:= GetArea()			//Seleciona a area para ser restaurada ao final
Local aDados		:= {}					//Array com os dados do ACF
Local nPosTitulo	:= 0
Local aStatus		:= Tkc020Box("ACG_STATUS")
Local aOpera		:= Tkc020Box("ACF_OPERA")

#IFDEF TOP
	Local cQuery	:= ""
#ENDIF

Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Leitura do cabecalho telecobrança³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cAlias == "ACF"
		#IFDEF TOP
			If TcSrvType() <> "AS/400"
				cQuery :=	"SELECT * " +;
							" FROM " + RetSqlName("ACF") +;
							" WHERE ACF_FILIAL = '" + xFilial("ACF") + "' AND " +;
							" ACF_CLIENT = '" + SA1->A1_COD + "' AND " +;
							" ACF_LOJA = '" + SA1->A1_LOJA + "' AND " +;
							" ACF_DATA >= '" + DtoS(MV_PAR01) + "' AND " +;
							" ACF_DATA <= '" + DtoS(MV_PAR02) + "' AND " +;
							" D_E_L_E_T_ <> '*' " +;
							" ORDER BY ACF_FILIAL,ACF_CODIGO"
				
				cQuery := ChangeQuery(cQuery)
				DbSelectArea("ACF")
				DbCloseArea()
				DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'ACF', .F., .T.)
				
				TCSetField('ACF', 'ACF_DATA', 'D')
				TCSetField('ACF', 'ACF_PENDEN', 'D')
			Else
		#ENDIF
				DbSelectArea("ACF")
				DbSetOrder(2)
				DbSeek(xFilial("ACF") + SA1->A1_COD + SA1->A1_LOJA)
		#IFDEF TOP
			Endif		
		#ENDIF	
		While	!Eof()								.AND.;
				ACF->ACF_FILIAL == xFilial(cAlias)	.AND.;
				ACF->ACF_CLIENT == SA1->A1_COD		.AND.;
				ACF->ACF_LOJA   == SA1->A1_LOJA
			
			If ACF->ACF_DATA < MV_PAR01 .OR. ACF->ACF_DATA > MV_PAR02
				DbSkip()
				Loop
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³o Array aFiltro que e passado como parametro possui os codigos ³
			//³dos atendimentos em que o titulo foi negociado.                ³
			//³Nos itens serao exibidos apenas os atendimentos em que o titulo³
			//³foi negociado.                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len(aFiltro) > 0
				nPosAtend := Ascan(aFiltro, {|x| x == ACF->ACF_CODIGO} )
				If nPosAtend > 0
					Aadd(aDados, {	ACF->ACF_CODIGO,;			// Codigo da Cobranca
									ACF->ACF_DATA,;				// Data
									DtoC(ACF->ACF_PENDEN),;		// Retorno
									ACF->ACF_HRPEND,;			// Hora Retorno
									aOpera[Val(ACF_OPERA)+1],;	// Operacao ATIVO / RECEPTIVO
									ACF->ACF_OPERAD,;			// Cod Operador
									Posicione("SU7",1,xFilial("SU7") + ACF->ACF_OPERAD,"SU7->U7_NOME"),;	// Nome Operador
									ACF->ACF_MOTIVO,;			// Cod Motivo
									Posicione("SU9",2,xFilial("SU9") + ACF->ACF_MOTIVO,"SU9->U9_DESC"),;	// Motivo       
									ACF->ACF_OPERAT,;			// Cod Ultimo Operador
									Posicione("SU7",1,xFilial("SU7") + ACF->ACF_OPERAT,"SU7->U7_NOME");	// Nome Operador									
									} )
				Endif
			Endif
			DbSelectArea(cAlias)
			DbSkip()
		End
		#IFDEF TOP
			If TcSrvType() <> "AS/400"
				DbSelectArea("ACF")
				DbCloseArea()
				ChKFile("ACF")
			Endif
		#ENDIF
		If len(aDados) == 0
			DbSelectArea("ACF")
			DbGoTo(0)
			AaDd(aDados, {	ACF->ACF_CODIGO,;			// Codigo da Cobranca
							ACF->ACF_DATA,;				// Data
							DtoC(ACF->ACF_PENDEN),;		// Retorno
							ACF->ACF_HRPEND,;			// Hora Retorno
							ACF->ACF_OPERA,;			// Operacao
							ACF->ACF_OPERAD,;			// Cod Operador
							ACF->ACF_OPERAD,;			// Nome Operador
							ACF->ACF_MOTIVO,;			// Cod Motivo
							ACF->ACF_MOTIVO,;			// Motivo
							ACF->ACF_OPERAT,;			// Ultimo Operador
							ACF->ACF_OPERAT;			// Nome Operador
							} )
		Endif
		Asort( aDados,,, { |x,y| DtoS(x[2])+x[1] > DtoS(y[2])+y[1] } )



	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Leitura dos itens do telecobrança - titulos a receber³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cAlias == "ACG"
		#IFDEF TOP
			If TcSrvType() <> "AS/400"
				cQuery :=	"SELECT * " +;
							" FROM " + RetSqlName("ACF") +;
							" WHERE ACF_FILIAL = '" + xFilial("ACF") + "' AND " +;
							" ACF_CLIENT = '" + SA1->A1_COD + "' AND " +;
							" ACF_LOJA = '" + SA1->A1_LOJA + "' AND " +;
							" ACF_DATA >= '" + DtoS(MV_PAR01) + "' AND " +;
							" ACF_DATA <= '" + DtoS(MV_PAR02) + "' AND " +;
							" D_E_L_E_T_ <> '*' " +;
							" ORDER BY ACF_FILIAL,ACF_CODIGO"
				
				cQuery := ChangeQuery(cQuery)
				DbSelectArea("ACF")
				DbCloseArea()
				DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'ACF', .F., .T.)
				
				TCSetField('ACF', 'ACF_DATA', 'D')
			Else
		#ENDIF
				DbSelectArea("ACF")
				DbSetOrder(2)
				DbSeek(xFilial("ACF") + SA1->A1_COD + SA1->A1_LOJA)		// Cliente + Loja
		#IFDEF TOP
			Endif		
		#ENDIF	
		While	!Eof()								.AND.;
				ACF->ACF_FILIAL == xFilial("ACF")	.AND.;
				ACF->ACF_CLIENT == SA1->A1_COD		.AND.;
				ACF->ACF_LOJA   == SA1->A1_LOJA

			If ACF->ACF_DATA < MV_PAR01 .OR. ACF->ACF_DATA > MV_PAR02
				DbSkip()
				Loop
			Endif
            
			#IFDEF TOP
				If TcSrvType() <> "AS/400"
					cQuery :=	"SELECT * " +;
								" FROM " + RetSqlName("ACG") +;
								" WHERE ACG_FILIAL = '" + xFilial("ACG") + "' AND " +;
								" ACG_CODIGO = '" + ACF->ACF_CODIGO + "' AND " +;
								" D_E_L_E_T_ <> '*' " +;
								" ORDER BY ACG_FILIAL,ACG_CODIGO"
					
					cQuery := ChangeQuery(cQuery)
					DbSelectArea("ACG")
					DbCloseArea()
					DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'ACG', .F., .T.)
					
					TCSetField('ACG', 'ACG_DTVENC', 'D')
					TCSetField('ACG', 'ACG_DTREAL', 'D')
					TCSetField('ACG', 'ACG_VALOR', 'N', 9, 2)
					TCSetField('ACG', 'ACG_ACRESC', 'N', 9, 2)
					TCSetField('ACG', 'ACG_DECRES', 'N', 9, 2)
				Else
			#ENDIF
					DbSelectArea("ACG")
					DbSetOrder(1)
					DbSeek(xFilial("ACG") + ACF->ACF_CODIGO)
			#IFDEF TOP
				Endif		
			#ENDIF	
			While	!Eof()								.AND.;
					ACG->ACG_FILIAL == xFilial("ACG")	.AND.;
					ACG->ACG_CODIGO == ACF->ACF_CODIGO
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se um titulo existir em atendimentos diferentes, guarda o codigo do atendimento   ³
				//³em que ele se repete. No array aDados grava o titulo apenas uma vez.  		     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPosTitulo := Ascan(aDados, {|x| x[1]+x[2]+x[3]+x[4] == ACG->ACG_PREFIX+ACG->ACG_TITULO+ACG->ACG_PARCEL+ACG->ACG_TIPO} )
				If nPosTitulo > 0
					AaDd(aDados[nPosTitulo][len(aDados[1])], ACF->ACF_CODIGO)
				Else
					AaDd(aDados, {	ACG->ACG_PREFIX,;			// Prefixo
									ACG->ACG_TITULO,;			// Numero do titulo
									ACG->ACG_PARCEL,;			// Parcela
									ACG->ACG_TIPO,;				// Tipo
									ACG->ACG_NATURE,;			// Natureza
									DtoC(ACG->ACG_DTVENC),;		// Vencimento
									DtoC(ACG->ACG_DTREAL),;		// Vencimento real
									Transform(ACG->ACG_VALOR, PesqPict("ACG", "ACG_VALOR")),;		// Valor
									Transform(ACG->ACG_ACRESC, PesqPict("ACG", "ACG_ACRESC")),;	// Acrescimo
									Transform(ACG->ACG_DECRES, PesqPict("ACG", "ACG_DECRES")),;	// Desconto
									aStatus[Val(ACG_STATUS)+1],;									// Status
									ACG->ACG_OPERAD,;												// Responsavel
									Posicione("SU7",1,xFilial("SU7") + ACG->ACG_OPERAD,"U7_NOME"),;	// Nome do operador
									ACG->ACG_HIST,;	// Nome do operador
									{ACF->ACF_CODIGO};		// Todos os codigos de cobranca deste titulo
									} )
			    Endif

				DbSelectArea("ACG")
				DbSkip()
            End
			#IFDEF TOP
				If TcSrvType() <> "AS/400"
					DbSelectArea("ACG")
					DbCloseArea()
					ChKFile("ACG")
				Endif
			#ENDIF
            
        	DbSelectArea("ACF")
        	DbSkip()
		End
		#IFDEF TOP
			If TcSrvType() <> "AS/400"
				DbSelectArea("ACF")
				DbCloseArea()
				ChKFile("ACF")
			Endif
		#ENDIF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso nao tenha dados inicializa o objeto com valores em branco.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If len(aDados) == 0
			AaDd(aDados, { "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" } )
		Else
			Asort( aDados,,, { |x,y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3] } )
		Endif

End Case

RestArea(aArea)
Return(aDados)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TK020Recno       ³Autor  ³Armando M. Tessaroli³ Data ³ 29/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que retorna o numero do record para o evento change     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CALL CENTER						                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TK020Recno(cAlias, cCodigo)

Local aArea := GetArea()
Local nRet	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no registro para carregar a Enchoice³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
DbSetOrder(1)
If DbSeek(xFilial(cAlias) + cCodigo)
	nRet := RecNo()
Else
	nRet := 0
Endif

RestArea(aArea)

Return(nRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TkSX3Box  ºAutor  ³Armando M. Tessaroliº Data ³  19/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³   Funcao que monta um array com todas as opcoes do combo   º±±
±±º          ³box a partir da leitura do dicionario de dados SX3.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cCampo - Nome do campo que sera pesquisado no SX3.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Call Center                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tkc020Box(cCampo)
Local aArea		:= GetArea()
Local aBox		:= {}
Local aItens	:= {}
Local nI		:= 0

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek(cCampo)
	#IFDEF SPANISH
		aAdd(aBox, &('{"' + StrTran(AllTrim(SX3->X3_CBOXSPA),';','","') + '"}') )
	#ELSE
		#IFDEF ENGLISH
			aAdd(aBox, &('{"' + StrTran(AllTrim(SX3->X3_CBOXENG),';','","') + '"}') )
		#ELSE
			aAdd(aBox, &('{"' + StrTran(AllTrim(SX3->X3_CBOX),';','","') + '"}') )
		#ENDIF
	#ENDIF
Endif

aAdd(aItens, "" )
For nI := 1 To Len(aBox[1])
	aAdd(aItens, aBox[1][nI] )
Next nI

RestArea(aArea)

Return(aItens)
