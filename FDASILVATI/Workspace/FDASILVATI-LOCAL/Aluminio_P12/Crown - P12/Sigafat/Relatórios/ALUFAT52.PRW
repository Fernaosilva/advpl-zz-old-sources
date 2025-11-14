# INCLUDE "PROTHEUS.CH"
# INCLUDE "TOPCONN.CH"
#Define ENTER CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: | ALUFAT52 ³AUTOR: ³Luis Alberto Vieira    ³DATA: ³ 18/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gerar relacao em excel com os precos de fatuamento         ³±±
±±³          ³ divergentes.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Plastico                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³21/03/13³ PROJETO ARUMA TERESINA - CHAMADO 265299	  ³±±
±±³               ³        ³Ajuste de dbseek apos compartilhamento do ca- ³±±
±±³               ³        ³dastro de clientes, fornecedores e transporta-³±±
±±³               ³        ³doras										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
User Function ALUFAT52()
Local _aSays	:= {}
Local _aButtons:= {}
Local _nOpc		:= 0
Local _nCOI		:= 0
Local _oListBox
Local _lOk		:= .F.
Local _oOk 		:= LoadBitMap( GetResources(), "LBOK")
Local _oNo 		:= LoadBitMap( GetResources(), "LBNO")
Private _cProg	:= FunName()
Private _cTitulo	:= "Analise Divergencia Preços" + _cProg
Private _cPerg	:= "ALUFAT52"
Private _aPLCO02 := GetArea()
//Cria Perguntas no SX1
ValidPerg() 
//Carrega Perguntas
Pergunte(_cPerg,.F.)
//Verifica se tem o Excel Instalado
If !ApOleClient("MSExcel")
   ApMsgInfo("Microsoft Excel não instalado! Tente novamente...",FunName()) 
   Return
EndIf    

aAdd(_aSays, " Este programa tem como objetivo gerar planilha Excel das notas fiscais, " )
aAdd(_aSays, " com divergencia de preço, com base nos parâmetros informados. " )
                                                           
aAdd(_aButtons, { 5, .T., { || Pergunte(_cPerg,.t.) }})
aAdd(_aButtons, { 1, .T., { || _nOpc := 1, FechaBatch() }})
aAdd(_aButtons, { 2, .T., { || FechaBatch() }})

FormBatch( "Gerar Planilha", _aSays, _aButtons )

If _nOpc == 1 
	Processa({|| APLFAT52() },"Processando... Aguarde") 
endif 
RestArea(_aPLCO02)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: | APLFAT52 ³AUTOR: ³Luis Alberto           ³DATA: ³ 04/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Funcao auxiliar para processamento da funcao principal     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Plastico                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               |        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Static Function APLFAT52() 

Local _lCliExc := .T.

//CRIA ARQUIVO ANTENTANDO PARA NOMENCLATURA...
Private _cFileName := ALLTRIM(MV_PAR03)
Private _cDirPad := "C:\"
Private _cArq
IF ALLTRIM(_cFileName) == ""
	_cFileName := 'ALUFAT52.CSV"
ELSE
	_cFileName := _cFileName +".CSV"
ENDIF

_cArq := cGetFile(_cDirPad, "Selecione o diretório para salvar o arquivo...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)
_cArq += _cFileName
_nArq  	:= FCreate( _cArq )
//Verifica se conseguiu criar arquivo
If _nArq == -1
   ApMsgInfo("Nao conseguiu criar o arquivo! " + _cArq, FunName())
   Return
EndIf   

//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA1
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA1")
If SX2->X2_MODO == "C"
	_lCliExc := .F.
EndIf

//CRIANDO ARQUIVO TEMPORÁRIO...   
_cQuery := " SELECT C5_TABELA, D2_EMISSAO, D2_DOC, D2_SERIE,D2_ITEM, D2_COD, D2_QUANT, DA1_PRCVEN, "+ENTER
_cQuery += " D2_PRCVEN, D2_TOTAL, D2_VALBRUT, D2_VALIPI, D2_VALIMP5, D2_VALIMP6,  "+ENTER
_cQuery += " D2_PEDIDO, D2_ITEMPV, D2_CLIENTE, D2_LOJA, A1_NREDUZ ,DA1.D_E_L_E_T_ AS DA1DEL,DA1_USERGI,DA1_USERGA  "+ENTER
_cQuery += " FROM " +RETSQLNAME("SD2")+ " SD2, "+ENTER
_cQuery += RETSQLNAME("SC6")+" SC6,   "+ENTER
_cQuery += RETSQLNAME("SC5")+" SC5,   "+ENTER
_cQuery += RETSQLNAME("SA1")+" SA1,   "+ENTER
_cQuery += RETSQLNAME("DA1")+" DA1   "+ENTER
_cQuery  += " WHERE D2_FILIAL = '" + xFilial("SD2") + "'" + ENTER
_cQuery += " AND C6_NUM  = D2_PEDIDO " + ENTER
_cQuery += " AND C6_ITEM = D2_ITEMPV " + ENTER
_cQuery += " AND C6_NUM  = C5_NUM "    + ENTER
_cQuery += " AND C5_CLIENTE = A1_COD " + ENTER
_cQuery += " AND C5_LOJACLI = A1_LOJA "+ ENTER
_cQuery += " AND A1_A_TABP  = 'S' "    + ENTER
_cQuery += " AND DA1_CODTAB = C5_TABELA " + ENTER
_cQuery += " AND DA1_CODPRO = D2_COD "    + ENTER
_cQuery += " AND D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' " + ENTER
_cQuery += " AND D2_FILIAL = C6_FILIAL "    + ENTER
_cQuery += " AND C5_FILIAL = C6_FILIAL "    + ENTER
//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA1
If _lCliExc
	_cQuery += " AND C5_FILIAL = A1_FILIAL "    + ENTER
EndIf
_cQuery += " AND DA1_FILIAL = C5_FILIAL "    + ENTER
_cQuery += " AND SD2.D_E_L_E_T_ <> '*' " + ENTER
_cQuery += " AND SC6.D_E_L_E_T_ <> '*' " + ENTER
_cQuery += " AND SC5.D_E_L_E_T_ <> '*' " + ENTER
_cQuery += " AND SA1.D_E_L_E_T_ <> '*' " + ENTER
_cQuery += " ORDER BY D2_DOC,D2_SERIE,D2_ITEM,D2_EMISSAO,DA1.R_E_C_N_O_" +ENTER

MEMOWRITE("C:\TEMP\REL_DIV_PRECO.SQL",_cQuery)
//VERIFICA SE JA EXISTE ALIAS ABERTO OU NAO...
If Select('QUERY') > 0
	QUERY->(DbCloseArea())  	
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)
DBSELECTAREA("QUERY")
//CABECALHO
_cCOItens := " ;Analise Divergencia Preco;"
FWrite(_nArq, _cCOItens + ENTER )
_cCOItens := "Tabela;Emissao;Nota Fiscal;Serie;Item;Produto;Quantidade;Preço Venda na data;Preço Faturado;Valor Merc.;Valor Total;Valor IPI;Valor COFINS;Valor PIS;Pedido;Item pedido;Cod.Cliente;Loja;Nome;Garada pelo ACD?;Preco Venda Final;Observação"
FWrite(_nArq, _cCOItens + ENTER )

DbSelectArea("QUERY")  
//Gravando Itens no Arquivo CSV
While QUERY->(!Eof())

    _cDoc  := D2_DOC                                               
    _cSerie:= D2_SERIE
    _cItem := D2_ITEM
    _lDif  := .t.
    _cCOItens:=" "

    While QUERY->(!Eof()) .and. _cDoc+_cSerie+_cItem == D2_DOC+D2_SERIE+D2_ITEM
		_cCampo 	:= "DA1_USERGI"
		_cUserLG := Embaralha(&_cCampo,1)
		_dDataI := IIF(!Empty(_cUserLg),CTOD("01/01/96","DDMMYY") + Load2in4(Substr(_cUserLg,16)),"")
		_cCampo 	:= "DA1_USERGA"
		_cUserLG := Embaralha(&_cCampo,1)
		_dDataA := IIF(!Empty(_cUserLg),CTOD("01/01/96","DDMMYY") + Load2in4(Substr(_cUserLg,16)),"")
        If empty(_dDataA)
           _dDataA := dDatabase
        Endif 

        If QUERY->D2_DOC ='025664'
           _CSTOP:=' '
        Endif

       // Procura localizar o registro da tabela de preco na data de geracao da nota fiscal 
       // para comparar se havia diferenca de preco.
       If QUERY->D2_EMISSAO >= DTOS(_dDataI) .and. QUERY->D2_EMISSAO <=DTOS(_dDataA)
          If QUERY->DA1_PRCVEN = QUERY->D2_PRCVEN
             _lDif := .f.
			   _cCOItens := QUERY->(C5_TABELA+";"+DTOC(STOD(D2_EMISSAO))+";"+"'"+D2_DOC+";"+"'"+D2_SERIE+";"+"'"+D2_ITEM+";"+"'"+D2_COD+";"+Transform(D2_QUANT,"@E 999,999,999.99")+";")
			   _cCOItens += QUERY->(Transform(DA1_PRCVEN,"@E 999,999,999.9999")+";"+Transform(D2_PRCVEN,"@E 999,999,999.9999")+";"+Transform(D2_TOTAL,"@E 999,999,999.99")+";")
			   _cCOItens += QUERY->(Transform(D2_VALBRUT,"@E 999,999,999.99")+";"+Transform(D2_VALIPI,"@E 999,999,999.99")+";"+Transform(D2_VALIMP5,"@E 999,999,999.99")+";")
			   _cCOItens += QUERY->(Transform(D2_VALIMP6,"@E 999,999,999.99")+";"+"'"+D2_PEDIDO+";"+"'"+D2_ITEMPV+";")
			   _cCOItens += QUERY->("'"+D2_CLIENTE+";"+"'"+D2_LOJA+";"+A1_NREDUZ+";")
               //Identifica se a nota foi gerada pelo ACD pesquisando se existe etiqueta relacionada a nota de saida
               DbSelectArea("CB0")
			   DbOrderNickName("CB0NFSAI")
               If dbseek(xfilial("CB0")+QUERY->D2_DOC+QUERY->D2_SERIE+QUERY->D2_COD)
				   _cCOItens += "S"+";"
               Else
				   _cCOItens += "N"+";"
               Endif
	           DBSELECTAREA("QUERY")               
          Else 
             If _lDif
			   _cCOItens := QUERY->(C5_TABELA+";"+DTOC(STOD(D2_EMISSAO))+";"+"'"+D2_DOC+";"+"'"+D2_SERIE+";"+"'"+D2_ITEM+";"+"'"+D2_COD+";"+Transform(D2_QUANT,"@E 999,999,999.99")+";")
			   _cCOItens += QUERY->(Transform(DA1_PRCVEN,"@E 999,999,999.9999")+";"+Transform(D2_PRCVEN,"@E 999,999,999.9999")+";"+Transform(D2_TOTAL,"@E 999,999,999.99")+";")
			   _cCOItens += QUERY->(Transform(D2_VALBRUT,"@E 999,999,999.99")+";"+Transform(D2_VALIPI,"@E 999,999,999.99")+";"+Transform(D2_VALIMP5,"@E 999,999,999.99")+";")
			   _cCOItens += QUERY->(Transform(D2_VALIMP6,"@E 999,999,999.99")+";"+"'"+D2_PEDIDO+";"+"'"+D2_ITEMPV+";")
			   _cCOItens += QUERY->("'"+D2_CLIENTE+";"+"'"+D2_LOJA+";"+A1_NREDUZ+";")
               //Identifica se a nota foi gerada pelo ACD pesquisando se existe etiqueta relacionada a nota de saida
               DbSelectArea("CB0")
			   DbOrderNickName("CB0NFSAI")
               If dbseek(xfilial("CB0")+QUERY->D2_DOC+QUERY->D2_SERIE+QUERY->D2_COD)
				   _cCOItens += "S"+";"
               Else
				   _cCOItens += "N"+";"
               Endif
	           DBSELECTAREA("QUERY")               
               
             Endif
          Endif   
       Endif 
       If EMPTY(QUERY->DA1DEL) // Identifica o registro ativo na tabela de preco
          If QUERY->DA1_PRCVEN <> QUERY->D2_PRCVEN //Se o preco dor diferente da tabela atual, tambem deve gravar o registro para analise.
             If empty(_cCOItens)
     		    _cCOItens := QUERY->(C5_TABELA+";"+DTOC(STOD(D2_EMISSAO))+";"+"'"+D2_DOC+";"+"'"+D2_SERIE+";"+"'"+D2_ITEM+";"+"'"+D2_COD+";"+Transform(D2_QUANT,"@E 999,999,999.99")+";")
			    _cCOItens += QUERY->(Transform(D2_PRCVEN,"@E 999,999,999.9999")+";"+Transform(D2_PRCVEN,"@E 999,999,999.9999")+";"+Transform(D2_TOTAL,"@E 999,999,999.99")+";")
			    _cCOItens += QUERY->(Transform(D2_VALBRUT,"@E 999,999,999.99")+";"+Transform(D2_VALIPI,"@E 999,999,999.99")+";"+Transform(D2_VALIMP5,"@E 999,999,999.99")+";")
			    _cCOItens += QUERY->(Transform(D2_VALIMP6,"@E 999,999,999.99")+";"+"'"+D2_PEDIDO+";"+"'"+D2_ITEMPV+";")
			    _cCOItens += QUERY->("'"+D2_CLIENTE+";"+"'"+D2_LOJA+";"+A1_NREDUZ+";")
				_cCOItens += QUERY->(Transform(DA1_PRCVEN,"@E 999,999,999.9999")+";")
                //Identifica se a nota foi gerada pelo ACD pesquisando se existe etiqueta relacionada a nota de saida
                DbSelectArea("CB0")
			    DbOrderNickName("CB0NFSAI")
                If dbseek(xfilial("CB0")+QUERY->D2_DOC+QUERY->D2_SERIE+QUERY->D2_COD)
				    _cCOItens += "S"+";"
                Else
				    _cCOItens += "N"+";"
                Endif
	            DBSELECTAREA("QUERY")               
				_cCOItens += QUERY->(Transform(DA1_PRCVEN,"@E 999,999,999.9999")+";")
             Else
				_cCOItens += QUERY->(Transform(DA1_PRCVEN,"@E 999,999,999.9999")+";")
             Endif
             If !_lDif
				_cCOItens += "Preco sem divergencia na data de faturamento"
             Endif
             _lDif := .t.
          Endif
       Endif     
       dbskip()
    Enddo

    If _lDif
        If empty(_cCoITENS)
           _cSTOP:=' '   
        ENDIF 
		FWrite(_nArq, _cCOItens + ENTER )
		DBSELECTAREA("QUERY")               
//		QUERY->(DbSkip())     	
    Endif
EndDo	            
//FECHO A QUERY PRINCIPAL...
QUERY->(DbCloseArea())  
//ABRINDO EXCEL...
IncProc("Abrindo Excel...")
FClose(_nArq)
//Abre o Excel com os dados
oExcel:= MSExcel():New()
oExcel:WorkBooks:Open(_cArq)
oExcel:SetVisible(.T.)
oExcel:Destroy()

Return() 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: | ValidPerg³AUTOR: ³Luis Alberto           ³DATA: ³ 04/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Cria grupo de perguntas no SX1 para compatibilziar com     ³±±
±±³          ³ qualquer ambiente ou versao do sistema.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Plastico                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               |        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function ValidPerg()
Local _sAlias:=Alias()
Local _aRegs := {}
Local _nI,_nJ
	dbSelectArea("SX1")
	dbSetOrder(1)
	_cPerg := PADR(_cPerg,10)
		// Grupo/Ordem/Pergunta/Perg.Spa/Perg.Eng/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSpa01/DefEng01/Cnt01/Var02/Def02/DefSpa02/DefEng02/Cnt02/Var03/Def03/DefSpa03/DefEng03/Cnt03/Var04/Def04/DefSpa04/DefEng04/Cnt04/Var05/Def05/DefSpa05/DefEng05/Cnt05/F3/PYME/GRPSXG/HELP/PICTURE/IDFIL
		aAdd(_aRegs,{_cPerg,"01","Da Emissão?"		,"","","mv_ch1","D",8,0,0,"G","","MV_PAR01",""	,""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"02","Ate a Emissão?"	    ,"","","mv_ch2","D",8,0,0,"G","","MV_PAR02",""	,""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"03","Nome do Arquivo?"  ,"","","mv_chh","C", 20,0,0,"G","","MV_PAR03","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
	For _nI:=1 to Len(_aRegs)
		If !dbSeek(_cPerg+_aRegs[_nI,2])
			RecLock("SX1",.T.)
			For _nJ:=1 to FCount()
				If _nJ <= Len(_aRegs[_nI])
					FieldPut(_nJ,_aRegs[_nI,_nJ])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	
	dbSelectArea(_sAlias)

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: | C()      ³AUTOR: ³Luis Alberto           ³DATA: ³ 04/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Funcao responsavel por manter o Layout independente da     ³±±
±±³          ³ resolução horizontal do Monitor do Usuario.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Plastico                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               |        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Static Function C(_nTam)                                                         
Local _nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
	If _nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
		_nTam *= 0.8
	ElseIf (_nHRes == 798).Or.(_nHRes == 800)	// Resolucao 800x600
		_nTam *= 1
	Else	// Resolucao 1024x768 e acima
		_nTam *= 1.28
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para tema "Flat"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If "MP8" $ oApp:cVersion
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
			_nTam *= 0.90
		EndIf
	EndIf
Return Int(_nTam)  