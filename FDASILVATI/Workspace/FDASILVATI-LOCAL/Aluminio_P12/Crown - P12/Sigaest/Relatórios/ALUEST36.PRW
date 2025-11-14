#Include "Rwmake.ch"  
#Include "Protheus.ch"  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUEST36 ³AUTOR: ³ Felipe Geraldo (MRC)         ³DATA: ³ 25/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Relatorio de Estatistica de Producao por Rotulo                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ EST->Relatorio->Especif - Projeto A006/14 - Chamado: 304138       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR ³  DATA  ³CHAMADO³  ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA ³19/12/14³311313 ³ INCLUSAO DE UM NOVO FILTRO DE HORAS TOTAIS    ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
                                     
User Function ALUEST36()

//Variaveis Locais
Local _cDesc  := "Relatório de Estatistica de Producao por Rotulo"

//Variaveis Privadas Padroes SetPrint
Private cString  := ""
Private Tamanho  := "G" //"P"
Private aOrd     := {}
Private _aDados  := {}
Private aReturn  := { "Zebrado",1,"Administracao",2,2,1,"",1 }
Private wnrel    := "ALUEST36"
Private NomeProg := "ALUEST36"
Private Titulo   := "Estatistica de Producao por Rotulo"
Private cPerg    := "Z_ALUEST36"
Private nTipo    := 0
Private cbCont   := 0
Private nLastKey := 0
Private Limite   := 80
Private Li       := 80
Private m_pag    := 1
Private cbTxt    := "registro(s) lido(s)"
Private Cabec1   := ""
Private Cabec2   := "" 
Private lEnd     := .F.

//Verifica as perguntas
ValidPerg(cPerg)
Pergunte(cPerg,.F.)

//Envia controle para a funcao SETPRINT
wnrel := SetPrint(cString,wnrel,cPerg,@Titulo,_cDesc,"","",.F.,aOrd,.F.,Tamanho,.F.,.F.)

//Se teclar ESC, sair
If nLastKey == 27
   dbClearFilter()
   Return
Endif

//Estabelece os padroes para impressao, conforme escolha do usuario
SetDefault(aReturn,cString)

//Verificar se sera reduzido ou normal
nTipo := IIF(aReturn[4]==1,15,18)

//Se teclar ESC, sair
If nLastKey == 27
   dbClearFilter()
   Return
Endif

//Chamada da funcao que filtra e imprime o relatorio
Processa({||EST36FIL()}, "Aguarde, verificando arquivo de produção..." )

//Chamada da funcao que imprime os registros
If Len(_aDados) > 0

	//Imprime relatorio
	RptStatus({|lEnd| EST36IMP(@lEnd) }, "Aguarde...", "Imprimindo registros...", .T. )

	//Exporta para Excel
	If MV_PAR07 = 1
		EST36EXC()
	EndIf

EndIf	

//Spool de Impressao
If aReturn[5] == 1
   Set Printer To
   dbCommitAll()
   ourspool(wnrel)
Endif

MS_FLUSH()

//Fecha arquivo de trabalho
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

Return() 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ EST36FIL ³ Autor ³ Felipe Geraldo        ³ Data ³ 25/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra os registros de producao							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function EST36FIL()

//Variaveis Locais
Local _cQuery    := ""
Local _cFilial   := ""
Local _cLinha    := ""
Local _cProdAtu  := ""
Local _cNumOp    := ""
Local _cHoraIni  := ""
Local _cHoraFim  := ""
Local _cQtdHs1   := ""
Local _cQtdHs2   := ""
Local _cQtdHoras := ""
Local _cQtd2Horas:= ""
Local _dDataIni  := StoD("")
Local _dDataFim  := StoD("")
Local _nQtdProd  := 0
Local _nQtdPadrao:= 0
Local _nQtdRegua := 0
Local _lVerifAnt := .F.
Local _aIniAnt   := {}

//Verifica se o alias ja nao esta em uso
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

//Query para buscar os dados
_cQuery := " SELECT * "
_cQuery += " FROM " + RetSqlName("CB0") + " CB0 "
_cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 "
_cQuery += " ON  SB1.B1_FILIAL = CB0.CB0_FILIAL "
_cQuery += " AND SB1.B1_COD = CB0.CB0_CODPRO "
_cQuery += " AND SB1.B1_GRUPO >= '" + MV_PAR05 + "' "
_cQuery += " AND SB1.B1_GRUPO <= '" + MV_PAR06 + "' "
_cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
_cQuery += " WHERE CB0_FILIAL >= '" + MV_PAR01 + "' "
_cQuery += " AND   CB0_FILIAL <= '" + MV_PAR02 + "' "
_cQuery += " AND   CB0_LOCAL = '01' "
_cQuery += " AND   CB0_CLINHA <> ' ' "
_cQuery += " AND   CB0_QTDE <> 0 "
_cQuery += " AND   SUBSTR(CB0_CODPRO,1,1) = '4' "
_cQuery += " AND   CB0_DTNASC BETWEEN '" + DTOS(MV_PAR03) + "' AND '" + DTOS(MV_PAR04) + "' "
_cQuery += " AND   CB0_TM = '001' "
_cQuery += " AND   CB0.D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY CB0.CB0_FILIAL , CB0.CB0_CLINHA , CB0.R_E_C_N_O_ "
MemoWrite("\SYSTEM\QUERY\ALUEST36.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"DADOS",.T.,.T.)

dbSelectArea("DADOS")
DADOS->(dbGoTop())
dbEval( {|| _nQtdRegua++ }) 
DADOS->(dbGoTop())
ProcRegua(_nQtdRegua)
While DADOS->(!Eof())

	//Regua Processamento
	IncProc( "Lendo dados de produção: " + DADOS->CB0_CODPRO )

	If Empty(_cProdAtu) //Para primeiro registro
	
		//Atualiza as variaveis
		_cFilial  := DADOS->CB0_FILIAL
		_cLinha   := DADOS->CB0_CLINHA
		_cProdAtu := DADOS->CB0_CODPRO
		_cNumOp   := DADOS->CB0_OP
		_dDataIni := sTOd(DADOS->CB0_DTNASC)
		_cHoraIni := DADOS->CB0_CRWHOR
		_dDataFim := sTOd(DADOS->CB0_DTNASC)
		_cHoraFim := DADOS->CB0_CRWHOR
		_nQtdProd := DADOS->CB0_QTDE
		
		//Retorna se a producao comecou antes da data inicial do parametro
		_aIniAnt := EST36ANT( _cFilial,_cProdAtu,_cNumOp,_cLinha,dTOs(_dDataIni) )
		
		//Sobrepoe a data e hora de inicio
		If Len(_aIniAnt) > 0 
			_dDataIni := _aIniAnt[1]
			_cHoraIni := _aIniAnt[2]
			_nQtdProd := _nQtdProd + _aIniAnt[3]
		EndIf
		
	Else //Outros registros

		If (_cFilial <> DADOS->CB0_FILIAL) .OR. (_cLinha <> DADOS->CB0_CLINHA) .OR. (_cProdAtu <> DADOS->CB0_CODPRO) //Se mudou a filial ou a linha ou o produto

			//Flag de mudanca de linha ou de filial 
			If (_cFilial <> DADOS->CB0_FILIAL) .OR. (_cLinha <> DADOS->CB0_CLINHA)
				_lVerifAnt := .T.
			EndIf
			
			//Zera as variaveis
        	_nQtdPadrao := 0
			_cQtdHoras  := ""
			_cQtd2Horas := ""

			//Posiciona no SB1
			dbSelectArea("SB1")
        	dbSetOrder(1)
        	dbSeek( _cFilial + _cProdAtu )

        	//Busca qtde padrao do produto
        	dbSelectArea("SB5")
        	dbSetOrder(1)
        	If dbSeek( _cFilial + _cProdAtu )
	        	_nQtdPadrao := SB5->B5_QPA
	        Else
		        _nQtdPadrao := 8.169
			EndIf
			
        	//Posiciona no SB1
        	dbSelectArea("SBM")
        	dbSetOrder(1)
        	dbSeek( _cFilial + SB1->B1_GRUPO )

			//Calcula a qtde de horas que o produto rodou
			If _dDataIni = _dDataFim .AND. _cHoraIni > _cHoraFim //Tratamento especifico para mesma data porem das 00:00 as 05:59
				_cQtdHs1   := ""
				_cQtdHs2   := ""
				_cQtdHs1   := IntToHora(SubtHoras(_dDataIni,_cHoraIni,_dDataFim,"23:59" ),2)
				_cQtdHs2   := IntToHora(SubtHoras(_dDataIni,"00:00",_dDataFim,_cHoraFim ),2)
				_cQtdHoras := IntToHora( HoraToInt(_cQtdHs1) + HoraToInt(_cQtdHs2),4)
			Else
				_cQtdHoras := IntToHora( SubtHoras(_dDataIni,_cHoraIni,_dDataFim,_cHoraFim ),4 )
			EndIf
			
			//Remove os zeros adicionais da qtde de horas total
			If Substr(_cQtdHoras,1,2) == "00"
				_cQtdHoras := Substr(_cQtdHoras,3,5)
			ElseIf Substr(_cQtdHoras,1,1) == "0"
				_cQtdHoras := Substr(_cQtdHoras,2,6)			
			EndIf
			
			//Verifica se atingiu qtd de horas minima
			If _nQtdProd/_nQtdPadrao >= MV_PAR08            
			
            	If Len(_aDados) > 0
            	
					If Alltrim(_cProdAtu) == Alltrim(_aDados[Len(_aDados),3]) .AND. _cFilial == Alltrim(_aDados[Len(_aDados),1]) .AND. _cLinha == Alltrim(_aDados[Len(_aDados),2])
				
						_cQtd2Horas := IntToHora( HoraToInt(_aDados[Len(_aDados),9]) +  HoraToInt(_cQtdHoras) ,4 )
						If Substr(_cQtd2Horas,1,2) == "00"
							_cQtd2Horas := Substr(_cQtd2Horas,3,5)
						ElseIf Substr(_cQtd2Horas,1,1) == "0"
							_cQtd2Horas := Substr(_cQtd2Horas,2,6)			
						EndIf						
						_aDados[Len(_aDados),7]  := _dDataFim
						_aDados[Len(_aDados),8]  := _cHoraFim
						_aDados[Len(_aDados),9]  := _cQtd2Horas+":00"
						_aDados[Len(_aDados),11] :=	 _aDados[Len(_aDados),11] + _nQtdProd 
						_aDados[Len(_aDados),12] :=	 _aDados[Len(_aDados),11] / _nQtdPadrao 
				
				    Else

						//Grava os dados no array
						aAdd(_aDados,{_cFilial,;
									  _cLinha,;
									  _cProdAtu,;
									  Alltrim(SB1->B1_DESC),;
									  _dDataIni,;
									  _cHoraIni,;
									  _dDataFim,;
									  _cHoraFim,;
									  _cQtdHoras+":00",;
									  Alltrim(Str(SBM->BM_A_TAM)),;
									  _nQtdProd,;
									  _nQtdProd/_nQtdPadrao,;
									  Alltrim(SBM->BM_DESC) })
				    
				    EndIf
				
				Else
				
					//Grava os dados no array
					aAdd(_aDados,{_cFilial,;
								  _cLinha,;
								  _cProdAtu,;
								  Alltrim(SB1->B1_DESC),;
								  _dDataIni,;
								  _cHoraIni,;
								  _dDataFim,;
								  _cHoraFim,;
								  _cQtdHoras+":00",;
								  Alltrim(Str(SBM->BM_A_TAM)),;
								  _nQtdProd,;
								  _nQtdProd/_nQtdPadrao,;
								  Alltrim(SBM->BM_DESC) })
				EndIf
	
			EndIf
			
			//Atualiza as variaveis
			_cFilial  := DADOS->CB0_FILIAL
			_cLinha   := DADOS->CB0_CLINHA
			_cProdAtu := DADOS->CB0_CODPRO
			_cNumOp   := DADOS->CB0_OP
			_dDataIni := sTOd(DADOS->CB0_DTNASC)
			_cHoraIni := DADOS->CB0_CRWHOR
			_dDataFim := sTOd(DADOS->CB0_DTNASC)
			_cHoraFim := DADOS->CB0_CRWHOR
			_nQtdProd := DADOS->CB0_QTDE
			
			//Apenas se mudou a linha ou a filial 
			If _lVerifAnt

				//Retorna se a producao comecou antes da data inicial do parametro
				_aIniAnt := EST36ANT( _cFilial,_cProdAtu,_cNumOp,_cLinha,dTOs(_dDataIni) )

				//Sobrepoe a data e hora de inicio
				If Len(_aIniAnt) > 0 
					_dDataIni := _aIniAnt[1]
					_cHoraIni := _aIniAnt[2]
					_nQtdProd := _nQtdProd + _aIniAnt[3]				
				EndIf

				//Zera as variaveis
				_aIniAnt   := {}
				_lVerifAnt := .F.
				
			EndIf

		Else

			//Atualiza a data e hora final
			_dDataFim := sTOd(DADOS->CB0_DTNASC)
			_cHoraFim := DADOS->CB0_CRWHOR
			_nQtdProd := _nQtdProd + DADOS->CB0_QTDE

		EndIf

	EndIf

	//Proximo Registro
	DADOS->(dbSkip())

End

If !Empty(_cProdAtu) //Para ultimo registro

	//Zera as variaveis
	_nQtdPadrao := 0
	_cQtdHoras  := ""
	_cQtd2Horas := ""

	//Posiciona no SB1
	dbSelectArea("SB1")
    dbSetOrder(1)
    dbSeek( _cFilial + _cProdAtu )

    //Busca qtde padrao do produto
    dbSelectArea("SB5")
    dbSetOrder(1)
    If dbSeek( _cFilial + _cProdAtu )
    	_nQtdPadrao := SB5->B5_QPA
	Else
        _nQtdPadrao := 8.169
	EndIf
	
    //Posiciona no SB1
    dbSelectArea("SBM")
    dbSetOrder(1)
    dbSeek( _cFilial + SB1->B1_GRUPO )

	//Calcula a qtde de horas que o produto rodou
	If _dDataIni = _dDataFim .AND. _cHoraIni > _cHoraFim //Tratamento especifico para mesma data porem das 00:00 as 05:59
		_cQtdHs1   := ""
		_cQtdHs2   := ""
		_cQtdHs1   := IntToHora(SubtHoras(_dDataIni,_cHoraIni,_dDataFim,"23:59" ),2)
		_cQtdHs2   := IntToHora(SubtHoras(_dDataIni,"00:00",_dDataFim,_cHoraFim ),2)
		_cQtdHoras := IntToHora( HoraToInt(_cQtdHs1) + HoraToInt(_cQtdHs2),4)
	Else
		_cQtdHoras := IntToHora( SubtHoras(_dDataIni,_cHoraIni,_dDataFim,_cHoraFim ),4 )
	EndIf
	
	//Remove os zeros adicionais da qtde de horas total
	If Substr(_cQtdHoras,1,2) == "00"
		_cQtdHoras := Substr(_cQtdHoras,3,5)
	ElseIf Substr(_cQtdHoras,1,1) == "0"
		_cQtdHoras := Substr(_cQtdHoras,2,6)			
	EndIf
	
	//Verifica se atingiu qtd de horas minima
	If _nQtdProd/_nQtdPadrao >= MV_PAR08            
	
		If Len(_aDados) > 0
            	
			If Alltrim(_cProdAtu) == Alltrim(_aDados[Len(_aDados),3]) .AND. _cFilial == Alltrim(_aDados[Len(_aDados),1]) .AND. _cLinha == Alltrim(_aDados[Len(_aDados),2])
		
				_cQtd2Horas := IntToHora( HoraToInt(_aDados[Len(_aDados),9]) +  HoraToInt(_cQtdHoras) ,4 )
				If Substr(_cQtd2Horas,1,2) == "00"
					_cQtd2Horas := Substr(_cQtd2Horas,3,5)
				ElseIf Substr(_cQtd2Horas,1,1) == "0"
					_cQtd2Horas := Substr(_cQtd2Horas,2,6)			
				EndIf						
				_aDados[Len(_aDados),7]  := _dDataFim
				_aDados[Len(_aDados),8]  := _cHoraFim
				_aDados[Len(_aDados),9]  := _cQtd2Horas+":00"
				_aDados[Len(_aDados),11] :=	 _aDados[Len(_aDados),11] + _nQtdProd 
				_aDados[Len(_aDados),12] :=	 _aDados[Len(_aDados),11] / _nQtdPadrao 
		
		    Else

				//Grava os dados no array
				aAdd(_aDados,{_cFilial,;
							  _cLinha,;
							  _cProdAtu,;
							  Alltrim(SB1->B1_DESC),;
							  _dDataIni,;
							  _cHoraIni,;
							  _dDataFim,;
							  _cHoraFim,;
							  _cQtdHoras+":00",;
							  Alltrim(Str(SBM->BM_A_TAM)),;
							  _nQtdProd,;
							  _nQtdProd/_nQtdPadrao,;
							  Alltrim(SBM->BM_DESC) })
		    
		    EndIf
		
		Else
		
			//Grava os dados no array
			aAdd(_aDados,{_cFilial,;
						  _cLinha,;
						  _cProdAtu,;
						  Alltrim(SB1->B1_DESC),;
						  _dDataIni,;
						  _cHoraIni,;
						  _dDataFim,;
						  _cHoraFim,;
						  _cQtdHoras+":00",;
						  Alltrim(Str(SBM->BM_A_TAM)),;
						  _nQtdProd,;
						  _nQtdProd/_nQtdPadrao,;
						  Alltrim(SBM->BM_DESC) })
		EndIf

	EndIf

EndIf

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ EST36EXC ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 25/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exporta dados para o MSExcel									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³  Data  ³Motivo da Alteracao			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function EST36EXC()

//Variaveis Locais
Local _aCabec := {}

//Validacao da instalacao do Excel
If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf
	
//Cabecalho
_aCabec := { "FILIAL","LINHA","CAB","DESCRIÇÃO","DT ENTRADA","HR ENTRADA","DT SAIDA","HR SAIDA","TOTAL HORAS","TAMANHO","QTDE LATAS","QTDE PALLETS","BEBIDA" }

//Abre o Excel
DlgToExcel({ { "ARRAY" , , _aCabec , _aDados } }) 

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ EST36IMP ³ Autor ³ Felipe Geraldo        ³ Data ³ 27/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao dos registros do relatorio						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function EST36IMP()

//Variaveis Locais
Local _nQtdRegua := Len(_aDados)

//Cria a regua com o tamanho correto
ProcRegua(_nQtdRegua)

//Cabecalho para impressao analitica
Cabec1 := "FILIAL LINHA PRODUTO                                                  INICIO            FIM                 TOTAL     TAMANHO   QUANTIDADE       QUANTIDADE     BEBIDA"
Cabec2 := "                                                                                                            HORAS               LATAS/TAMPAS     PALLETS"

For _ni:=1 To _nQtdRegua

 // RICARDO LIMA - 19/12/14
 if substr(_aDados[_ni,9],1,2) >= substr(MV_PAR09,1,2)   // .AND. substr(_aDados[_ni,9],1,2) <= substr(MV_PAR10,1,2)
  if substr(_aDados[_ni,9],4,2) >= substr(MV_PAR09,4,2)  // .AND. substr(_aDados[_ni,9],4,2) <= substr(MV_PAR10,4,2)
   if substr(_aDados[_ni,9],7,2) >= substr(MV_PAR09,7,2) // .AND. substr(_aDados[_ni,9],7,2) <= substr(MV_PAR10,7,2)
	 //Regua Processamento
	 IncProc( "Filial/Linha/Produto: " + _aDados[_ni,1] + "/" + _aDados[_ni,2] + "/" + Alltrim(_aDados[_ni,3]) )
    
	 //Imprime cabecalho
	 If Li > 55
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		_lNewPag := .T.
	 Endif
	
	 //Se usuario cancelar
	 If lEnd
		MsgInfo(cCancel,Titulo)
		Exit
	 Endif

	 //Impressao
	 @ Li,000 PSay Alltrim(_aDados[_ni,1])                                        //FILIAL
	 @ Li,007 PSay Alltrim(_aDados[_ni,2])				                          //LINHA
	 @ Li,013 PSay Alltrim(_aDados[_ni,3]) + " - " + Substr(_aDados[_ni,4],1,42) //PRODUTO
	 @ Li,070 PSay DTOC(_aDados[_ni,5]) + " - " + _aDados[_ni,6]                  //DATA E HORA DE INICIO
	 @ Li,088 PSay DTOC(_aDados[_ni,7]) + " - " + _aDados[_ni,8]                  //DATA E HORA DE FIM
	 @ Li,108 PSay _aDados[_ni,9]                                                  //TOTAL DE HORAS
	 @ Li,118 PSay _aDados[_ni,10]  												   //TAMANHO
	 @ Li,128 PSay Alltrim(TRANSFORM(_aDados[_ni,11] , "@E 9,999,999.999"))        //QTD LATAS/TAMPAS
	 @ Li,145 PSay Alltrim(TRANSFORM(_aDados[_ni,12] , "@E 9999.9"))               //QTD PALLETS
	 @ Li,160 PSay _aDados[_ni,13]									  		       //BEBIDA
	 Li++
	endif 
  endif
 endif
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ EST36ANT ³ Autor ³ Felipe Geraldo        ³ Data ³ 02/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a data e hora real de inicio da producao 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function EST36ANT(_cFil,_cProd,_cOp,_cLin,_cData)

//Variaveis Locais
Local _aRet := {}
Local _cQry := ""
Local _nCnt := 1

//Verifica se o alias ja nao esta em uso
If Select("CB0ANT") > 0
	CB0ANT->(dbCloseArea())
EndIf

//Query para buscar os dados
_cQry := " SELECT * "
_cQry += " FROM " + RetSqlName("CB0") + " CB0 "
_cQry += " WHERE CB0_FILIAL = '" + _cFil  + "' "
_cQry += " AND   CB0_CODPRO = '" + _cProd + "' "
_cQry += " AND   CB0_OP     = '" + _cOp   + "' "
_cQry += " AND   CB0_CLINHA = '" + _cLin  + "' "
_cQry += " AND   CB0_DTNASC < '" + _cData + "' "
_cQry += " AND   CB0.D_E_L_E_T_ = ' ' "
_cQry += " ORDER BY CB0.R_E_C_N_O_ "
MemoWrite("\SYSTEM\QUERY\ALUEST36a.SQL",_cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQry),"CB0ANT",.T.,.T.)

dbSelectArea("CB0ANT")
CB0ANT->(dbGoTop())
If CB0ANT->(!Eof())

	Aadd(_aRet,sTOd(""))
	Aadd(_aRet,"")
	Aadd(_aRet,0)

	While CB0ANT->(!Eof())

		If _nCnt= 1
			_aRet[1] := sTOd(CB0ANT->CB0_DTNASC)
			_aRet[2] := CB0ANT->CB0_CRWHOR
			_nCnt++
		EndIf
		_aRet[3] := _aRet[3] + CB0ANT->CB0_QTDE
	
		CB0ANT->(dbSkip())
	
	End

EndIf

CB0ANT->(dbCloseArea())

Return _aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ValidPerg ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra os registros atraves de queries					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg()

//Variaveis Locais
Local _aAreaAnt := GetArea()
Local _aRegs    := {}

aAdd(_aRegs,{cPerg,"01","Da Filial"        ,"","","MV_CH1","C",2,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"02","Ate Filial"       ,"","","MV_CH2","C",2,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"03","Da Data"		    ,"","","MV_CH3","D",8,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"04","Ate Data"         ,"","","MV_CH4","D",8,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"05","Do Grupo"         ,"","","MV_CH5","C",4,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","SBM","","","","",""})
aAdd(_aRegs,{cPerg,"06","Ate Grupo"        ,"","","MV_CH6","C",4,0,0,"G","","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","","SBM","","","","",""})
aAdd(_aRegs,{cPerg,"07","Exporta Excel?"   ,"","","MV_CH7","N",1,0,0,"C","","MV_PAR07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"08","Qtde Minima Produzida","","","MV_CH8","N",2,0,0,"G","","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
// RICARDO LIMA - 19/12/14
aAdd(_aRegs,{cPerg,"09","Total de Horas de" ,"","","MV_CH9","C",8,0,0,"G","","MV_PAR09","","","","","","","","","","","","","","","","","","","","","","","","","","","","","99:99:99",""})
//aAdd(_aRegs,{cPerg,"10","Total de Horas ate","","","MV_CHA","C",8,0,0,"G","","MV_PAR10","","","","","","","","","","","","","","","","","","","","","","","","","","","","","99:99:99",""})

//Atualizacao do SX1 com os parametros criados
dbSelectArea("SX1")
dbSetorder(1)
For _i:=1 to Len(_aRegs)
	If !DbSeek(cPerg + _aRegs[_i,2] )
		RecLock("SX1",.t.)
		For _j := 1 to FCount()
			If _j <= Len(_aRegs[_i])
				FieldPut( _j, _aRegs[_i,_j] )
			Endif
		Next
		MsUnlock()
	Endif
Next

//Retorna ambiente original
RestArea(_aAreaAnt)

Return
