//#include "RWMAKE.ch" 
#include "FiveWin.ch"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ W04558A1 ³ Autor ³ Joao Marcelo          ³ Data ³15.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Alcadas de AC                                  ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function W04558A1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O comando abaixo faz a verificacao se o template tem autorizacao para funcionar.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//CHKTEMPLATE("VIAC") 

Private cPerg := "WFACA1"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca Grupo de Aprovacao para seleção dos PC                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	
	ValidPerg()
	Pergunte(cPerg, .F.)
	
	If !Pergunte(cPerg, .T.)
		Return
	EndIf

	_nOpc	:= MV_PAR01
	     
	_cOpcao := "Email enviado"
	If _nOpc == 1
		_cOpcao += " - Com Atraso"
	ElseIf _nOpc == 2
		_cOpcao += " - Notificados"
	EndIF
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PRIVATE aRotina := {}
PRIVATE cCadastro := OemToAnsi("Aprovação de Crédito - " + _cOpcao) 
PRIVATE cArqTRB, cCad1

Processa( {|| MontaTRB() },"Selecionando Registros","Processando...",.F. )

//------------------ MONTAGEM DA TELA DE APROVAÇÃO

DBSelectArea("TRB")
dbGoTop()

_aCpoBrw := {}
aTam := TamSX3("CR_DTLIMIT") 	; AAdd(_aCpoBrw,{"Dt.Limite" , "CR_DTLIMIT" ,"D", aTam[1], aTam[2], "@D" })
aTam := TamSX3("CR_HRLIMIT") 	; AAdd(_aCpoBrw,{"Hr.Limite" , "CR_HRLIMIT" ,"C", aTam[1], aTam[2], "@S5" })
aTam := TamSX3("C9_PEDIDO") 	; AAdd(_aCpoBrw,{"Numero PV" , "C9_PEDIDO"  ,"C", aTam[1], aTam[2], "@!" })
aTam := TamSX3("CR_TOTAL")   	; AAdd(_aCpoBrw,{"Total    " , "CR_TOTAL"   ,"N", aTam[1], aTam[2], "@E 999,999,999.99" })
aTam := TamSX3("Y1_NOME")    	; AAdd(_aCpoBrw,{"Usuario  " , "Y1_NOME"    ,"C", aTam[1], aTam[2], "@!" })
aTam := TamSX3("C9_DATALIB") 	; AAdd(_aCpoBrw,{"Emissao  " , "C9_DATALIB" ,"D", aTam[1], aTam[2], "@D" })
aTam := TamSX3("C9_HORALIB") 	; AAdd(_aCpoBrw,{"Hora     " , "C9_HORALIB" ,"C", aTam[1], aTam[2], "@S5" })
aTam := TamSX3("AL_COD")     	; AAdd(_aCpoBrw,{"Gr.Aprov." , "AL_COD"     ,"C", aTam[1], aTam[2], "@S6" })
aTam := TamSX3("AL_DESC")  	; AAdd(_aCpoBrw,{"Desc.Grp." , "AL_DESC"    ,"C", aTam[1], aTam[2], "@S30" })

dbSelectArea("TRB")

mBrowse( 6, 1,22,75,"TRB",_aCpoBrw)
  
DBSelectArea("TRB")
DbCloseArea()
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MONTATRB³ Autor ³  ³ Data ³16.11.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³MONTA ARQUIVO DE TRABALHO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA097                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MontaTRB()

    	aCampos := {}
    	aTam := TamSX3("C9_PEDIDO")   	; 	aAdd(aCampos,{"C9_PEDIDO"		,"C",aTam[1],aTam[2]})
    	aTam := TamSX3("C9_DATALIB") 	; 	aAdd(aCampos,{"C9_DATALIB"		,"D",aTam[1],aTam[2]})
    	aTam := TamSX3("C9_HORALIB") 	; 	aAdd(aCampos,{"C9_HORALIB"		,"C",aTam[1],aTam[2]})
    	aTam := TamSX3("CR_TOTAL") 	; 	aAdd(aCampos,{"CR_TOTAL"		,"N",aTam[1],aTam[2]})
    	aTam := TamSX3("AL_COD")     	; 	aAdd(aCampos,{"AL_COD"        	,"C",aTam[1],aTam[2]})
    	aTam := TamSX3("AL_DESC")    	; 	aAdd(aCampos,{"AL_DESC"       	,"C",aTam[1],aTam[2]})
    	aTam := TamSX3("Y1_NOME")    	; 	aAdd(aCampos,{"Y1_NOME"       	,"C",aTam[1],aTam[2]})
    	aTam := TamSX3("CR_DTLIMIT")  	; 	aAdd(aCampos,{"CR_DTLIMIT"     	,"D",aTam[1],aTam[2]})
    	aTam := TamSX3("CR_HRLIMIT")  	; 	aAdd(aCampos,{"CR_HRLIMIT"     	,"C",aTam[1],aTam[2]})

	_cQuery := " SELECT DISTINCT"
	_cQuery += " C9_PEDIDO,"
	_cQuery += " C9_DATALIB,"
	_cQuery += " C9_HORALIB,"
	_cQuery += " CR_TOTAL,"
	_cQuery += " AL_COD,"
	_cQuery += " AL_DESC,"
	_cQuery += " C5_USER,"
	_cQuery += " Y1_NOME,"
	_cQuery += " CR_DTLIMIT,"
	_cQuery += " CR_HRLIMIT"
	_cQuery += " FROM " + RetSqlName("SCR") + " SCR"
	_cQuery += " INNER JOIN " + RetSqlName("SC9") + " SC9 ON (C9_FILIAL=CR_FILIAL AND C9_PEDIDO=CR_NUM AND SC9.D_E_L_E_T_ <> '*')"
	_cQuery += " INNER JOIN " + RetSqlName("SC5") + " SC5 ON (C5_FILIAL=C9_FILIAL AND C5_NUM=C9_PEDIDO AND SC5.D_E_L_E_T_ <> '*')"
	_cQuery += " INNER JOIN " + RetSqlName("SAL") + " SAL ON (AL_FILIAL= '"+ xFilial("SAL")+"' AND AL_COD=CR_APROV AND SAL.D_E_L_E_T_ <> '*')"
	_cQuery += " INNER JOIN " + RetSqlName("SY1") + " SY1 ON (Y1_FILIAL= '"+ xFilial("SY1")+"' AND Y1_USER=C5_USER AND SY1.D_E_L_E_T_ <> '*')"
	_cQuery += " WHERE CR_TIPO = 'AC'"
	_cQuery += " AND SCR.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SCR.CR_FILIAL = '"+xFilial("SCR") + "'"
	_cQuery += " AND SCR.CR_WF IN ('1','3')" 		// Enviados 1-Normal 3-Notificacao vencido
	_cQuery += " AND SCR.CR_STATUS = '02'" 			// Em Aprovacao
	
	IF _nOpc <> 3
		IF _nOpc == 1		// Com Atraso
			_cQuery += " AND SCR.CR_DTLIMIT <= '" + DTOS(MSDATE()) + "'"
			_cQuery += " AND SCR.CR_HRLIMIT <  '" + TIME() + "'"
		ENDIF
		IF _nOpc == 2		// Sem Atraso
			_cQuery += " AND SCR.CR_DTLIMIT >= '" + DTOS(MSDATE()) + "'"
			_cQuery += " AND SCR.CR_HRLIMIT >= '" + TIME() + "'"
		ENDIF
	ENDIF 
	
	_cQuery += " ORDER BY CR_DTLIMIT DESC, CR_HRLIMIT DESC"

	_cQuery := ChangeQuery(_cQuery)

	TcQuery _cQuery ALIAS "TRB" NEW

	aEval(aCampos,{|x| If(x[2]!="C",TcSetField("TRB",x[1],x[2],x[3],x[4]),Nil)})

	DBSelectArea("TRB")
	RETURN


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³VALIDPERG º Autor ³ AP5 IDE            º Data ³  15/08/2001 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Verifica a existencia das perguntas criando-as caso seja   º±±
±±º          ³ necessario (caso nao existam).                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg()
Local _sAlias := Alias()
Local aRegs   := {}
Local i, j
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg, 6)

// Grupo/Ordem/Pergunta/Pergunta Espanhol/Pergunta Ingles/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSpa1/DefEng1/Cnt01/Var02/Def02/DefSpa2/DefEng2/Cnt02/Var03/Def03/DefSpa3/DefEng3/Cnt03/Var04/Def04/DefSpa4/DefEng4/Cnt04/Var05/Def05/DefSpa5/DefEng5/Cnt05/F3/GRPSX6
aAdd(aRegs,{cPerg,"01","Email enviado" ,"" ,"" ,"mv_ch1","N",01,0,0,"C","","mv_par01","Em atraso","","","","","Notificados","","","","","Ambos","","","","","","","","","","","","","",""})

For i := 1 to Len(aRegs)
	If !dbSeek(cPerg + aRegs[i, 2])
		RecLock("SX1", .T.)
		For j := 1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j, aRegs[i, j])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(_sAlias)
Return