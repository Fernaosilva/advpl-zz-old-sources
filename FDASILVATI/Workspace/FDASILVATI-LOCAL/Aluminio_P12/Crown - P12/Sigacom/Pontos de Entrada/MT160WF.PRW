#INCLUDE "PROTHEUS.CH"

#DEFINE VALMERC		1  // Valor total do mercadoria
#DEFINE VALDESC		2  // Valor total do desconto
#DEFINE FRETE		3  // Valor total do Frete
#DEFINE VALDESP		4  // Valor total da despesa
#DEFINE TOTF1		5  // Total de Despesas Folder 1
#DEFINE TOTPED		6  // Total do Pedido
#DEFINE SEGURO		7  // Valor total do seguro
#DEFINE TOTF3		8  // Total utilizado no Folder 3
#DEFINE IMPOSTOS	9  // Array contendo Os Valores de Impostos Exibidos no ListBox
#DEFINE	 NTRIB		10 // Valor das despesas nao tributadas - Portugal
#DEFINE TARA		11 // Valor da Tara - Portugal

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MT160WF  ³ Autor ³ Adriano Guedes        ³ Data ³ 27/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de entrada, traz o numero pedido de compras gerado     ³±±
±±³          ³ pela rotina analise de cotação chamado 287423                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Compras/Analise de cotacoes                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes³21/03/14³Trazer todos os pedidos da cotacao chamado 287423³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges   ³15/04/15³Chamado 319198. Alteração da chamado do envio WF.³±±
±±³              ³        ³Criação das funçoes GetSolic() e GetValor()      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges   ³24/04/15³Chamado 319379. Alteração da tela de confirmacao ³±±
±±³              ³        ³do numero do pedido de compra, agora apresenta ao³±±
±±³              ³        ³usuario se o pedido de compra é urgente.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges   ³02/06/15³Chamado 323098. Correção do "valor Mercadoria" no³±±
±±³              ³        ³Workflow quando é AE.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA  ³17/02/16³CH:341581  CORRECAO DA LOGICA DE FIM DE ARQUIVO  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges   ³11/05/16³CH:346533  Projeto A009/16. Envia WF ao comprador³±±
±±³              ³        ³sobre a analise da cotação.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±   
±±³Bruno Silva   ³21/07/16³ Chamado 351415 - Corrigir o calculo da funcao   ³±±
±±³              ³        ³ MATFIS que estaa duplicando em alguns casos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA  ³15/08/16³CH:352428  Ajusta valor do desconto do pedido.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA  ³02/05/17³CH:352277 Alterado o momento de envio do workflow³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges   ³18/02/18³CH:362811 Protheus 12. Ajuste de tela.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Sidnei Lima ³ 01/03/18³CH: 373239 Calculo do Valor do IPI na moeda Pedido³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

User function MT160WF                

Local __cQry := ""
Local cCodUser := RetCodUsr()

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _aAreaSC1 := SC1->(GetArea())
Local _aAreaSC7 := SC7->(GetArea())
Local _aAreaSC8 := SC8->(GetArea())
Local _aSolicit := {}
Local _cNumPed  := SC7->C7_NUM
Local _cChave   := SC7->C7_FILIAL + SC7->C7_NUM
Local _cGrpPC   := Alltrim(SC7->C7_APROV)
Local _cGrpSX6  := Alltrim(GetNewPar("MV_PCAPROV","000001"))
Local _lContAlc := GetNewPar("CE_CONTALC",.T.)
Local _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
Local _lEnvComp := GetNewPar("CE_PARWF04",.T.)
Local _lEnvApro := GetNewPar("CE_PARWF05",.T.)
Local _oRadio  // Alex Borges - 24/04/15 - Chamado 319379 
Local _nTipo    := 0 
Local _nOpc     := 0 
Local _cNumCota := PARAMIXB[1]
//Variaveis Privadas
aValores := U_GetValor(_cChave) //Retorna os valores do PC

/*
//Envia email ao aprovador N1
If _lContAlc .AND. _cGrpPC <> _cGrpSX6
	U_ALUCOM44(1,_cNumPed,_cGrpPC,3)
EndIf

If _lEnvSoli 
	_aSolicit := U_GetSolic(_cNumPed) //Busca os solicitantes
	If Len(_aSolicit) > 0
		U_ALUCOM44(0,_cNumPed,_aSolicit,3) //Envia email aos solicitantes
	EndIf
EndIf*/

RestArea(_aAreaSC1)
RestArea(_aAreaSC7)
RestArea(_aAreaSC8)
RestArea(_aAreaAtu)

//------------------------------------------------------------------------------------------------------------
//Adriano Guedes³21/03/14³Trazer todos os pedidos da cotacao chamado 287423
//------------------------------------------------------------------------------------------------------------
// ***** Está posicionado no ultimo pedido gerado *****
__cQry += " SELECT DISTINCT C7_NUM FROM "+RetSqlName("SC7")+" "
__cQry += " WHERE C7_FILIAL = '"+xFilial("SC7")+"' "
__cQry += " AND C7_NUMCOT = '"+_cNumCota+"' "
__cQry += " AND D_E_L_E_T_ <> '*' "
__cQry += " ORDER BY C7_NUM " 

__cQry  := ChangeQuery(__cQry)
dbUseArea( .T., "TopConn", TCGenQry(,,__cQry), "TRBPED", .F., .F. )

DbSelectArea("TRBPED")
TRBPED->(DbGoTop())
WHILE TRBPED->(!EOF()) 

	_cNumPed := TRBPED->C7_NUM
	
	dbSelectArea("SC7")
	dbSetOrder(1)
	If dbSeek(xFilial("SC7")+_cNumPed)
		DEFINE MSDIALOG _oDlg TITLE OemToAnsi(" Tipo de Compra ") FROM	153,5 TO 310,361 PIXEL 
			@ 35,55 Say "Foi Gerado o pedido -> "+_cNumPed Size 100,07 Of _oDlg Pixel
			@ 45,55 Say "Tipo da Compra:" Size 100,07 Of _oDlg Pixel
			@ 55,55 Radio _oRadio   VAR _nTipo ITEMS "Normal","Urgente"  SIZE 70,10 OF _oDlg PIXEL    
		
			_bOk    := {|| IIF(vldOpc(_nTipo),(_nOpc:=1,_oDlg:End()),"") } //Caso o usuario nao selecionar o Tipo de compra nao fecha a tela
		 	_bCancel := {|| _nOpc:=0 }
		 
		ACTIVATE MSDIALOG _oDlg CENTERED ON INIT EnchoiceBar(_oDlg,_bOk,_bCancel)
		  
		AjusPcTp(_cNumPed,_nTipo)	//Independente de como o usuario clique sempre irá atualizar o pedido de compra.
	
	
		// Ricardo Lima - 02/05/17
		//Envia email ao aprovador N1
		If _lContAlc .AND. _cGrpPC <> _cGrpSX6
			U_ALUCOM44(1,_cNumPed,_cGrpPC,3)
		EndIf
		If _lEnvSoli 
			_aSolicit := U_GetSolic(_cNumPed) //Busca os solicitantes
			If Len(_aSolicit) > 0
				U_ALUCOM44(0,_cNumPed,_aSolicit,3) //Envia email aos solicitantes
			EndIf
		EndIf	
		           
		//Alex Borges - 11/05/2016 - Chamado 346533
		//Dispara WF para o comprador sobre a analise de cotação realizada pela gerência de suprimentos
		cHieUsr  := GetAdvFVal("SAK","AK_A_HIERA",XFILIAL("SAK")+__cUserID,2,"") 
		cHiePerm := Alltrim(GETMV("CE_HIEPERM"))
					
		If cHieUsr $ cHiePerm
			
			cSC        := ""
			cNomeCompr := Alltrim(UsrFullName(U_COM44RID(SC8->C8_COMPRAD)))
			cMailCompr := Alltrim(UsrRetMail(U_COM44RID(SC8->C8_COMPRAD)))
			
			//Busca a lista das solicitações de compra da cotação
				
			If Select("TRBC8") > 0 
				TRBC8->(dbCloseArea())
			Endif 
			
			_aSolicit := U_GetSolic(_cNumPed) //Busca os solicitantes
			
			For i:= 1 To len(_aSolicit)
				cSC += iif(!Empty(cSC),",","")+_aSolicit[i][4]		
			Next
			
			cMsg := cNomeCompr +", foi analisada a cotação "+Alltrim(SC8->C8_NUM)+". <br><br>"  
			cMsg += "Empresa/Filial: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL+" - "+AllTrim(SM0->M0_FILIAL)+"<br><br>"
			cMsg += "Foi gerado o pedido de compra "+_cNumPed+" referente a solicitação : "+Alltrim(cSC)
			
			Processa({||U_EnviaEml( cMailCompr, , "Liberação da Cotação "+SM0->M0_CODIGO+"-"+SM0->M0_CODFIL+" - "+Alltrim(SC8->C8_NUM), cMsg ,, .F. )}, "Envio de E-Mail", "Enviando email para o comprador...")
			
			MsgAlert("Foi enviado email para "+Alltrim(cNomeCompr)+" informando o número do pedido de compra!")
				
		EndIf
	EndIf
	TRBPED->(dbSkip())
EndDo
TRBPED->(dbCloseArea())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GetSolic ³ Autor ³ Alex Borges        ³ Data ³ 07/04/2015  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca o email do(s) solicitante(s) da SC para envio de WF  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function GetSolic(_cNumPed)

//Variaveis Locais
Local _aAntAtu  := GetArea()
Local _aAntSC1  := SC1->(GetArea())
Local _aAntSC3  := SC1->(GetArea())
Local _aAntSC7  := SC7->(GetArea())
Local _aSolicit := {}

//Percorre todos os itens do PC
dbSelectArea("SC7")
dbSetOrder(1)
dbSeek( xFilial("SC7") + _cNumPed )
While SC7->(!Eof()) .AND. xFilial("SC7") == SC7->C7_FILIAL .AND. _cNumPed == SC7->C7_NUM

	If SC7->C7_TIPO = 2 //Se eh AE

		//Posiciona no contrato de parceria para buscar o solicitante
		dbSelectArea("SC3")
		dbSetOrder(1)
		If dbSeek( xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC )
	
			//Solicitante(s) do contrato
			_nPos := aScan( _aSolicit , { |x| Alltrim(x[4]) == SC7->C7_NUMSC })
			If _nPos <= 0
				Aadd(_aSolicit, { Alltrim(SC3->C3_USER) , Alltrim(UsrRetMail(SC3->C3_USER)) , SC7->C7_NUM , SC7->C7_NUMSC })
			EndIf
			
		EndIf

	Else //Se eh PC

		//Posiciona na SC para buscar o solicitante
		dbSelectArea("SC1")
		dbSetOrder(1)
		If dbSeek( xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC )
	
			//Solicitante(s) da SC
			_nPos := aScan( _aSolicit , { |x| Alltrim(x[4]) == SC7->C7_NUMSC })
			If _nPos <= 0
				Aadd(_aSolicit, { Alltrim(SC1->C1_USER) , Alltrim(UsrRetMail(SC1->C1_USER)) , SC7->C7_NUM , SC7->C7_NUMSC })
			EndIf
			
		EndIf

	EndIf
	
	//Proximo item do PC
	dbSelectArea("SC7")
	SC7->(dbSkip())
	
End

//Ordena o Array por solicitante
aSort(_aSolicit,,,{ |x,y| x[1] < y[1] })

//Restaura Areas
RestArea(_aAntSC1)
RestArea(_aAntSC3)
RestArea(_aAntSC7)
RestArea(_aAntAtu)

Return _aSolicit

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GetValor ³ Autor ³ Alex Borges        ³ Data ³ 07/04/2015  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna array com os valores do rodape do PC ou AE         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User function GetValor(cChaveSC7)

Local aArea		:= GetArea()
Local aRefImpos	:= MaFisRelImp('MT100',{"SC7"})
Local aValores	:= {0,0,0,0,0,0,0,0,{{'','',0,0,0}},0,0}
Local nItem		:= 0 
Local _nTotal   := 0
Local _nDescP   := 0
Local _nVlIPI   := 0 //Sidnei Lima - 28/02/2018 - Chamado 373239 

DbSelectArea("SC7")
SC7->(DbSetOrder(1))
SC7->(DbSeek(cChaveSC7))

If !MaFisFound("NF")
	MaFisIni(SC7->C7_FORNECE,SC7->C7_ITEM,"F","N",Nil,aRefImpos,,.T.)
EndIf

While SC7->(!EOF()) .And. SC7->C7_FILIAL+SC7->C7_NUM == cChaveSC7
	nItem ++
	
	MaFisIniLoad(nItem)
	For nX := 1 To Len(aRefImpos)
		MaFisLoad(aRefImpos[nX][3],SC7->(FieldGet(FieldPos(aRefImpos[nX][2]))),nItem)
	Next nX
	// ricardo lima - 17/02/16
	MaFisEndLoad(nItem,2) 
	/*
	// - Alex Borges - 02/06/15 - Chamado 323098
	If !Empty(SC7->C7_NUMIMP)//Se for pelo SIGAEIC chama esta função.
		MaFisEndLoad(nItem,2)
	EndIf
	*/
	
    //Bruno Silva - Chamado 351415 Inicio- em alguns momentos o valor da mercadoria esta duplicando em AE's e PC's, vamos somar o total no while para travar os problemas futuros
	_nTotal:=_nTotal+SC7->C7_TOTAL
	//Bruno Silva - Chamado 351415 Fim                             
	                  
	//Sidnei Lima - 28/02/2018 - Chamado 373239 
	_nVlIPI += SC7->C7_VALIPI
	//Sidnei Lima - FIM 
	
	
	// Ricardo Lima - 15/08/16
	_nDescP := _nDescP + C7_VLDESC
	
	SC7->(DbSkip())
End

//Bruno Silva - Chamado 351415 Inicio- em alguns momentos o valor da mercadoria esta duplicando em AE's e PC's  
aValores[VALMERC]	:= _nTotal           
aValores[TOTPED]	:= _nTotal + MaFisRet(,"NF_FRETE") + MaFisRet(,"NF_SEGURO") + MaFisRet(,"NF_DESPESA") - _nDescP  // Ricardo Lima - 15/08/16
//aValores[VALMERC]	:= MaFisRet(,"NF_VALMERC") 
//aValores[TOTPED]	:= MaFisRet(,"NF_TOTAL")
//Bruno Silva - Chamado 351415 Fim

aValores[VALDESC]	:= _nDescP  // MaFisRet(,"NF_DESCONTO") // Ricardo Lima - 15/08/16
aValores[FRETE]		:= MaFisRet(,"NF_FRETE")
aValores[SEGURO]	:= MaFisRet(,"NF_SEGURO")
aValores[VALDESP]	:= MaFisRet(,"NF_DESPESA")
aValores[TOTF1]	:= aValores[VALDESP]+aValores[SEGURO]+Iif(cPaisLoc=="PTG",aValores[NTRIB]+aValores[TARA],0)
aValores[TOTF3]	:= aValores[FRETE]+aValores[SEGURO]+aValores[VALDESP]+Iif(cPaisLoc=="PTG",aValores[NTRIB]+aValores[TARA],0)
//Sidnei Lima - 28/02/2018 - Chamado 373239 
//aValores[IMPOSTOS]	:= aClone(MaFisRet(,"NF_IMPOSTOS"))              
aValores[IMPOSTOS]	:= _nVlIPI
//Sidnei Lima - FIM 

MaFisEnd()

RestArea(aArea)

Return(aValores)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AjusPcTp ³ Autor ³ Alex Borges        ³ Data ³ 24/04/2015  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o campo C7_A_TPCMP(Tipo de Compra)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AjusPcTp(_cNumPed,_nTipo)

//Altera o tipo de Compra do pedido de compra
dbSelectArea("SC7")
dbSetOrder(1)
dbSeek( xFilial("SC7") + _cNumPed )
While SC7->(!Eof()) .AND. xFilial("SC7") == SC7->C7_FILIAL .AND. _cNumPed == SC7->C7_NUM
	If Reclock("SC7",.F.)
		SC7->C7_A_TPCMP := IIF(_nTipo ==2,"U","N") // N=NORMAL ; U=URGENTE
		SC7->(MsUnlock())
	EndIf
	SC7->(dbSkip())
EndDo

Return


Static Function vldOpc(_nTipo)

lRet := .T.

If _nTipo = 0
	MsgAlert("Selecione o Tipo de Compra!")
	lRet := .F.
EndIf

Return lRet
