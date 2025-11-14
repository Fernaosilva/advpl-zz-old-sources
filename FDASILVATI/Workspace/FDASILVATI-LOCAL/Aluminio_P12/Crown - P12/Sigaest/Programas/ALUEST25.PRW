#include "rwmake.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#INCLUDE "XMLXFUN.CH"
#Define ENTER CHR(13)+CHR(10)    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³  ALUEST25³AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 06/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Chamada do Programa de Criacao da prenota entrada via      ³±±
±±³          ³ arquivo XML                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto        ³07/03/11³Programa criado com base na ultima versao do  ³±±
±±³               ³        ³aluest11 antes da aplicacao do projeto PIA.   ³±± 
±±³               ³        ³O ojbeto eh separar o recebimento             ³±±
±±³               ³        ³do xml do operador logistico(ALUEST11) do     ³±±
±±³               ³        ³xml dos demais fornecedores (ALUEST25)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto        ³15/07/11³Alteracao para rejeitar o recebimento da nota ³±±
±±³               ³        ³se nao existir o registro na tabela de        ³±± 
±±³               ³        ³amarracao produto x fornecedor.Chamado 209782 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUEST25()

Private _nProb

if Select("SX2") == 0
	conout("ALUEST25: Inicio JOB")
	u_IaEst25()
	if _nProb > 0
		conout("ALUEST25: Houve problemas no processamento de alguns arquivos, favor verificar o log.")
	endif
	conout("ALUEST11: Fim JOB")
else
	MSAGUARDE({|| u_IaEst25() }	, "Aguarde, Processando Arquivos XML...")
	Alert("Processamento Concluído!!!" + chr(13) + chr(10);
	   		+ iif(_nProb>0,"Verifique o arquivo de LOG para ter informações dos " +str(_nProb)+ " problemas.","Nenhum problema encontrado."))
endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³  IAEST25 ³AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 06/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Criacao da prenota de entrada via arquivo XML              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alexandre     ³29/04/10³Verificacao do Tipo de Nota de Entrada        ³±±
±±³ Alexandre     ³30/08/10³Verificacao de existencia de chave no xml     ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function IAEST25()

Local _nX, _nY
Local _cArqXml
Local _aArquivos, _aDados, _aItens, _aRet
Local _cDir, _cDirLog, _cDirProc, _cDirErro,_cDirEmp, _cTipo
Local _cCNPJ, _cAmb, _lRet

Private lMsErroAuto, cError, cWarning  //Variaveis padrao para execucao de rotina interna, nao pode mudar o nome
Private _mErro


_cDir		:= "\XMLNfeEnt\Recebidas\"
_cDirLog	:= "\XMLNfeEnt\Log\"
_cDirErro	:= "\XMLNfeEnt\XMLErro\"
_cDirProc	:= "\XMLNfeEnt\Processadas\"
_cDirEmp	:= ""
_aArquivos	:= DIRECTORY(_cDir+ "*.xml")
_aDados 	:= {}
_aItens 	:= {}
_aRet		:= {}
cError		:= ""
cWarning	:= ""
_mErro		:= ""
_cTipo		:= ""
_cCNPJ 		:= ""
_nProb		:= 0

_cEmp:=SM0->M0_CODIGO
_cFil:=SM0->M0_CODFIL
_lProc		:= .T.

ConOut("ALUEST25: Iniciando")

If !File( "\XMLNfeEnt" )
	MakeDir("\XMLNfeEnt")
endif

If !File( Substr( _cDir, 1, len(_cDir)-1 ))
	MakeDir(_cDir)
endif

if len(_aArquivos) == 0
	_merro := " (Nenhum arquivo a ser processado) "
endif

for _nX := 1 to len(_aArquivos)

	_cArqXml := _cDir + _aArquivos[_nX][01]
	ConOut("ALUEST25: Lendo-> " + _cArqXml)
	
	_oXml := XmlParserFile( _cArqXml, "_", @cError, @cWarning )

	_nXmlStatus := XMLError()

	if empty(alltrim(cError))
		if type("_oXml:_NFeProc:_NFE") <> "U"
			_oNF        := _oXml:_NFeProc:_NFE
			_oChave		:= _oXml:_NFeProc:_protNFE:_infProt
	*-------------------------------------*
	* Incluido por Alexandre em 30/08/10  *
	*-------------------------------------*
		elseif type("_oXml:_NFE") <> "U"
			_oNF        := _oXml:_NFE
			if type("_oXml:_protNFE:_infProt") <> "U"
				_oChave		:= _oXml:_protNFE:_infProt
			else
				_oNF	:= Nil
				_merro 	+= " Arquivo Inválido - Não localizada Chave no Arquivo XML "
				alert("Erro no XML " + _cArqXml + chr(13) +;
					" Arquivo Inválido - Não localizada Chave no Arquivo XML "	)
			endif
		else
			_oNF	:= Nil
			_merro 	+= " Arquivo Inválido - Não localizada Árvore XML "
			alert("Erro no XML " + _cArqXml + chr(13) +;
					" Arquivo Inválido - Não localizada Árvore XML "	)
		endif
	else
		_oNF	:= Nil
	*-------------------------------------*
	endif

	if _oNF == Nil
		alert("Erro no XML " + _cArqXml)
		ConOut("ALUEST25: Erro no XML-> " + _cArqXml)
		_merro 	+= " Arquivo Inválido "
		loop
		exit
	endif

	_cTipo		:= upper(_oNF:_InfNfe:_IDE:_NatOp:Text)


	*---------------------------------*
	* Incluido por Alexandre em 29/04/10  *
	*---------------------------------*
	_oNFRef     := IIf(Type("_oNF:_InfNfe:_IDE:_NFRef")=="U",Nil,IIf(Type("_oNF:_InfNfe:_IDE:_NFRef:_nNF")=="U",Nil,_oNF:_InfNfe:_IDE:_NFRef))
	*---------------------------------*
	_oEmitente  := _oNF:_InfNfe:_Emit
	_oIdent     := _oNF:_InfNfe:_IDE
	_oDestino   := _oNF:_InfNfe:_Dest
	_oTotal     := _oNF:_InfNfe:_Total
	_oTransp    := IIf(Type("_oNF:_InfNfe:_Transp")=="U",Nil,_oNF:_InfNfe:_Transp)
	_oDet       := _oNF:_InfNfe:_Det
	_oDet 	   	:= IIf(ValType(_oDet)=="O",{_oDet},_oDet)
	_oCompra    := IIf(Type("_oNF:_InfNfe:_Compra")=="U",Nil,IIf(Type("_oNF:_InfNfe:_Compra:_xPed")=="U",Nil,_oNF:_InfNfe:_Compra) )

	*--------------------------------------------------------------------------------*
	* Incluido por Alberto em 15/07/11                                                         *
	* Revisao geral do programa e inclusao de validacoes                                       *
	*--------------------------------------------------------------------------------*
	if substr(_cTipo,1,14) == "BENEFICIAMENTO" .or. substr(_ctipo,1,9)= "DEVOLUCAO"
	    _cCNPJFor :=   _oEmitente:_CNPJ:TEXT
		DbSelectArea("SA1")
		DbSetOrder(3)
		DbGoTop()
		DbSeek(xFilial("SA1") + _cCNPJFor)
		If !found()
			_merro 	+= " Cliente nao cadastrado CNPJ: " +_cCNPJFor +ENTER
			alert("Erro no XML " + _cArqXml + chr(13) +;
					" Cliente nao cadastrado CNPJ:"+_cCNPJFor	)
				ConOut("ALUEST25: Erro no XML-> " + _cArqXml)
			_nProb++
			_lProc		:= .F.
    		_cDoc  := alltrim(_oIdent:_NNf:Text)    
    		_cSerie:= alltrim(_oIdent:_Serie:Text) 
        Else
		    _cOper := A1_A_OPER
            _cAlmDep:= A1_DEPFECH
            _cCliXml :=SA1->A1_COD+"/"+SA1->A1_LOJA 
            _cNomeXml:=ALLTRIM(SA1->A1_NREDUZ)
		    _cCNPJDest :=   _oDestino:_CNPJ:TEXT

			If AllTrim(SM0->M0_CGC) <> Alltrim(_cCNPJDest) 
			    _cNomeDest :=   _oDestino:_XNOME:TEXT
				_merro 	+= " CNPJ do destinatario utilizado no XML invalido. Destinatario não é a Crown."+ENTER+"CNPJ: " +_cCNPJDest +" Destinatario: "+_cNomeDest+ENTER
				alert("Erro no XML " + _cArqXml + chr(13) +;
						"  CNPJ do destinatario utilizado no XML invalido. Destinatario não é a Crown."+ENTER+;
				       " CNPJ: " +_cCNPJDest +" Destinatario:"+_cNomeDest+ENTER	)
					ConOut("ALUEST25: Erro no XML-> " + _cArqXml)
				_nProb++
				_lProc		:= .F.
            Endif

            //Verifica se a nota existe no sistema  

    		_cDoc  := alltrim(_oIdent:_NNf:Text)
    		_cSerie:= alltrim(_oIdent:_Serie:Text)
			DbSelectArea("SF1")
			DbSetOrder(1)
			DbGoTop()
			DbSeek(xFilial("SF1") + Strzero(val(_cDoc),9) + padr(_cSerie,3) + SA1->A1_COD + SA1->A1_LOJA)
			
			if found()
	 			 _merro 	+= " Nota fiscal " +_cDoc+ " Serie "+_cSerie+ " já existe "+ENTER
			     alert("Erro no XML " + _cArqXml + chr(13) +;
				       " Nota fiscal " +_cDoc+ " Serie "+_cSerie+ " já existe "+ENTER	)
					 ConOut("ALUEST25: Erro no XML-> " + _cArqXml)
			     _nProb++
				_lProc		:= .F.
            Endif
		    If empty(_cOper)   //Se for operador logistico
					_merro 	+= " Cliente é um operador logistico.Essa nota não pode ser recebida por essa rotina "+ENTER
					alert("Erro no XML " + _cArqXml + chr(13) +;
						" Cliente é um operador logistico.Essa nota não pode ser recebida por essa rotina"	)
					ConOut("ALUEST25: Erro no XML-> " + _cArqXml)
					_nProb++
					_lProc		:= .F.
        	Else  
                _cProdFor:=""
				For _nY := 1 to Len(_oDet)
                       //Validar se existe a amarracao produto x cliente SA7
	   			       _cCodProd := _oDet[_nY]:_Prod:_cProd:TEXT
					   DbSelectArea("SA7")
					   DbSetOrder(2)
					   DbGoTop()
					   DbSeek(xFilial("SA7") + _cCodProd )
                       IF !found() 
                         _cProdFor+="Prod.Cliente:"+_cCodProd+" Cod.Cliente:"+SA1->A1_COD
                       Endif
				next _nY 
                If !empty(_cProdFor)  
	   		 			 _merro 	+= " Não existe registro no cadastro Produto x Cliente "+_cCodProd +ENTER
					     alert("Erro no XML " + _cArqXml + chr(13) +;
						       "  Não existe registro no cadastro Produto x Cliente  "+_cCodProd	)
		 				 ConOut("ALUEST25: Erro no XML-> " + _cArqXml)
					     _nProb++
						_lProc		:= .F.
				Endif

		    Endif 
    	Endif
    Else
	    _cCNPJFor :=   _oEmitente:_CNPJ:TEXT
		DbSelectArea("SA2")
		DbSetOrder(3)
		DbGoTop()
		DbSeek(xFilial("SA2") + _cCNPJFor)
		If !found()
			_merro 	+= " Fornecedor nao cadastrado CNPJ: " +_cCNPJFor +ENTER
			alert("Erro no XML " + _cArqXml + chr(13) +;
					" Fornecedor nao cadastrado CNPJ:"+_cCNPJFor	)
				ConOut("ALUEST25: Erro no XML-> " + _cArqXml)
			_nProb++
			_lProc		:= .F.
    		_cDoc  := alltrim(_oIdent:_NNf:Text)    
    		_cSerie:= alltrim(_oIdent:_Serie:Text) 
        Else
            _cCliXml :=SA2->A2_COD+"/"+SA2->A2_LOJA 
            _cNomeXml:=ALLTRIM(SA2->A2_NREDUZ)
		    _cCNPJDest :=   _oDestino:_CNPJ:TEXT

			If AllTrim(SM0->M0_CGC) <> Alltrim(_cCNPJDest) 
			    _cNomeDest :=   _oDestino:_XNOME:TEXT
				_merro 	+= " CNPJ do destinatario utilizado no XML invalido. Destinatario não é a Crown."+ENTER+"CNPJ: " +_cCNPJDest +" Destinatario: "+_cNomeDest+ENTER
				alert("Erro no XML " + _cArqXml + chr(13) +;
						"  CNPJ do destinatario utilizado no XML invalido. Destinatario não é a Crown."+ENTER+;
				       " CNPJ: " +_cCNPJDest +" Destinatario:"+_cNomeDest+ENTER	)
					ConOut("ALUEST25: Erro no XML-> " + _cArqXml)
				_nProb++
				_lProc		:= .F.
            Endif

            //Verifica se a nota existe no sistema  

    		_cDoc  := alltrim(_oIdent:_NNf:Text)
    		_cSerie:= alltrim(_oIdent:_Serie:Text)
			DbSelectArea("SF1")
			DbSetOrder(1)
			DbGoTop()
			DbSeek(xFilial("SF1") + Strzero(val(_cDoc),9) + padr(_cSerie,3) + SA2->A2_COD + SA2->A2_LOJA)
			
			if found()
	 			 _merro 	+= " Nota fiscal " +_cDoc+ " Serie "+_cSerie+ " já existe "+ENTER
			     alert("Erro no XML " + _cArqXml + chr(13) +;
				       " Nota fiscal " +_cDoc+ " Serie "+_cSerie+ " já existe "+ENTER	)
					 ConOut("ALUEST25: Erro no XML-> " + _cArqXml)
			     _nProb++
				_lProc		:= .F.
            Endif
                _cProdFor:=""
				For _nY := 1 to Len(_oDet)
                       //Validar se existe a amarracao produto x fornecedor SA5
	   			       _cCodProd := _oDet[_nY]:_Prod:_cProd:TEXT
					   DbSelectArea("SA5")
					   DbSetOrder(5)
					   DbGoTop()
					   DbSeek(xFilial("SA5") + _cCodProd )
					   _lEncontrou:= .f.
                       IF found()      
                          While !eof() .and. ALLTRIM(SA5->A5_CODPRF) = ALLTRIM(_cCodProd)
                            If SA5->A5_FORNECE == SA2->A2_COD .AND. SA5->A5_LOJA = SA2->A2_LOJA
                               _lEncontrou := .t.
                            Endif
                          	dbskip()
                          Enddo
                       Endif
                       If !_lEncontrou
	                         _cProdFor+=" Prod.Fornecedor:"+_cCodProd+" Cod.Fornecedor:"+SA2->A2_COD+ENTER
	                   Endif
				next _nY 
                If !empty(_cProdFor)  
	   		 			 _merro 	+= " Não existe registro no cadastro Produto x Fornecedor "+ENTER+_cProdFor +ENTER
					     alert("Erro no XML " + _cArqXml + chr(13) +;
						       "  Não existe registro no cadastro Produto x Fornecedor  "+ENTER+_cProdFor+ENTER	)
		 				 ConOut("ALUEST25: Erro no XML-> " + _cArqXml)
					     _nProb++
						_lProc		:= .F.
				Endif
    	Endif
	Endif
	*--------------------------------------------------------------------------------*

    If !_lProc 
        _cAssunto:="Erro no recebimento do xml do operador logistico ref. a nota "+_cDoc+ " Serie "+_cSerie
//        E_mail(_cArqXml,_merro,_cTO,_cCC,_cAssunto )
		If !File( Substr( _cDirErro, 1, len(_cDirErro)-1 ))
			MakeDir(_cDirErro)
		endif
		_cDirEmp	:= _cEmp + _cFil + "\"

		If !File( Substr( _cDirErro+_cDirEmp, 1, len(_cDirErro+_cDirEmp)-1 ))
			MakeDir(_cDirErro+_cDirEmp)
		endif

		__COPYFILE(_cDir+_aArquivos[_nX][01], _cDirErro+_cDirEmp+_aArquivos[_nX][01])
		//CpyS2T(cDir, cDirErro, .T.)
		Delete File & _cArqXml
	   _mErro		:= ""
       loop   	
    Endif

	aAdd ( _aDados, {	_oDestino:_CNPJ:TEXT,;											//01-CNPJ-Destino
						_oEmitente:_CNPJ:TEXT,;				   							//02-CNPJ-Fornecedor
						IIF(_oTransp<>Nil,IIF(type("_oTransp:_Transporta")<>"U",IIF(type("_oTransp:_Transporta:_CNPJ")<>"U",_oTransp:_Transporta:_CNPJ:TEXT,""),""), ""),;		//03-CNPJ-Transportadora
    					alltrim(_oIdent:_NNf:Text),;					  				//04-Numero NF
    					alltrim(_oIdent:_Serie:Text),;				 					//05-Serie NF
						_oIdent:_DEmi:TEXT,;				   	 						//06-Emissao
						_cArqXml,;														//07-Caminho+Arquivo
						_aArquivos[_nX][01],;											//08-Arquivo
						IIF(_oCompra<>Nil, _oCompra:_xPed:TEXT, ""),;		 			//09-Pedido
						IIF(_oNFRef<>Nil, alltrim(_oNFRef:_RefNF:_nNF:Text), ""),;		//10-Nota Origem
						IIF(_oNFRef<>Nil, alltrim(_oNFRef:_RefNF:_Serie:Text), ""),; 	//11-Serie da Nota Origem
						IIF(_oChave<>Nil, alltrim(_oChave:_CHNFE:TEXT), "");			//12-Chave do XML
					})

	For _nY := 1 to Len(_oDet)

		aAdd ( _aItens, { 	_oIdent:_NNf:Text+_oIdent:_Serie:Text,;	//01-Nota+Serie
							_oDet[_nY]:_Prod:_xProd:TEXT,; 	   		//02-Nome
							_oDet[_nY]:_Prod:_qTrib:TEXT,;  		//03-Qtd
							_oDet[_nY]:_Prod:_vUnCom:TEXT,; 		//04-Vl Unitario
							_oDet[_nY]:_Prod:_vProd:TEXT,;   		//05-Total
							_oDet[_nY]:_Prod:_cProd:TEXT,;			//06-Codigo Produto
							IIF(type("_oDet["+str(_nY)+"]:_Prod:_cEAN")<>"U", _oDet[_nY]:_Prod:_cEAN:TEXT,""),;		//07-Codigo de barras
							IIF(type("_oDet["+str(_nY)+"]:_Prod:_CFOP")<>"U", _oDet[_nY]:_Prod:_CFOP:TEXT,""),;	  	//08-CFOP
							IIF(type("_oDet["+str(_nY)+"]:_Prod:_NCM")<>"U", _oDet[_nY]:_Prod:_NCM:TEXT,"");		//09-NCM
						})
	next _nY

next _nX

if Select("SX2") == 0
	prepare environment empresa "01" filial "02" funname "SigaEST"
endif

_cAmb := Alltrim(upper(GetEnvServ()))

for _nX := 1 to len(_aDados)

	If _cCNPJ <> Alltrim(_aDados[_nX][01])
		DbSelectArea("SM0")
		DbGoTop()
		
		While !eof()
		
			if AllTrim(SM0->M0_CGC) == Alltrim(_aDados[_nX][01])
				_cEmp   	:= SM0->M0_CODIGO
				_cFilial	:= SM0->M0_CODFIL
				_cDirEmp	:= _cEmp + _cFilial + "\"
				exit
			endif
			
			DbSelectArea("SM0")
			DbSkip()
		End
	EndIF

	_mErro	+= " Processando Arquivo: " + _aDados[_nX][07]
	_mErro	+= Space(100-len(_aDados[_nX][07]))
	_mErro	+= " Nfe Entrada: " + _aDados[_nX][04] + "/" + _aDados[_nX][05]
	_mErro	+= Space(15-len(_aDados[_nX][04] + _aDados[_nX][05]))
	_mErro	+= " Fornecedor: " + _aDados[_nX][02]
	_mErro	+= Space(15-len(_aDados[_nX][02]))
	_mErro	+= " Data de Processamento: " + dtoc(ddatabase)
	_mErro	+= " Status: "	

	if cEmpAnt <> _cEmp .and. cFilAnt <> _cFilial
		_aRet 	:= StartJob("u_paest25()",_cAmb,.T.,_cEmp,_cFilial,_aDados, _aItens, (_aDados[_nX][04] + _aDados[_nX][05]), _cTipo, _cDirLog )  //Usar essa linha para Execucao oficial
	Else
		_aRet 	:= u_paest25(_cEmp,_cFilial,_aDados, _aItens, (_aDados[_nX][04] + _aDados[_nX][05]), _cTipo, _cDirLog )  //Utilizar essa linha para testes-debug
	endif

	if valtype(_aRet)== "A"
		_lRet	:= _aRet[01]
		_mErro	+= _aRet[02]
		_nProb	:= _aRet[03]
	else
		//_lRet	:=	.T.
		_mErro	+= " ***Erro na Execução do Job*** "
	endif

	_cCNPJ 	:= Alltrim(_aDados[_nX][01])

	_mErro 	+= chr(13) + chr(10)

	if _lRet

		If !File( Substr( _cDirErro, 1, len(_cDirErro)-1 ))
			MakeDir(_cDirErro)
		endif

		If !File( Substr( _cDirErro+_cDirEmp, 1, len(_cDirErro+_cDirEmp)-1 ))
			MakeDir(_cDirErro+_cDirEmp)
		endif

		__COPYFILE(_cDir+_aDados[_nX][08], _cDirErro+_cDirEmp+_aDados[_nX][08])
		//CpyS2T(cDir, cDirErro, .T.)
		Delete File & _aDados[_nX][07]

	else

		If !File( Substr( _cDirProc, 1, len(_cDirProc)-1 ))
			MakeDir(_cDirProc)
		endif

		If !File( Substr( _cDirProc+_cDirEmp, 1, len(_cDirProc+_cDirEmp)-1 ))
			MakeDir(_cDirProc+_cDirEmp)
		endif

		__COPYFILE(_cDir+_aDados[_nX][08], _cDirProc+_cDirEmp+_aDados[_nX][08])
		//CpyS2T(cDir, cDirProc, .T.)
		Delete File & _aDados[_nX][07]

	endif

Next nX

ConOut("ALUEST25: Concluido")

If !File( Substr( _cDirLog, 1, len(_cDirLog)-1 ))
	MakeDir(_cDirLog)
endif

If !File( Substr( _cDirLog+_cDirEmp, 1, len(_cDirLog+_cDirEmp)-1 ))
	MakeDir(_cDirLog+_cDirEmp)
endif

MemoWrite( (_cDirLog+_cDirEmp+"proc"+dtos(dDataBase)+"t"+substr(time(),1,2)+substr(time(),4,2))+".txt", _mErro)
//conout(_mErro)

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³  pAEST25	³AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 07/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Processa os dados recebidos e gera a Pre-Nota na base 	  ³±±
±±           ³	Correspondente						 	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alexandre     ³29/04/10³Verificacao do Tipo de Nota de Entrada        ³±±
±±³ Alexandre     ³11/05/10³Gravacao da chave de acesso da NFE            ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function paest25(_cEmp, _cFilial, _aDados, _aItens, _cNf, _cTipo, _cDirLog)

Local _nX, _nY, _lProc, _lRet, _lPed
Local __aCabec, __aItens, _aItem, _aCabec, _aRet
Local _cCodPro, _cNota, _cPedido, _mErro2, _cTpNF, _cChave

if select("SX2") == 0
	prepare environment empresa _cEmp filial _cFilial funname "SigaEst"
	RPCSETTYPE(3)
endif

lMsErroAuto := .F.
_lProc		:= .F.
_lRet2		:= .T.
_lPed		:= .F.
_cCodPro	:= ""
_cNota		:= ""
_cPedido	:= ""
_cItem		:= ""
_cTpNF		:= ""
_cNfOri		:= ""
_cSeriOri	:= ""
_mErro2		:= ""
_cCOD		:= ""
_cLoja		:= ""
_cEst		:= ""
_cChave		:= ""
_cCNPJD		:= ""
_cCNPJE		:= ""
_cCamArq	:= ""
__aCabec	:= {}
__aItens    := {}
_aCabec		:= {}
_aItem		:= {}
_aRet	  	:= {}

Begin Transaction

*---------------------------------*
* Incluido por Alexandre em 29/04/10  *
*---------------------------------*

if substr(_cTipo,1,5) == "VENDA"
	_cTpNF	:= "N"
endif

if substr(_cTipo,1,9) == "DEVOLUCAO"
	_cTpNF	:= "D"
endif

if substr(_cTipo,1,14) == "BENEFICIAMENTO"

	_cTpNF	:= "B"
endif

if empty(alltrim(_cTpNF))
	_cTpNF	:= "N"
endif

*--------------------------------*

if Select("SX2") == 0

	_mErro2 += " (Sem conexão na Empresa/Filial: " + _cEmp + "/" + _cFilial + ") "
	_nProb++

else

	for _nX := 1 to len(_aDados)

		For _nW := _nX to Len(_aDados)
			if _cNf == _aDados[_nW][04]+_aDados[_nW][05]
				_nX := _nW
				exit
			endif
		Next _nW	

		if _cNf <> _aDados[_nX][04]+_aDados[_nX][05]
			exit
		endif

		_cNota	:= Strzero(val(_aDados[_nX][04]),09) + padr(_aDados [_nX][05],03)
		_cChave	:= _aDados[_nX][12]
		_cCNPJD := _aDados[_nX][01]
		_cCNPJE := _aDados[_nX][02]
		_cCamArq:= _aDados[_nX][07]

*---------------------------------*
* Incluido por Alexandre em 29/04/10  *
*---------------------------------*

		if _cTpNF == "D" .or. _cTpNF == "B"
			DbSelectArea("SA1")
			DbSetOrder(3)
			DbGoTop()
			DbSeek(xFilial("SA1") + _aDados[_nX][02])

			if found()



				_cCOD	:= SA1->A1_COD
				_cLoja	:= SA1->A1_LOJA
				_cEst	:= SA1->A1_EST


				DbSelectArea("SF2")
				DbSetOrder(1)
				DbGoTop()
				DbSeek(xFilial("SF2") + Strzero(val(_aDados[_nX][10]),9) + padr(_aDados[_nX][11],3) + _cCOD + _cLOJA)
				
				if !found()
					//_lproc	:=	.F.
					_mErro2	+= " (Nota de origem: " + Strzero(val(_aDados[_nX][10]),9) +"/"+ padr(_aDados[_nX][11],3) + " não localizada) "
					_aDados[_nX][10] := ""
					_aDados[_nX][11] := ""
					_nProb++
					//DisarmTransaction()
				endif
				_cNFOri		:=	_aDados[_nX][10]
				_cSeriOri	:=	_aDados[_nX][11]
			else
				//_lproc	:=	.F.
				_mErro2	+= " (Cliente de Devolução não encontrado no cadastro de clientes) "
				_nProb++
				//DisarmTransaction()
			endif

			DbSelectArea("SA1")
			DbSetOrder(3)
			DbGoTop()
			DbSeek(xFilial("SA1") + _aDados[_nX][02])
		endif		

		if _cTpNF == "N"
			DbSelectArea("SA2")
			DbSetOrder(3)
			DbGoTop()
			DbSeek(xFilial("SA2") + _aDados[_nX][02])
			if found()
				_cCOD	:= SA2->A2_COD
				_cLoja	:= SA2->A2_LOJA
				_cEst	:= SA2->A2_EST
			endif
		endif
*---------------------------------*
		if found()
			DbSelectArea("SF1")
			DbSetOrder(1)
			DbGoTop()
			DbSeek(xFilial("SF1") + Strzero(val(_aDados[_nX][04]),9) + padr(_aDados[_nX][05],3) + _cCOD + _cLOJA)
			
			if !found()

				if !empty(_aDados[_nX][03])

					DbSelectArea("SA3")
					DbSetOrder(3)
					DbGoTop()
					DbSeek(xFilial("SA3") + _aDados[_nX][03])

					if !found()
						_mErro2	+= " (Transportadora não localizada no cadastro de Transportadoras) "
						_nProb++
						//_lRet2:= .T.
						//DisarmTransaction()
					endif
				endif

				_lproc	:=	.T.
	
			else
				_lproc	:=	.F.
				_mErro2	+= " (Nota já cadastrada no sistema) "
				_nProb++
				DisarmTransaction()
			endif
		else
			_lproc	:=	.F.
			_mErro2	+= " (Fornecedor não encontrado no cadastro de fornecedores) "
			_nProb++
			DisarmTransaction()
		endif
		
	
		if _lProc


			_aCabec := {{"F1_FILIAL"   	,xFilial("SF1")        				,Nil},;
						{"F1_TIPO" 		,_cTpNF	              				,Nil},;
		                {"F1_FORMUL" 	,"N"	              				,Nil},;
						{"F1_DOC"      	,Strzero(val(_aDados[_nX][04]),9)  ,Nil},;
		 				{"F1_SERIE"    	,padr(_aDados[_nX][05],03)        	,Nil},;
		                {"F1_EMISSAO"  	,sToD(substr(_aDados[_nX][06],1,4) + substr(_aDados[_nX][06],6,2)  + substr(_aDados[_nX][06],9,2))			,Nil},;
		                {"F1_FORNECE"  	,_cCOD 			     	 	  		,Nil},;
		                {"F1_LOJA"  	,_cLOJA  				 			,Nil},;
		                {"F1_ESPECIE" 	,"SPED"               				,Nil},;
		                ;//{"F1_COND"  	,""						           	,Nil},;
		                {"F1_EST"  		,_cEST		               			,Nil},;
		                {"F1_DTDIGIT" 	,dDataBase             	 			,Nil};
		                ;//{"F1_RECBMTO" 	,dDataBase						,Nil};
		                ;//{"F1_FRETE" 	,0						       		,Nil},;
		                }
		
			//aadd(__aCabec,_aCabec)
			For _nY := 1 to Len(_aItens)
				
				For _nZ := _nY to Len(_aItens)
					if _cNf == _aItens[_nZ][01]
						_nY := _nZ
						exit
					endif
				Next _nZ

				if _cNf <> _aItens[_nY][01]
					exit
				endif

				if _cTpNF == "D" .or. _cTpNF == "B"
					DbSelectArea("SA7")
					DbSetOrder(2)
					DbGoTop()
					DbSeek(xFilial("SA7") + _aItens[_nY][06] )
					
					if !found()
						Set Filter to (A7_CODCLI == _aItens[_nY][06] .and. A7_CLIENTE == _cCod .and. A7_LOJA == _cLoja)
						DbGotop()
						_cCodPro := SA7->A7_PRODUTO
					endif

				Else
					DbSelectArea("SA5")
					DbSetOrder(5)
					DbGoTop()
					DbSeek(xFilial("SA5") + _aItens[_nY][06] )
                    //Alberto -15/07/11- Validar se existe o codigo associado ao fornecedor
				    _lEncontrou:= .f.
                    IF found()      
                          While !eof() .and. ALLTRIM(SA5->A5_CODPRF) == ALLTRIM(_aItens[_nY][06])
                            If SA5->A5_FORNECE == _cCOD .AND. SA5->A5_LOJA = _cLoja
                               _lEncontrou := .t.                      
                               Exit
                            Endif
                          	dbskip()
                          Enddo
                    Endif
                    If !_lEncontrou
	                    _cProdFor+=" Prod.Fornecedor:"+_cCodProd+" Cod.Fornecedor:"+SA2->A2_COD+ENTER
						_mErro2	+= " (Produto Fornecedor  ("+ _aItens[_nY][06]+") não localizado no cadastro de produtos x fornecedor. Verificar amarração Produto x Fornecedor - SA5) "
						_nProb++
						_lRet2		:= .T.
						DisarmTransaction()
						__aItens	:= {}
						exit
	                Endif
				endif

				if found()
					if _cTpNF == "D" .or. _cTpNF == "B"
						if empty(_cCodPro)
							_cCodPro := SA7->A7_PRODUTO
						endif
					else
						_cCodPro := SA5->A5_PRODUTO
					endif
				else
					if empty(_cCodPro)
                        //Alberto - 15/07/11- Ao inves de tentar identificar o produto atraves da funcao verproduto() rejeitar o recebimento da nota 
//						_cCodPro := verProduto(alltrim(_aItens[_nY][01]),substr(_aItens[_nY][02],1,3), _aItens[_nY][08], _aItens[_nY][09])
						if _cTpNF == "D" .or. _cTpNF == "B"
							_mErro2	+= " (Produto ("+ strzero(_nY,3)+ "-" + _aItens[_nY][02]+") não localizado no cadastro de produtos - Verificar amarração Produto x Cliente - SA7) "
						else
							_mErro2	+= " (Produto ("+ strzero(_nY,3)+ "-" + _aItens[_nY][02]+") não localizado no cadastro de produtos - Verificar amarração Produto x Fornecedor - SA5) "
						endif
						_nProb++
						_lRet2		:= .T.
						DisarmTransaction()
						__aItens	:= {}
						exit
					endif
				endif

				DbSelectArea("SB1")

				if empty(_cCodPro)				
					if !empty(_aItens[_nY][06])
						DbSetOrder(1)
						DbGoTop()
						DbSeek(xFilial("SB1") + _aItens[_nY][06])
					endif

					if !found() .and. !empty(_aItens[_nY][07])
						DbSetOrder(5)
						DbGoTop()
						DbSeek(xFilial("SB1") + _aItens[_nY][07])
					endif

					if !found() .and. !empty(_aItens[_nY][02])
						DbSetOrder(1)
						DbGoTop()
						DbSeek(xFilial("SB1") + alltrim(_aItens[_nY][02]))
					endif
				Else
					DbSetOrder(1)
					DbGoTop()
					DbSeek(xFilial("SB1") + _cCodPro)
				endif
		
				if !found()
					if _cTpNF == "D" .or. _cTpNF == "B"
						_mErro2	+= " (Produto ("+ strzero(_nY,3)+ "-" + _aItens[_nY][02]+") não localizado no cadastro de produtos - Verificar amarração Produto x Cliente - SA7) "
					else
						_mErro2	+= " (Produto ("+ strzero(_nY,3)+ "-" + _aItens[_nY][02]+") não localizado no cadastro de produtos - Verificar amarração Produto x Fornecedor - SA5) "
					endif
					_nProb++
					_lRet2		:= .T.
					DisarmTransaction()
					__aItens	:= {}
					exit
				Else

					if !empty(alltrim(_aDados[_nX][09]))
	
				   		DbSelectArea("SC7")
				  		DbSetOrder(4)
				   		DbGoTop()
				   		DbSeek(xFilial("SC7") + SB1->B1_COD + StrZero(val(_aDados[_nX][09]),6))
	
						if !found()
							_mErro2	+= " (Pedido ("+_aDados[_nX][09] +") não localizado) "
							_nProb++
						Else
							_cPedido	:= SC7->C7_NUM
							_cItem		:= SC7->C7_ITEM
							_lPed		:= .T.
						endif
					else
						_mErro2	+= " (XML sem número de Pedido) "
					endif
	

					_aItem := {{"D1_FILIAL"   	,xFilial("SD1")        		 	  				,Nil},;
								{"D1_ITEM"     	,StrZero(_nY,3)									,Nil},;
								{"D1_COD"      	,SB1->B1_COD					   	 			,Nil},;
								{"D1_CDESCRI"  	,SB1->B1_DESC					   	 			,Nil},;
								{"D1_UM"      	,SB1->B1_UM						   	 			,Nil},;
								{"D1_QUANT"    	,val(_aItens[_nY][03])	  						,Nil},;
								{"D1_VUNIT"    	,val(_aItens[_nY][04])	   						,Nil},;
								{"D1_TOTAL"    	,val(_aItens[_nY][05])	   						,Nil},;
			        	        {"D1_IPI" 		,SB1->B1_IPI           		   					,Nil},;
			          	        {"D1_PICM" 		,SB1->B1_PICM           	   					,Nil},;
			                	;//{"D1_PEDIDO"  	,IIF(_lPed, SC7->C7_NUM, "")				,Nil},;
				                ;//{"D1_ITEMPC"  	,IIF(_lPed, SC7->C7_ITEM, "")	  			,Nil},;
			    	            {"D1_FORNECE"  	,_cCOD	  			   			   				,Nil},;
			        	        {"D1_LOJA"  	,_cLOJA   	   									,Nil},;
				                {"D1_LOCAL"  	,"01"			   	     	   					,Nil},;
								{"D1_DOC"      	,Strzero(val(_aDados[_nX][04]),9) 				,Nil},;
			                	{"D1_EMISSAO"  	,sToD(substr(_aDados[_nX][06],1,4) + substr(_aDados[_nX][06],6,2)  + substr(_aDados[_nX][06],9,2))  	   					,Nil},;
			    	            {"D1_DTDIGIT" 	,dDataBase             		   					,Nil},;
			    	            {"D1_GRUPO" 	,SB1->B1_GRUPO         		   					,Nil},;
			        	        {"D1_TIPO" 		,"N"	              		   					,Nil},;
			 					{"D1_SERIE"    	,padr(_aDados[_nX][05],03) 					,Nil},;
			    	            {"D1_TP" 		,SB1->B1_TIPO         		   					,Nil},;
			        	        ;//{"D1_RATEIO"	,"2"	              		   					,Nil},;
			            	    ;//{"D1_LOTECTL"	,""											,Nil},;
			                	;//{"D1_DTVALID"	,ctod("  /  /  ")							,Nil},;
			                	;//{"D1_A_NCM"		,SB1->B1_POSIPI								,Nil},;
			                	;//{"D1_CF"		,_aItens[_nX][08]	 							,Nil},;
			                	{"D1_CLASFIS"	,SB1->B1_CLASFIS								,Nil};
			                	;//{"D1_NFORI" 	,iif(!empty(_aDados[_nX][10]),Strzero(val(_aDados[_nX][10]),9),"")		,Nil},;
		                		;//{"D1_SERIORI" 	,iif(!empty(_aDados[_nX][11]),padr(_aDados[_nX][11],03),"")			 	,Nil};
			                	}

						aadd(__aItens,_aItem)
						_lPed	:= .F.
				Endif

			next _nY
	
		endif
	
	Next _nX

	if _aCabec <> nil	
		if len(_aCabec) > 0 .and. len(__aItens) > 0
			ConOut("ALUEST25: Executando MATA140")
			MsExecAuto ( {|x,y,z| MATA140(x,y,z) }, _aCabec, __aItens, 3)
			_lRet2	:= .F.
		endif
	endif
		
	if lMsErroAuto
		ConOut("ALUEST25: Erro no MATA140")
		cMotivo := "Erro" //variavel padrao para execucao do GravaLog
		//mostraerro()
		__CopyFile(NomeAutoLog(),_cDirLog+"ALUEST25_MATA140"+dtos(dDataBase)+"t"+substr(time(),1,2)+substr(time(),4,2)+".log")
		Gravalog()
		_mErro2	+= " (Verificar arquivo ALUEST25_MATA140.log na pasta System/Log do sistema, erro na execução da Rotina Automática) "
		_lRet2	:= .T.
		_nProb++
		DisarmTransaction()
	else
		if !_lRet2
			For _nitem := 1 to Len(__aItens)    

				DbSelectArea("SC7")
				DbSetOrder(4)
				DbGoTop()
				DbSeek(xFilial("SC7") + __aItens[_nitem][3][2] + _cPedido )	
				if found()
				    RecLock("SC7",.F.)
				    	SC7->C7_QTDACLA := (__aItens[_nitem][6][2])
			    	MsUnLock()
			    endif	

				DbSelectArea("SD1")
				DbSetOrder(1)
				DbGoTop()
				DbSeek(xFilial("SD1") + _cNota + _cCOD + _cLOJA + __aItens[_nitem][3][2])
				if found()
					RecLock("SD1",.F.)
					    SD1->D1_PEDIDO	:= _cPedido
			    		SD1->D1_ITEMPC	:= _cItem
			    		//SD1->D1_TES		:= SC7->C7_TES
			    		SD1->D1_NFORI	:= _cNFOri
           				SD1->D1_SERIORI	:= _cSeriOri
					MsUnLock()
				endif

			Next _nitem

			*---------------------------------*
			* Incluido por Alexandre em 11/05/10  *
			*---------------------------------*
			DbSelectArea("SF1")
			DbSetOrder(1)
			DbGoTop()
			DbSeek(xFilial("SF1") + _cNota + _cCOD + _cLOJA )
			if found()
				RecLock("SF1",.F.)
				    SF1->F1_CHVNFE	:= _cChave
				MsUnLock()
			endif
			*---------------------------------*

			if !_lRet2
				_mErro2	+= " (SUCESSO - Pré-Nota Incluida) "
			endif

			*---------------------------------*
			* Incluido por Alexandre em 11/05/10  *
			*---------------------------------*
			//if select("ZZB") > 0

				Conout("Gravando Log")
				DbSelectArea("ZZB")
				RecLock("ZZB",.T.)
				    ZZB->ZZB_FILIAL		:= xFilial("ZZB")
					ZZB->ZZB_EMP		:= _cEmp
					ZZB->ZZB_FIL		:= _cFilial
					ZZB->ZZB_CNPJD		:= _cCNPJD
					ZZB->ZZB_DATA		:= dDataBase
					ZZB->ZZB_HORA		:= time()
					ZZB->ZZB_CNPJE		:= _cCNPJE
					ZZB->ZZB_FORNEC		:= _cCod + _cLoja
					ZZB->ZZB_DOC   		:= Substr(_cNota,1,9)
					ZZB->ZZB_SERIE		:= Substr(_cNota,len(_cNota)-2,3)
					ZZB->ZZB_CHAVE		:= _cChave
					ZZB->ZZB_STATUS		:= _mErro2
					ZZB->ZZB_ARQUIV		:= _cCamArq
				MsUnLock()

			//endif
			*---------------------------------*

			_lRet2	:= .F.

		endif
	endif

endif

End Transaction

_aRet	:=	{_lRet2, _mErro2, _nProb}

Return(_aRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³VerProduto|AUTOR: ³ Alexandre Carvalho    ³DATA: ³ 08/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Funcao para localizar o produto de acordo com dados do     ³±±
±±³          ³ arquivo XML                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VerProduto(_cCod, _cDesc, _cCFOP, _cNCM)

Local _cQuery, _nCont, _cCodPro

_nCont		:= 0
_cCodPro	:= ""

_cQuery	:=	""
_cQuery	+=	" Select * from " + RetSqlName("SB1") + " "
_cQuery	+=	" Where "
_cQuery	+=	" D_E_L_E_T_ <> '*' "
if !empty(_cDesc)
	_cQuery	+=	" and B1_DESC like '" + _cDesc + "%' "
endif
if !empty(_cCFOP)
	//_cQuery	+=	" and B1_CFOP = '" + _cCFOP + "' "
endif
if !empty(_cNCM)
	_cQuery	+=	" and B1_POSIPI = '" + _cNCM + "' "
endif
_cQuery	+=	" order by B1_COD "

_cQuery	:= changequery(_cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,,_cQuery), 'TRB', .F., .T.)
	
DbSelectArea("TRB")
DbGotop()

While !eof()

	_cCodPro := TRB->B1_COD
	_nCont++

	DbSelectArea("TRB")
	DbSkip()
end

DbSelectArea("TRB")
DbCloseArea()

Return(_cCodPro)

