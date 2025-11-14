# INCLUDE "PROTHEUS.CH"
# INCLUDE "TOPCONN.CH"
#Define ENTER CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: | ALUFIN17 ³AUTOR: ³Luis Alberto Vieira    ³DATA: ³ 19/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gerar relacao em excel com as divergencias em aberto       ³±±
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
User Function ALUFIN17()
Local _aSays	:= {}
Local _aButtons:= {}
Local _nOpc		:= 0
Local _nCOI		:= 0
Local _oListBox
Local _lOk		:= .F.
Local _oOk 		:= LoadBitMap( GetResources(), "LBOK")
Local _oNo 		:= LoadBitMap( GetResources(), "LBNO")
Private _cProg	:= FunName()
Private _cTitulo	:= "Analise Divergencias em aberto" + _cProg
Private _cPerg	:= "ALUFIN17"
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

aAdd(_aSays, " Este programa tem como objetivo gerar planilha Excel com as divergencias " )
aAdd(_aSays, " em aberto, com base nos parâmetros informados. " )
                                                           
aAdd(_aButtons, { 5, .T., { || Pergunte(_cPerg,.t.) }})
aAdd(_aButtons, { 1, .T., { || _nOpc := 1, FechaBatch() }})
aAdd(_aButtons, { 2, .T., { || FechaBatch() }})

FormBatch( "Gerar Planilha", _aSays, _aButtons )

If _nOpc == 1 
	Processa({|| APLFIN17() },"Processando... Aguarde") 
endif 
RestArea(_aPLCO02)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: | APLFIN17 ³AUTOR: ³Luis Alberto           ³DATA: ³ 04/12/08 ³±±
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

Static Function APLFIN17() 
//CRIA ARQUIVO ANTENTANDO PARA NOMENCLATURA...
Private _cFileName := ALLTRIM(MV_PAR01)
Private _cDirPad := "C:\"
Private _cArq
IF ALLTRIM(_cFileName) == ""
	_cFileName := 'ALUFIN17.CSV"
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
//CRIANDO ARQUIVO TEMPORÁRIO...   

_cQuery := " SELECT ZD_FILIAL,ZD_NUM,ZD_SERIE,ZD_NREDUZ,ZD_DATA,ZD_FORNECE,ZD_LOJA,ZD_DIVERG,ZD_SOLICIT,ZD_SOLUCAO,ZD_PEDIDO,ZD_ITEMPC,ZD_DTLIB1,ZD_USULIB,ZD_DTLIB2,ZD_USULIBF,ZD_VALOR,E2_BAIXA,E2_VENCREA, "+ENTER
_cQuery += " SZD.D_E_L_E_T_  "+ENTER
_cQuery += " FROM " +RETSQLNAME("SZD")+ " SZD, "+RETSQLNAME("SE2")+ " SE2 "+ENTER
//_cQuery  += " WHERE D2_FILIAL = '" + xFilial("SD2") + "'" + ENTER
_cQuery += " WHERE  (ZD_LIBERA <>'S' OR ZD_LIBFIN <> 'S' OR E2_BAIXA =' ') " + ENTER
_cQuery += " AND SZD.D_E_L_E_T_ <> '*' " + ENTER
_cQuery += " AND SE2.D_E_L_E_T_ <> '*' " + ENTER
_cQuery += " AND ZD_FILIAL  = E2_FILIAL " + ENTER
_cQuery += " AND ZD_SERIE   = E2_PREFIXO " + ENTER
_cQuery += " AND ZD_NUM     = E2_NUM " + ENTER
_cQuery += " AND ZD_FORNECE = E2_FORNECE " + ENTER
_cQuery += " AND ZD_LOJA    = E2_LOJA " + ENTER
If !empty(mv_par02)
	_cQuery += "AND (UPPER(ZD_SOLICIT) IN UPPER('"+ALLTRIM(MV_PAR02)+"'))" + ENTER
Endif
_cQuery += " ORDER BY ZD_FILIAL,ZD_SERIE,ZD_NUM" + ENTER

MEMOWRITE("C:\TEMP\REL_DIVERG.SQL",_cQuery)
//VERIFICA SE JA EXISTE ALIAS ABERTO OU NAO...
If Select('QUERY') > 0
	QUERY->(DbCloseArea())  	
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)
DBSELECTAREA("QUERY")
//CABECALHO
_cCOItens := " ;Divergencia em aberto;"
FWrite(_nArq, _cCOItens + ENTER )
_cCOItens := "Filial;Numero;Serie;Fornecedor;Data;Cod.Fornecedor;Cod.Divergencia;Descr.Divergencia;Solicitante;Solucao;Solicitacao Compras;Emissao SC;Liberacao SC;Liberador SC;Contrato;Emissao Contrato;Data Inicio Contrato;Data Final Contrato;Pedido;Emissao Pedido;Liberação Pedido Nivel 1;Liberador Pedido Nivel1;Liberação Pedido Nivel 2;Liberador Pedido Nivel2;Data Liberação Div.Nivel 1;Liberador Div.Nivel 1;Data Liberação Div.Nivel 2;Liberador Div.Nivel 2;Valor;Vencimento;Baixa "
FWrite(_nArq, _cCOItens + ENTER )

DbSelectArea("QUERY")  
//Gravando Itens no Arquivo CSV
While QUERY->(!Eof())

       _cPedido := QUERY->ZD_PEDIDO
       _cItemPed:= QUERY->ZD_ITEMPC
       _dEmissaoPC:=CTOD("  /  /  ")
       _cSolic  := ' '
       _cItemSol:= ' '
       _dEmissaoSC:=CTOD("  /  /  ")
       _dDtLibSC := CTOD("  /  /  ")
       _cLibSC   := ' '
       _dDtContr := CTOD("  /  /  ")
       _cContr   := ' '

       _dDtPCNv1:=CTOD("  /  /  ") 
       _dDtPCNv2:=CTOD("  /  /  ") 
       _cLbPCNv1:=" "
       _cLbPCNv2:=" "
       _cDescDiv:=" "
       
       _dDtIniSC3:=CTOD("  /  /  ") 
       _dDtFimSC3:=CTOD("  /  /  ") 

       If !EMPTY(QUERY->ZD_PEDIDO)
		  DbSelectArea("SC7")  
		  Dbsetorder(1)
		  Dbseek(xfilial("SC7")+QUERY->ZD_PEDIDO+QUERY->ZD_ITEMPC)
		  If found() 
	         _dEmissaoPC:=SC7->C7_EMISSAO
		     If SC7->C7_TIPO =1 // Pedido de compra
				  DbSelectArea("SC1")  
				  Dbsetorder(1)
				  Dbseek(xfilial("SC1")+SC7->C7_NUMSC+SC7->C7_ITEMSC)
                  If found()
			         _cSolic  := SC1->C1_NUM
			         _dEmissaoSC:=SC1->C1_EMISSAO
			         _dDtLibSC := SC1->C1_DATALIB
			         _cLibSC   := SC1->C1_CRWUSUL
                  Endif
			 Elseif SC7->C7_TIPO =2 // AE
				  DbSelectArea("SC3")  
				  Dbsetorder(1)
				  Dbseek(xfilial("SC3")+SC7->C7_NUMSC+SC7->C7_ITEMSC)
                  If found()
                     _dDtIniSC3:= SC3->C3_DATPRI
                     _dDtFimSC3:= SC3->C3_CRWDATL
				     _dDtContr := SC3->C3_EMISSAO
			         _cContr   := SC3->C3_NUM
                  Endif
			 Endif
		  Endif
          // Localiza liberacoes
		  DbSelectArea("SCR")  
		  Dbsetorder(4) //CR_NUM+CR_NIVEL
		  Dbseek(xfilial("SCR")+QUERY->ZD_PEDIDO)
		  While !eof() .and. CR_NUM = QUERY->ZD_PEDIDO
             If CR_NIVEL =='01' .and. !EMPTY(CR_LIBAPRO)  //Liberacao nivel 1
		       _dDtPCNv1:=CR_DATALIB
    		   IF PswSeek(CR_USER)  
			      _aUser:= PswRet(1)
                  _cLbPCNv1 := _aUser[1][2]
               ENDIF
             Elseif  CR_NIVEL =='02' .and. !EMPTY(CR_LIBAPRO) //Liberacao nivel 2
		       _dDtPCNv2:=CR_DATALIB
    		   IF PswSeek(CR_USER)  
			      _aUser:= PswRet(1)
                  _cLbPCNv2 := _aUser[1][2]
               ENDIF
             Endif
             dbskip() 
		  Enddo
       Endif

       
       //Localiza tabela de descricao das divergencias
	   DbSelectArea("SX5")  
       Dbsetorder(1) //TABELA+CHAVE
       Dbseek(xfilial("SX5")+"Z8"+ALLTRIM(QUERY->ZD_DIVERG))
       If found()
          _cDescDiv:= X5_DESCRI
       Endif
       

		dbSelectArea("SM0")
		dbSetOrder(1)   
		_nRegistro := Recno()
		dbSeek(SM0->M0_CODIGO+QUERY->ZD_FILIAL)
        _cNomeEmp:= M0_NOME
		dbGoto(_nRegistro)

	   DbSelectArea("QUERY") 
       _cSolucao :=STRTRAN(QUERY->ZD_SOLUCAO, ";", " ")	//Substitui o ; por espaco, senao a planilha fica com os campos desposicionados quando tem ; no cammpo
	    

	   _cCOItens := QUERY->(ZD_FILIAL+"-"+_cNomeEmp+";"+"'"+ZD_NUM+";"+"'"+ZD_SERIE+";"+ZD_NREDUZ+";"+DTOC(STOD(ZD_DATA))+";"+"'"+ZD_FORNECE+";"+"'"+ZD_DIVERG+";"+_cDescDiv+";"+"'"+ZD_SOLICIT+";"+"'"+_cSolucao+";")
	   _cCOItens += "'"+_cSolic+";"+DTOC(_dEmissaoSC)+";"
 	   _cCOItens += DTOC(_dDtLibSC)+";"
	   _cCOItens += "'"+_cLibSC+";"
	   _cCOItens += "'"+_cContr+";"+DTOC(_dDtContr)+";"
 	   _cCOItens += DTOC(_dDtIniSC3)+";"
 	   _cCOItens += DTOC(_dDtFimSC3)+";"
	   _cCOItens += "'"+_cPedido+";"+DTOC(_dEmissaoPC)+";"
	   _cCOItens += DTOC(_dDtPCNv1)+";"+"'"+_cLbPCNv1+";"+DTOC(_dDtPCNv2)+";"+"'"+_cLbPCNv2+";"
	   _cCOItens += QUERY->(DTOC(STOD(ZD_DTLIB1))+";"+ZD_USULIB+";"+DTOC(STOD(ZD_DTLIB2))+";"+ZD_USULIBF+";")
	   _cCOItens += QUERY->(Transform(ZD_VALOR,"@E 999,999,999.99")+";")
 	   _cCOItens += QUERY->(DTOC(STOD(E2_VENCREA))+";")
 	   _cCOItens += QUERY->(DTOC(STOD(E2_BAIXA))+";")

       FWrite(_nArq, _cCOItens + ENTER )
               
       dbskip()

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
		aAdd(_aRegs,{_cPerg,"01","Nome do Arquivo?"  ,"","","mv_ch1","C", 30,0,0,"G","","MV_PAR01","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
		aAdd(_aRegs,{_cPerg,"02","Usuario        ?"  ,"","","mv_ch2","C", 30,0,0,"G","","MV_PAR02","",""		,""		,""		,"",""	 ,""	,""		,"",""		,""		,""		,"","","","","","","","","","","","","","","","","",""})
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