#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ A1116TECT| Autor ³ Luis Alberto          ³ Data ³ 03/04/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entrada na recepcao do Ct-e via Totvs Colaboracao,³±±
±±³          ³ para alterar a TES. Pelo padrao o sistema utilizaria a TES ³±±
±±³          ³ contida no parametro MV_XMLTECT                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³26/08/14³ chamado 295299 |Não permitir  incluir uma data±±
±±³               ³        ³ de vencimento menor que uma qtd dias baseado ³±±
±±³               ³        ³ na date()                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³09/01/14³ chamado 308922 |Habilitar uma excessao por    ±±
±±³               ³        ³ fornecedor na validação da qtd de dias de    ³±±
±±³               ³        ³ vencimento.                                  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function A116TECT()
Local oXml := Paramixb[1]
Local _aRet:= {}

If ValType(oXML) == "U"
//	conout("A116tect -DOCUMENTO NAO POSSUI XML ORIGEM.DOC: "+SDS->DS_DOC+" SERIE:"+SDS->DS_SERIE+" FORNECE:"+SDS->DS_FORNEC)
//    ALERT("DOCUMENTO NAO POSSUI XML ORIGEM.DOC: "+SDS->DS_DOC+" SERIE:"+SDS->DS_SERIE+" FORNECE:"+SDS->DS_FORNEC)
	_cTes := GetNewPar("MV_XMLTECT"	,"")	//TES
	_cCP  := GetNewPar("CE_XMLCPCT"	,"")	//CP
	aAdd(_aRet,_cTes)
	aAdd(_aRet,_cCP)
   Return(_aRet)
Endif
_cEmit  := AllTrim(oXML:_cteproc:_cte:_InfCte:_Emit:_CNPJ:Text)
_cRemet := AllTrim(oXML:_cteproc:_cte:_InfCte:_Rem:_CNPJ:Text) //-- Armazena o CNPJ do rementente das notas contidas no conhecimento
_cDest  := AllTrim(oXML:_cteproc:_cte:_InfCte:_Dest:_CNPJ:Text) //-- Armazena o CNPJ do destinatario das notas contidas no conhecimento
_aNfOrig:= " "
_cTes   := " "
_cFornCTe := " "
_cLojaCTe := " "
_cNomeCTe := " "
_cCPForn  := " "
_aDadosFor := Array(2) //-- 1- Codigo; 2-Loja 
_lChek    := .F.//Flag de verificacao da data de vencimento //Alex Borges 27/08/2014 - Chamado 295299 

//Identifica o fonecedor do ct-e
SA2->(dbSetOrder(3))
If SA2->(dbSeek(xFilial("SA2")+_cEmit))
	_cFornCTe := SA2->A2_COD
	_cLojaCTe := SA2->A2_LOJA
	_cNomeCTe := SA2->A2_NOME
	_cCPForn  := SA2->A2_COND
EndIf



//Se o remetente for a Crown significa que eh um Ct-e sobre nf-e de saida
If _cRemet = SM0->M0_CGC
	
	//Identifica a nf de origem para definir qual TES serah utilizado no CT-e sobre nf de saida
//	If ValType(XmlChildEx(oXML:_cteproc:_cte:_InfCte:_Rem:_infNFe)) <> "U"
	If VALTYPE(XmlChildExXmlChildEx(oXML:_cteproc:_cte:_InfCte:_Rem,"_INFNFE")) <> "U"
		_aNfOrig:= If(ValType(oXML:_cteproc:_cte:_InfCte:_Rem:_infNFe) == "O",{oXML:_cteproc:_cte:_InfCte:_Rem:_infNFe},oXML:_cteproc:_cte:_InfCte:_Rem:_infNFe)
		
		SD2->(dbSetOrder(3))
		For nX := 1 To Len(_aNfOrig)
			_cChaveNF :=	AllTrim(_aNfOrig[nX]:_CHAVE:Text)
			_cSerie := ALLTRIM(STRTRAN(substr(_cchaveNF,23,3),"0"," "))
			_cDoc   := substr(_cchaveNF,26,9)
			If SD2->(dbSeek(xFilial("SD2")+_cDoc+_cSerie))
               While !eof() .and. SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE = XFILIAL("SD2")+ _cDoc+_cSerie
					SF4->(dbSetOrder(1))
					If SF4->(dbSeek(xFilial("SF4")+SD2->D2_TES))
						If !empty(SF4->F4_A_TESCT)
							_cTes := SF4->F4_A_TESCT
						Endif
					Endif
					SD2->(Dbskip())
			    Enddo
			Endif
		Next
	ElseIf VALTYPE(XmlChildExXmlChildEx(oXML:_cteproc:_cte:_InfCte:_Rem,"_INFNF")) <> "U"
		_aNfOrig:= If(ValType(oXML:_cteproc:_cte:_InfCte:_Rem:_infNF) == "O",{oXML:_cteproc:_cte:_InfCte:_Rem:_infNF},oXML:_cteproc:_cte:_InfCte:_Rem:_infNF)
		
		SD2->(dbSetOrder(3))
		For nX := 1 To Len(_aNfOrig)
			_cSerie   :=	AllTrim(_aNfOrig[nX]:_SERIE:Text)
            If len(_cSerie) = 1   
	            _cSerie := _cSerie + SPACE(2)
	        Elseif len(_cSerie) = 2
	            _cSerie := _cSerie + SPACE(1)
	        Endif
			_cDoc   := STRZERO(VAL(ALLTRIM(_aNfOrig[nX]:_NDOC:Text)),9)
			If SD2->(dbSeek(xFilial("SD2")+_cDoc+_cSerie))
               While !eof() .and. SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE = XFILIAL("SD2")+ _cDoc+_cSerie
					SF4->(dbSetOrder(1))
					If SF4->(dbSeek(xFilial("SF4")+SD2->D2_TES))
						If !empty(SF4->F4_A_TESCT)
							_cTes := SF4->F4_A_TESCT
						Endif
					Endif
					SD2->(Dbskip())
			    Enddo
			Endif
		Next
	Endif
	If !empty(_cTes)
		aAdd(_aRet,_cTes)
		//Identifica a condicao de pagamento pelo pedido de compras
		SC7->(dbSetOrder(1))
		If SC7->(dbSeek(xFilial("SC7")+SDT->DT_PEDIDO+SDT->DT_ITEMPC))
			_cCPForn := SC7->C7_COND
			aAdd(_aRet,_cCPForn)
		Endif
	Endif
	
Else

        //Identifica o codigo do fornecedor do remetente
		SA2->(dbSetOrder(3))
		If SA2->(dbSeek(xFilial("SA2")+_cRemet))
			_aDadosFor[1] := SA2->A2_COD
			_aDadosFor[2] := SA2->A2_LOJA
		Else
			_aDadosFor[1] := CriaVar("A2_COD",.F.)
			_aDadosFor[2] := CriaVar("A2_LOJA",.F.)
		EndIf
		

	//Identifica a nf de origem para definir qual TES serah utilizado no CT-e sobre nf de entrada
	If VALTYPE(XmlChildExXmlChildEx(oXML:_cteproc:_cte:_InfCte:_Rem,"_INFNFE")) <> "U"
//	If ValType(oXML:_cteproc:_cte:_InfCte:_Rem:_infNFe) <> "U"
		_aNfOrig:= If(ValType(oXML:_cteproc:_cte:_InfCte:_Rem:_infNFe) == "O",{oXML:_cteproc:_cte:_InfCte:_Rem:_infNFe},oXML:_cteproc:_cte:_InfCte:_Rem:_infNFe)
		
		SD1->(dbSetOrder(1))
		For nX := 1 To Len(_aNfOrig)
			_cChaveNF :=	AllTrim(_aNfOrig[nX]:_CHAVE:Text)
			_cSerie := ALLTRIM(STRTRAN(substr(_cchaveNF,23,3),"0"," "))
            If len(_cSerie) = 1   
	            _cSerie := _cSerie + SPACE(2)
	        Elseif len(_cSerie) = 2
	            _cSerie := _cSerie + SPACE(1)
	        Endif
			_cDoc   := substr(_cchaveNF,26,9)
			If SD1->(dbSeek(xFilial("SD1")+_cDoc+_cSerie+_aDadosFor[1]+_aDadosFor[2]))
                While !eof() .and. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA = xFilial("SD1")+_cDoc+_cSerie+_aDadosFor[1]+_aDadosFor[2]
					SF4->(dbSetOrder(1))
					If SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES))
						If !empty(SF4->F4_A_TESCT)
							_cTes := SF4->F4_A_TESCT
						Endif
					Endif
					SD1->(Dbskip())
			    Enddo
				
			Endif
		Next
	ElseIf VALTYPE(XmlChildExXmlChildEx(oXML:_cteproc:_cte:_InfCte:_Rem,"_INFNF")) <> "U"
		_aNfOrig:= If(ValType(oXML:_cteproc:_cte:_InfCte:_Rem:_infNF) == "O",{oXML:_cteproc:_cte:_InfCte:_Rem:_infNF},oXML:_cteproc:_cte:_InfCte:_Rem:_infNF)
		
		SD1->(dbSetOrder(1))
		For nX := 1 To Len(_aNfOrig)
			_cSerie   :=	AllTrim(_aNfOrig[nX]:_SERIE:Text)
            If len(_cSerie) = 1   
	            _cSerie := _cSerie + SPACE(2)
	        Elseif len(_cSerie) = 2
	            _cSerie := _cSerie + SPACE(1)
	        Endif
			_cDoc   := STRZERO(VAL(ALLTRIM(_aNfOrig[nX]:_NDOC:Text)),9)
			If SD1->(dbSeek(xFilial("SD1")+_cDoc+_cSerie+_aDadosFor[1]+_aDadosFor[2]))
                While !eof() .and. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA = xFilial("SD1")+_cDoc+_cSerie+_aDadosFor[1]+_aDadosFor[2]
					SF4->(dbSetOrder(1))
					If SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES))
						If !empty(SF4->F4_A_TESCT)
							_cTes := SF4->F4_A_TESCT
						Endif
					Endif
					SD1->(Dbskip())
			    Enddo
				
			Endif
		Next
	Endif
	If !empty(_cTes)
		aAdd(_aRet,_cTes)
        If Empty(_cCPForn)
            alert("Condicao de pagamento do fornecedor nao preenchida.Verificar o cadastro do fornecedor: "+_cFornCTe+"-"+_cNomeCte)  
 		Endif
   		aAdd(_aRet,_cCPForn)
    Else
        alert("TES referente a nota de origem "+_cDoc +" sem amarracao com o TES Ct-e.Verificar o cadastro o campo TES Ct-e no cadastro de TES: "+_cFornCTe+"-"+_cNomeCte)  
	Endif
Endif

If len(_aRet) <> 2
    //Passar um TES e CP invalidos para que o TOTVS COLABORACAO nao permita gerar o documento de entrada e apresenta uma ocorrencia de erro, forcando o usuario
    //a efetuar a amarracao da TES
	_cTes := GetNewPar("MV_XMLTECT"	,"")	//TES 
	_cCP  := GetNewPar("CE_XMLCPCT"	,"")	//CP
	aAdd(_aRet,_cTes)
	aAdd(_aRet,_cCP)
Endif

//Alex Borges 27/08/2014 - Chamado 295299 
//Verifica se a TES gera Duplicata
dbSelectArea("SF4")
dbSetOrder(1)
If dbSeek(xFilial("SF4")+_cTes)
	If SF4->F4_DUPLIC = 'S'
		_lChek := .T.
	EndIf
Endif

If _lChek
	//Alex Borges 26/08/2014 - Chamado 295299 
	//Simula as datas de pagamento da NF
	aPagto := Condicao(SDS->DS_VALMERC,_cCPForn,,SDS->DS_EMISSA)
	//Para cada parcela verifica a data	
	For x:=1 To Len(aPagto)
		// Valida a data de vencimento
		//If !u_chkVenc(aPagto[x][1]) - Alex Borges - 09/01/14 - chamado 308922 
		If !u_chkVenc("T",aPagto[x][1])
			//Caso não encontrar retorna a TES de bloqueio, para não permitir a entrada da NF
			_aRet:= {GetNewPar("MV_XMLTECT"	,""),GetNewPar("CE_XMLCPCT"	,"")}
			Exit
		EndIf
	Next x
EndIf

Return _aRet
