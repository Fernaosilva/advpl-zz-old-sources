#INCLUDE "rwmake.ch"
#include "COLORS.CH"
#include "FONT.CH"
#include "FOLDER.CH"
#include "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVA14  º Autor ³ Ricardo Beraldo    º Data ³  20/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Renegociacao                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7 - Cia City                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄ¿
//³Menu A³
//ÀÄÄÄÄÄÄÙ

Template Function A_CYINVA14
Private aRotina := { 	{"Pesquisar", "AxPesqui",0,1} ,;
             		  	{"Visualizar","T_SCRVENDA(4)",0,2},;
						{"Cessão",    "T_SCRVENDA(101)",0,3},;
						{"Vencimeto", "T_ALTVENCTO(105,LEB->LEB_PROPOS)",0,4},;
						{"Aditivo",   "T_SCRVENDA(102)",0,5},;
						{"Distrato",  "T_DISTRATO(103,LEB->LEB_PROPOS)",0,6},;						
						{"Legenda",	  "T_AxLegZ5",0,10} }
CYINVA14()
Return

//ÚÄÄÄÄÄÄ¿
//³Menu B³
//ÀÄÄÄÄÄÄÙ

Template Function B_CYINVA14
Private aRotina := { 	{"Pesquisar", "AxPesqui",0,1} ,;
             		  	{"Visualizar","T_SCRVENDA(4)",0,2},;
						{"Quitação Simula",  "T_CYINVA17(104,LEB->LEB_PROPOS,LEB->LEB_CONTRA)",0,7},;
						{"Quitação Fecha",  "T_CYINVA18(104,LEB->LEB_PROPOS,LEB->LEB_CONTRA)",0,8},;						
						{"Parcela Residuo",  "T_CYINVA19(LEB->LEB_PROPOS,LEB->LEB_CONTRA)",0,9},;						
						{"Legenda",	  "T_AxLegZ5",0,10} }
CYINVA14()
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao Principal.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static Function CYINVA14
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aCores    := { 	{'LEB_STATUS=="1"', 'BR_AMARELO' },; // Cores da legenda
						{'LEB_STATUS=="2" .or. Empty(LEB_STATUS)', 'DISABLE' },;
						{'LEB_STATUS=="3"', 'ENABLE'},;
						{'LEB_STATUS=="4"', 'BR_PRETO'},;
						{'LEB_STATUS=="5"', 'BR_AZUL'},;
						{'LEB_STATUS=="6"', 'BR_MARRON'}}						

ChkTemplate("LOT")
				
Private cCadastro := "Contratos"
// As variaveis abaixo sao usadas na visualizacao (CYINVA05)
Private _nPrice, _cPrefixo := "", _aValConj := {}, oSolid, aSolid := {}, cSolid
Private oDlg,oDlg01, oFolder, aTitles := {"&Geral","&Parcelas"}
//Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecTemplate
Private aHeader := {}, aCols := {},  aStatus := {"Proposta","Proposta Bloqueada","Contrato Gerado","Proposta Cancelada","Contrato Encerrado","Contrato Cancelado"}
Private nOpca := 0, _NVLRPRICE := 0, _lReneg := .F.
Private lRefresh := .T., _nValTotal := 0
Private cProposta, cStatus, cContrato, dVenda, dEntrega, cLojaCli := "01" , cCliente, cNomeCli := ""
Private oGetVenda, oGetEntr, oGetCli,  _nTotal := 0, oTotal, cVend, oGetVnd, cNomeVnd := ""
Private lInclui, _nValDesc := 0, _nPerDesc := 0, _nVlrLiq := 0, _lConjAlt := .F., _nValReneg := 0
Private lAltera, lExclui, lVisual, lEdita := .T., lMostra := .F., aReneg := {.F.,.F.,.F.,.F.}
Private _mDespesas := space(1000)
Private _nPerDist := 0, _nDevolver := 0, _nDespesa := 0
Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecTemplate
//						{"Quitacão",  "T_Quitacao(104,LEB->LEB_PROPOS,LEB->LEB_CONTRA)",0,7},;
Private cString := "LEB"

dbSelectArea("LEB")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa a funcao MBROWSE. Sintaxe:                                  ³
//³                                                                     ³
//³ mBrowse(<nLin1,nCol1,nLin2,nCol2,Alias,aCampos,cCampo)              ³
//³ Onde: nLin1,...nCol2 - Coordenadas dos cantos aonde o browse sera   ³
//³                        exibido. Para seguir o padrao da AXCADASTRO  ³
//³                        use sempre 6,1,22,75 (o que nao impede de    ³
//³                        criar o browse no lugar desejado da tela).   ³
//³                        Obs.: Na versao Windows, o browse sera exibi-³
//³                        do sempre na janela ativa. Caso nenhuma este-³
//³                        ja ativa no momento, o browse sera exibido na³
//³                        janela do proprio SIGAADV.                   ³
//³ Alias                - Alias do arquivo a ser "Browseado".          ³
//³ aCampos              - Array multidimensional com os campos a serem ³
//³                        exibidos no browse. Se nao informado, os cam-³
//³                        pos serao obtidos do dicionario de dados.    ³
//³                        E util para o uso com arquivos de trabalho.  ³
//³                        Segue o padrao:                              ³
//³                        aCampos := { {<CAMPO>,<DESCRICAO>},;         ³
//³                                     {<CAMPO>,<DESCRICAO>},;         ³
//³                                     . . .                           ³
//³                                     {<CAMPO>,<DESCRICAO>} }         ³
//³                        Como por exemplo:                            ³
//³                        aCampos := { {"TRB_DATA","Data  "},;         ³
//³                                     {"TRB_COD" ,"Codigo"} }         ³
//³ cCampo               - Nome de um campo (entre aspas) que sera usado³
//³                        como "flag". Se o campo estiver vazio, o re- ³
//³                        gistro ficara de uma cor no browse, senao fi-³
//³                        cara de outra cor.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(cString)
//dbSetOrder(2)
//mBrowse( 6,1,22,75,cstring,,,,,,,'FILTERSL1INI()','FILTERSL1FIM()')

mBrowse( 6,,22,75,cString,,,,,,aCores,'T_FLEBINI()','T_FLEBFIM()')  // Browse inicial

Return
   


// -----------------------------------------------------------------------
// Gravacao dos arquivos da proposta
Template Function GrvHist(_nOpcao, _cProposta, _AtuDtReneg)

Local _cEmpreend := "", _cContrato := "" //aArea := GetArea(), 
Private _cHoraHist := time(), _dDataHist := dDataBase, _nHist := _nOpcao


// LFJ - LEA - Solidarios

DbSelectArea("LEA")
DbSetOrder(1)
If DbSeek(xFilial("LEA") + _cProposta )
	While !Eof() .and.  xFilial("LEA") == LEA->LEA_FILIAL .and. LEA->LEA_PROPOS == _cProposta
        	T_GrvTab("LEA","LFJ")
   			LEA->(DbSkip())
	End
Endif
    
// LFK - LEB - CONTRATO
DbSelectArea("LEB")
DbSetOrder(1)
If DbSeek(xFilial("LEB") + _cProposta )
	While !Eof() .and.  xFilial("LEB") == LEB->LEB_FILIAL .and. LEB->LEB_PROPOS == _cProposta
        _cContrato := LEB->LEB_CONTRAO
        T_GrvTab("LEB","LFK")
            
		// Atualiza no Z5 Data Reneg. e Qtd Reneg.
		If _AtuDtReneg
		    RecLock("LEB",.F.)
		    LEB->LEB_DTRENE := dDataBase
       		LEB->LEB_QTDREN := LEB->LEB_QTDREN + 1
       		LEB->(MsunLock())
		EndIf
            
   		LEB->(DbSkip())
	End
Endif

    
// LFL - LEC - Proposta - Itens (imoveis)

DbSelectArea("LEC")
DbSetOrder(1)
If DbSeek(xFilial("LEC") + _cProposta )
	While !Eof() .and.  xFilial("LEC") == LEC->LEC_FILIAL .and. LEC->LEC_PROPOS == _cProposta
		_cEmpreend	:= SubStr(LEC->LEC_IMOVEL,1,1)
        	T_GrvTab("LEC","LFL")
   			LEC->(DbSkip())
	End
Endif


// LFM - LF7 - Parcelas

DbSelectArea("LF7")
DbSetOrder(1)
If DbSeek(xFilial("LF7") + _cProposta )
	While !Eof() .and.  xFilial("LF7") == LF7->LF7_FILIAL .and. LF7->LF7_PROPOS == _cProposta
        	T_GrvTab("LF7","LFM")
   			LF7->(DbSkip())
	End
Endif


// LFN - LF8 - Cond. de pagto.

DbSelectArea("LF8")
DbSetOrder(1)
If DbSeek(xFilial("LF8") + _cProposta )
	While !Eof() .and.  xFilial("LF8") == LF8->LF8_FILIAL .and. LF8->LF8_PROPOS == _cProposta
        	T_GrvTab("LF8","LFN")
   			LF8->(DbSkip())
	End
Endif

// LFO - SE1 - Contas a Receber

DbSelectArea("LE8")
DbSetOrder(1)
If DbSeek(xFilial("LE8") + _cEmpreend )

	DbSelectArea("SE1")
	DbSetOrder(1)
	If DbSeek(xFilial("SE1") + LE8->LE8_PREFIX + _cContrato )
		While !Eof() .and.  xFilial("SE1") == SE1->E1_FILIAL .and. SE1->E1_PREFIXO == LE8->LE8_PREFIX .and. SE1->E1_NUM == _cContrato
			T_GrvTab("SE1","LFO")
   			SE1->(DbSkip())
		End
	Endif
    EndIf

//	RestArea(aArea)
	
Return

// ------------------------------------------------------------------------------------------------

Template Function GrvTab(_cAliasOri, _cAliasDest)

Local aFieldOri  := &(_cAliasOri)->(DbStruct())
Local aFieldDest := &(_cAliasDest)->(DbStruct())
Local cFieldNome := ""
Local nPosDest   := 0

dbSelectArea(_cAliasDest)
RecLock(_cAliasDest,.T.)

AEval( aFieldOri , {|x,y| cFieldNome := x[1], nPosDest := AScan( aFieldDest,{ |a| Substr(a[1],AT("_",a[1]),7)==Substr(cFieldNome,AT("_",cFieldNome),7) } ) , If( nPosDest != 0, FieldPut( &(_cAliasDest)->(FieldPos(aFieldDest[nPosDest][1])), &(_cAliasOri)->(FieldGet(&(_cAliasOri)->(FieldPos(cFieldNome))))	 ) , ) })

If ( nPosDest := AScan( aFieldDest,{|a| Substr(a[1],AT("_",a[1]),7) == "_FILIAL" } ) ) > 0
	FieldPut(&(_cAliasDest)->(FieldPos(aFieldDest[nPosDest][1])),xFilial(_cAliasDest))
EndIf

If ( nPosDest := AScan( aFieldDest,{|a| Substr(a[1],AT("_",a[1]),7) == "_HISTRE" } ) ) > 0
	FieldPut(&(_cAliasDest)->(FieldPos(aFieldDest[nPosDest][1])),_nHist)
EndIf

If ( nPosDest := AScan( aFieldDest,{|a| Substr(a[1],AT("_",a[1]),7) == "_DTHIST" } ) ) > 0
	FieldPut(&(_cAliasDest)->(FieldPos(aFieldDest[nPosDest][1])),_dDataHist)
EndIf
 	
If ( nPosDest := AScan( aFieldDest,{|a| Substr(a[1],AT("_",a[1]),7) == "_HSHIST" } ) ) > 0
	FieldPut(&(_cAliasDest)->(FieldPos(aFieldDest[nPosDest][1])),_cHoraHist)
EndIf

&(_cAliasDest)->(MsUnlock())

Return

// -----------------------------------------------------------------------------------------

Template Function AltVencto(_nOpcao,_cProposta)
Local aArea := GetArea(), _nNovoDia := 0

   	@ 001,001 TO 280,480 DIALOG oDlg01 TITLE "Alteração do DIA de Vencimento das Parcelas."
   	@ 005,005 TO 135,235

   	@ 020,020 SAY "Contrato: "
   	@ 035,020 SAY "Titular:"
   	@ 050,020 SAY "Dia Atual:"
   	@ 065,020 SAY "Novo Dia:" 

	DbSelectArea("LF7")
	DbSetOrder(1)   
   	If Dbseek(xFilial("LF7")+_cProposta)                              
		DbSelectArea("LEB")
		DbSetOrder(1)
   	 	Dbseek(xFilial("LEB")+_cProposta)                                 		
        
		DbSelectArea("SA1")
		DbSetOrder(1)	   	
   	 	Dbseek(xFilial("SA1") + LEB->LEB_TITULA + LEB->LEB_LOJA)                                 		
   	 	
		@ 020,50 SAY LEB->LEB_CONTRAO					PICTURE "@!"       	SIZE 040,012
		@ 035,50 SAY SA1->A1_NOME						PICTURE "@!"       	SIZE 120,012
   		@ 050,50 SAY SubStr(DTOS(LF7->LF7_VENCTO),7,2)	PICTURE "@!"       	SIZE 040,012
   		@ 065,50 GET _nNovoDia    VALID !Empty(_nNovoDia) .AND. (_nNovoDia > 0 .OR. _nNovoDia < 32)  PICTURE "99"	SIZE 020,010

   		@ 110,080 BmpButton Type 01 Action T_GrvVencto(_nNovoDia,_cProposta, LEB->LEB_CONTRAO)
	Else
		alert("Não foram encontradas parcelas em Aberto para este contrato")
	EndIf
	
	@ 110,140 BmpButton Type 02 Action Close(oDLG01)

   	Activate Dialog oDLG01 Centered

RestArea(aArea)                                 

Return

// ---------------------------------------------------------------------------

Template Function GrvVencto(_nNovoDia,_cProposta,_cContrato)

Local _dVencto, _nQtdAtu := 0, _nLF7RecNo := 0, _nSE1RecNo := 0
	
	If MsgYesNo("Confirma alteração ?","Confirmação")	
		
		DbSelectArea("LF7")
		DbSetOrder(1)
	   	If Dbseek(xFilial("LF7")+_cProposta)                              
			While !Eof() .and.  LF7->LF7_FILIAL == xFilial("LF7") .and. LF7->LF7_PROPOS == _cProposta
				
				_nLF7RecNo	:= LF7->(recno())
				
				DbSelectArea("SE1")
				DbSetOrder(1)				
	   			If Dbseek(xFilial("SE1")+LF7->LF7_PREFIX+_cContrato+LF7->LF7_PARCEL)       
					If SE1->E1_SALDO > 0 	

        				_nSE1RecNo	:= SE1->(recno())

						if _nQtdAtu = 0 
							T_GrvHist(105,_cProposta,.T.)	// Gera Historico
							LF7->(DBGOTO(_nLF7RecNo))
							SE1->(DBGOTO(_nSE1RecNo))
						EndIf
						
						_dVencto := SE1->E1_VENCTO              

						// Atualiza E1
						Reclock("SE1",.F.)		
						if _nNovoDia > Day(LastDay(_dVencto))
							SE1->E1_VENCTO  := STOD(STR(year(_dVencto),4) + STRZERO(month(_dVencto),2) + STRZERO(Day(LastDay(_dVencto)),2))
						else 
							SE1->E1_VENCTO := STOD(STR(year(_dVencto),4) + STRZERO(month(_dVencto),2) + STRZERO(_nNovoDia,2))
						EndIf
						SE1->E1_VENCREA := DATAVALIDA(SE1->E1_VENCTO)						

						SE1->(MsUnlock())
				
						// Atualiza Z7
						Reclock("LF7",.F.)		
						if _nNovoDia > Day(LastDay(_dVencto))
							LF7->LF7_VENCTO := STOD(STR(year(_dVencto),4) + STRZERO(month(_dVencto),2) + STRZERO(Day(LastDay(_dVencto)),2))
						else 
							LF7->LF7_VENCTO := STOD(STR(year(_dVencto),4) + STRZERO(month(_dVencto),2) + STRZERO(_nNovoDia,2))
						EndIf
						
						LF7->(MsUnlock())
					    
						_nQtdAtu := _nQtdAtu + 1
					
					EndIf
				EndIf 
				LF7->(DbSkip())
			End
		EndIf
    EndIf
    
    if _nQtdAtu = 0 
    	alert("Nenhum Documento Alterado. Motivo: Todos os titulos ja foram quitados ou nao encontrou Contas a Receber.")
	else
		alert(TRIM(STR(_nQtdAtu)) + " Titulo(s) Alterado(s).")
    EndIf
    
    Close(oDLG01)
Return                                                                   

// ---------------------------------------------------------------------------
// PROCESSA DISTRATO
Template Function Distrato(_nOpcao,_cProposta)
			
Local aArea := GetArea(),  _cFornec :=space(6)
Local _nPenalidades	:= 0
Local _aRetorno		:= {}

	_mDespesas := space(1000)

	DbSelectArea("LEB")
	DbSetOrder(1)
 	If Dbseek(xFilial("LEB")+_cProposta)
        if LEB->LEB_STATUS <> "3"
        	Alert('O distrato so pode ser efetuado para contrato com status de CONTRATO GERADO.') 
			RestArea(aArea) 
			return
        EndIf
	Else
		Alert("Contrato nao encontrado.")
		RestArea(aArea) 
		return
	EndIf	 	


	// Cadastro de Fornecedores.
	dbSelectArea("SA1")   
	SA1->(dbSetOrder(1))
	if SA1->(dbSeek(xFilial("SA1") + LEB->LEB_TITULA + LEB->LEB_LOJA))        

   		If Empty(alltrim(SA1->A1_CGC)) .AND. Empty(alltrim(SA1->A1_PFISICA))
   		   	Alert('Cliente sem CNPJ e CPF, nao sera possivel cadastra-lo como fornecedor automaticamente. Consequentemente o Distrato nao sera efetuado!')   			
   			return
   		EndIf

		if !Empty(alltrim(SA1->A1_CGC))
			dbSelectArea("SA2")   
			SA2->(dbSetOrder(3))
			if SA2->(dbSeek(xFilial("SA2") + SA1->A1_CGC))   		
				_cFornec := SA2->A2_COD
   			EndIf
   		EndIf

		if !Empty(alltrim(SA1->A1_PFISICA)) .AND. LEN(ALLTRIM(_cFornec)) = 0
			dbSelectArea("SA2")   
			SA2->(DbOrderNickName("TPL2"))
			if SA2->(dbSeek(xFilial("SA2") + SA1->A1_PFISICA))   		
				_cFornec := SA2->A2_COD
			EndIf
   		EndIf

		if LEN(ALLTRIM(_cFornec)) = 0
			If MsgYesNo("O Cliente nao esta cadastrado como Fornecedor, isso se faz necessario, caso o Distrato gere algum valor a ser devolvido ao Cliente. Deseja gerar automaticamente o cadastro do fornecedor?","Confirmação")		    	
				_cFornec := GrvFornec(LEB->LEB_TITULA,LEB->LEB_LOJA)
	   		Else 
	    		Alert('Nao sera possivel efetuar o distrato.')
   				RestArea(aArea) 
				return
   			EndIf
        EndIf
   		
	Else
   		Alert('Nao sera possivel encontrar o cliente. Distrato nao efetuado.')
		RestArea(aArea) 
		return		
	EndIf
	

   	@ 001,001 TO 300,537 DIALOG oDlg01 TITLE "Distrato"
   	@ 005,005 TO 145,265

   	@ 020,020 SAY "Contrato: "                          
   	@ 035,020 SAY "Titular:"
   	@ 052,020 SAY "Fornecedor:" 
   	@ 072,020 SAY "Pagto Bruto:" 
   	@ 072,100 SAY "Encargos:"   
   	@ 072,180 SAY "Pagto Liq.:"   
   	   	
   	@ 087,020 SAY "% Distrato:" 
   	@ 087,100 SAY "Vl.Distrato:"   		

   	@ 102,020 SAY "Vl.Despesas:" 
   	@ 102,100 SAY "A Devolver:"   		

	// Percentual Padrao do Distrato - LE8
	DbSelectArea("LEC")
	DbSetOrder(1)
 	If Dbseek(xFilial("LEC")+_cProposta)
		DbSelectArea("LE8")
		DbSetOrder(1)
 		If Dbseek(xFilial("LE8")+SUBSTR(LEC->LEC_IMOVEL,1,1))
 			_nPerDist := LE8->LE8_PERDIS
 		EndIf   		
   	EndIf
    
	// Calucula o Valor que foi Pago pelo cliente    
    DbSelectArea("LF7")
	DbSetOrder(1)
   	If Dbseek(xFilial("LF7")+_cProposta)                              
		_aRetorno 		:= T_ValorPago(LF7->LF7_PREFIX,LEB->LEB_CONTRA)
		_nValorPago		:= _aRetorno[1,4] //+ _aRetorno[1,5] + _aRetorno[1,7]	// Valor+CM+CMFixa
		_nPenalidades   := _aRetorno[1,1] + _aRetorno[1,2] + _aRetorno[1,6] 	// Juros+Multa+CM Atraso
	EndIf
			        
	DbSelectArea("SA1")
	DbSetOrder(1)	   	
   	Dbseek(xFilial("SA1") + LEB->LEB_TITULA + LEB->LEB_LOJA)                                 		
   	 	
	@020,55 SAY LEB->LEB_CONTRA					PICTURE "@!"       	SIZE 040,012
	@035,55 SAY SA1->A1_NOME						PICTURE "@!"       	SIZE 120,012
	@050,55 GET _cFornec SIZE 40,08 				Picture "@!"  F3 "SA2"  WHEN .F.
            
	if !Empty(alltrim(_cFornec))
		dbSelectArea("SA2")   
		SA2->(dbSetOrder(1))
		if SA2->(dbSeek(xFilial("SA2") + _cFornec))
			@052,100 SAY SA2->A2_NOME
		Else
			@052,100 SAY "??????????????"				
		EndIf
	Else
		@052,100 SAY "??????????????"						
	EndIf
	
	_nLiquido 	:= _nValorPago - _nPenalidades
    _nDistrato  := (_nLiquido * _nPerDist) / 100
				
	@070,55  GET _nValorPago 	PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@070,132 GET _nPenalidades 	PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
	@070,210 GET _nLiquido   	PICTURE "@e 9,999,999.99"  SIZE 040,010 WHEN .F.
   	@085,55  GET _nPerDist     	VALID ValidPerDist(_nLiquido) 	PICTURE "@e 999.99"			SIZE 020,010				
	@085,132 GET _nDistrato    	VALID ValidDevolver(_nLiquido)	PICTURE "@e 9,999,999.99"  	SIZE 040,010
	@100,55  GET _nDespesa     	VALID ValidDespesa(_nDespesa)  PICTURE "@e 9,999,999.99"  	SIZE 040,010
	@100,132 GET _nDevolver    	PICTURE "@e 9,999,999.99"	SIZE 040,010 WHEN .F.

   	@125,190 BmpButton Type 01 Action Processa( {|| GrvDistrato(_nOpcao,_cFornec,_cProposta,LEB->LEB_CONTRA,_nPerDist,_nDevolver, aArea)    } , 'Efetuando Distrato' )
	@125,230 BmpButton Type 02 Action Close(oDLG01)

	@125,20 BUTTON "Comp.Saldo"  SIZE 45,12 ACTION MostraCompSld(_aRetorno[1,8])
	@125,70 BUTTON "Despesas"  SIZE 45,12 ACTION _mDespesas := T_GetMemo(_mDespesas)
	
   	Activate Dialog oDLG01 Centered                              
	
	RestArea(aArea)                                 

Return

Static Function GrvDistrato(_nOpcao,_cFornec,_cProposta,_cContrato,_nPerDist,_nDevolver,aArea)

Local _cComando := "", _cPrefixo := "", aCampos := {}, _nContador := 0
Local _lErro := .F.
Local _j := 0
                           
	if Empty(alltrim(_cFornec))
   		Alert('Fornecedor nao informado, distrato nao pode ser efetuado!') 
		RestArea(aArea) 
		return
	EndIf
					
	DbSelectArea("LEB")
	DbSetOrder(1)
 	If Dbseek(xFilial("LEB")+_cProposta)
    	if LEB->LEB_STATUS <> "3"
      		Alert('O Distrato so pode ser efetuado para contrato com status diferente de CONTRATO GERADO.') 
			RestArea(aArea) 
			return
    	EndIf
   	Else
   		Alert('Operacao Negada. Nao foi possivel encontrar o contrato.') 
		RestArea(aArea) 
		return   		
    EndIf

	DbSelectArea("SA2")			
	SA2->(DbSetOrder(1))
	If !SA2->(DbSeek(xFilial("SA2") + _cFornec + "01"))    
   		Alert('Fornecedor Nao Encontrado. Nao foi possivel processao o Distrato.') 
		RestArea(aArea) 
		return   		
	EndIf

	If MsgYesNo("Confirma a efetivacao do Distrato ?","Confirmação")	
   		
		if _nPerDist = 0
			If !MsgYesNo("Percentual de Distrato igual a ZERO. Confirma assim mesmo ?","Confirmação")
				RestArea(aArea) 
				return				
			EndIf
		EndIf
		
   		DbSelectArea("LF7")
		DbSetOrder(1)
	   	If Dbseek(xFilial("LF7")+_cProposta)                              

			_cPrefixo := LF7->LF7_PREFIX

			DbSelectArea("SE1")			
			SE1->(DbSetOrder(1))
			If SE1->(DbSeek(xFilial("SE1") + _cPrefixo + _cContrato))
		
		   		While !SE1->(Eof()) .and. SE1->E1_PREFIXO == _cPrefixo .and. SE1->E1_NUM == _cContrato 
					_nContador := _nContador + 1
		   			SE1->(DbSkip())
		   		End
		   		
			EndIf
		
		EndIf
		
		if _nDevolver > 0		
			ProcRegua(_nContador + 6)
		Else
			ProcRegua(_nContador + 5)
		EndIf		
		
		
		// Gera Historico
		IncProc("Gerando Historico...")		
		T_GrvHist(_nOpcao,_cProposta,.T.)	
        
		// Atualiza C.R. - E1
		IncProc("Verificando Titulos...")		                                            					
		if _nContador > 0

			DbSelectArea("SE1")			
			SE1->(DbSetOrder(1))
			If SE1->(DbSeek(xFilial("SE1") + _cPrefixo + _cContrato))
			
				While !SE1->(Eof()) .and. SE1->E1_PREFIXO == _cPrefixo .and. SE1->E1_NUM == _cContrato .and. !_lErro

				    IncProc("Prefixo: "+SE1->E1_PREFIXO+"    Numero: "+SE1->E1_NUM+"    Parcela "+SE1->E1_PARCELA)            

					If SE1->E1_VALOR = SE1->E1_SALDO	// TITULO EM ABERTO
        			
        				LF7->(DbSetOrder(2))      
   						If LF7->(DbSeek(xFilial("LF7")+SE1->E1_PREFIXO+_cProposta+SE1->E1_PARCELA))    
				   	 	  	RecLock("LF7",.F.)
				   	  	 	LF7->LF7_STATUS 		:= "D"
				  	   		LF7->LF7_VALOR 		:= 0
				  	   		LF7->LF7_VLRENE    	:= SE1->E1_SALDO
				   	   		LF7->(MsUnlock())
				   		Endif
        				
        				RecLock("SE1",.F.)
						SE1->E1_CYROTQ	:=	"D"
						SE1->(MsunLock())
		                
						// VERIFICA SE EXISTE O TIPO DE TITULO
						SX5->(DbSetOrder(1))	
						if !SX5->(DbSeek(xfilial("SX5")+"05"+SE1->E1_TIPO))		
							_cX5_DESCRI := "A DEFINIR"
	
							SX5->(DbSetOrder(1))	
							if SX5->(DbSeek(xfilial("SX5")+"24"+SE1->E1_TIPO))
						          _cX5_DESCRI := SX5->X5_DESCRI
							EndIf
	
						    Reclock("SX5",.T.)
						    SX5->X5_FILIAL := xfilial("SX5")
							SX5->X5_TABELA := "05"
							SX5->X5_CHAVE  := SE1->E1_TIPO
							SX5->X5_DESCRI := _cX5_DESCRI
							SX5->(MsUnlock())
						EndIf
		
        				lMsErroAuto = .F.	   	
	   	
					   	aVetor := {		{"E1_PREFIXO"		,SE1->E1_PREFIXO   	,Nil},;
  										{"E1_NUM"		 	,SE1->E1_NUM       	,Nil},;
										{"E1_PARCELA"	 	,SE1->E1_PARCELA   ,Nil},;
										{"E1_TIPO"	    	,SE1->E1_TIPO      	,Nil},;
										{"AUTMOTBX"	    	,"DEV"             	,Nil},;
										{"AUTDTBAIXA"	 	,dDataBase         	,Nil},;
										{"AUTHIST"	    	,'Baixa Total Renegociacao-Distrato',Nil},;
										{"AUTBANCO"			,""       			,Nil},;
										{"AUTAGENCIA"		,""       			,Nil},;
										{"AUTCONTA"			,""					,Nil},;
				  						{"AUTVALREC"	 	,SE1->E1_SALDO+SE1->E1_SDACRES ,Nil}}
				 	  	MSExecAuto({|x,y| fina070(x,y)},aVetor,3)
						If lMsErroAuto = .T.
							Alert("Erro ao Baixar parcela no Contas a Receber! (Pref/Num/Parc: " + SE1->E1_PREFIXO + "/" + SE1->E1_NUM + "/" + SE1->E1_PARCELA + ")")
							_lErro := .T.
							MostraErro()
					   	EndIf
					   	
					ElseIf SE1->E1_SALDO > 0			// TITULO COM BAIXA PARCIAL

			   	   		LF7->(DbSetOrder(2))      
   						If LF7->(DbSeek(xFilial("LF7")+SE1->E1_PREFIXO+_cProposta+SE1->E1_PARCELA))    
				   	 	  	RecLock("LF7",.F.)
				   	  	 	LF7->LF7_STATUS 		:= "FD"
				  	   		LF7->LF7_VALOR 		:= SE1->E1_VALOR - SE1->E1_SALDO
				  	   		LF7->LF7_VLRENE    	:= SE1->E1_SALDO
				   	   		LF7->(MsUnlock())
				   		Endif
        				
        				RecLock("SE1",.F.)
						SE1->E1_CYROTQ	:=	"D"
						SE1->(MsunLock())
						
						
						// VERIFICA SE EXISTE O TIPO DE TITULO
						SX5->(DbSetOrder(1))	
						if !SX5->(DbSeek(xfilial("SX5")+"05"+SE1->E1_TIPO))		
							_cX5_DESCRI := "A DEFINIR"
					
							SX5->(DbSetOrder(1))	
							if SX5->(DbSeek(xfilial("SX5")+"24"+SE1->E1_TIPO))
						          _cX5_DESCRI := SX5->X5_DESCRI
							EndIf
					
						    Reclock("SX5",.T.)
						    SX5->X5_FILIAL := xfilial("SX5")
							SX5->X5_TABELA := "05"
							SX5->X5_CHAVE  := SE1->E1_TIPO
							SX5->X5_DESCRI := _cX5_DESCRI
							SX5->(MsUnlock())
						EndIf
						        				
        				lMsErroAuto = .F.	   	

//										{"AUTDTCREDITO" 	,dDataBase         	,Nil},;	   	
					   	aVetor := {		{"E1_PREFIXO"		,SE1->E1_PREFIXO   	,Nil},;
  										{"E1_NUM"		 	,SE1->E1_NUM       	,Nil},;
										{"E1_PARCELA"	 	,SE1->E1_PARCELA   ,Nil},;
										{"E1_TIPO"	    	,SE1->E1_TIPO      	,Nil},;
										{"AUTMOTBX"	    	,"DEV"             	,Nil},;
										{"AUTDTBAIXA"	 	,dDataBase         	,Nil},;
										{"AUTHIST"	    	,'Baixa Parcial Renegociacao-Distrato',Nil},;
										{"AUTBANCO"			,""       			,Nil},;
										{"AUTAGENCIA"		,""       			,Nil},;
										{"AUTCONTA"			,""					,Nil},;
				  						{"AUTVALREC"	 	,SE1->E1_SALDO+SE1->E1_SDACRES	,Nil}}
				 	  	MSExecAuto({|x,y| fina070(x,y)},aVetor,3)
						If lMsErroAuto = .T.
							Alert("Erro ao Baixar parcela no Contas a Receber! (Pref/Num/Parc: " + SE1->E1_PREFIXO + "/" + SE1->E1_NUM + "/" + SE1->E1_PARCELA + ")")
							_lErro := .T.
							MostraErro()
					   	EndIf
				   		        		
        			EndIf
        		
			    	SE1->(DbSkip())
					
				End
          	
          	EndIf
          	
        EndIf
        
		If !_lErro
        	
			IncProc("Zerando Residuo...")		        

			// Zera Residuo
			T_ZeraResiduo(_cProposta)
		
	        IncProc("Atualizando Status...")		

			// Atualiza Status dos Lotes - Z2
			LEC->(DbSetOrder(1))
			If LEC->(DbSeek(xFilial("LEC") + _cProposta))
				While !Eof() .and.  xFilial("LEC") == LEC->LEC_FILIAL .and. LEC->LEC_PROPOS == _cProposta
					LE8->(DbSetOrder(1))
					If LE8->(DbSeek(xFilial("LE8") + LEC->LEC_IMOVEL))
						RecLock("LE8",.F.)
						LE8->LE8_STATUS  := "LV"
                        LE8->LE8_ARVEND := LE8->LE8_AREA  //Area Vendavel    						
						LE8->(MsunLock())
			          	
			          	_nArea := LE8->LE8_AREA
			                          
					    // Recupera a metragem vendida da area vendavel nos niveis 1 e 2                       
					    For _j := 1 to 2
						    LE8->(DbSetOrder(1))
						    If LE8->(DbSeek(xFilial("LE8") + Left(LEC->LEC_IMOVEL,_j)+(Space(Len(LEC->LEC_IMOVEL)-_j))))
				    		    RecLock("LE8",.F.)
				    		    LE8->LE8_ARVEND += _nArea
				    		    LE8->(MsunLock())
     			    	    Endif	   
	    		        Next            			          	
					EndIf
					LEC->(DbSkip())
				End
			Endif
		
			// Atualiza Status, Vlr Distrato, % Distrato - Contrato - Z5
			IncProc("Atualizando Valor de Distrato...")		                                            						    
			LEB->(DbSetOrder(1))
			If LEB->(DbSeek(xFilial("LEB") + _cProposta))
				RecLock("LEB",.F.)
				LEB->LEB_STATUS := "6"
       	     	LEB->LEB_VLRDIS := _nDevolver
       	     	LEB->LEB_PERDIS := _nPerDist
       	     	
//				LEB->LEB_OBSDES := _mDespesas                     
				
//				_nTam  := TamSX3("LEB_OBSDES")
//				_nTam1 := _nTam[1]
// 				MSMM(_nTam1,,_mDespesas,1,,,"LEB","LEB_CODMDE")
//				MSMM(,,_mDespesas,1,,,"LEB","LEB_CODMDE")
				MSMM(LEB->LEB_CODMDE,,,_mDespesas,1,,,"LEB","LEB_CODMDE")  				 				
				
				LEB->(MsunLock())
			Endif
			
		EndIf
	EndIf	
                                                       

	// Grava Contas a Pagar - E2 
	if _nDevolver > 0 
		IncProc("Gerando Contas a Pagar...")		                                            						    		

		DbSelectArea("SE1")			
		SE1->(DbSetOrder(1))
		If SE1->(DbSeek(xFilial("SE1") + _cPrefixo + _cContrato))
			
			lMsErroAuto := .F.	
			
			// busca a ultima parcela do contrato
			_cQry := "SELECT MAX(E2_PARCELA) NPARC"
			_cQry += " FROM "+RetSqlName("SE2")+" E2"
			_cQry += " WHERE E2.E2_PREFIXO = '"+_cPrefixo+"'"
			_cQry += " AND E2.E2_NUM = '"+_cContrato+"'"
			_cQry += " AND E2.D_E_L_E_T_ <> '*' AND E2.E2_MSFIL = '"+xFilial("LEB")+"'"

			_cQry := ChangeQuery(_cQry)
   			dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
			TRB2->(DbGoTop())
			_nNewParc := Strzero((Val(TRB2->NPARC)+1),3)
			TRB2->(DbCloseArea())
			
			// VERIFICA SE EXISTE O TIPO DE TITULO
			SX5->(DbSetOrder(1))	
			if !SX5->(DbSeek(xfilial("SX5")+"05"+SE1->E1_TIPO))		
				_cX5_DESCRI := "A DEFINIR"
		
				SX5->(DbSetOrder(1))	
				if SX5->(DbSeek(xfilial("SX5")+"24"+SE1->E1_TIPO))
			          _cX5_DESCRI := SX5->X5_DESCRI
				EndIf
		
			    Reclock("SX5",.T.)
			    SX5->X5_FILIAL := xfilial("SX5")
				SX5->X5_TABELA := "05"
				SX5->X5_CHAVE  := SE1->E1_TIPO
				SX5->X5_DESCRI := _cX5_DESCRI
				SX5->(MsUnlock())
			EndIf
				
			aCampos :={}
			
			aCampos :={	{"E2_FILIAL" , xFilial("SE2"),		Nil},;
						{"E2_PREFIXO", SE1->E1_PREFIXO,		Nil},;
						{"E2_NUM",     SE1->E1_NUM,			Nil},;
						{"E2_PARCELA", _nNewParc,			Nil},;
						{"E2_TIPO",    SE1->E1_TIPO,		Nil},;
						{"E2_NATUREZ", SE1->E1_NATUREZ,		Nil},;
						{"E2_FORNECE", _cFornec,  	     	Nil},;
						{"E2_LOJA",    "01",        		Nil},;
						{"E2_NOMFOR",  SA2->A2_NREDUZ,		Nil},;
						{"E2_EMISSAO", dDataBase,			Nil},;
						{"E2_VENCTO",  dDataBase+30,		Nil},;
						{"E2_VENCREA", DataValida(dDataBase+30),Nil},;
						{"E2_VALOR",   _nDevolver,			Nil},;
						{"E2_HIST",    "DISTRATO: " + _cContrato,Nil},;
						{"E2_CYNUM",   SE1->E1_NUM,			Nil},;
						{"E2_CYPARC",  "001",				Nil}} 
   	
			MsExecAuto({|x,y|FINA050(x,y)},aCampos,3)
		
			If lMsErroAuto = .T.
				Alert('Nao foi possivel Gerar Contas a Pagar.')
				MostraErro()
				RestArea(aArea)                           
				oDlg01:End()
			EndIf
		Else
			Alert('Nao foi gerado o Contas a Pagar, pois nao foi encontrado nenhum pagamento do cliente.')
		EndIf
   	Else 
   		Alert('Valor do Distrato Igual a ZERO, nao sera gerado Contas a Pagar!')
   	EndIf

	RestArea(aArea)                           
	oDlg01:End()
Return
			
// ---------------------------------------------------------------------------			
Static Function GrvFornec(_cCliente, _cLoja)
Local aCampos 	:= {}
Local _cFornec  := ""
	
	lMsErroAuto := .F.
	
	_cFornec := GetSxeNum("SA2","A2_COD")
					
	aCampos := {}
	aCampos :={{"A2_FILIAL",	xFilial("SA2")	,Nil},;
				{"A2_COD",		_cFornec		,Nil},;	
				{"A2_LOJA",		"01"			,Nil},;
				{"A2_NOME",		SA1->A1_NOME	,Nil},;
				{"A2_NREDUZ",	SA1->A1_NREDUZ	,Nil},;
				{"A2_END",		SA1->A1_END		,Nil},;
				{"A2_BAIRRO",	SA1->A1_BAIRRO	,Nil},;		
				{"A2_MUN",		SA1->A1_MUN		,Nil},;
				{"A2_EST",		SA1->A1_EST		,Nil},;
				{"A2_TIPO",		SA1->A1_TIPO	,Nil},;
				{"A2_CEP",		SA1->A1_CEP		,Nil},;
				{"A2_CGC",		SA1->A1_CGC		,Nil},;
				{"A2_PFISICA",	SA1->A1_PFISICA	,Nil},;
				{"A2_TEL",		SA1->A1_TEL		,Nil},;
				{"A2_INSCR",	SA1->A1_INSCR	,Nil}}
		
	MsExecAuto({|x,y|MATA020(x,y)},aCampos,3)
		
	If lMsErroAuto = .T.
		Alert('Nao foi possivel Gerar automaticamente o Fornecedor.')
		MostraErro()
		_cFornec := ""
		RollBackSx8()
	Else
		ConfirmSx8()
	EndIf
	
Return _cFornec

// ---------------------------------------------------------------------------			
Static Function ValidPerDist(_nLiquido)
Local _lRet := .T.

if _nPerDist <  0 
	Alert("Percentual Invalido. Verifique!")
	_lRet := .F.
Endif

_nDistrato := (_nLiquido * _nPerDist) / 100

_nDevolver := _nDistrato - _nDespesa

Return _lRet                                                                            

// ---------------------------------------------------------------------------			
Static Function ValidDevolver(_nLiquido)
Local _lRet := .T.

if _nDistrato > _nLiquido 
	Alert("Atencao! O valor que sera devolvido é maior que o valor pago.")                             
	_lRet := .F.
EndIf

_nPerDist := (_nDistrato / _nLiquido) * 100 

_nDevolver := _nDistrato - _nDespesa

Return _lRet


Static Function ValidDespesa(_nLiquido)
Local _lRet := .T.

_nDevolver := _nDistrato - _nDespesa

Return _lRet
	
// ---------------------------------------------------------------------------			
// Filtros do Mbrose
// Filtro Inicial
Template Function FLEBIni()
//LEB->(DBSetOrder(3))
//Return '"' + xFilial("LEB") + "3" + '"'
LEB->(DBSetOrder(2))
Return xFilial("LEB") + "000000" 

          
// Filtro Final
Template Function FLEBFim()
//LEB->(DBSetOrder(3))
//Return '"' + xFilial("LEB") + "3" + '"'
LEB->(DBSetOrder(2))
Return xFilial("LEB") + "ZZZZZZ"


// Tela de Correcao
Static Function MostraCompSld(_aCompSld)
Local aArea := GetArea(), oDlg, aVetor := {}, oListCorr, nOpca  := 0, _cStatus := space(15)
     
if _nLiquido > 0
	aVetor := _aCompSld
	
	DEFINE MSDIALOG oDlg TITLE "Composicao do Saldo do Distrato do Contrato No. "+LEB->LEB_CONTRA From 10,10 To 33,90 OF oMainWnd
	@ 013,005 LISTBOX oListCorr FIELDS HEADER 	"Parcela",;    
												"Dt.Pagto",;
												"Vl.Pago",;
												"Mora",;
												"Multa",;
												"CM Atraso",;
												"Total",;
												"Saldo" SIZE 308,160 OF oDlg PIXEL
	oListCorr:SetArray(aVetor)
	oListCorr:bLine := {|| {	Transform(	aVetor[oListCorr:nAt,08],"@!"),;
								Transform(	aVetor[oListCorr:nAt,09],""),;
								Transform(	aVetor[oListCorr:nAt,04],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,01],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,02],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,06],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,10],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,11],"@e 9,999,999.99")}}
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()}) CENTER
Else
	Alert("Saldo igual a zero, nao ha pagamentos para compor o saldo do Distrato.")
EndIf
RestArea(aArea)
Return NIL

