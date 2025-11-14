#include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³MT100TOK  ³AUTOR: ³Jose Francisco         ³DATA: ³27/01/11  ³±±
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
±±³ Jose Francisco³27/01/11³ Chamado 201465 bloquear D1_A_TBISS Sem Cod.  ³±±
±±³               ³        ³ Caso calcular ISS na nota                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³26/03/12³ Chamado 240823 validar especie das notas de  ³±±
±±³               ³        ³ servico. Projeto SPED PIS COFINS.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³26/03/12³ Chamado 240821 validar especie das notas de  ³±±
±±³               ³        ³ transporte. Projeto SPED PIS COFINS.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis Alberto  ³03/05/12³ Chamado 242552 validar valores do PIS COFINS ³±±
±±³               ³        ³ na inclusao da nf entrada. Validacao dos     ³±±
±±³               ³        ³ valores via retencao e via apuracao.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto (MRC)  ³09/05/12³ Chamado 243507 - Criacao de parametro para   ³±±
±±³               ³        ³tolerancia no calculo da validacao dos valores³±±
±±³               ³        ³PIS COFINS.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto (MRC)  ³10/05/12³ Chamado 243764 - Tratamento ref. ao tipo da  ³±±
±±³               ³        ³nota       no calculo da validacao dos valores³±±
±±³               ³        ³PIS COFINS.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto (MRC)  ³21/09/12³ Chamado 252914 - Alteracao na validacao da   ³±±
±±³               ³        ³base de calculo do COFINS que passou a ter duas±±
±±³               ³        ³aliquotas na mesma nota.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe  (MRC)  ³14/11/12³ Projeto A017/12 - 1) Valida se a condicao de ³±±
±±³               ³Chamado ³pagto eh a mesma em todos os PCs usados NF.   ³±±
±±³               ³258041  ³ 2) Valida se a condicao de pagto informado na³±±
±±³               ³        ³NF eh a mesma da cadastrada nos pedidos de    ³±±
±±³               ³        ³compras utilizados na NF				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane      ³07/06/13³ Chamado 268888 - Nao executar no SPEDNFE     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³05/03/14³ Chamado 290693 - Caso o grupo de produto for ³±±
±±³               ³        ³ por pauta não validar as aliquotas de        ³±±
±±³               ³        ³ PIS/COFINS                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³24/06/14³Pedidos com Condicao de Pagamento diferente   ³±±
±±³               ³        ³Chamado: 299432                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³23/10/14³valida cnpj da chave da nota com o            ³±±
±±³               ³        ³cliente/fornecedor  usado , Chamado: 307888   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³11/12/14³ ajuste para nova lei de retencao de pis      ³±±
±±³               ³        ³ cofins e ajuste na margen de tolerancia      ³±±
±±³               ³        ³ Chamado: 311311                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³05/02/15³ NAO VALIDA CHAVE NF-E QUANDO UF FOR EX       ³±±
±±³               ³        ³ Chamado: 314200                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³24/02/15³ Chamado 315600 Correção do problema de       ³±±
±±³               ³        ³ inutilizacao de numeracao de Nota Fiscal     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³28/12/15³ Chamado: 337950, Valida chave de CTE         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³08/01/16³ Validacao de digito verificador da chave nf-e³±±
±±³               ³        ³ Chamado: 335968                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³23/03/16³ Validacao da serie da nota com a chave nf-e  ³±±
±±³               ³        ³ Chamado: 343489                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³04/04/16³ Nao faz validacao da chave nf-e para processo³±±
±±³               ³        ³ PIA, Chamado: 344573                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³03/06/16³ Chamado 343489. ajuste na validacao da serie ³±±
±±³		 	      ³        ³ da nota fiscal                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³24/10/16³ Chamado 343489. ajuste na validacao da serie ³±±
±±³		 	      ³        ³ da nota fiscal                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT100TOK()

Local _nPosDel	:= Len(aHeader) + 1
Local _lRet     := .T.
Local _cCondPg  := ""
Local _aAreaSC7 := SC7->(GetArea()) 
Local lValidaPisCof := .T. //Alex Borges - Chamado 290693
Local _cChvNFe := ""   // RICARDO LIMA - 23/10/14
Local _nCnpj := ""  // RICARDO LIMA - 11/12/14
Local _nMRGTol := 0 // RICARDO LIMA - 11/12/14

// RICARDO LIMA - 08/01/16
private _Peso := {4,3,2,9,8,7,6,5,4,3,2,9,8,7,6,5,4,3,2,9,8,7,6,5,4,3,2,9,8,7,6,5,4,3,2,9,8,7,6,5,4,3,2}
private _Num  := {}
private _soma := 0  
private _result := 0

Public _lNOpLogistico := .T.


if cTipo $ 'D|B'

 _lNOpLogistico := if(Posicione('SA1',1,xFilial("SA1") + CA100FOR + CLOJA,"A1_A_OPER") <> "" ,.F.,.T.)   // RICARDO LIMA - 03/06/16 | 24/10/16

Else
	_lNOpLogistico := .T.
ENDIF


*--------------------------------------------*
* Alterado por Cristiane em 07/06/13              *
*--------------------------------------------*

If !Alltrim(FUNNAME()) $ "ALUEST11/GFEA065/GFEA066/GFEA118/SPEDNFE" // Ricardo Lima - 04/04/16

*--------------------------------------------*

 _cNCM   := Ascan(aHeader, {|x| alltrim(x[2])=="D1_A_NCM"})
 _cTbIss := Ascan(aHeader, {|x| alltrim(x[2])=="D1_A_TBISS"})
 _nCFOP  := Ascan(aHeader, {|x| alltrim(x[2])=="D1_CF"}) //Alberto - 26/03/12 - Validacao da especie para nfs de servico
 _nPosPC := Ascan(aHeader, {|x| alltrim(x[2])=="D1_PEDIDO"}) //Felipe - 14/11/12 - Posicao do campo pedido de compra
 _nPosProd := Ascan(aHeader, {|x| alltrim(x[2])=="D1_COD"}) //Alex Borges 07/03/2014 - Chamado 290693

 _cEspServ  := GETMV("CE_ESPSERV") //"NFS/NFPS/RPS"  //Alberto - 26/03/12 - Validacao da especie para nfs de servico
 _cCfopServ := GETMV("CE_CFOPSER")  //"1124/2124/1933/2933/1100/2100" //Alberto - 26/03/12 - Validacao da especie para nfs de servico
 _cEspFrete := GETMV("CE_ESPFRET") //"CA/CTA/CTE/CTR"  //Alberto - 26/03/12 - Validacao da especie para nfs de servico
 _cCfopFret := GETMV("CE_CFOPFRE") //"1352/2352" //Alberto - 26/03/12 - Validacao da especie para nfs de servico
 _nMRGTol   := GETMV("CE_MRGTOL") //0,30  //Alberto - 09/05/12 - Parameto de tolerancia para o calculo do PIS COFINS
 For _nX := 1 to Len(Acols)
	IF SM0->M0_CODIGO+SM0->M0_CODFIL == "0102"
		If SED->ED_CALCISS = 'S'
			If (Empty(Acols[_nX,_cTbIss]) .or. Alltrim(Acols[_nX,_cTbIss])=='.' ) .and. !aCols[_nX,_nposDel]
				MsgStop(" Codigo Tabela ISS nao Informado!","Atencao !")
				_lRet := .F.
				Return(_lRet)
			Endif
		Endif
	Endif
	
	If (Empty(Acols[_nX,_cNCM])   .or. Acols[_nX,_cNCM]=='' ) .and. !aCols[_nX,_nposDel]
		MsgStop("Atencao !"," Nao foi informado o conteudo dos itens NCM !")
		_lRet := .F.
		Return(_lRet)
	Endif
	//Alberto - 26/03/12 - Validacao da especie para nfs de servico
	If ALLTRIM(Acols[_nX,_nCFOP])$_cCfopServ
		If !alltrim(cespecie) $ _cEspServ
			If !aCols[_nX,_nposDel]
				ALERT("Para notas fiscais que utilizam CFOP "+_cCfopServ+ " deverá ser utilizada uma das seguintes especies de nf:"+_cEspServ)
				_lRet := .F.
				Return(_lRet)
			Endif
		Endif
	Endif
	//Alberto - 26/03/12 - Validacao da especie para nfs conhecimento de frete
	If ALLTRIM(Acols[_nX,_nCFOP])$_cCfopFret
		If !alltrim(cespecie) $ _cEspFrete
			If !aCols[_nX,_nposDel]
				ALERT("Para notas fiscais que utilizam CFOP "+_cCfopFret+ " deverá ser utilizada uma das seguintes especies de nf:"+_cEspFrete)
				_lRet := .F.
				Return(_lRet)
			Endif
		Endif
	Endif
		
	//Felipe MRC - 14/11/12 - Valida se os PCs de todos os itens possuem a mesma condicao de pagamento
	If !aCols[_nX,_nPosDel] .AND. !Empty(aCols[_nX,_nPosPC]) //Se a linha nao esta deletada e se foi informado um PC
		If Empty(_cCondPg) //Se for o primeiro PC encontrado
			//Posiciona no PC do primeiro item da NF
			dbSelectArea("SC7")
			dbSetOrder(1)
			dbSeek( xFilial("SC7") + aCols[_nX,_nPosPC] )
			_cCondPg := SC7->C7_COND //Salva a condicao de pagamentto do primeiro PC
		Else
			//Posiciona nos PCs dos demais itens da NF
			dbSelectArea("SC7")
			dbSetOrder(1)
			dbSeek( xFilial("SC7") + aCols[_nX,_nPosPC] )
			If Alltrim(_cCondPg) <> Alltrim(SC7->C7_COND)  //Compara se a condicao de pagamento eh diferente 
				Aviso("Inconsistência" , "Pedidos utilizados possuem condições de pagamentos diferentes. A inclusão da NF vai Gerar Divergencia. Favor verificar!" , {"OK"})
				//_lRet := .F.
				_lDifCondVenc := .T. // Ricardo Lima - 24/06/14
				//RestArea(_aAreaSC7)
				//Return(_lRet)
			EndIf
		EndIf
		
	EndIf	
	
	//Alex Borges - Chamado 290693 
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+aCols[_nX,_nPosProd])
    _cPauta   := Posicione("SBM",1,xFilial("SBM")+SB1->B1_GRUPO, "BM_A_PCPTA")
    If _cPauta == 'S'
		lValidaPisCof := .F.
	 EndIf	 	 	 
	
 Next _nX

 //Felipe MRC - 14/11/12 - Valida se condicao de pagamento do PC eh a mesma da NF
 If _lRet .AND. !Empty(_cCondPg)
	If Alltrim(_cCondPg) <> Alltrim(cCondicao)
		Aviso("Inconsistência" , "A condição de pagamento informada na NF é diferente da condição cadastrada no(s) pedido(s) utilizado(s). Favor verificar!" , {"OK"})
		//_lRet := .F.
		_lDifCondVenc := .T. // Ricardo Lima - 24/06/14
		//RestArea(_aAreaSC7)
		//Return(_lRet)	
	EndIf
 EndIf

 //Alberto - 03/05/12 - Validar impostos da nf (Pis Cofins)
 //Alberto - 10/05/12 - Tratamento referente ao tipo da nota
 If Alltrim(FUNNAME()) $ "MATA103/MATA116" .AND. lValidaPisCof  //Alex Borges - Chamado 290693 
 //If Alltrim(FUNNAME()) $ "MATA103/MATA116" 
 
	IF  !cTipo $ "B/D"
		
		_nBaseCofA :=0
		_nAliqCofA :=0
		_nValCofA  :=0
		_nBasePISA :=0
		_nAliqPisA :=0
		_nValPisA  :=0
		_nBaseCofR :=0
		_nAliqCofR :=0
		_nValCofR  :=0
		_nBasePISR :=0
		_nAliqPisR :=0
		_nValPisR  :=0
		_nBasCofAT :=0  //Alberto - 21/09/12 - Alteracao da validacao base do pis cofins
		_nBasPisAT :=0  //Alberto - 21/09/12 - Alteracao da validacao base do pis cofins
		
		_cEOL := CHR(13)+CHR(10)
		_aRet := MaFisRet(,'NF_IMPOSTOS')  //Funcao que retorna um array com o conteudo da aba impostos da nf
		//Composicao do array
		//	_aret[n,1] = Tipo do imposto. CF2,PS2,IPI, etc
		//	_aRet[n,2] = Descricao. COFINS - Via apuracao
		//	_aRet[n,3] = Base de calculo
		//	_aRet[n,4] = Aliquota
		//	_aRet[n,5] = Imposto
		For _n:= 1 to Len(_aRet)
			
			If ALLTRIM(_aRet[_n,1]) ='CF2'  //CF2 = Cofins-Via apuracao
				_nBaseCofA := _aRet[_n,3]
				_nAliqCofA := _aRet[_n,4]
				_nValCofA  := _aRet[_n,5]
				_nBasCofAT += _aRet[_n,3] //Alberto - 21/09/12 - Alteracao da validacao base do pis cofins
			Endif
			If ALLTRIM(_aRet[_n,1]) ='PS2'  //PS2= PIS-Via apuracao
				_nBasePisA := _aRet[_n,3]
				_nAliqPisA := _aRet[_n,4]
				_nValPisA  := _aRet[_n,5]
				_nBasPisAT += _aRet[_n,3]//Alberto - 21/09/12 - Alteracao da validacao base do pis cofins
			Endif
			If ALLTRIM(_aRet[_n,1]) ='COF'  //COF = Cofins-Via retencao
				_nBaseCofR := _aRet[_n,3]
				_nAliqCofR := _aRet[_n,4]
				_nValCofR  := _aRet[_n,5]
			Endif
			If ALLTRIM(_aRet[_n,1]) ='PIS'  //PS2= PIS-Via retencao
				_nBasePisR := _aRet[_n,3]
				_nAliqPisR := _aRet[_n,4]
				_nValPisR  := _aRet[_n,5]
			Endif
			If ALLTRIM(_aRet[_n,1]) ='ICM' // Ricardo Lima - 04/07/2014
				_nAliqI := _aRet[_n,4]
			EndIf
		Next _n
		//RICARDO LIMA - 11/12/14				
		_nCnpj := Posicione('SA2',1,xFilial("SA2") + CA100FOR + CLOJA,"A2_CGC")
		
		_cQuery := " SELECT D1_COD, SUM(D1_BASEPIS) D1_BASEPIS, SUM(D1_VALPIS) D1_VALPIS, SUM(D1_BASECOF) D1_BASECOF, SUM(D1_VALCOF) D1_VALCOF, SUM(D1_BASECSL) D1_BASECSL, SUM(D1_VALCSLL) D1_VALCSLL "
		_cQuery += " FROM "+ RetSqlName("SD1") +" WHERE D1_FORNECE IN ( "
		_cQuery += " SELECT A2_COD FROM "+ RetSqlName("SA2") +" WHERE A2_CGC = '"+ _nCnpj +"' AND D_E_L_E_T_ = ' ' ) "
		_cQuery += " AND D1_EMISSAO BETWEEN '"+ str(year(date()),4) + Alltrim(Str(Month(date()))) +"01' AND '"+ str(year(date()),4)+ Alltrim(Str(Month(date()))) +"31' AND D1_COD = '"+ aCols[n,_nPosProd] +"' "
		_cQuery += " AND D_E_L_E_T_ = ' ' "
		_cQuery += " GROUP BY D1_COD "
		
		If SELECT("TSD1") <> 0
			TSD1->(dbCloseArea())
		EndIf

		_cQuery := ChangeQuery(_cQuery)
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, _cQuery ), "TSD1", .F., .T. )		
		//

//		If _nBaseCofA <> _nBasePisA
		If _nBasCofAT <> _nBasPisAT //Alberto - 21/09/12 - Alteracao da validacao base do pis cofins
			_cMensagem:="Base de calculo do PiS via Apuracao está diferente da base de calculo do COFINS. Verificar aba impostos"+_cEOL
			_cMensagem+="Base de calculo PIS = " + alltrim(STR(_nBasPisAT))+_cEOL
			_cMensagem+="Base de calculo COFINS = " + alltrim(STR(_nBasCOFAT))
			ALERT(_cMensagem)
			_lRet := .F.
		Endif
		//Alberto - 09/05/12 - Tratamento de tolerancia na validacao do PIS COFINS
		If Abs(Round((_nBaseCofA * _nAliqCofA)/100,2) - _nValCofA) > Abs(Round((_nValCofA * _nMrgTol) /100,2))   //_nMrgTol // Ricardo Lima - 11/12/14
			_cMensagem:="Base de calculo Cofins Apuracao multiplicado pela aliquota do cofins nao bate com o imposto. Verificar aba impostos"+_cEOL
			_cMensagem+="Base de Calculo Cofins = "+alltrim(str(_nBaseCofA))+_cEol
			_cMensagem+="Aliquota Cofins = "+alltrim(str(_nAliqCofA))+_cEol
			_cMensagem+="Valor Cofins = "+alltrim(str(_nValCofA))+_cEol
			_cMensagem+="Valor correto = "+alltrim(str(Round((_nBaseCofA * _nAliqCofA)/100,2)))+_cEol
			_cMensagem+="Margem de tolerancia = "+alltrim(str(_nMrgTol))+_cEol
			ALERT(_cMensagem)
			_lRet := .F.
		Endif
		If Abs(Round((_nBasePisA * _nAliqPisA)/100,2) - _nValPisA) > Abs(Round((_nValPisA * _nMrgTol) /100,2)) //_nMrgTol // Ricardo Lima - 11/12/14
			_cMensagem:="Base de calculo do PIS Apuracao multiplicado pela aliquota do PIS nao bate com o imposto. Verificar aba impostos"+_cEOL
			_cMensagem+="Base de Calculo PIS = "+alltrim(str(_nBasePisA))+_cEol
			_cMensagem+="Aliquota PIS = "+alltrim(str(_nAliqPisA))+_cEol
			_cMensagem+="Valor PIS = "+alltrim(str(_nValPisA))+_cEol
			_cMensagem+="Valor correto = "+alltrim(str(Round((_nBasePisA * _nAliqPisA)/100,2)))+_cEol
			_cMensagem+="Margem de tolerancia = "+alltrim(str(_nMrgTol))+_cEol
			ALERT(_cMensagem)
			_lRet := .F.
		Endif
		If _nBaseCofR <> _nBasePisR
			_cMensagem:="Base de calculo do PiS via retencao está diferente da base de calculo do COFINS. Verificar aba impostos"+_cEOL
			_cMensagem+="Base de calculo PIS = " + alltrim(STR(_nBasePisR))+_cEOL
			_cMensagem+="Base de calculo COFINS = " + alltrim(STR(_nBaseCOFR))
			ALERT(_cMensagem)
			_lRet := .F.
		Endif
		If Abs(Round((_nBaseCofR * _nAliqCofR)/100,2) -_nValCofR) > Abs(Round((_nValCofR * _nMrgTol) /100,2)) //_nMrgTol // Ricardo Lima - 11/12/14
			If Abs(Round(( (_nBaseCofR + TSD1->D1_BASECOF ) * _nAliqCofR)/100,2) -_nValCofR) > Abs(Round((_nValCofR * _nMrgTol) /100,2)) // RICARDO LIMA - 11/12/14
			_cMensagem:="Base de calculo Cofins via retencao multiplicado pela aliquota do cofins nao bate com o imposto. Verificar aba impostos"+_cEOL
			_cMensagem+="Base de Calculo Cofins = "+alltrim(str(_nBaseCofR))+_cEol
			_cMensagem+="Aliquota Cofins = "+alltrim(str(_nAliqCofR))+_cEol
			_cMensagem+="Valor Cofins = "+alltrim(str(_nValCofR))+_cEol
			_cMensagem+="Valor correto = "+alltrim(str(Round((_nBaseCofR * _nAliqCofR)/100,2)))+_cEol
			_cMensagem+="Margem de tolerancia = "+alltrim(str(_nMrgTol))+_cEol
			// RICARDO LIMA - 11/12/14
			_cMensagem += " Essa Diferença Pode Acontecer por Causa da Nova Lei de Retenção de Impostos por Filiais, Deseja Continuar? " + _cEol
			 If !MsgYesNo(_cMensagem ,"AVISO")
			 //ALERT(_cMensagem)
			 _lRet := .F.
			 ENDIF
			ENDIF
		Endif
		If Abs(Round((_nBasePisR * _nAliqPisR)/100,2) - _nValPisR) > Abs(Round((_nValPisR * _nMrgTol) /100,2)) //_nMrgTol // Ricardo Lima - 11/12/14
			IF Abs(Round(( (_nBasePisR + TSD1->D1_BASEPIS) * _nAliqPisR)/100,2) - _nValPisR) > Abs(Round((_nValPisR * _nMrgTol) /100,2)) // RICARDO LIMA - 11/12/14 			
			_cMensagem:="Base de calculo do PIS via retencao multiplicado pela aliquota do PIS nao bate com o imposto. Verificar aba impostos"+_cEOL
			_cMensagem+="Base de Calculo PIS = "+alltrim(str(_nBasePisR))+_cEol
			_cMensagem+="Aliquota PIS = "+alltrim(str(_nAliqPisR))+_cEol
			_cMensagem+="Valor PIS = "+alltrim(str(_nValPisR))+_cEol
			_cMensagem+="Valor correto = "+alltrim(str(Round((_nBasePisR * _nAliqPisR)/100,2)))+_cEol
			_cMensagem+="Margem de tolerancia = "+alltrim(str(_nMrgTol))+_cEol
			// RICARDO LIMA - 11/12/14
			_cMensagem += " Essa Diferença Pode Acontecer por Causa da Nova Lei de Retenção de Impostos por Filiais, Deseja Continuar? " + _cEol
			 If !MsgYesNo(_cMensagem ,"AVISO")
			  //ALERT(_cMensagem)
			  _lRet := .F.
			 endif
			ENDIF
		Endif
	Endif
 Endif
 
 //Restaura a area do alias SC7
 RestArea(_aAreaSC7) 
 
Endif

//Alex Borges - 24/02/15 - Chamado 315600
If !Alltrim(FUNNAME()) $ "ALUEST11/GFEA065/GFEA066/GFEA118/SPEDNFE" // Ricardo Lima - 04/04/16
	// RICARDO LIMA - 23/10/14
	IF alltrim(cEspecie) $ "SPED|CTE" .AND. cFormul <> "S" .AND. cUfOrig <> "EX" // RICARDO LIMA - 05/02/15 // Ricardo Lima - 28/12/15
	 _cChvNFe := aNFEDanfe[13]
	 
	 If Empty(_cChvNFe) .OR. Len(Alltrim(_cChvNFe)) <> 44
		_lRet := .F.
		Aviso( "Chave da NFe" , "Informe a chave válida da NF-e !!!" , {"&Ok"} )
	 EndIf
	 //Alberto - 03/05/2012 - Chamado 242.552 -Validacao da chave da nf-e
	 //Composicao da chave  
	 _cEOL   := CHR(13)+CHR(10)
	 _cUF    := substr(_cChvNfe,1,2)
	 _cAAMM  := substr(_cChvNfe,3,4)
	 _cCNPJ  := substr(_cChvNfe,7,14)
	 _cModelo:= substr(_cChvNfe,21,2)
	 _cSerie := substr(_cChvNfe,23,3)
	 _cNumNFE:= substr(_cChvNfe,26,9)
	 _cForma := substr(_cChvNfe,35,1)
	 _cCodNum:= substr(_cChvNfe,36,43)
	 _cDigVer:= substr(_cChvNfe,44,1)
	 If CTIPO $ "B/D"      
	   _cCNPJF1:=  GetAdvFVal("SA1","A1_CGC",XFILIAL("SA1") + CA100FOR + CLOJA,1,"")
	   //RICARDO LIMA - 23/10/14
	   IF cFormul <> "S"
	    If _cCNPJ <> _cCNPJF1
			_lRet := .F.
		    _cMensagem:="CNPJ da nota fiscal digitada na chave invalida(posicao 7 a 20). Informar chave válida."+_cEOL
		    _cMensagem+="CNPJ da nota = " + alltrim(_cCNPJF1)+" - CNPJ na chave = "+ alltrim(_cCNPJ)+ _cEOL
			ALERT(_cMensagem)
	    Endif
	   ENDIF
	   //     
	 Else
	   _cCNPJF1:=  GetAdvFVal("SA2","A2_CGC",XFILIAL("SA2")+ CA100FOR + CLOJA,1,"")     
	   If _cCNPJ <> _cCNPJF1
			_lRet := .F.
		    _cMensagem:="CNPJ da nota fiscal digitada na chave invalida(posicao 7 a 20). Informar chave válida."+_cEOL
		    _cMensagem+="CNPJ da nota = " + alltrim(_cCNPJF1)+" - CNPJ na chave = "+ alltrim(_cCNPJ)+ _cEOL
			ALERT(_cMensagem)
	   Endif 
	 Endif                                                         
	
	 If _cNumNFE<> CNFISCAL
		_lRet := .F.
	    _cMensagem:="Numero da nota fiscal digitada na chave invalida(posicao 26 a 34). Informar chave válida."+_cEOL
	    _cMensagem+="Numero da nota = " + alltrim(CNFISCAL)+" - Numero da nota na chave = "+ alltrim(_cNumNFE)+ _cEOL  // Ricardo Lima - 28/12/15
		ALERT(_cMensagem)
	 Endif
	
	 // Ricardo Lima - 23/03/16
	 if _lNOpLogistico // Ricardo Lima - 03/06/16 | 24/10/16
	  If _cSerie <> CSERIE
	    _lRet := .F.
	    _cMensagem:="Serie da nota fiscal digitada na chave invalida(posicao 23 a 25). Informar chave válida."+_cEOL
	    _cMensagem+="Serie da nota = " + alltrim(CSERIE)+" - Serie da nota na chave = "+ alltrim(_cSerie)+ _cEOL
		ALERT(_cMensagem)		
	  Endif
	 endif
	
	 _cCarInv := "	!@#$%¨&*()_+/?][{}"
	 _cRetString := ""
	 For _nX    := 1 To Len(_cChvNFe)
		_cChar := SubStr(_cChvNFe, _nX, 1)
		IF _cChar $ _cCarInv
		   _cRetString += SubStr(_cChvNFe, _nX, 1)
		Endif
	 Next _nX	   
	 If !empty(_cRetString)
		_lRet := .F.
	    _cMensagem:="Caracter invalido digitado na chave. Informar chave válida."+_cEOL
	    _cMensagem+="Caracter invalido: "+ alltrim(_cRetString)+ _cEOL
		ALERT(_cMensagem)
	 Endif
	
// -----------------------------------------------------------------------------
// - Validacao de digito verificador da chave nf-e - Ricardo Lima - 08/01/16   -
// -----------------------------------------------------------------------------

	For i = 1 To Len(Alltrim(aNfeDanfe[13])) - 1
	  aAdd(_Num,Substr(Alltrim(aNfeDanfe[13]),i,1))
	Next		
	
	For i = 1 To Len(Alltrim(aNfeDanfe[13])) - 1	
	  _soma := _soma + (VAL(_Num[i]) * _Peso[i])
	Next   
		
	  _soma := (11 * ((_SOMA/11)-NOround(_soma / 11,0)))
	  
	  if _soma = 0 .or. _soma = 1
	  	_result := 0
	  else
	  	_result := 11 - _soma 	
	  endif
	  
	  if _result <> VAL(substr(Alltrim(aNfeDanfe[13]),44,1))  	  
	  	MsgStop("Chave da Nfe não é valida. Favor informar a chave correta na pasta Informações Danfe","Atenção !!!")  
	  	_lRet := .F.
	  endif	  
// -----------------------------------------------------------------------------	
// - Fim da Validacao do chave nfe                                             - 
// -----------------------------------------------------------------------------
	
	ENDIF
EndIf

Return(_lRet)
