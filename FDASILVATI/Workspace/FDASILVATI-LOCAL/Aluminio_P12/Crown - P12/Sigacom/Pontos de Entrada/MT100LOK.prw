#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³MT100LOK  ³AUTOR: ³                       ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de entrada para validar o preenchimento do campo     ³±±
±±³          ³ NCM.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Katia Bugov   ³04/06/08³ Revisão Protheus 10                          ³±±
±±³ Luiz Cesar    ³29/03/10³ Projeto Importacao de Latas                  ³±±
±±³ Jose Francisco³25/01/11³ Chamado 201465 bloquear D1_A_TBISS Sem Cod.  ³±±
±±³               ³        ³ Caso calcular ISS na nota                    ³±±
±±³ Alberto       ³27/06/11³ Projeto controle Material de embalagem.      ³±±
±±³               ³        ³ Valida se o TES esta correto.                ³±±
±±³ Claudio Rocha ³15/04/13³ chamado - 267508 - Incluso Alerta para       ³±±
±±³               ³        ³ mostrar qual a correta cfop para frete       ³±±
±±³ Alberto       ³15/04/13³ chamado - 259985 - Tratamento para nao       ³±±
±±³               ³        ³ executar qdo for TOTVS Colaboracao           ³±±
±±³ Alex Borges   ³18/09/14³ chamado - 305209 - Alteração da validação do ³±±
±±³               ³        ³ campo D1_A_TBISS para validade o preenchimento±±
±±³               ³        ³ de acordo com a CFOP.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³29/09/14³ VALIDA SE A ESPECIE E DE SERVICO PARA QUANDO ³±±
±±³               ³        ³ A CFOP FOR DE SERVICO. Chamado: 305885       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³14/04/15³ chamado - 319263 - Validação do almoxarifado ³±±
±±³               ³        ³ de nota fiscal de devolução, quando for      ³±±
±±³               ³        ³ inserido pelo usuario.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³24/08/15³ PARA ESPECIE NFPS/NFS E RPS OBRIGA A CFOP    ³±±
±±³               ³        ³ "1100" OU "2100". Chamado:  327026           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Luiz Cesar  ³23/02/16³ Criar nova opção de Geração de Ordem de Produção³±±
±±³            ³        ³ através da TM 017 CH: 341902                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³24/03/17³ Solicita o Preenchimento do campo Pref.      ³±±
±±³               ³        ³ Servic. para itens que tem ISS.Chamado:361531³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT100LOK()

Local _nPosDel  := Len(aHeader) + 1
Local _cEspnf   := "" // RICARDO LIMA - 29/09/14
Local _NatNfISS := AllTrim( MaFisRet(,"NF_NATUREZA") )
Local _VldMun   := GETMV("CE_VLDMUN")

*----------------------------------------------------------------------------------------------------------*
* Alberto - 15/04/13 - Nao executar quando for TOTVS Colaboracao                                          	*
*----------------------------------------------------------------------------------------------------------*
If ALLTRIM(FUNNAME()) $ "MATA103/ALUEST11"
	_cNCM := Ascan(aHeader, {|x| alltrim(x[2])=="D1_A_NCM"})
	
	// Jose Francisco³25/01/11³ Chamado 201465
	
	_cTbIss := Ascan(aHeader, {|x| alltrim(x[2])=="D1_A_TBISS"})
	
	/*IF SM0->M0_CODIGO+SM0->M0_CODFIL == "0102"
		If SED->ED_CALCISS = 'S'
			If (Empty(Acols[n,_cTbIss]) .or. Alltrim(Acols[n,_cTbIss])=='.' .or.  Alltrim(Acols[n,_cTbIss])==' ') .And. !aCols[n,_nposDel]
				MsgStop(" Codigo Tabela ISS nao Informado!","Atencao !")
				Return(.F.)
			Endif
		Endif
	Endif*/ // Alex Borges - 18/09/14 -  chamado - 305209
	
	// Alex Borges - 18/09/14 -  chamado - 305209
	// Verifica se o campo D1_A_TBISS esta preenchido se a CFOP foi de servico
	_cCFOP := Ascan(aHeader, {|x| alltrim(x[2])=="D1_CF"})
	If (substr(Alltrim(Acols[n,_cCFOP]),2,3) $ '100')
		If (Empty(Acols[n,_cTbIss]) .or. Alltrim(Acols[n,_cTbIss])=='.' .or.  Alltrim(Acols[n,_cTbIss])==' ') .And. !aCols[n,_nposDel]
			MsgStop(' Para CFOP '+Alltrim(Acols[n,_cCFOP])+' precisa preencher o campo "Tabela ISS"!',"Atencao !")
			Return(.F.)
		Endif
		// RICARDO LIMA - 29/09/14
		_cEspnf := Alltrim(Posicione("SX5",1,xFilial("SX5")+"42" + CESPECIE,"X5_DESCRI"))
		IF ! "SERVICO" $ _cEspnf 
			MsgStop(' Para CFOP '+Alltrim(Acols[n,_cCFOP])+', Precisa preencher uma Especie de Documento de Serviços!',"Atencao !")
			Return(.F.)
		ENDIF
	EndIf
	//-------------------------------------
	// RICARDO LIMA - 24/08/15
	If alltrim(CESPECIE) = "NFPS" .OR. alltrim(CESPECIE) = "NFS" .OR. alltrim(CESPECIE) = "RPS" 
	  IF substr(Alltrim(Acols[n,_cCFOP]),2,3) <> '100'
	  	MsgStop('Para a Especie: ' + alltrim(CESPECIE) + ', Você Precisa usar uma TES com a CFOP:  "1100" ou "2100", Qualquer Dúvida Consulte o setor Fiscal.',"Atencao !")
	  	Return(.F.)
	  ENDIF
	ENDIF
	//
	
	_nPosProduto := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="D1_COD"})
	_cProd       := aCols[n,_nPosProduto]
	_cPosTes     := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="D1_TES"})
	_cTes        := aCols[n,_cPosTes]
	
	// 29/03/2010 - Luiz Cesar - Projeto Importacao de Latas
	_cProdExt    := ALLTRIM(GETMV("CE_PRODEXT"))
	
	If empty(Acols[n,_cNCM]) .and. !aCols[n,_nposDel]
		MsgStop("Atencao !"," Nao foi informado o conteudo dos itens NCM !")
		Return(.f.)
	Endif
	
	// 29/03/2010 - Luiz Cesar - Projeto Importacao de Latas
	SF4->(dbsetorder(1))
	
	if SF4->(dbseek(xfilial("SF4")+_cTes)) .and. !aCols[n,_nposDel]
		
		if SF4->F4_CRWGEOP="4" .and. substr(_cProd,1,2)$_cProdExt
			SG1->(dbsetorder(2))
			if !SG1->(dbseek(xfilial("SG1")+_cProd))
				Alert("Estrutura nao cadastrada para operacao com produto externo...") // verificar mensagem
				Return(.f.)
			elseif !substr(SG1->G1_COD,1,2)$_cProdExt   // Produto pai deve atender a configuracao de produto externo
				Alert("Produto pai nao atende a configuracao de produto externo...") // revisar mensagem
				Return(.f.)
			endif
		elseif SF4->F4_CRWGEOP="4" .and. !substr(_cProd,1,2)$_cProdExt
			Alert("A TM 016 e' permitida apenas para produto externo...") // revisar mensagem
			Return(.f.)
        // Luiz Cesar - 24/02/2016 - chamado 341902
		elseif SF4->F4_CRWGEOP="5"
			SG1->(dbsetorder(1))
			if !SG1->(dbseek(xfilial("SG1")+_cProd))
				Alert("Estrutura nao cadastrada para operacao com produto de transferencia...") // verificar mensagem
				Return(.f.)
			endif	
		endif
		
		*------------------------------------------------------*
		* Alberto - 27/06/11 - Projeto Controle Mat.Embalagem  *
		*------------------------------------------------------*
		_cFlagME  := GetMv("CE_FLAGME") //Alberto 14/06/11 - Projeto controle mat.embalagem(parametro que identifica se a rotina sera utilizada na filial)
		_cAlmTran  := ALLTRIM(GETMV("CE_ALMTRAN")) //(Codigo do almoxarifado em transito do EIC)
		_cLocal:= Ascan(aHeader, {|x| alltrim(x[2])=="D1_LOCAL"})
		If _cFlagME = "S"
			If cTipo $"N/D/B"  //Só verifica se a nota for tipo Normal,Devolucao ou Beneficiamento. Obs.: ctipo é uma variavel interna do Protheus
				If !Acols[n,_cLocal] $_cAlmTran  //Só verifica se o almoxarifado nao for o almox. em transito do EIC
					//Verifica se o codigo do produto consta na tabela PBZ- Kit Material Embalagem
					PBZ->(DbGOTOP())
					_lMatEmb =.f.
					While !PBZ->(Eof())  .and. !_lMatEmb
						If PBZ->(PBZ_A_PAL) = _cProd
							_lMatEmb =.t.
						Endif
						If PBZ->(PBZ_A_FOL) = _cProd
							_lMatEmb =.t.
						Endif
						If PBZ->(PBZ_A_QUA) = _cProd
							_lMatEmb =.t.
						Endif
						PBZ->(DbSkip())
					End
					If _lMatEmb .AND. SF4->F4_A_MOVEM $ " /1" //Se encontrou o codigo como material de embalagem
						Alert("Produto "+alltrim(_cProd) +" faz parte do controle material de emblagem, porem o campo Tipo Mov.Emb. no cadastro de TES nao esta preenchido.Entrar em contato com depto fiscal.")
						Return(.f.)
					Endif
				Endif
				//Alex Borges - 14/04/15 - chamado 319263
				If !l103Auto // Verifica se for digitado pelo usuario ou execauto
					If SF4->F4_CRWGEOP = "2" // Gera movimento 015
						If Acols[n,_cLocal] <> "40"
							//  Atualiza o almoxarifado de devolução
							Acols[n,Ascan(aHeader, {|x| alltrim(x[2])=="D1_LOCAL"})] := "40"
						EndIf
					EndIf
				EndIf				
			Endif
		Endif
		*---------------------------------------------------------------------*
		* Alberto - 27/06/11 - Projeto Controle Mat.Embalagem(FIM ALTERACAO)  *
		*---------------------------------------------------------------------*
		
	endif
	
	*----------------------------------------------------------------------------------------------------------*
	* Claudio Rocha - 15/04/13 - Checar a CFOP das notas de frete para que sejam 1352 para sp e 2352 para fora sp 			*
	*----------------------------------------------------------------------------------------------------------*
	If Funname() == 'MATA103'
		cEst	:= POSICIONE("SA2",1,xFilial("SA2")+cA100For+cLoja,"A2_EST")
		nPos	:= ASCAN(AHEADER,{|X|ALLTRIM(UPPER(X[2]))=="D1_CF"})
		Do Case
			Case AllTrim(cEspecie) == 'CTE' .And. cEst == "SP"
				If nPos > 0 .And. aCols[n][nPos] <> '1352'
					MsgAlert("CFOP está Errada a Correta seria 1352, favor alterar!")
				EndIf
			Case AllTrim(cEspecie) == 'CTE' .And. cEst <> "SP"
				If nPos > 0 .And. aCols[n][nPos] == '1352'
					MsgAlert("CFOP está Errada a Correta seria 2352, favor alterar!")
				EndIf
				
		EndCase
	EndIf
Endif

// Ricardo Lima - 24/03/17
IF _VldMun
 IF !EMPTY(_NatNfISS)
  DbSelectArea("SED") 
  DbSetOrder(1)
  IF DbSeek( xFilial("SED") + _NatNfISS )
   if SED->ED_CALCISS = 'S' 
    if empty( aCols[n][ASCAN(AHEADER,{|X|ALLTRIM(UPPER(X[2]))=="D1_A_PRFSR"})] )
     MsgAlert("Para Itens com Calculo de ISS, Você precisa Preencher a Cidade da Prestação do Serviço na Linha do Item.")
     Return(.f.)
    endif
   endif
  ENDIF
 ENDIF
ENDIF

Return(.t.)
