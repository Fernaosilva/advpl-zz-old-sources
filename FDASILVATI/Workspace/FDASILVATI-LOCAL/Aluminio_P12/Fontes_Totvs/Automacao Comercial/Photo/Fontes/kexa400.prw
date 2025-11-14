#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXA400.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA400   บAutor  ณMarcos Farineli     บ Data ณ  04/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para reutilizacao de envelopes e baixa de estoque    บฑฑ
ฑฑบ          ณdos produtos indicados                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracoes|Foram retirados da tela os campos valor e quantidade, onde  บฑฑ
ฑฑบ          |valor = preco tabela 1 e quantidade = 1.                    บฑฑ
ฑฑบ          |Reutilizar: Reutiliza o envelope gera historio, mas NAO bai-บฑฑ
ฑฑบ          |xa estoques;                                                บฑฑ
ฑฑบMarcio    |Producao: Reutiliza o envelope, baixa estoques, gera histo- บฑฑ
ฑฑบ25/09/00  |co, mas nao baixa o envelope;                               บฑฑ
ฑฑบ          |Baixar: Altera o status para Entregue, e gera historico.    บฑฑ
ฑฑบ          |(somente para envelopes em producao)                        บฑฑ
ฑฑบM Farineli|Inclusao  de funcao para montagem de browse na pesquisa de  บฑฑ
ฑฑบ05/10/00  |envelopes duplicados, seguindo o padrao utilizado nas roti_ บฑฑ
ฑฑบ          |nas de precificacao e manutencao de enveloes para terceiros บฑฑ
ฑฑบM Farineli|Inclusao de validacao de nivel de usuario conforme solicita-บฑฑ
ฑฑบ17/10/00  |cao da KODAK, a rotina valida niveis iguais ou superiores a บฑฑ
ฑฑบ          |8, e alerta usuarios com nivel inferior.                    บฑฑ
ฑฑบ Ronaldo  |Foi incluida a gravacao no campo PA2_NOTA := "REUTIL"  para บฑฑ
ฑฑบ 04/04/01 |indicar que o item do envelope foi reutilizado, para emissaoบฑฑ
ฑฑบ          |nos relatorios de consumo e diario de producao.             บฑฑ
ฑฑบAlteracao ณ Ronaldo - 02/05/02 - Inclusao da verificacao do digito ve- บฑฑ
ฑฑบ          ณ rificador no numero envelope (A1_KUSADV) e tambem da veri- บฑฑ
ฑฑบ          ณ ficacao se o envelope foi gerado no PC3 (A1_ENVGER).       บฑฑ
ฑฑบMachima   ณ Validar o tipo de operacao com o status do envelope        บฑฑ
ฑฑบ          ณ (FNC 003024/2005) - 12/09/05                               บฑฑ
ฑฑบDanilo    ณ Criada as variแveis nVrlSinal (Sinal do Envelope) e        บฑฑ
ฑฑบ			 ณ	nTotEnv (total de servicos) para verificacao quando 	  บฑฑ
ฑฑบ			 ณ	PA1_FLGSTA = "P", possibilitando a Baixa por Cortersia    บฑฑ
ฑฑบ          ณ (BOPS 88815 / 2005) - 22/11/05                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿     
*/
Function KEXA400(cTipo)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeclaracao de Variaveisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aArea := GetArea()
Local nMoedaPict  := 1

Private cEnvelo,cProduto,nQuant,nValor,cCli,cLoja,cNome,cTel,cTipoi := cTipo
Private lNovo,oSCli,oGEnvelo,oSNome,oSTel,oSLoja,lInclui
Private cCodMaq   := Space(6)

lNovo    := .T.
lInclui  := .T.
cEnvelo  := Criavar("PA1_ENVELO")
cProduto := CriaVar("B1_COD")
nQuant   := 1
nValor   := 0
cCli     := CriaVar("A1_COD")
cLoja    := CriaVar("A1_LOJA")
cNome    := CriaVar("A1_NOME")
cTel     := CriaVar("A1_TEL")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Criacao da Interface  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Do case
	Case cTipoi == "R"                          
		cTitu	:=	STR003
	Case cTipoi	== "B"
		cTitu	:= STR004
	Case cTipoi == "P"
		cTitu 	:= STR021
		If !TelaMaq()
			RestArea(aArea)
			Return
		EndIf
Endcase				
@ 116,168 To  285,863  Dialog oDlg1				Title OemToAnsi(STR005+" ("+cTitu+")")
If cTipoi = "P"
	@ 005,007 To  077,132							Title OemToAnsi(STR006)
Else	
	@ 005,007 To  062,132							Title OemToAnsi(STR006)
Endif	
@ 005,137 To  062,340                     		Title OemToAnsi(STR007)
@ 015,015 Say OemToAnsi(STR008)           		Size 25,10 
If cTipoi $ "RP" // Reutilizar ou Producao
	@ 030,015 Say OemToAnsi(STR009)        	Size 25,10
	If cTipoi = "P"
	   lInclui := .F.
		@ 045,015 Say OemToAnsi(STR010)        		Size 30,10
		@ 060,015 Say OemToAnsi(STR011)        		Size 25,10
	Endif	
EndIf
@ 015,150 Say OemToAnsi(STR012)	        	Size 40,10
@ 015,270 Say OemToAnsi(STR013)           		Size 30,10
@ 030,150 Say OemToAnsi(STR014)           		Size 40,10
@ 045,150 Say OemToAnsi(STR015)           		Size 40,10 

If lNovo .AND. cTipoi $ "RP" // Reutilizar ou Precificacao
	@ 015,055 Get cEnvelo  Picture "@E 9999999999" F3 IIF(cTipoi=="R","PA1","PA1")  	Size 60,10 Valid(ValEnv(cTipoi) .AND. NaoVazio()) Object oGEnvelo
	@ 030,055 Get cProduto F3 "SB1"  Valid(ValPro() .AND. CalcVal())        Size 60,10 
	IF cTipoi = "P"
		@ 045,055 Get nQuant   Picture "@E 99,999.99"  Size 60,10 Valid CalcVal()
		@ 060,055 Get nValor   Picture PesqPict("PA2","PA2_VRUNIT",12,nMoedaPict) Size 60,10 //"@E 999,999.99"
	Endif	
	@ 015,200 Get cCli  F3 "SA1"               	Size 60,10  When lNovo .AND. lInclui Valid(ValCli() .AND. NaoVazio()) Object oGCli
	@ 015,305 Get cLoja                        	Size 20,10  When lNovo .AND. lInclui Valid ValLoja() Object oGLoja
	@ 030,200 Get cNome                        	Size 125,10 When lNovo .AND. lInclui Object oGNome
	@ 045,200 Get cTel                        	Size 60,10  When lNovo .AND. lInclui Object oGTel
ElseIf cTipoi == "B" .OR. !lNovo
	@ 015,180 Say OemToAnsi(cCli)        	     Size 60,10  Object oSCli
	@ 015,305 Say OemToAnsi(cLoja)             Size 20,10  Object oSLoja
	@ 030,180 Say OemToAnsi(cNome)             Size 125,10 Object oSNome
	@ 045,180 Say OemToAnsi(cTel)              Size 60,10  Object oSTel
	@ 015,055 Get cEnvelo  Picture "@E 9999999999" F3 "PA1" Size 60,10 Valid(ValEnv(cTipoi) .AND. NaoVazio()) Object oGEnvelo
EndIf	
If cTipo == "R"
	@ 065,263 BmpButton Type 1 Action OkReutil()
ElseIf cTipoi == "B"
	@ 065,263 BmpButton Type 1 Action OkEntrega()	
ElseIf cTipoi == "P"
	@ 065,263 BmpButton Type 1 Action OkProducao()	
EndIf
@ 065,313 BmpButton Type 2 Action Close(oDlg1)

Activate Dialog oDlg1 center

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValEnv()  บAutor  ณMarcos Farineli     บ Data ณ  04/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a existencia de envelope e carrega dados caso exista บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 = Tipo da operacao 									  บฑฑ
ฑฑบ          ณ R - Reutilizacao                                           บฑฑ
ฑฑบ          ณ P - Precificacao                                           บฑฑ
ฑฑบ          ณ B - Baixa por cortesia									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValEnv(cTipoi)

Local nQtdEnv     := 0
Local lRet        := .T.      //Retorno da funcao
Local lAuto       := .T.
Local cStatusEnv  := ""       //Status do envelope
Local cMsgStatus  := ""       //Mensagem de validacao do status do envelope
Local cDescStatus := ""       //Descricao do status atual do envelope
Local cStatusPC6  := ""       //Descricao do status exigido


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeta a variavel para .T. (Novo)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lNovo := .T.

/*	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerificacao de nivelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cTipoi = "B" .AND. cNivel < 8 
	lAuto := .F.
	lRet := .F.	
	MsgAlert(OemToAnsi(STR022))
EndIf
*/

If cEnvelo == Space(10)
	lRet  := .F.
EndIf
If lRet
	cEnvelo  := STRZERO(VAL(cEnvelo),10)
	If !VerExist(cEnvelo    ,cCli    ,cLoja    )
		//BelColor
		If !VerDig(cEnvelo,cCli,cLoja)
			MsgBox(OemToAnsi(STR052),OemToAnsi(STR041))
			//"Digito Verificador Invalido!" ### "Atencao!"
			lRet  := .F.
		EndIf
		
		//BelColor
		If lRet .AND. !EnvGer(cEnvelo,cCli,cLoja)
			MsgBox(OemToAnsi(STR053)+CHR(13)+OemToAnsi(STR054),OemToAnsi(STR041))
			//"Este Envelope nao foi gerado para o cliente." ### "Nao podera ser incluido!" ### "Atencao!"
			lRet  := .F.
		EndIf
	EndIf
	
	If lRet
		If lAuto
			DbSelectArea("PA1")
			DbSetOrder(1)
			If MsSeek(xFilial("PA1")+cEnvelo)
				cCli        := PA1->PA1_CODCLI
				cNome       := PA1->PA1_NOMCLI
				cTel        := PA1->PA1_TELCLI
				cLoja       := PA1->PA1_LOJA
				cStatusEnv  := PA1->PA1_FLGSTA
				lNovo       := .F.
				nQtdEnv     := 0
				
				//Soma quantos Envelopes iguais existem
				While !Eof() .AND. xFilial("PA1") == PA1_FILIAL .AND. PA1->PA1_ENVELO == cEnvelo
					nQtdEnv++
					DbSelectArea("PA1")
					DbSkip()
				End
				
				If nQtdEnv >=1
					//Monta janela para escolha do Envelope
					PesqEnv(cEnvelo)
					
					//Posiciona no Envelope Selecionado
					DbSelectArea("PA1")
					DbSetOrder(1)
					If MsSeek(xFilial("PA1")+cEnvelo+cCli+cLoja)
						cStatusEnv  := PA1->PA1_FLGSTA
					Endif
				EndIf
				
				DbSelectArea("PA2")
				DbSetOrder(1)
				MsSeek(xFilial("PA2")+cEnvelo+cCli+cLoja)
				While !Eof() .AND. xFilial("PA2") == PA2->PA2_FILIAL .AND. PA2->PA2_ENVELO == cEnvelo .AND.;
					PA2->PA2_CLIENT == cCli .AND. PA2->PA2_LOJA == cLoja
						If (PA2->PA2_QUANT == PA2->PA2_QTDANT) .AND. PA2->PA2_QUANT # 0
							cProduto := PA2->PA2_PRODUT
						EndIf
						DbSkip()
				End
			Else
				MsgBox(OemToAnsi(STR085),OemToAnsi(STR041))     //"Envelope nใo cadastrado!","Atencao!"
				lRet  := .F.
			EndIf
			If lRet .AND. cTipoi == "B"	//Baixa/Entrega
				ObjectMethod(oSCli ,"SetText(cCli)")
				ObjectMethod(oSLoja,"SetText(cLoja)")
				ObjectMethod(oSNome,"SetText(cNome)")
				ObjectMethod(oSTel ,"SetText(cTel)")
			EndIf
		Endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณValida a operacao com o status do envelope           ณ
		//ณ  Operacao               Status                      ณ
		//ณR(reutilizacao)   - Status F(Faturado)               ณ
		//ณP(precificacao)   - Status U(Reutilizado)            ณ
		//ณB(baixa cortesia) - Status D(Producao) ou N(Retorno) ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lRet
			If cTipoi == "R"        //Reutilizacao
				lRet  := (cStatusEnv == "F")
				cStatusPC6 := Trim(Posicione("PC6",1,xFilial("PC6")+"F","PC6_DESCRI"))
			ElseIf cTipoi == "P"    //Precificacao
				lRet  := (cStatusEnv == "U")
				cStatusPC6 := Trim(Posicione("PC6",1,xFilial("PC6")+"U","PC6_DESCRI"))
			ElseIf cTipoi == "B"   //Baixa por cortesia			
				lRet  := (cStatusEnv $ "D|N|P")
				cStatusPC6 := Trim(Posicione("PC6",1,xFilial("PC6")+"D","PC6_DESCRI"))
				cStatusPC6 += STR086+Trim(Posicione("PC6",1,xFilial("PC6")+"N","PC6_DESCRI"))	  //" ou "
			Endif
			If !lRet
				cDescStatus := Trim(Posicione("PC6",1,xFilial("PC6")+cStatusEnv,"PC6_DESCRI"))
				//"O status atual do envelope ้ ",". Para esta opera็ใo, deve estar como "
				cMsgStatus  := OemToAnsi(STR083)+cDescStatus+OemToAnsi(STR084)+cStatusPC6+"."
				MsgStop(cMsgStatus)
			Endif
		Endif
	EndIf
Endif
 
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณOkReutil()บAutor  ณMarcos Farineli     บ Data ณ  04/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeta condicao do envelope como reutilizado / grava PA5 (His-บฑฑ
ฑฑบ          ณtorico de produto)                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OkReutil()

Local cItem := "00"
Local lGrvPA5 := .T.

//Valida dados da Tela
If !ValTela()
	Return(.F.)
Endif

//Verifica se pode precificar um envelope que nao existe pelo parametro MV_OBRCAPT
If GetNewPar("MV_OBRCAPT",.F.) .AND. !MsSeek(xFilial("PA1")+cEnvelo+cCli+cLoja)
	MsgAlert(OemToAnsi(STR055)+CHR(13)+OemToAnsi(STR056),OemToAnsi(STR041))	
	//"Nao e permitido incluir envelope diretamente pela reutilizacao." ### "Utilize a captacao." ### "Atencao!"
	Return(.F.)		
EndIf

//Nao grava o envelope se o parametro MV_KDUPENV nao permitir incluir envelope que ja existam no sistema
If !KDupEnv(cEnvelo)
	DbSelectArea("PA1")
	DbSetOrder(1) 
	If !MsSeek(xFilial("PA1")+cEnvelo+cCli+cLoja)
		MsgInfo(OemToAnsi(STR057),OemToAnsi(STR041))	
		//"O envelope "+cEnvelo+" ja existe. Nao e possivel incluir envelopes com mesmo numero." ### "Atencao!"
		Return(.F.)
	EndIf
EndIf

DbSelectArea("PA1")
DbSetOrder(1)
If MsSeek(xFilial("PA1")+cEnvelo+cCli+cLoja)
	If PA1->PA1_FLGSTA == "F"
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEncontrou envelopeณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock("PA1",.F.)
		PA1->PA1_TELCLI := cTel		
		PA1->PA1_FLGSTA := "U"    // Reutilizado
		MsUnlock()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEncontrando o ultimo item usadoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("PA2")
		DbSetOrder(1)
		MsSeek(xFilial()+cEnvelo+cCli+cLoja)
		While !Eof() .AND. xFilial("PA2") == PA2_FILIAL .AND. PA2->PA2_ENVELO == cEnvelo .AND. ;
				PA2->PA2_CLIENT == cCli .AND. PA2->PA2_LOJA == cLoja
			cItem := StrZero(Val(PA2->PA2_ITEM),2)
			DbSelectArea("PA2")
			DbSkip()
		End
		DbSelectArea("SB0")
		If MsSeek(xfilial("SB0")+cProduto)
			nValor := VERTAB(2)    // Retorna o Preco da Tabela
		Endif
		DbSelectArea("PA2")
		cItem := SomaIt(cItem)      // Funcao interna do Siga
		RecLock("PA2",.T.)
		PA2->PA2_FILIAL := xFilial("PA2")
		PA2->PA2_ENVELO := cEnvelo
		PA2->PA2_PRODUT := cProduto
		PA2->PA2_QUANT  := nQuant
		PA2->PA2_QTDANT := nQuant
		PA2->PA2_VRUNIT := (nValor/nQuant)
		PA2->PA2_ITEM   := cItem
		PA2->PA2_CLIENT := cCli
		PA2->PA2_LOJA	:= cLoja
		MsUnlock()
	Else
		MsgBox(STR016,STR017+cEnvelo,"ALERT")
		lGrvPA5 := .F.
	EndIf
Else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณNao encontrou e esta incluindo envelopeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	RecLock("PA1",.T.)
	PA1->PA1_FILIAL := xFilial("PA1")
	PA1->PA1_FLGSTA := "U"    // Reutilizado
	PA1->PA1_ENVELO := cEnvelo
	PA1->PA1_CODCLI := cCli
	PA1->PA1_LOJA   := cLoja
	PA1->PA1_NOMCLI := cNome
	PA1->PA1_TELCLI := cTel
	PA1->PA1_DTAINC := dDataBase
	PA1->PA1_DTAPRE := dDataBase
	PA1->PA1_RESPON := Substr(cUsuario,7,15)
	MsUnlock()
	cItem := "00"
	DbSelectArea("SB0")
	If MsSeek(xfilial("SB0")+cProduto)
		nValor := B0_PRV1
	Endif
	DbSelectArea("PA2")
	cItem := SomaIt(cItem)      // Funcao interna do Siga
	RecLock("PA2",.T.)
	PA2->PA2_FILIAL := xFilial("PA2")
	PA2->PA2_ENVELO := cEnvelo
	PA2->PA2_PRODUT := cProduto
	PA2->PA2_QUANT  := nQuant
	PA2->PA2_QTDANT := nQuant
	PA2->PA2_VRUNIT := (nValor/nQuant)
	PA2->PA2_ITEM   := cItem
	PA2->PA2_CLIENT := cCli
	PA2->PA2_LOJA	:= cLoja
	MsUnlock()
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriando novo registro no historico de envelopeณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lGrvPA5
/*
	DbSelectArea("PA5")
	DbSetOrder(1)
	RecLock("PA5",.T.)
	PA5->PA5_FILIAL := xFilial("PA5")
	PA5->PA5_DATA   := dDataBase
	PA5->PA5_ENVELO := cEnvelo
	PA5->PA5_CLIENT := cCli
	PA5->PA5_LOJA   := cLoja
	PA5->PA5_STATUS := "U"
	PA5->PA5_RESPON := Substr(cUsuario,7,15)
	MsUnlock()
*/
	GravaPA5(dDataBase,cEnvelo,"U",Substr(cUsuario,7,15),cCli,cLoja,xFilial("PA5"),Time())		
EndIf	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณZerando variaveisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cEnvelo  := Criavar("PA1_ENVELO")
cProduto := CriaVar("B1_COD")
nQuant   := 1
nValor   := 0
cCli     := CriaVar("A1_COD")
cLoja    := CriaVar("A1_LOJA")
cNome    := CriaVar("A1_NOME")
cTel     := CriaVar("A1_TEL")

oGEnvelo:SetFocus()	

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณOkEntrega บAutor  ณMarcos Farineli     บ Data ณ  04/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAltera Status para baixado e gera historico                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออหอออออออัอออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณDanilo    บ89708  ณQuando o Sinal for maior que o total 	  บฑฑ
ฑฑบ			 ณ			บ		ณdo Envelope, na rotina de Baixa tit.     บฑฑ 	
ฑฑบ			 ณ			บ		ณaparece a tela de Sangria Simplificada   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OkEntrega()

Local nTotItem  := 0
Local nValSinal := 0
Local nDiff     := 0
Local _cImFisc  := GetMV("MV_IMFISC")
Local nVlrSinal   := 0        //Valor do Sinal do Envelope
Local nTotEnv	  := 0		  //Total em valor dos servicos de um envelope

Private cSerieDev  := GetMV("MV_LJNFTRO")
Private cNumNFDev  := ""
Private aImps      := {}
Private aImpVarSF1 := {}
Private aImpVarSD1 := {0,0,0,0,0,{}}

DbSelectArea("PA1")
DbSetOrder(1)
If MsSeek(xFilial("PA1")+cEnvelo+cCli+cLoja)
	nVlrSinal   := PA1->PA1_SINAL
   
   If PA1->PA1_FLGSTA $ "OAECTF"
   	MsgAlert(OemToAnsi(STR043))		//"Este envelope encontra-se com status : " + PA1->PA1_FLGSTA + CHR(13) + "E o mesmo nao pode ser incluido"
   	Return
   Endif
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o Sinal ้ maior que o total do envelope ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	If (nVlrSinal > nTotEnv)
	
		//Existe diferenca do valor recebido (sinal) e valor total do Envelope. Efetuar o troco atraves da rotina de Sangria Simplificada.
		MsgAlert(STR087)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerificacao de nivelณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If cTipoi = "B" .AND. PA1->PA1_FLGSTA <> "D" 
		   If GetNewPar("MV_PWDCORT","S") == "S"   // parametro para solicitar senha para cortesia
				If !KSenhaU(STR045,.F.)		//Funcao para validar a senha
					//"Para autorizar esta cortesia, o usuario deve digitar a senha do superior ou do Administrador !"		
					Return
				EndIf
			EndIf
	
			DbSelectArea("PA2")
			DbSetOrder(1)
			MsSeek(xFilial("PA2")+cEnvelo+cCli+cLoja)
			While !Eof() .AND. xFilial("PA2") == PA2->PA2_FILIAL .AND. PA2->PA2_ENVELO == cEnvelo .AND.;
				PA2->PA2_CLIENT == cCli .AND. PA2->PA2_LOJA == cLoja						
				nTotEnv += PA2->PA2_QUANT * PA2->PA2_VRUNIT			
				DbSkip()
			End
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณExecuta a Function da tela de Sangria Simplificadaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		Kx261Sang(PA1->PA1_SINAL)
			 
	EndIf	
	   
    If PA1->PA1_FLGSTA <> "T"
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera Historicoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
/*		
		DbSelectArea("PA5")
		DbSetOrder(1)
		RecLock("PA5",.T.)   
		PA5->PA5_FILIAL := xFilial("PA5")
		PA5->PA5_DATA   := dDataBase
		PA5->PA5_ENVELO := cEnvelo
		PA5->PA5_CLIENT := cCli
		PA5->PA5_LOJA   := cLoja
		PA5->PA5_STATUS := "T"
		PA5->PA5_RESPON := Substr(cUsuario,7,15)
		MsUnlock()
*/      
        //Gera NCC para o valor da diferenca entre o valor precificado e o valor pago no sinal.
        //Neste caso, o primeiro eh menor que o segundo, por isso, deve gerar NCC para 
        //calculo de impostos
/*
        If !(cPaisLoc $ "BRA|SAL") .AND. PA1->PA1_FLGSTA $ "P|N" .AND. _cImFisc $ "A|F" 
           nValSinal  := PA1->PA1_SINAL
           DbSelectArea("PA2")
           DbSetOrder(1)
           If MsSeek(xFilial("PA2")+cEnvelo+PA1->PA1_CODCLI+PA1->PA1_LOJA)
              While !Eof() .AND. PA1->PA1_FILIAL+cEnvelo+PA1->PA1_CODCLI+PA1->PA1_LOJA == PA2->PA2_FILIAL+;
                    PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA
                    
                 nTotItem  += PA2->PA2_QUANT * PA2->PA2_VRUNIT  //Valor real do envelope apos precificacao
                 
                 DBSkip()
              End   
           Else
              MsgAlert(STR071)  //"O envelope nao foi encontrado no arq. de Itens de Envelope." 	 	     	    
              Return   
           EndIf
           //O valor pago como sinal eh maior que o valor precificado do envelope
           nDiff  := nValSinal - nTotItem
           If nDiff >= 0
              //Verifica se o orcamento do sinal estah finalizado
              If _cImFisc == "F"
                 DbSelectArea("SL2")
                 DbSetOrder(1)
                 If MsSeek(xFilial("SL2")+PA1->PA1_NUM)
                    If Empty(SL2->L2_DOC)
                       //"Nao e possivel efetuar a baixa do envelope porque o orcamento do sinal("	    
                       //") nao foi finalizado."	    
                       MsgStop(STR075+PA1->PA1_NUM+STR076)
                       Return 
                    EndIf
                 EndIf
              EndIf   
              If !LJ021Nota(.T.)                 
			     Return 
		      EndIf
              If Kx400VldNumNF(PA1->PA1_CODCLI,PA1->PA1_LOJA)
                 Kx400CalcImps(PA1->PA1_NUM,nDiff,_cImFisc)
                 Kx400GeraNCC(PA1->PA1_NUM,nDiff,_cImFisc)
              Else
                 Return   
              EndIf              
           EndIf
        EndIf
*/
	    RecLock("PA1",.F.)
	    PA1->PA1_FLGSTA := "T" //Entregue
	    MsUnlock()
       
	    GravaPA5(dDataBase,cEnvelo,"T",Substr(cUsuario,7,15),cCli,cLoja,xFilial("PA5"),Time())				

   Else // FLGSTA == "U"
		MsgBox(STR018,"ALERT")  //"Este envelope ja foi baixado ou nao foi cortesia. Confirme sua situacao ou reutilize o mesmo."
   EndIf
Else
	MsgBox(STR016,"ALERT")  //"Este envelope nao pode ser cortesia ainda ou foi cancelado. Verifique a situacao do mesmo"
EndIf // Achou envelope

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณZerando variaveisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cEnvelo  := Criavar("PA1_ENVELO")
cProduto := CriaVar("B1_COD")
nQuant   := 1
nValor   := 0
cCli     := CriaVar("A1_COD")
cLoja    := CriaVar("A1_LOJA")
cNome    := CriaVar("A1_NOME")
cTel     := CriaVar("A1_TEL")

oGEnvelo:SetFocus()

ObjectMethod(oSCli,		"SetText(cCli)")
ObjectMethod(oSLoja,	"SetText(cLoja)")
ObjectMethod(oSNome,	"SetText(cNome)")
ObjectMethod(oSTel,		"SetText(cTel)")

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValCli()  บAutor  ณMarcos Farineli     บ Data ณ  11/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida cliente e da refresh nos objetos relacionados        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValCli()

Local lRet := .T.

DbSelectArea("SA1")
DbSetOrder(1)
If	MsSeek(xFilial("SA1")+cCli+cLoja)

	lRet := .T.
	
//	cLoja := SA1->A1_LOJA
	cNome := SA1->A1_NOME
	cTel  := IIF(Empty(cTel),SA1->A1_TEL,cTel)
   cTel  := IIF(Empty(cTel),"0",cTel)
   
	oGLoja:Refresh()
	oGNome:Refresh()
	oGTel:Refresh()
//	oGEnvelo:SetFocus()		//retirado para acertar o focus na V.710
Else
   lRet := .F.
EndIf

Return(lRet) 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValLoja   บAutor  ณMarcos Farineli     บ Data ณ  11/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a Loja do cliente e da refresh nos objetos           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValLoja()	

Local lRet := .T.

DbSelectArea("SA1")
DbSetOrder(1)
If MsSeek(xFilial("SA1")+cCli+cLoja)
   lRet := .T.
   
	cNome := SA1->A1_NOME
	cTel  := IIF(Empty(cTel),SA1->A1_TEL,cTel)
   cTel  := IIF(Empty(cTel),"0",cTel)
   
	oGLoja:Refresh()
	oGNome:Refresh()
	oGTel:Refresh()
//	oGEnvelo:SetFocus()		//retirado para acertar o focus na V.710
Else
	lRet := .F.
EndIf

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValPro    บAutor  ณMarcos Farineli     บ Data ณ  11/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o Produto 														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValPro()

Local lRet := .T.

DbSelectArea("SB1")
DbSetOrder(1)
If MsSeek(xFilial("SB1")+cProduto)
	lRet := .T.
Else
	lRet := .F.
EndIf	

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCalcVal   บAutor  ณMarcos Farineli     บ Data ณ  11/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula o Valor 														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CalcVal()

Local cPreco := 0

If cTipoi = "P"
	DbSelectArea("SB0")
	DbSetOrder(1)
	If MsSeek(xFilial("SB0")+cProduto)
	   If SB0->B0_PRV1 > 0
	      cPreco := SB0->B0_PRV1	   	   
	   EndIf
	EndIf
	If cPreco == 0
		DbSelectArea("SB1")
		DbSetOrder(1)
		MsSeek(xFilial("SB1")+cProduto)
		cPreco := SB1->B1_PRV1
	EndIf
	nValor := nQuant * cPreco
EndIf

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValTela   บAutor  ณMarcos Farineli     บ Data ณ  11/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a tela a Inteira									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValTela()

If Empty(cEnvelo) 
	MsgBox(OemToAnsi(STR036),"ALERT")
			//"Falta informar o numero do Envelope.","ALERT"
	Return(.F.)
EndIf
If Empty(cCli) .OR. Empty(cLoja) 
   MsgBox(OemToAnsi(STR032),"ALERT")
			//"Faltam informacoes do Cliente/Loja.","ALERT"   
	Return(.F.)			
EndIf
If Empty(cProduto)
   MsgBox(OemToANsi(STR033),"ALERT")
   		//"Faltam informacoes sobre o Produto.","ALERT"
	Return(.F.)   		
EndIf

If !ValCli()
	MsgBox(OemToAnsi(STR034),"ALERT")
			//"Cliente nao cadastrado.","ALERT"
	Return(.F.)
EndIf
If !ValLoja() 
	MsgBox(OemToAnsi(STR034),"ALERT")
			//"Cliente nao cadastrado.","ALERT"
	Return(.F.)
EndIf
If !ValPro()
	MsgBox(OemToANsi(STR035),"ALERT")
			//"Produto nao cadastrado.","ALERT"
	Return(.F.)
EndIf

If !VerExist(cEnvelo    ,cCli    ,cLoja    )		

	//BelColor
	If !VerDig(cEnvelo,cCli,cLoja)
	   MsgBox(OemToAnsi(STR052),OemToAnsi(STR041))
	   //"Digito Verificador Invalido!" ### "Atencao!"
		Return(.F.)
	EndIf

	//BelColor
	If !EnvGer(cEnvelo,cCli,cLoja)
	   MsgBox(OemToAnsi(STR053)+CHR(13)+OemToAnsi(STR054),OemToAnsi(STR041))
	   //"Este Envelope nao foi gerado para o cliente." ### "Nao podera ser incluido!" ### "Atencao!"
	   Return(.F.)
	EndIf   
EndIf

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณOkProducaoบAutor  ณMarcio Domingos     บ Data ณ  04/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeta condicao do envelope como reutilizado / grava PA5 (His-บฑฑ
ฑฑบ          ณtorico de produto) e baixa estoques                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OkProducao()

Local cItem := "00"
Local cItPro:= "00"
Local lBxEst := .T.
Local cRolo  := Space(10)
Local _aAreaPA2

//Chama Funcao para validar a Tela
If !ValTela()
	Return(.F.)
Endif

DbSelectArea("PA1")
DbSetOrder(1)
If MsSeek(xFilial("PA1")+cEnvelo+cCli+cLoja)
	If PA1->PA1_FLGSTA == "U"  //.OR. PA1->PA1_FLGSTA == "F"		

		If Len(TamSX3("PA2_ROLO")) # 0	
			DbSelectArea("SB1")
			DbSetOrder(1)
			MsSeek(xFilial("SB1")+cProduto)
			If SB1->B1_PROD $ "SC"
				cRolo := InfRolo()
			EndIf
			DbSelectArea("PA1")
		EndIf
			
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEncontrou envelopeณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock("PA1",.F.)
		PA1->PA1_FLGSTA := "D"    // Producao
		PA1->PA1_DTPROD := dDataBase		//Data da producao da reutilizacao
		MsUnlock()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEncontrando o ultimo item usadoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("PA2")
		DbSetOrder(1)
		MsSeek(xFilial()+cEnvelo+cCli+cLoja)
		While !Eof() .AND. xFilial("PA2") == PA2_FILIAL .AND. PA2->PA2_ENVELO == cEnvelo .AND. ;
				PA2->PA2_CLIENT == cCli .AND. PA2->PA2_LOJA == cLoja
			cItem := StrZero(Val(PA2->PA2_ITEM),2)
			If PA2->PA2_QUANT == PA2->PA2_QTDANT .AND. PA2->PA2_QUANT # 0 .AND. PA2->PA2_PRODUT == cProduto
				cItPro := PA2->PA2_ITEM
			EndIf				
			DbSelectArea("PA2")
			DbSkip()
		End
		/*   
		DbSelectArea("SB0")
		If MsSeek(xfilial("SB0")+cProduto)
			nValor := B0_PRV1
		Endif
		*/
		DbSelectArea("PA2")
		If cItPro == "00"
			cItem := SomaIt(cItem)      // Funcao interna do Siga
			RecLock("PA2",.T.)
			PA2->PA2_FILIAL := xFilial("PA2")
			PA2->PA2_ENVELO := cEnvelo
			PA2->PA2_PRODUT := cProduto
			PA2->PA2_QUANT  := nQuant
			PA2->PA2_QTDANT := nQuant
			PA2->PA2_VRUNIT := (nValor/nQuant)
			PA2->PA2_ITEM   := cItem
			PA2->PA2_CLIENT := cCli
			PA2->PA2_LOJA   := cLoja
			PA2->PA2_NOTA   := "REUTIL"			//Informa que o item foi reutilizado
			MsUnlock()
		EndIf

		_aAreaPA2 := PA2->(GetArea())
				
		If cItPro # "00"
			PA2->(DbSkip(-1))		
			RecLock("PA2",.F.)			
			PA2->PA2_NOTA   := "REUTIL"			//Informa que o item foi reutilizado			
			If Len(TamSX3("PA2_ROLO")) # 0 .AND. !Empty(cRolo)			
				PA2->PA2_ROLO := cRolo			
			EndIf
			MsUnlock()			
		EndIf
	   
		RestArea(_aAreaPA2)
				
	Else
		MsgBox(STR016,STR017+cEnvelo,"ALERT")
		lBxEst := .F.
	EndIf
Else
	MsgBox(STR031,"ALERT") 			//"Nao e possivel incluir Envelopes pela Precificacao."
	
   lBxEst := .F.
/*  
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณNao encontrou e esta incluindo envelopeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	RecLock("PA1",.T.)
	PA1->PA1_FLGSTA := "D"    // Producao
	PA1->PA1_ENVELO := cEnvelo
	PA1->PA1_CODCLI := cCli
	PA1->PA1_LOJA   := cLoja
	PA1->PA1_NOMCLI := cNome
	PA1->PA1_TELCLI := cTel
	PA1->PA1_DTAINC := dDataBase
	PA1->PA1_DTAPRE := dDataBase	
	PA1->PA1_RESPON := Substr(cUsuario,7,15)
	MsUnlock()
	
	cItem := "00"
	DbSelectArea("SB0")
	If MsSeek(xfilial("SB0")+SG1->G1_COMP)
		nValor := B0_PRV1
	Endif
	DbSelectArea("PA2")
	cItem := SomaIt(cItem)      // Funcao interna do Siga
	RecLock("PA2",.T.)
	PA2->PA2_FILIAL := xFilial()
	PA2->PA2_ENVELO := cEnvelo
	PA2->PA2_PRODUT := cProduto
	PA2->PA2_QUANT  := nQuant
	PA2->PA2_QTDANT := nQuant
	PA2->PA2_VRUNIT := nValor
	PA2->PA2_ITEM   := cItem
	PA2->PA2_CLIENT := cCli
	PA2->PA2_LOJA	:= cLoja
	//
	MsUnlock()
*/	
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBaixa Estoquesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lBxEst 
	OKbaixa()		//Baixa o estoque
	CONT400(cCodMaq,"D",cEnvelo,cCli,cLoja,"D")		//Atualiza os contadores
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณZerando variaveisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cEnvelo  := Criavar("PA1_ENVELO")
cProduto := CriaVar("B1_COD")
nQuant   := 1
nValor   := 0
cCli     := CriaVar("A1_COD")
cLoja    := CriaVar("A1_LOJA")
cNome    := CriaVar("A1_NOME")
cTel     := CriaVar("A1_TEL")

oGEnvelo:SetFocus()	

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณOkBaixa() บAutor  ณMarcos Farineli     บ Data ณ  04/09/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa baixa de envelope / estoques                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OkBaixa()

Local i,cProdPA2 := ""
Local nQtKit   := 0
Private nEstru := 0
Private aStru

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGera Baixa de Estoqueณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("PA1")
DbSetOrder(1)
If MsSeek(xFilial("PA1")+cEnvelo+cCli+cLoja)
	If PA1->PA1_FLGSTA == "D"  // Producao
		DbSelectArea("PA2")
		DbSetOrder(1)
		
		MsSeek(xFilial("PA2")+cEnvelo+cCli+cLoja)
		While !Eof() .AND. xFilial("PA2") == PA2_FILIAL .AND. PA2->PA2_ENVELO == PA1->PA1_ENVELO .AND. ;
				PA2->PA2_CLIENT == cCli .AND. PA2->PA2_LOJA == cLoja
				
			If (PA2->PA2_QUANT == PA2->PA2_QTDANT) .AND. PA2->PA2_QUANT # 0
				cProdPA2 := PA2->PA2_PRODUT		// Produto de reutilizacao
			EndIf 
			
			DbSelectArea("PA2")
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณEvita reutilizacao para nova baixa por esta mesma rotinaณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//			RecLock("PA2",.F.)
//			PA2->PA2_QTDANT := 0
//			PA2->PA2_VRUNIT := nValor
//			MsUnlock()
			DbSkip()
		End
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณBaixa estoque do produto										  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("PB5")
		dbSetOrder(1) 		// FILIAL+CODKIT+CODPRO
		If MsSeek(xFilial("PB5")+cProdPA2) 	// Se localizer, e' Kit.
		  	While !Eof() .AND. 	xFilial("PB5") == PB5->PB5_FILIAL  .AND. PB5->PB5_CODKIT == cProdPA2
		  	
				If	PB5->PB5_FIXVAR == "F" // Fixo		  	
					nQtKit := PB5->PB5_QUANT
		  	   ElseIf PB5->PB5_FIXVAR == "V" // Fixo		  	
		  	   	nQtKit := nQuant * PB5->PB5_QUANT
		  	   EndIf

				Bestru(PB5->PB5_CODPRO,((-1)*(nQtKit)))  // Baixa estoque do componente do Kit
					  	   
			  	DbSelectArea("PB5")
			  	DbSkip()
			  	
		  	End
		Else    //nao e Kit
			Bestru(cProdPA2,((-1)*(nQuant)))  // Baixa estoque 
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEvita reutilizacao para nova baixa por esta mesma rotinaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("PA2")
		DbSkip(-1)
		RecLock("PA2",.F.)
		PA2->PA2_QUANT  := nQuant
		PA2->PA2_QTDANT := 0
		PA2->PA2_VRUNIT := (nValor/nQuant)
		MsUnlock()
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera Historicoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
/*		
		DbSelectArea("PA5")
		DbSetOrder(1)
		RecLock("PA5",.T.)
		PA5->PA5_FILIAL := xFilial("PA5")
		PA5->PA5_DATA   := dDataBase
		PA5->PA5_ENVELO := cEnvelo
		PA5->PA5_CLIENT := cCli
		PA5->PA5_LOJA   := cLoja
		PA5->PA5_STATUS := "D"
		PA5->PA5_RESPON := Substr(cUsuario,7,15)
		MsUnlock()
*/
		GravaPA5(dDataBase,cEnvelo,"D",Substr(cUsuario,7,15),cCli,cLoja,xFilial("PA5"),Time())				
	Else // FLGSTA == "U"
		MsgBox(STR018,STR017+cEnvelo,"ALERT")
	EndIf
EndIf // Achou envelope

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PesqEnv  บ Autor ณ  Marcos Farineli   บ Data ณ 05/10/2000  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Quando houver mais de um Envelope com o mesmo numero, abri-บฑฑ
ฑฑบ          ณ ra uma tela para escolha do Envelope  a  ser  incluido  na บฑฑ
ฑฑบ          ณ Guia.                              		   			        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function PesqEnv(cNumEnv)

Local cEnvelope := cNumEnv  // Numero do Envelope Ativo na Tela
Local oDlg, nOAT, cCadastro
Local nPosEnv, nPosDat, nPosCod, nPosNom, nPosLoj
Local nOpca 	:= 0
Local bBlock   := 0
Local oQual 	:= Nil
Local aCampos 	:= {}
Local lRet		:= .F.
Local cVar 	   := ReadVar()
Local aArea    := GetArea()
Local cFlag    

If cTipoi == "R"
	cFlag := "F"
ElseIf cTipoi == "P"
	cFlag := "U"
ElseIf cTipoi == "B"
	cFlag := "IRPNUDF"
EndIf		

dbSelectArea("PA1")
dbGoTop()
MsSeek(xFilial("PA1")+cEnvelope)
While !Eof() .AND. 	xFilial("PA1") == PA1->PA1_FILIAL .AND. PA1->PA1_ENVELO == cEnvelope
	If PA1->PA1_FLGSTA $ cFlag
		AADD(aCampos,{PA1->PA1_ENVELO,PA1->PA1_CODCLI,PA1->PA1_LOJA,PA1->PA1_NOMCLI,PA1->PA1_TELCLI,PA1->PA1_DTAINC})
	Endif
	dbSkip()
End

cCadastro:= OemToAnsi(STR027)	// "Envelopes Encontrados"

If Len(aCampos)>1
	
	DEFINE MSDIALOG oDlg TITLE cCadastro From 9,0 To 18,60 OF oMainWnd
	@ .25,.9 LISTBOX oQual VAR cVar Fields HEADER OemToAnsi(STR023),OemToAnsi(STR024),OemToAnsi(STR013),OemToAnsi(STR014),OemToAnsi(STR026),OemToAnsi(STR028) SIZE 190,62 ON DBLCLICK (nOpca := 1,oDlg:End())  // "Envelope" / "Cod. Cliente" / "Nome" / "Telefone" / "Data"
	oQual:SetArray(aCampos)
	oQual:bLine := { || {aCampos[oQual:nAT][1],aCampos[oQual:nAT][2],aCampos[oQual:nAT][3],aCampos[oQual:nAT][4],aCampos[oQual:nAT][5],aCampos[oQual:nAT][6]}}
	
	DEFINE SBUTTON FROM 5   ,200 TYPE 1 ACTION (nOpca := 1,oDlg:End()) 	ENABLE OF oDlg
	DEFINE SBUTTON FROM 17.5,200 TYPE 2 ACTION oDlg:End() 						ENABLE OF oDlg
	bBlock := { || nOat := oQual:nAT , .T. }
	ACTIVATE MSDIALOG oDlg VALID Eval(bBlock)
	
EndIf

If (nOpca == 1 .AND. Len(aCampos)> 1) .OR. (Len(aCampos) == 1)
	lRet := .T.
	If Len(aCampos) == 1
		nOat := 1
	EndIf		
Endif

If lRet	
	cCli  := aCampos[nOAT][2] // Cod. Cliente
	cLoja := aCampos[nOAT][3] // Loj. Cliente
	cNome := aCampos[nOAT][4] // Nome Cliente
	cTel  := aCampos[nOAT][5] // Tel. Cliente
ElseIf Len(aCampos) == 0
	lNovo := .T.
Endif

RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraSD3() บAutor  ณMarcos Farineli     บ Data ณ  24/10/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera baixa do SD3 para recomposicao de entradas / saidas,  บฑฑ
ฑฑบ          ณ quando for feita a movimentacao extra-rotina de materiais  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Bestru - Especifico KODAK EXPRESS                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GeraSD3(cProd,nQuant)

Local aAreaD3 := GetArea()

DbSelectArea("SB1")
DbSetOrder(1)
MsSeek(xFilial()+cProd)

DbSelectArea("SD3")
RecLock("SD3", .T.)
If nQuant < 0  //Grava Saida
	SD3->D3_FILIAL  := xFilial("SD3")
	SD3->D3_TM      := "999"
	SD3->D3_COD     := SB1->B1_COD
	SD3->D3_UM      := SB1->B1_UM
	SD3->D3_QUANT   := Abs(nQuant)
	SD3->D3_CF      := "RE4"
	SD3->D3_LOCAL   := SB1->B1_LOCPAD
	SD3->D3_EMISSAO := dDataBase
	SD3->D3_NUMSEQ  := ProxNum()
	SD3->D3_CHAVE   := "E0"
	SD3->D3_USUARIO := "AUTOMATICA"
	SD3->D3_CUSTO1  := SB2->B2_CM1
Else   //Grava Entrada
	SD3->D3_FILIAL  := xFilial("SD3")
	SD3->D3_TM      := "499"
	SD3->D3_COD     := SB1->B1_COD
	SD3->D3_UM      := SB1->B1_UM
	SD3->D3_QUANT   := nQuant
	SD3->D3_CF      := "DE4"
	SD3->D3_LOCAL   := SB1->B1_LOCPAD
	SD3->D3_EMISSAO := dDataBase
	SD3->D3_NUMSEQ  := ProxNum()
	SD3->D3_CHAVE   := "E9"
	SD3->D3_USUARIO := "AUTOMATICA"
	SD3->D3_CUSTO1  := SB2->B2_CM1
EndIf
MsUnLock()

RestArea(aAreaD3)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTelaMaq   บAutor  ณ CLEBER DE L. SOUZA บ Data ณ  04/04/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela para informar a maquina que foi utilizada na prefica-  บฑฑ
ฑฑบ          ณcao.Esta rotina devera ser unifica com a que existe no      บฑฑ
ฑฑบ          ณKEXA020.																     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TelaMaq()

Private mkwMaq
Private lNumMaq   := .F.

@ 268,277 To 391,586 Dialog mkwMaq Title OemToAnsi(STR037)  //"Numero da Maquina."
@ 2,3 To 40,152
@ 17,17 Say OemToAnsi(STR038) Size 78,8		//"Digite o Numero da Maquina : "
@ 17,95 Get cCodMaq Picture "@!"  Size 29,10  F3 "K26"  Valid VALMaq(cCodMaq)
@ 45,120 BmpButton Type 1 Action Close(mkwMaq)

Activate Dialog mkwMaq CENTERED

If !Empty(cCodMaq)
	lNumMaq := .T.
EndIf

Return(lNumMaq)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTelaMaq   บAutor  ณ CLEBER DE L. SOUZA บ Data ณ  04/04/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela para informar a maquina que foi utilizada na prefica-  บฑฑ
ฑฑบ          ณcao. Esta rotina devera ser unifica com a que existe no     บฑฑ
ฑฑบ          ณKEXA020.																     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValMaq(cNumMaq)

Local Ni        := 0
Local aAreaMaq  := GetArea() // Guarda as variaveis de ambiente
Local lExisAber := .F.
Local dDiaAnt   := dDataBase - 1
Local nRIni     := 0
Local nIIni   	 := 0
Local cFech     := ""
Local lOk       := .T.

If Empty(cNumMaq)
	Return(lOk)
EndIF

DbselectArea("PB7")
DbSetOrder(1)
If !MsSeek(xFilial("PB7")+cNumMaq)
	lOk := .F.
	MsgAlert(OemtoAnsi(STR039))		//"Maquina nao Cadastrada"
Else
	DbSelectArea("PB8")
	DbSetOrder(2)
	If !MsSeek(xFilial("PB8")+cNumMaq+Dtos(dDataBase))
		lOk := .F.
		MsgAlert(OemToAnsi(STR040),OemToAnsi(STR041))	//"Abertura da Maquina nao foi efetuada!"+CHR(13)+"Faca primeiro a abertura" ###  "Atencao!"
   Else
      If !EMPTY(PB8->PB8_REFECH)
       	MsgAlert(OemtoAnsi(STR042)+chr(13)+;			//"Esta maquina ja esta fechada nesta data"
       	         OemtoAnsi(STR043))		//"Utilize outra Maquina.."
   		lOk := .F.
      Endif
	EndIF
EndIF

RestArea(aAreaMaq)  // Retorna o ambiente

Return(lOk)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCont400   บAutor  ณRonaldo				  บ Data ณ  04/04/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina para atualizar o contador da maquina. (Esta rotina   บฑฑ
ฑฑบ          ณe diferente das KEXA450 e KEXA455, porque nao atualiza      บฑฑ
ฑฑบ          ณo estoque do produto e so atualiza o contador do ultimo     บฑฑ
ฑฑบ          ณproduto do Envelope).													  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CONT400(cMaq,Ant,cEnvelope,cCodCli,cLojCli,cTipo)

Local cStaAnt  :=	Ant  
Local	cEnvelo  :=	cEnvelope
Local	cCliente :=	cCodCli
Local	cLoja 	:=	cLojCli
Local cStaDep  :=	cTipo
Local aArea    :=	GetArea()
Local nQtdC	   :=	0
Local nQtdR    :=	0
Local	I

Private cNumMaq:= cMaq
Private dData  := dDataBase

DbSelectArea("PA2")

DbSelectArea("PB5")
dbSetOrder(1) 		// FILIAL+CODKIT+CODPRO
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe o Parametro MV_FATKITS == "N", indica que a estrutura do Kit nao e' explodida no envelope,ณ
//ณou seja, somente sera gravado no PA2 (Itens do Envelope) o codigo do Kit e nao os seus compo-ณ
//ณnentes. E, sendo assim, e' necessario verificar se um desses  componentes  possui  estrutura,ณ
//ณpara efetuar as devidas baixas no Estoque. - Kelly Christine.                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If MsSeek(xFilial("PB5")+PA2->PA2_PRODUT) 	// Se localizer, e' Kit.
	
	While !Eof() .AND. PB5->PB5_CODKIT == PA2->PA2_PRODUT  .AND.;
		xFilial("PB5") == PB5->PB5_FILIAL   // Guarda a quantidade do produto no envelope
		
		If	(cStaAnt == "D" .AND. cStaDep == "D") 
			// Precificando pela reutilizacao
			
			If	PB5->PB5_FIXVAR == "F" // Fixo
				dbSelectArea("SB1")
				dbSetOrder(1)	// FILIAL+COD
				If	MsSeek(xFilial("SB1")+PB5->PB5_CODPRO)
					If	SB1->B1_PROD == "C" // Copia
						nQtdC := nQtdC + PB5->PB5_QUANT
					ElseIf	SB1->B1_PROD == "R" // Revelacao
						nQtdR := nQtdR + PB5->PB5_QUANT
					Endif
				Endif
			ElseIf PB5->PB5_FIXVAR == "V" // Variavel
				dbSelectArea("SB1")
				dbSetOrder(1)	// FILIAL+COD
				If	MsSeek(xFilial("SB1")+PB5->PB5_CODPRO)
					If	SB1->B1_PROD == "C" // Copia
						If cStaDep <> "C" // Se nao for cancelado
							nQtdC := nQtdC + (PB5->PB5_QUANT * PA2->PA2_QUANT)
						Else
							nQtdC := nQtdC + (PB5->PB5_QUANT * PA2->PA2_QTDANT)
						Endif
					ElseIf	SB1->B1_PROD == "R" // Revelacao
						If cStaDep <> "C" // Se nao for cancelado
							nQtdR := nQtdR + (PB5->PB5_QUANT * PA2->PA2_QUANT)
						Else
							nQtdR := nQtdR + (PB5->PB5_QUANT * PA2->PA2_QTDANT)
						Endif
					Endif
				Endif
			Endif
		Endif
		dbSelectArea("PB5")
		dbSkip()
	End
Else	// Nao e' Kit
	If	(cStaAnt == "D" .AND. cStaDep == "D")
		// Precificando pela reutilizacao
		
		dbSelectArea("SB1")
		dbSetOrder(1)	// FILIAL + COD
		If	MsSeek(xFilial("SB1")+PA2->PA2_PRODUT)
			If	SB1->B1_PROD == "C" // Copia
				If cStaDep <> "C" // Se nao for cancelado
					nQtdC := nQtdC + PA2->PA2_QUANT
				Else
					nQtdC := nQtdC + PA2->PA2_QTDANT
				Endif
			ElseIf	SB1->B1_PROD == "R" // Revelacao
				If cStaDep <> "C" // Se nao for cancelado
					nQtdR := nQtdR + PA2->PA2_QUANT
				Else
					nQtdR := nQtdR + PA2->PA2_QTDANT
				Endif
			Endif
		Endif
	Endif
Endif

DbSelectArea("PB8")
DbSetOrder(1)
If MsSeek(xFilial("PB8")+DTOS(dData)+cNumMaq)
	RecLock("PB8",.F.)
	If	nQtdR	<>	0  // Quando for Reprecificacao de Kit, a qtde de revelacao nao e' alterada.
		If cStaDep <> "C" // Se nao for cancelado
			PB8->PB8_REVELA := PB8->PB8_REVELA + nQtdR
		Else
			PB8->PB8_REVELA := PB8->PB8_REVELA + (nQtdR * (-1))
		Endif
	Endif
	If cStaDep <> "C" // Se nao for cancelado
		PB8->PB8_IMPRES := PB8->PB8_IMPRES + nQtdC
	Else
		PB8->PB8_IMPRES := PB8->PB8_IMPRES + (nQtdC * (-1))
	Endif
	dbCommit()
	MsUnlock()
EndIf

RestArea(aArea)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณVerExist  บAutor  ณRonaldo		     บ Data ณ  06/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para verificar se o envelope ja existe para o clienteบฑฑ
ฑฑบ          ณimpedindo assim a verificacao do digito verificador.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 = Numero do envelope                                  บฑฑ
ฑฑบ          ณExpC2 = Codigo do cliente                                   บฑฑ
ฑฑบ          ณExpC3 = Loja do cliente                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerExist(cEnvelope   ,cCodCli   ,cLoja   )

Local lRet := .F.

DbSelectArea("PA1")
DbSetOrder(1)
If MsSeek(xFilial("PA1")+cEnvelope+cCodCli+cLoja) .AND. PA1->PA1_FLGSTA $ "F,U,D,C"
   lRet  := .T.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณKx400VldNuบAutor  ณFernando Machima    บ Data ณ  19/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida numeracao da NCC                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Kx400VldNumNF(cCliente,cLoja)

Local lContinua     := .T.
Local lExiste       := .T.
Local cNumAnterior  := ""
Local cAliasNF      := ""
Local cEspecie      := "NCC"
Local nAltera       := GetMV("MV_ALTNUM",,1)

dbSelectArea("SF1")
dbSetOrder(1)
	
cNumAnterior  := cNumNFDev
cAliasNF	  := "SF1"
	
While lExiste  //Uso do MayIUseCode
   lExiste:=  !aNumNaoExiste(cAliasNF,cSerieDev,cNumNFDev,cCliente,cLoja,cEspecie,"LOJ")
   If lExiste
      cNumNFDev := StrZero(Val(cNumNFDev)+1,TamSX3("F1_DOC")[1])
   Else
      If cNumAnterior <> cNumNFDev
	     If nAltera == 1
		    //" O Numero do Documento foi alterado de: " ### " para: " ### "Numero"
			MsgInfo( OemToAnsi(STR058) + cNumAnterior + OemToAnsi(STR059) + cNumNFDev, OemToAnsi(STR060))
		 ElseIf nAltera == 2
		    //" O documento no.: "  ### " ja existe, confirma alteracao da numeracao para: "
			lContinua := MsgYesNo(OemToAnsi(STR061) + cNumAnterior +OemToAnsi(STR062) + cNumNFDev )
		 ElseIf nAltera == 3
		    //" O documento no.: "  ### " ja existe " ### "Numero do Documento "
			MsgInfo(OemToAnsi(STR061) + cNumAnterior + OemToAnsi(STR063),OemToAnsi(STR064))
			lContinua := .F.
         Else 
		    lContinua  := .T.	
         EndIf
      EndIf
   EndIf
End

Return (lContinua)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณKx400CalcIบAutor  ณFernando Machima    บ Data ณ  19/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula impostos                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Kx400CalcImps(cNumOrc,nDiff,_cImFisc)

Local nC, nE
Local _cSinalProd  := GetMV("MV_SINAPRO")
Local _cSinalTES   := GetMV("MV_SINATES")

Private aHeader  := {}

//Para MV_IMFISC==A naum gera orcamento, logo deve considerar os dados do sinal para 
//o calculo dos impostos
If _cImFisc == "A"
   aImpVarSD1[1] := 1
   aImpVarSD1[2] := nDiff
   aImpVarSD1[3] := nDiff
   aImpVarSD1[4] := 0
   aImpVarSD1[5] := 0
   aImpVarSD1[6] := {}

   SB1->( dbSetOrder(1) )
   SB1->( MsSeek(xFilial("SB1")+_cSinalProd) )
			
   SF4->( dbSetOrder(1) )
   SF4->( MsSeek(xFilial("SF4")+_cSinalTES) )
		    
   If SF4->(Found()) 
      //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  //ณ Disparar rotina para executar o RdMake do c lculo dos Impostos ณ
	  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	  CalcTesxIp("E", nDiff, 0,_cSinalProd,0,1,"RAPIDA")
	  AAdd(aImps,aClone(aImpVarSD1))
   Else
      AAdd(aImps,{0,0,0,0,0,{}})
   EndIf	
Else
   DbSelectArea("SL2")
   DbSetOrder(1)
   If MsSeek(xFilial("SL2")+cNumOrc)

      aImpVarSD1[1] := 1
      aImpVarSD1[2] := nDiff
      aImpVarSD1[3] := nDiff
      aImpVarSD1[4] := 0
      aImpVarSD1[5] := 0
      aImpVarSD1[6] := {}

      SB1->( dbSetOrder(1) )
      SB1->( MsSeek(xFilial("SB1")+SL2->L2_PRODUTO) )
			
      SF4->( dbSetOrder(1) )
      SF4->( MsSeek(xFilial("SF4")+SL2->L2_TES) )
		    
      If SF4->(Found()) 
	     //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	     //ณ Disparar rotina para executar o RdMake do c lculo dos Impostos ณ
	     //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	     CalcTesxIp("E", nDiff, 0,SL2->L2_PRODUTO,0,1,"RAPIDA")
	     AAdd(aImps,aClone(aImpVarSD1))
      Else
	     AAdd(aImps,{0,0,0,0,0,{}})
      EndIf	
   EndIf
EndIf		

For nC := 1 To Len( aImpVarSD1[6] )
   If (nE := aScan( aImpVarSF1,{|x| x[1] == aImpVarSD1[6,nC,8] } )) == 0
      AAdd( aImpVarSF1, { aImpVarSD1[6,nC,8], 0.00, aImpVarSD1[6,nC,2], aImpVarSD1[6,nC,1] } )
	  nE := Len( aImpVarSF1 )
   EndIf
   aImpVarSF1[ nE,2 ] += aImpVarSD1[6,nC,4]
		
   If (nE := aScan( aImpVarSF1,{|x| x[1] == aImpVarSD1[6,nC,9] } )) == 0
      AAdd( aImpVarSF1, { aImpVarSD1[6,nC,9], 0.00, aImpVarSD1[6,nC,2], aImpVarSD1[6,nC,1] } )
	  nE := Len( aImpVarSF1 )
   EndIf
   aImpVarSF1[ nE,2 ] += aImpVarSD1[6,nC,3]
Next nC      

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณKx400GeraNบAutor  ณFernando Machima    บ Data ณ  19/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera NCC                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Kx400GeraNCC(cNumOrc,nDiff,_cImFisc)

Local nPosCpo  := 0
Local nC, nE, nY, nCpo
Local cItemSL2  := ""
Local cParcela  := GetMV("MV_1DUP")
Local cMotivo   := "NOR"
Local cHistorico:= STR066  //"Baixa de Nota de Credito"			 	    
Local cNFOri    := ""
Local cSerOri   := ""
Local cLocal    := ""
Local _cSinalProd  := AllTrim(GetMV("MV_SINAPRO"))
Local _cSinalTES   := GetMV("MV_SINATES")
Local _cSimbMoeda  := AllTrim(GetMv("MV_SIMB1"))
Local _cDescForma  := ""
Local aLivro, aGetBook
Local aBaixa    := {}
Local aDadosTES := {}
Local _lCliPadrao := .T.
Local _lFound     := .F.
Local _dDataVenc
Local _oDlg
Local _lGeraDev   := .F.

Private cNFiscal  := cNumNFDev
Private cSerie    := cSerieDev
Private cEspecie  := "NCC"
//Variavel usada na rotina de Sangria simplificada
Private cCliente  := GetMV("MV_CLIPAD")

lMsErroAuto  := .F.

If _cImFisc == "A"
   aDadosTES  := KxTesDev(_cSinalTES,_cSinalProd,"E")
   DbSelectArea("SB1")
   DbSetOrder(1)
   MsSeek(xFilial("SB1")+_cSinalProd)   
Else
   //Busca os dados do orcamento do sinal
   DbSelectArea("SL2")
   DbSetOrder(1)
   If MsSeek(xFilial("SL2")+cNumOrc)
      While !Eof() .AND. xFilial("SL2")+cNumOrc == SL2->L2_FILIAL+SL2->L2_NUM .AND.;
            !_lFound
         If AllTrim(SL2->L2_PRODUTO) <> _cSinalProd
            DbSkip()
            Loop
         EndIf
         
         cItemSL2 := SL2->L2_ITEM           
         _lFound  := .T.
      End   
   EndIf
   aDadosTES  := KxTesDev(SL2->L2_TES,SL2->L2_PRODUTO,"E")
   cNFOri     := SL2->L2_DOC
   cSerOri    := SL2->L2_SERIE
   cLocal     := SL2->L2_LOCAL
   DbSelectArea("SB1")
   DbSetOrder(1)
   MsSeek(xFilial("SB1")+SL2->L2_PRODUTO)
EndIf   

_lCliPadrao := PA1->PA1_CODCLI+PA1->PA1_LOJA == AllTrim(GetMV("MV_CLIPAD")+GetMV("MV_LOJAPAD"))	   
cCliente    := PA1->PA1_CODCLI

//Se nao for Cliente Padrao, verificar se gera devolucao ou Vale. 
//Se gerar Vale, determinar a data de vencimento 
If !_lCliPadrao
   _lGeraDev  := MsgYesNo(STR080+_cSimbMoeda+;  //"Deseja gerar devolucao no valor de "	    
                 Transform(nDiff,PesqPict("SE1","E1_VALOR"))+STR081+chr(13)+;  //" para o Cliente?"
                 STR082)  //"Caso contrario sera gerado um Vale a ser compensado em venda futura."
   
   If !_lGeraDev   
	   _dDataVenc  := dDatabase
	   @ 196,285 TO 290,460 DIALOG _oDlg TITLE STR077  //"Data Vencimento(Vale)"
	   @ 001,003 TO 027,086
	
	   @ 010,007 SAY STR078 Size 029,008   //"Dt. Vencto"
	   @ 009,037 GET _dDataVenc   VALID (_dDataVenc >= dDatabase) SIZE 045,010
	
	   @ 031,050 BMPBUTTON TYPE 1 ACTION (_oDlg:End())
	   
	   ACTIVATE DIALOG _oDlg CENTERED 
   EndIf
EndIf
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gravar Registro de Devolucao em SD1 e SF1.                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
BEGIN TRANSACTION

Reclock("SF1",.T.)
Replace F1_FILIAL	With xFilial("SF1")
Replace F1_DOC   	With cNumNFDev
Replace F1_DUPL  	With Iif(_lCliPadrao .OR. _lGeraDev,"",cNumNFDev)
Replace F1_SERIE	With cSerieDev
Replace F1_FORNECE 	With PA1->PA1_CODCLI
Replace F1_LOJA	 	With PA1->PA1_LOJA
Replace F1_EMISSAO 	With dDataBase
Replace F1_VALMERC 	With nDiff
Replace F1_VALBRUT 	With nDiff
Replace F1_DTDIGIT 	With dDataBase
Replace F1_TIPO	 	With "D"
Replace F1_ESPECIE 	With "NCC"
Replace F1_FORMUL  	With "S"
Replace F1_MOEDA  	With 1
Replace F1_TIPODOC 	With "04"		

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Grava os Impostos Gerados Atraves da Amarraฦo TesXImpostos ณ
//ณ em SF1                                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤLucasฤู
For nC := 1 To Len( aImpVarSF1 )
   aImpVarSF1[nC,1] := "F1"+Subs(aImpVarSF1[nC,1],3,8)
Next nC
For nC := 1 To Len( aImpVarSF1 )
   If (aImpVarSF1[nC,2] > 0)
      nPosCpo := FieldGet(FieldPos(aImpVarSF1[nC,1]))+aImpVarSF1[nC,2]
	  SF1->( FieldPut( FieldPos( aImpVarSF1[nC,1] ),nPosCpo ) )
   EndIf
Next nC
MsUnLock()
	
Reclock("SD1",.T.)
Replace D1_FILIAL  	With xFilial("SD1")
Replace D1_COD 	 	With SB1->B1_COD
Replace D1_UM		With SB1->B1_UM
Replace D1_GRUPO	With SB1->B1_GRUPO
Replace D1_TIPO	 	With "D"
Replace D1_ORIGLAN	With "LO"
Replace D1_TP		With SB1->B1_TIPO
Replace D1_NUMSEQ  	With ProxNum()
Replace D1_QUANT	With 1
Replace D1_VUNIT	With nDiff
Replace D1_TOTAL	With nDiff
Replace D1_TES 	 	With aDadosTES[1]
Replace D1_CF		With aDadosTES[2]
Replace D1_FORNECE 	With PA1->PA1_CODCLI
Replace D1_LOJA	 	With PA1->PA1_LOJA
Replace D1_DOC 	 	With cNumNFDev
Replace D1_SERIE	With cSerieDev
Replace D1_EMISSAO 	With dDataBase
Replace D1_DTDIGIT 	With dDataBase
Replace D1_SERIE	With cSerieDev
Replace D1_NFORI	With cNFOri
Replace D1_SERIORI 	With cSerOri
Replace D1_ITEMORI  With cItemSL2
Replace D1_NUMCQ   	With xNumCaixa()
Replace D1_LOCAL	With cLocal
Replace D1_ITEM	 	With "0001"
Replace D1_ESPECIE  With "NCC"
Replace D1_FORMUL  	With "S"
Replace D1_TIPODOC 	With "04"			        

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gravar os Impostos variaveis do Roteiro de C lculo...      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Len(aImps) > 0
   For nY := 1 To Len(aImps[1][6])
      aImps[1][6][nY][6] := "D1"+Subs(aImps[1][6][nY][6],3,8)
	  aImps[1][6][nY][7] := "D1"+Subs(aImps[1][6][nY][7],3,8)
	  aImps[1][6][nY][8] := "F1"+Subs(aImps[1][6][nY][8],3,8)
	  aImps[1][6][nY][9] := "F1"+Subs(aImps[1][6][nY][9],3,8)
   Next nY
					
   For nY := 1 To Len(aImps[1][6])
      nCpo  := FieldPos("D1_ALQIMP"+Subst(aImps[1][6][nY][7],10,1))
	  If nCpo > 0
	     If aImps[1][6][nY][3] > 0
		    FieldPut(nCpo,aImps[1][6][nY][2]) //Valor Aliquota
		 EndIf
	  EndIf
	  nCpo  := FieldPos(Alltrim(aImps[1][6][nY][6]))
	  If nCpo > 0
	     FieldPut(nCpo,aImps[1][6][nY][4]) //Valor BASE
	  EndIf
	  nCpo  := FieldPos(Alltrim(aImps[1][6][nY][7]))
	  If nCpo > 0
	     FieldPut(nCpo,aImps[1][6][nY][3]) //Valor imposto
      EndIf
   Next nY
EndIf
MsUnlock()

While SE1->(MsSeek(xFilial("SE1")+cSerieDev+cNumNFDev+cParcela+"NCC"))
   cParcela := CHR(ASC(cParcela)+1)
End
	   
SA1->(DbSetOrder(1))
SA1->(MsSeek(xFilial("SA1")+PA1->PA1_CODCLI+PA1->PA1_LOJA))

//Se o cliente for padrao, nao gerar a NCC, apenas mostrar a tela de sangria simplificada. Caso contrario,
//manter a NCC em aberto para compensar em venda futura
If _lCliPadrao .OR. _lGeraDev
    xNumCaixa()
    _cDescForma  := Posicione("SX5",1,xFilial("SX5")+"24"+_cSimbMoeda,"X5Descri()")
	Kx261Sang(nDiff,.F.,SA6->A6_COD,SA6->A6_AGENCIA,,,_cSimbMoeda,_cDescForma,Space(6),;
	            CriaVar("X5_DESCRI"),dDatabase)
Else
	RecLock("SE1",.T.)
	Replace E1_FILIAL  with xFilial("SE1")
	Replace E1_PREFIXO with cSerieDev
	Replace E1_NUM	   with cNumNFDev
	Replace E1_PARCELA with cParcela
	Replace E1_NATUREZ with STR065    //"NOTA DE CREDITO"
	Replace E1_PORTADO with xNumCaixa()
	Replace E1_AGEDEP  with "."
	Replace E1_CONTA   with "."
	Replace E1_VALOR   with nDiff
	Replace E1_MOEDA   with 1
	Replace E1_SALDO   with E1_VALOR
	Replace E1_TIPO	   with "NCC"
	Replace E1_EMISSAO with dDataBase
	Replace E1_EMIS1   with dDataBase
	Replace E1_VENCTO  with _dDataVenc
	Replace E1_VENCORI with _dDataVenc
	Replace E1_VENCREA with DataValida(_dDataVenc,.T.)
	Replace E1_CLIENTE with PA1->PA1_CODCLI
	Replace E1_LOJA	   with PA1->PA1_LOJA
	Replace E1_NOMCLI  with SA1->A1_NREDUZ
	Replace E1_VLCRUZ  with nDiff
	Replace E1_STATUS  with "A"
	Replace E1_SITUACA With "0"
	Replace E1_ORIGEM  With "KEXA400"
	dbCommit()
	MsUnlock()
EndIf

If Len(aImps) == 0
   AAdd(aImps,{0,0,0,0,0,{}})
EndIf
aLivro := GetBook(@aGetBook, aImps[1], "V", 0, aLivro, "E" )			
		
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gravar Registro nos Livros Fiscais...			           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nC := 2 To Len( aLivro )
   RecLock( "SF3",.T. )
   For nY := 1 To Len( aLivro[1] )
      SF3->( FieldPut(FieldPos(aLivro[1,nY]),aLivro[nC,nY]) )
   Next nY
   Replace F3_FILIAL  With xFilial("SF3")
   Replace F3_FORMUL  With "S"
   Replace F3_SERIE   With cSerieDev   
   Replace F3_CLIEFOR With PA1->PA1_CODCLI
   Replace F3_LOJA    With PA1->PA1_LOJA   
   Replace F3_TIPO    With "D"   
   MsUnLock()
Next nC

END TRANSACTION
FreeUsedCode()

If _lCliPadrao .OR. _lGeraDev
   MsgAlert(STR073+cSerieDev+STR069+cNumNFDev+chr(13)+;
            STR074+_cSimbMoeda+Transform(nDiff,PesqPict("SE5","E5_VALOR")))
            //"Foi gerada a Nota de Credito - Serie "###" Num. "###            
            //"e efetuada a devolucao no valor de " 	     	    
Else 
   MsgAlert(STR073+cSerieDev+STR069+cNumNFDev+chr(13)+;
            STR079+_cSimbMoeda+Transform(nDiff,PesqPict("SE1","E1_VALOR")))
   //"Foi gerada a Nota de Credito - Serie "###" Num. "###
   //" e um Vale no valor de " 	    	    	    
EndIf   

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณKxTesDev  บAutor  ณFernando Machima    บ Data ณ  22/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca TES de devolucao ou o TES de entrada/saida do produto บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KxTesDev(cTES,cProduto,cTipoOper)

Local aTESDev  := {"",""}

SF4->(DbSetOrder(1))
If SF4->(MsSeek(xFilial("SF4")+cTES))
   aTESDev[1]  := SF4->F4_TESDV      
   If SF4->(MsSeek(xFilial("SF4")+SF4->F4_TESDV))
      aTESDev[2]  := SF4->F4_CF
   EndIf   
EndIf
If Empty(aTESDev[1])
   SB1->(DbSetOrder(1))
   If SB1->(MsSeek(xFilial("SB1")+cProduto))
      If cTipoOper == "E"  //entrada
         aTESDev[1]  := SB1->B1_TE
      ElseIf cTipoOper == "S"  //saida
         aTESDev[1]  := SB1->B1_TS
      EndIf                  
   EndIf   
   If Empty(aTESDev[1])
      aTESDev[1]  := GetMV("MV_TESTROC")
   EndIf
   SF4->(DbSetOrder(1))   
   If SF4->(MsSeek(xFilial("SF4")+aTESDev[1]))
      aTESDev[2]  := SF4->F4_CF
   EndIf      
EndIf

Return (aTESDev)

