/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³          ³   Adalberto Moreno Batista    ³ Data ³20.05.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualizacao de dados da tabela LDI-movimentacao de estoques³±±
±±³          ³ saldos iniciais e medias ponderadas para os Anexos do Con- ³±±
±±³          ³ -venio 54/02                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ LDI - Informacoes para impressao dos Anexos Fiscais        ³±±
±±³Arquivos  ³ LDZ - Informacoes para totalizacao das informacoes         ³±±
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Update    ³ Irina Sanches Pires                                        ³±±
±±³          ³ Normatizacao para o formato Template                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "protheus.CH"

Template Function TDCFA004()

Local _aSays	:= {}
Local _aButtons	:= {}
Local _nOpcao	:= 0
Local _cPerg	:= PadR("CFA004",Len(SX1->X1_GRUPO))
Local _aRegs    :={}
Local _aRegs1   :={}
Local _cContPar	    := GetMV("MV_X_CON54",.F.,"999999")
Local J:=0, I:=0 
Private cCadastro	:= "Processamento Convenio 54/02"
Private cUFOrigem   := AllTrim(GetMV("MV_ESTADO"))  
Private cMVA        := AllTrim(GetMV("MV_X_MVA")) //verifica se o UF trabalha com MVA
Private cTes        := AllTrim(GetMV("MV_X_TESPG")) //verifica se e Nota de Perda/Ganho
Private _aGasA      := {}
Private dDataIni, dDatafim
Private _cEstado, _cData, _cProduto, _cTpop , _cClastb

CHKTEMPLATE("DCLFIS")

//parametros para o processamento
aAdd(_aRegs,{_cPerg,"01","Mes ?","","","mv_ch1","C",02,0,0,"G","Pertence('01/02/03/04/05/06/07/08/09/10/11/12')","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","Ano ?","","","mv_ch2","C",04,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//aAdd(_aRegs,{_cPerg,"03","Tp.Movim. Ganho(+)de:?","","","mv_ch3","C",03,0,0,"G","ExistCpo('SF5')","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SF5",""})
//aAdd(_aRegs,{_cPerg,"04","Tp.Movim. Perda(-)de:?","","","mv_ch4","C",03,0,0,"G","ExistCpo('SF5')","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SF5",""})
//aAdd(_aRegs,{_cPerg,"05","Tp.Movim. Ganho(+)até:?","","","mv_ch5","C",03,0,0,"G","ExistCpo('SF5')","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SF5",""})
//aAdd(_aRegs,{_cPerg,"06","Tp.Movim. Perda(-)até:?","","","mv_ch6","C",03,0,0,"G","ExistCpo('SF5')","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SF5",""})

//t_CriaSX1(_aRegs)

For i:=1 to Len(_aRegs)
	If ! SX1->(dbSeek(_cPerg+_aRegs[i,2]))
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(_aRegs[i])
				FieldPut(j,_aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
Pergunte(_cPerg,.F.)

//parametros default para a impressao de cabecalho e rodape dos anexos
aAdd(_aRegs1,{"CFAIMP","01","Empresa         ?","","","mv_ch1","N", 1,0,0,"C","","mv_par01","TRR","","","","","Distribuidora","","","","","Importador","","","","","Outros","","","","","","","","","","",""})
aAdd(_aRegs1,{"CFAIMP","02","Nome Responsavel?","","","mv_ch2","C",30,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs1,{"CFAIMP","03","CPF             ?","","","mv_ch3","C",30,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs1,{"CFAIMP","04","RG              ?","","","mv_ch4","C",15,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs1,{"CFAIMP","05","UF do RG        ?","","","mv_ch5","C",02,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs1,{"CFAIMP","06","Cargo           ?","","","mv_ch6","C",30,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs1,{"CFAIMP","07","Telefones       ?","","","mv_ch7","C",30,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

//t_CriaSX1(_aRegs)
For i:=1 to Len(_aRegs1)
	If ! SX1->(dbSeek("CFAIMP    "+_aRegs1[i,2]))
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(_aRegs1[i])
				FieldPut(j,_aRegs1[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
Pergunte("CFAIMP",.F.)

Aadd(_aSays,"Rotina para a apuração da movimentação de produtos combustíveis conforme")
Aadd(_aSays,"especificação do Convenio 54/02.")
Aadd(_aSays,"Atualizar os parâmetros, indicando o mes, ano e codigos de tipos de movimentacao")
Aadd(_aSays,"de ganhos e perdas antes do inicio do processamento.")
Aadd(_aSays,"Conferir lista de produtos a serem processados atraves do botao editar e dos ")
Aadd(_aSays,"parametros de impressao através do botao ordem")
//Tipo 1 - entrada por nf
//tipo 2 - saida por nf
//tipo 3 - saida por perda
//tipo 4 - entrada por ganho
//tipo 9 - operacoes interestaduais feitas pelo destinatario (TRR's)
Aadd(_aButtons, { 01,.T.,{|o| _nOpcao:=1,o:oWnd:End()}})		//Ok 01
Aadd(_aButtons, { 02,.T.,{|o| _nOpcao:=0,o:oWnd:End()}})		//Cancela 02
Aadd(_aButtons, { 05,.T.,{|o| _nOpcao:=2,o:oWnd:End()}})		//parametros 05
Aadd(_aButtons, { 11,.T.,{|o| _nOpcao:=3,o:oWnd:End()}})        //editar 11
Aadd(_aButtons, { 09,.T.,{|o| _nOpcao:=4,o:oWnd:End()}})        //ordem 09    


//---- DELETE PERGUNTA----
If (SX1->(DbSeek(_cPerg+"03")))
	RecLock("SX1",.F.)
	SX1->(dbDelete())
	MsUnLock()
EndIf

If (SX1->(DbSeek(_cPerg+"04")))
	RecLock("SX1",.F.)
	SX1->(dbDelete())
	MsUnLock()
EndIf

If (SX1->(DbSeek(_cPerg+"05")))
	RecLock("SX1",.F.)
	SX1->(dbDelete())
	MsUnLock()
EndIf

If (SX1->(DbSeek(_cPerg+"06")))
	RecLock("SX1",.F.)
	SX1->(dbDelete())
	MsUnLock()
EndIf
//--------

Do While .t.
	FormBatch(cCadastro,_aSays,_aButtons)
	if _nOpcao = 1 
		_aGasA := ListaIN("GAS A")
		if Empty(mv_par01) .or. Empty(mv_par02)
			MsgBox("Preencha os parametros de mes e ano!","Erro")
		else
			exit
		endif
	elseif _nOpcao == 0
		exit
	elseif _nOpcao == 2
		Pergunte(_cPerg,.T.)
		_nOpcao := 0
	elseif _nOpcao == 3
		EditaLista()
		_nOpcao := 0
	elseif _nOpcao == 4
		Pergunte("CFAIMP",.T.)
		_nOpcao := 0
	endif
EndDo

Pergunte(_cPerg,.F.)
if _nOpcao = 1
	if mv_par01="12"
		dDataFim:=ctod("01/"+"01/"+str(val(mv_par02)+1,4)) - 1
	else
		dDataFim:=ctod("01/"+StrZero(Val(mv_par01)+1,2)+"/"+mv_par02)  - 1
	endif
	dDataIni:=ctod("01/"+mv_par01+"/"+Subst(mv_par02,3,2))

	//Verificando se o Mes/Ano do fechamento eh posterior que ao ultimo MES/ANO (AAAAMM) processado.
	//Obs.: Para reprocessarmos algum mes, deve-se alterar o parametro e simplesmente executar a 
	//rotina de processamento. Ela deverá excluir os registros do mes a ser processado contidos na base
	//e executar o processamento novamente. 
	if _cContPar >= Left(dtos(dDataIni),6)
		MsgBox("Mes/Ano do fechamento é menor ou igual ao do ultimo fechamento! (Parametro MV_X_CON54)","Erro",)
	else
		Processa({|| ProcConv54() }, "Processa")
		//Atualizando o parametro
		PutMV("MV_X_CON54",Left(dtos(dDataIni),6))
	endif

endif

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ ProcConv54   ³                               ³      ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcConv54()
Local _cLogAlt := Embaralha(Subs(cUsuario,7,15)+Save4in2(MsDate()-Ctod("01/01/96")),0)
Local _cQuery
Local _cEstado := AllTrim(GetMV("MV_ESTADO"))
Local _cLista  := MontaLista()
Local _cRetGP  := GpToQry() 
Local _cRetS09 := GpToQry09()
Private _nPerc := 1 


SG1->(dbSetOrder(1))

ProcRegua(7)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³1- Zerando as informações referente ao mês a ser processado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc("Inicializando ambiente")

//Tabela de movimentacoes - LDI 
#IFDEF TOP
	_cQuery := "UPDATE "+RetSQLName("LDI")+" "
	_cQuery += "SET D_E_L_E_T_='*' "
	if !empty(GetAdvFVal("SX3","X3_CAMPO","LDI_USERLGA",2))
	   _cQuery += ", LDI_USERLGA ='"+_cLogAlt+"' "
	endif
	_cQuery += "WHERE LDI_FILIAL = '"+xFilial("LDI")+"' AND LDI_ANOMES = '"+mv_par02+mv_par01+"' AND D_E_L_E_T_ <> '*'"
	TCSQlExec(_cQuery)
#ELSE
	dbSelectArea("LDI")
	dbSetOrder(1)
	dbSeek(xFilial("LDI")+MV_PAR02+MV_PAR01,.T.)
	While LDI->LDI_ANOMES == MV_PAR02+MV_PAR01 .and. ! EOF()
		Reclock("LDI",.F.)
	    DELETE RECORD RECNO()
  		MsUnlock()
		dbSkip()
	EnD 
#ENDIF

//Tabela de Saldos finais por ANO e MES, PRODUTO e CNPJ
#IFDEF TOP
	_cQuery := "UPDATE "+RetSQLName("LDZ")+" "
	_cQuery += "SET D_E_L_E_T_='*' "
	if !empty(GetAdvFVal("SX3","X3_CAMPO","LDZ_USERLGA",2))
	   _cQuery += ", LDZ_USERLGA ='"+_cLogAlt+"' "
	endif
	_cQuery += "WHERE LDZ_FILIAL = '"+xFilial("LDZ")+"' AND LDZ_ANOMES = '"+mv_par02+mv_par01+"' AND D_E_L_E_T_ <> '*'"
	TCSQlExec(_cQuery)
#ELSE
	dbSelectArea("LDZ")
	dbSetOrder(1)
	dbSeek(xFilial("LDZ")+MV_PAR02+MV_PAR01,.T.)
	While LDZ->LDZ_ANOMES == MV_PAR02+MV_PAR01 .and. ! EOF()
		Reclock("LDZ",.F.)
	    DELETE RECORD RECNO()
  		MsUnlock()
		dbSkip()
	EnD 
#ENDIF	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³2- Selecionando as notas de entrada                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc("Selecionando notas de entrada")
#IFDEF TOP
	_cQuery := "SELECT SD1.D1_TIPO, SD1.D1_FORNECE, SD1.D1_LOJA, SD1.D1_DOC, SD1.D1_SERIE,SD1.D1_DTDIGIT, SD1.D1_X_TPOP, "
	_cQuery += 		  "SD1.D1_COD, SD1.D1_CF, SD1.D1_QUANT, SD1.D1_VUNIT, SD1.D1_TOTAL, SD1.D1_VALICM, SD1.D1_ITEM, "
	_cQuery += 		  "SD1.D1_PICM, SD1.D1_BRICMS, SD1.D1_ICMSRET, SD1.D1_VALICM, SF1.F1_FRETE, SF1.F1_EST, "
	_cQuery +=        "SD1.D1_X_TRANS, SD1.D1_TES, SD1.D1_QTDEDEV, SF1.F1_ESPECIE, SD1.D1_BASEICM, SD1.D1_ALIQSOL"
	_cQuery += "FROM "+RetSQLName("SD1")+" SD1, "+RetSQLName("SF1")+" SF1, "+RetSQLName("SF4")+" SF4 "
	_cQuery += "WHERE SD1.D1_FILIAL = '"+xFilial("SD1")+"'"
	_cQuery +=       " AND SD1.D1_COD IN ("+_cLista+")"
	_cQuery +=       " AND SD1.D1_DTDIGIT >= '"+dtos(dDataIni)+"'"
	_cQuery +=       " AND SD1.D1_DTDIGIT <= '"+dtos(dDataFim)+"'"

	If !Empty(_cRetS09)
		_cQuery +=       " AND SD1.D1_CF NOT IN ("+_cRetS09+")"
    Endif
    
	_cQuery +=       " AND SD1.D_E_L_E_T_ <> '*'"
	_cQuery +=       " AND SF1.F1_FILIAL = '"+xFilial("SF1")+"'"
	_cQuery +=       " AND SF1.F1_DOC = SD1.D1_DOC"
	_cQuery +=       " AND SF1.F1_SERIE = SD1.D1_SERIE"
	_cQuery +=       " AND SF1.F1_FORNECE = SD1.D1_FORNECE"
	_cQuery +=       " AND SF1.F1_LOJA = SD1.D1_LOJA"
	_cQuery +=       " AND SF1.F1_ESPECIE <> 'CTR'" //inibi notas de conhecimento de frete
	_cQuery +=       " AND SF1.D_E_L_E_T_ <> '*'"
	_cQuery +=       " AND SF4.F4_FILIAL = '"+xFilial("SF4")+"'"
	_cQuery +=       " AND SF4.F4_CODIGO = SD1.D1_TES"
	_cQuery +=       " AND SF4.F4_ESTOQUE = 'S'"
	_cQuery +=       " AND (SF4.F4_PODER3 = 'N' OR SF4.F4_PODER3 = ' ') "
	_cQuery +=       " AND SF4.D_E_L_E_T_ <> '*'"
	_cQuery += "ORDER BY SF1.F1_EST, SD1.D1_FORNECE, SD1.D1_LOJA, SD1.D1_DOC"

	// Verificando se a existencia da area TRB
	if Select("TRB") > 0
		dbSelectArea("TRB") 
		dbCloseArea()
	endif
	// Criando a tabela temporaria
	Memowrit("dcfa004.SQL",_cQuery)
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),"TRB", .F., .T.)

#ELSE 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo Temporario                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aTRB := {}
	AADD(_aTRB,{"D1_TIPO"    ,"C",01,0})
	AADD(_aTRB,{"D1_FORNECE" ,"C",06,0})
	AADD(_aTRB,{"D1_LOJA"    ,"C",02,0})
	AADD(_aTRB,{"D1_DOC"     ,"C",06,0})
	AADD(_aTRB,{"D1_SERIE"   ,"C",02,0})
	AADD(_aTRB,{"D1_DTDIGIT" ,"C",08,0})
	AADD(_aTRB,{"D1_COD"     ,"C",15,0})
	AADD(_aTRB,{"D1_CF"      ,"C",05,0})
	AADD(_aTRB,{"D1_TES"     ,"C",05,0})	
	AADD(_aTRB,{"D1_X_TPOP"  ,"C",03,0})	
	AADD(_aTRB,{"D1_ITEM"    ,"C",04,0})
	AADD(_aTRB,{"D1_QUANT"   ,"N",12,0})
	AADD(_aTRB,{"D1_VUNIT"   ,"N",12,4})
	AADD(_aTRB,{"D1_TOTAL"   ,"N",12,2})
	AADD(_aTRB,{"D1_VALICM"  ,"N",12,2})
	AADD(_aTRB,{"D1_PICM"    ,"N",03,0})
	AADD(_aTRB,{"D1_BRICMS"  ,"N",12,2})
	AADD(_aTRB,{"D1_ICMSRET" ,"N",12,2})
	AADD(_aTRB,{"D1_BASEICM" ,"N",12,2})
	AADD(_aTRB,{"D1_X_TRANS" ,"C",06,0})
	AADD(_aTRB,{"D1_QTDEDEV" ,"N",11,0})
	AADD(_aTRB,{"F1_FRETE"   ,"N",15,0})
	AADD(_aTRB,{"F1_EST"     ,"C",02,0})
	AADD(_aTRB,{"F1_ESPECIE" ,"C",05,0})     
	AADD(_aTRB,{"D1_BASEICM" ,"N",12,2})
	AADD(_aTRB,{"D1_ALIQSOL" ,"N",03,0})
	
	
	
	
	// Verificando se a existencia da area TRB
	if Select("TRB") > 0
		dbSelectArea("TRB") 
		dbCloseArea()
	endif                                                      

	c_ArqTRB := CriaTrab(_aTRB,.t.)
	dbUseArea(.t.,,c_ArqTRB,"TRB")
	dbSelectArea("TRB")
	IndRegua("TRB",c_ArqTRB,"F1_EST+D1_FORNECE+D1_LOJA+D1_DOC",,,"Criando Indice...")

	dbSelectArea("SD1")
	dbSetOrder(6)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	Do While !eof() .and. SD1->D1_FILIAL == SM0->M0_CODFIL .AND. ;
		SD1->D1_DTDIGIT >= dDataIni .and. SD1->D1_DTDIGIT <= dDataFim
			
        SF1->(dbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE)) 

	  	SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES)) 
  		If SF4->F4_ESTOQUE <> 'S'
  		   dbSkip()
  		   Loop
  		EnDif    

		dbSelectArea("TRB")
		RecLock("TRB",.T.)
		TRB->D1_TIPO	:= SD1->D1_TIPO
		TRB->D1_FORNECE	:= SD1->D1_FORNECE
		TRB->D1_LOJA	:= SD1->D1_LOJA
		TRB->D1_DOC		:= SD1->D1_DOC 
		TRB->D1_SERIE	:= SD1->D1_SERIE
		TRB->D1_DTDIGIT	:= DTOS(SD1->D1_DTDIGIT)
		TRB->D1_COD		:= SD1->D1_COD
		TRB->D1_CF		:= SD1->D1_CF
		TRB->D1_TES		:= SD1->D1_TES
		TRB->D1_X_TPOP  := SD1->D1_X_TPOP
		TRB->D1_ITEM	:= SD1->D1_ITEM
		TRB->D1_QUANT	:= SD1->D1_QUANT
		TRB->D1_VUNIT	:= SD1->D1_VUNIT
		TRB->D1_TOTAL	:= SD1->D1_TOTAL
		TRB->D1_VALICM	:= SD1->D1_VALICM
		TRB->D1_PICM	:= SD1->D1_PICM
		TRB->D1_BRICMS	:= SD1->D1_BRICMS
		TRB->D1_ICMSRET	:= SD1->D1_ICMSRET
		TRB->D1_BASEICM	:= SD1->D1_BASEICM
		TRB->D1_X_TRANS	:= SD1->D1_X_TRANS
		TRB->D1_QTDEDEV	:= SD1->D1_QTDEDEV
		TRB->F1_FRETE	:= SF1->F1_FRETE
		TRB->F1_EST		:= SF1->F1_EST
		TRB->F1_ESPECIE := SF1->F1_ESPECIE
		TRB->D1_BASEICM := SD1->D1_BASEICM
		TRB->D1_ALIQSOL	:= SD1->D1_ALIQSOL
		msUnlock()
			
        dbSelectArea("SD1")           
        dbSkip()
        Loop
    EnDdo        
#ENDIF	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³3- Processando informacoes das notas de entrada         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc("Processando informações das notas de entrada")

dbSelectArea("TRB")       
dbGotop()
Do While !eof() 
	if SG1->(dbSeek(xFilial("SG1")+TRB->D1_COD))
		Do While SG1->(!eof() .and. G1_FILIAL=xFilial("SG1") .and. G1_COD=TRB->D1_COD)
			if	TRB->D1_DTDIGIT >= dtos(SG1->G1_INI) .and. TRB->D1_DTDIGIT <= dtos(SG1->G1_FIM)  
				GrvLDI({SG1->G1_COMP,TRB->D1_COD},{TRB->D1_QUANT*SG1->G1_QUANT,TRB->D1_QUANT},iif(TRB->D1_TES $ cTes,"3","1"),"SD1")
			endif
			SG1->(dbSkip())
		Enddo
	else                                                       
		GrvLDI({TRB->D1_COD,TRB->D1_COD},{TRB->D1_QUANT,TRB->D1_QUANT},iif(TRB->D1_TES $ cTes,"3","1"),"SD1")
	endif
	dbSelectArea("TRB")
	dbSkip()
enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³4- Selecionando as notas de saida                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#IFDEF TOP
	_cQuery := "SELECT SD2.D2_TIPO, SD2.D2_CLIENTE, SD2.D2_LOJA, SD2.D2_DOC, SD2.D2_SERIE, SD2.D2_EMISSAO, "
	_cQuery += 		  "SD2.D2_COD, SD2.D2_CF, SD2.D2_QUANT, SD2.D2_TOTAL, SD2.D2_PRCVEN, SD2.D2_EST, SD2.D2_ITEM, "
	_cQuery += 		  "SD2.D2_PICM, SD2.D2_BRICMS, SD2.D2_ICMSRET, SD2.D2_VALICM, SD2.D2_PEDIDO, SD2.D2_TES, "
	_cQuery +=        "SD2.D2_BRICMSD, SD2.D2_ICMRETD, SD2.D2_QTDEDEV, "
	_cQuery += 		  "SC6.C6_X_TPOP, SF2.F2_ESPECI1, SF2.F2_TRANSP, SD2.D2_BASEICM "
	_cQuery += "FROM "+RetSQLName("SD2")+" SD2, "+RetSQLName("SF4")+" SF4, "+RetSQLName("SC6")+" SC6, "+RetSQLName("SF2")+" SF2 "
	_cQuery += "WHERE SD2.D2_FILIAL = '"+xFilial("SD2")+"'"
	_cQuery +=       " AND SD2.D2_COD IN ("+_cLista+")"
	_cQuery +=       " AND SD2.D2_EMISSAO >= '"+dtos(dDataIni)+"'"
	_cQuery +=       " AND SD2.D2_EMISSAO <= '"+dtos(dDataFim)+"'"
	
	If !Empty(_cRetS09)
		_cQuery +=       " AND SD2.D2_CF NOT IN ("+_cRetS09+")"
	Endif
	
	_cQuery +=       " AND SD2.D_E_L_E_T_ <> '*'"
	_cQuery +=       " AND SF2.F2_FILIAL = '"+xFilial("SF2")+"'"
	_cQuery +=       " AND SF2.F2_DOC    = SD2.D2_DOC "
	_cQuery +=       " AND SF2.F2_SERIE  = SD2.D2_SERIE "
	_cQuery +=       " AND SF2.D_E_L_E_T_ <> '*'"
	_cQuery +=       " AND SF4.F4_FILIAL = '"+xFilial("SF4")+"'"
	_cQuery +=       " AND SF4.F4_CODIGO = SD2.D2_TES"
	_cQuery +=       " AND SF4.F4_ESTOQUE = 'S'"
	_cQuery +=       " AND (SF4.F4_PODER3 = 'N' OR SF4.F4_PODER3 = ' ') "	
	_cQuery +=       " AND SF4.D_E_L_E_T_ <> '*'"
	_cQuery +=       " AND SC6.C6_FILIAL = '"+xFilial("SC6")+"'"
	_cQuery +=       " AND SC6.C6_NUM = SD2.D2_PEDIDO"
	_cQuery +=       " AND SC6.C6_ITEM = SD2.D2_ITEMPV"
	_cQuery +=       " AND SC6.D_E_L_E_T_ <> '*'"
	_cQuery += "ORDER BY SD2.D2_CLIENTE, SD2.D2_LOJA, SD2.D2_DOC"

	// Verificando se a existencia da area TRB
	if Select("TRB") > 0
		dbSelectArea("TRB") 
		dbCloseArea()
	endif                                                      
	// Criando a tabela temporaria
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),"TRB", .F., .T.)

#ELSE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo Temporario                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aTRB := {}
	AADD(_aTRB,{"D2_TIPO"    ,"C",01,0})
	AADD(_aTRB,{"D2_CLIENTE" ,"C",02,0})
	AADD(_aTRB,{"D2_LOJA"    ,"C",02,0})
	AADD(_aTRB,{"D2_DOC"     ,"C",06,0})
	AADD(_aTRB,{"D2_SERIE"   ,"C",02,0})
	AADD(_aTRB,{"D2_EMISSAO" ,"C",08,0})
	AADD(_aTRB,{"D2_COD"     ,"C",15,0})
	AADD(_aTRB,{"D2_CF"      ,"C",05,0})
	AADD(_aTRB,{"D2_ITEM"    ,"C",04,0})
	AADD(_aTRB,{"D2_QUANT"   ,"N",12,0})
	AADD(_aTRB,{"D2_PRCVEN"  ,"N",12,4})
	AADD(_aTRB,{"D2_TOTAL"   ,"N",12,2})
	AADD(_aTRB,{"D2_VALICM"  ,"N",12,2})
	AADD(_aTRB,{"D2_PICM"    ,"N",03,0})
	AADD(_aTRB,{"D2_BRICMS"  ,"N",12,2})
	AADD(_aTRB,{"D2_ICMSRET" ,"N",12,2})
	AADD(_aTRB,{"D2_BASEICM" ,"N",12,2})
	AADD(_aTRB,{"D2_PEDIDO"  ,"C",06,0})
	AADD(_aTRB,{"D2_EST"     ,"C",02,0})
	AADD(_aTRB,{"D2_TES"     ,"C",03,0})
	AADD(_aTRB,{"D2_QTDEDEV" ,"N",11,0})
	AADD(_aTRB,{"C6_X_TPOP"  ,"C",03,0})
	AADD(_aTRB,{"F2_ESPECI1" ,"C",10,0})
	AADD(_aTRB,{"F2_TRANSP"  ,"C",06,0})	

	// Verificando se a existencia da area TRB
	if Select("TRB") > 0
		dbSelectArea("TRB") 
		dbCloseArea()
	endif                                                      

	c_ArqTRB := CriaTrab(_aTRB,.t.)
	dbUseArea(.t.,,c_ArqTRB,"TRB")
	dbSelectArea("TRB")
	IndRegua("TRB",c_ArqTRB,"D2_CLIENTE+D2_LOJA+D2_DOC",,,"Criando Indice...")

	dbSelectArea("SD2")
	dbSetOrder(5)
	dbSeek(xFilial("SD2")+DTOS(dDataIni),.T.)
	Do While !eof() .and. SD2->D2_FILIAL == SM0->M0_CODFIL .AND. ;
	   SD2->D2_EMISSAO >= dDataIni .and. SD2->D2_EMISSAO <= dDataFim
            
       SC6->(dbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV)) 
       SF2->(dbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE,.t.)) 
       SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES)) 

  	   If SF4->F4_ESTOQUE <> 'S'
  		   dbSkip()
  		   Loop
  	   EnDif    

	    dbSelectArea("TRB")
	    RecLock("TRB",.T.)
		TRB->D2_TIPO    := SD2->D2_TIPO
		TRB->D2_CLIENTE := SD2->D2_CLIENTE
		TRB->D2_LOJA	:= SD2->D2_LOJA
		TRB->D2_DOC		:= SD2->D2_DOC 
		TRB->D2_SERIE	:= SD2->D2_SERIE
		TRB->D2_EMISSAO	:= DTOS(SD2->D2_EMISSAO)
		TRB->D2_COD		:= SD2->D2_COD
		TRB->D2_CF		:= SD2->D2_CF
		TRB->D2_ITEM	:= SD2->D2_ITEM
		TRB->D2_QUANT	:= SD2->D2_QUANT
		TRB->D2_PRCVEN  := SD2->D2_PRCVEN
		TRB->D2_TOTAL	:= SD2->D2_TOTAL
		TRB->D2_VALICM	:= SD2->D2_VALICM
		TRB->D2_PICM	:= SD2->D2_PICM
		TRB->D2_BRICMS	:= SD2->D2_BRICMS
		TRB->D2_ICMSRET	:= SD2->D2_ICMSRET
		TRB->D2_BASEICM	:= SD2->D2_BASEICM
		TRB->D2_PEDIDO  := SD2->D2_PEDIDO
		TRB->D2_EST		:= SD2->D2_EST
		TRB->D2_TES     := SD2->D2_TES   
		TRB->D2_QTDEDEV := SD2->D2_QTDEDEV
		TRB->C6_X_TPOP  := SC6->C6_X_TPOP
		TRB->F2_ESPECI1 := SF2->F2_ESPECI1
		TRB->F2_TRANSP  := SF2->F2_TRANSP
		msUnlock()

        dbSelectArea("SD2")           
        dbSkip()
        Loop
    EnDdo    

#ENDIF	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³5- Processando informacoes das notas de saida           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc("Processando informações das notas de saida")

dbSelectArea("TRB")
dbGotop()
Do While !eof()
	if SG1->(dbSeek(xFilial("SG1")+TRB->D2_COD))
		Do While SG1->(!eof() .and. G1_FILIAL=xFilial("SG1") .and. G1_COD=TRB->D2_COD)
			if TRB->D2_EMISSAO >= dtos(SG1->G1_INI) .and. TRB->D2_EMISSAO <= dtos(SG1->G1_FIM)
				_nPerc := SG1->G1_QUANT                                                       
				GrvLDI({SG1->G1_COMP,TRB->D2_COD},{TRB->D2_QUANT*SG1->G1_QUANT,TRB->D2_QUANT},iif(TRB->D2_TES $ cTes,"4","2"),"SD2")
			endif
			SG1->(dbSkip())
		Enddo
	else
        _nPerc := 1                                                    
		GrvLDI({TRB->D2_COD,TRB->D2_COD},{TRB->D2_QUANT,TRB->D2_QUANT},iif(TRB->D2_TES $ cTes,"4","2"),"SD2",_cEstado)
	endif
	dbSelectArea("TRB")
	dbSkip()
enddo



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³6- Selecionando os movimentos internos                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#IFDEF TOP
	_cQuery := "SELECT SD3.D3_DOC, SD3.D3_COD, SD3.D3_CF, SD3.D3_QUANT, SD3.D3_EMISSAO "
	_cQuery += "FROM "+RetSQLName("SD3")+" SD3, "
	_cQuery += "WHERE SD3.D3_FILIAL = '"+xFilial("SD3")+"'"
	_cQuery +=       " AND SD3.D3_COD IN ("+_cLista+")"
	_cQuery +=       " AND SD3.D3_EMISSAO >= '"+dtos(dDataIni)+"'"
	_cQuery +=       " AND SD3.D3_EMISSAO <= '"+dtos(dDataFim)+"'"
	
	If !Empty(_cRetGP)
		_cQuery +=       " AND SD3.D3_TM IN ("+_cRetGP+")"
	Endif
	
	_cQuery +=       " AND SD3.D3_ESTORNO = ' '"
	_cQuery +=       " AND SD3.D_E_L_E_T_ <> '*'"
	_cQuery += "ORDER BY SD3.D3_DOC"

	// Verificando se a existencia da area TRB2
	if Select("TRB") > 0
		dbSelectArea("TRB") 
		dbCloseArea()
	endif                                                      
	// Criando a tabela temporaria

	_cQuery := ChangeQuery(_cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),"TRB", .F., .T.)

#ELSE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo Temporario                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aTRB := {}
	AADD(_aTRB,{"D3_DOC"     ,"C",06,0})
	AADD(_aTRB,{"D3_EMISSAO" ,"C",08,0})
	AADD(_aTRB,{"D3_COD"     ,"C",15,0})
	AADD(_aTRB,{"D3_CF"      ,"C",05,0})
	AADD(_aTRB,{"D3_QUANT"   ,"N",12,0})
	
	// Verificando se a existencia da area TRB
	if Select("TRB") > 0
		dbSelectArea("TRB") 
		dbCloseArea()
	endif                                                      

	c_ArqTRB := CriaTrab(_aTRB,.t.)
	dbUseArea(.t.,,c_ArqTRB,"TRB")
	dbSelectArea("TRB")
	IndRegua("TRB",c_ArqTRB,"D3_DOC",,,"Criando Indice...")

	dbSelectArea("SD3")
	dbSetOrder(6)
	dbSeek(xFilial("SD3")+DTOS(dDataIni),.T.)
	Do While !eof() .and. SD3->D3_FILIAL == SM0->M0_CODFIL .AND. ;
	   SD3->D3_EMISSAO >= dDataIni .and. SD3->D3_EMISSAO <= dDataFim

       If SD3->D3_ESTORNO == "S"
          dbSkip()
          loop
       EnDif
            
       If !SD3->D3_TM$_cRetGP
		  dbSkip()
    	  Loop
   	   EnDif	

		dbSelectArea("TRB")
		RecLock("TRB",.T.)
		TRB->D3_DOC		:= SD3->D3_DOC 
		TRB->D3_EMISSAO	:= DTOS(SD3->D3_EMISSAO)
		TRB->D3_COD		:= SD3->D3_COD
		TRB->D3_CF		:= SD3->D3_CF
		TRB->D3_QUANT	:= SD3->D3_QUANT
		msUnlock()

        dbSelectArea("SD3")           
	    dbSkip()
        Loop
    EnDdo    

#ENDIF	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³7- Processando os movimentos internos                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc("Processando movimentações internas")

dbSelectArea("TRB")
dbGotop()
Do While !eof()
	if SG1->(dbSeek(xFilial("SG1")+TRB->D3_COD))
		Do While SG1->(!eof() .and. G1_FILIAL=xFilial("SG1") .and. G1_COD=TRB->D3_COD)
			if TRB->D3_EMISSAO >= dtos(SG1->G1_INI) .and. TRB->D3_EMISSAO <= dtos(SG1->G1_FIM)
				GrvLDI({SG1->G1_COMP,TRB->D3_COD},{TRB->D3_QUANT*SG1->G1_QUANT,TRB->D3_QUANT},iif(Left(TRB->D3_CF,2)="DE","3","4"),"SD3")
			endif
			SG1->(dbSkip())
		Enddo
	else
		GrvLDI({TRB->D3_COD,TRB->D3_COD},{TRB->D3_QUANT,TRB->D3_QUANT},iif(Left(TRB->D3_CF,2)="DE","3","4"),"SD3",_cEstado)
	endif
	dbSelectArea("TRB")
	dbSkip()
enddo

//Rotina para gravaçao do saldo final por PRODUTO e CNPJ
t_SldFimCV54(mv_par02+mv_par01)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ GrvLDI           ³                                             ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                         
Static Function GrvLDI(aProd,aQuant,cTpReg,cTabela,cEstado,aValores)
Local cFrete, cCNPJ, aPedido, aProduto, aTransp 
//Local nICMPP, nICMST, nMVA, nPMPF
if cTpReg="1" .or. ( cTabela="SD1" .and. cTpReg="3" ) //nota de Entrada ou Ganho
	cCNPJ    := iif(TRB->D1_TIPO$"BD",GetAdvFVal("SA1",{"A1_CGC","A1_X_CT"},xFilial("SA1")+TRB->(D1_FORNECE+D1_LOJA),1),GetAdvFVal("SA2",{"A2_CGC","A2_X_CT"},xFilial("SA2")+TRB->(D1_FORNECE+D1_LOJA),1))
	aProduto := GetAdvFVal("SB1",{"B1_X_CT","B1_GRTRIB","B1_T_CDDCP"},xFilial("SB1")+aProd[1],1)
	aTransp  := GetAdvFVal("SA4",{"A4_CGC","A4_EST"},xFilial("SA4")+TRB->D1_X_TRANS,1)
	                                                                                                   //2=FOB
	LDI->(RecLock("LDI",.T.))
	LDI->LDI_FILIAL		:= xFilial("LDI")
	LDI->LDI_ANOMES		:= mv_par02+mv_par01	//AAAAMM
	LDI->LDI_TPDEST		:= iif(TRB->D1_TIPO$"BD","C","F")
	LDI->LDI_CLIFOR		:= TRB->D1_FORNECE
	LDI->LDI_LOJA		:= TRB->D1_LOJA
	LDI->LDI_CNPJ		:= cCNPJ[1]
	LDI->LDI_TPMOV		:= cTpReg
	LDI->LDI_DOC		:= TRB->D1_DOC
	LDI->LDI_SERIE		:= TRB->D1_SERIE
	LDI->LDI_EMISSA 	:= t_stod(TRB->D1_DTDIGIT)
	LDI->LDI_COD		:= aProd[1]
	LDI->LDI_CODORI		:= aProd[2] 
	LDI->LDI_QTDE		:= aQuant[1]
	LDI->LDI_QTDEOR 	:= aQuant[2]      
	LDI->LDI_QTEDEV     := TRB->D1_QTDEDEV
	LDI->LDI_VLUNIT		:= TRB->D1_VUNIT
	LDI->LDI_TOTAL		:= TRB->D1_TOTAL
	LDI->LDI_CFOP		:= TRB->D1_CF
	LDI->LDI_ITEM		:= TRB->D1_ITEM
	LDI->LDI_EST		:= TRB->F1_EST
	LDI->LDI_BASEST 	:= iif(TRB->D1_BRICMS > 0,TRB->D1_BRICMS,0)
	LDI->LDI_VICMST 	:= iif(TRB->D1_ICMSRET > 0,TRB->D1_ICMSRET,0)
	LDI->LDI_VICMPP 	:= TRB->D1_VALICM
	LDI->LDI_CNPJOR 	:= cCNPJ[1]                         
	LDI->LDI_TPDORI		:= iif(TRB->D1_TIPO$"BD","C","F")	
    LDI->LDI_TPOP       := TRB->D1_X_TPOP
    LDI->LDI_ALIQD      := TRB->D1_ALIQSOL
    LDI->LDI_ESPECI     := TRB->F1_ESPECIE
    LDI->LDI_CNPJTP     := aTransp[1]
    LDI->LDI_UFTP       := aTransp[2]
    LDI->LDI_CODDCP     := aProduto[3]
    LDI->LDI_VLBCST     := iif(LDI->LDI_BASEST > 0,"1","0") //1=impressao dos impostos no campo de impostos 
	LDI->LDI_FRETE		:= T_TPFrete(TRB->D1_DOC,TRB->D1_SERIE,TRB->D1_FORNECE,TRB->D1_LOJA)
    LDI->LDI_CATEG      := cCNPJ[2]	 //SCANC- CATEGORIA DO ESTABELECIMENTO 
    LDI->LDI_BASEIC		:= TRB->D1_BASEICM  // Base de Calculo ICMS
    LDI->LDI_CTORIG		:= aProduto[1]
	LDI->(MsUnlock())
               
elseif cTpReg="2" .or. ( cTabela="SD2" .and. cTpReg="4" ) //nota de Saida ou Perda

	aPedido	  := GetAdvFVal("SC5",{"C5_TPFRETE","C5_X_CTCLI","C5_PLACA2"},xFilial("SC5")+TRB->D2_PEDIDO,1)
	cFrete	  := iif(aPedido[1]='C','1','2')
	cCNPJ	  := iif(TRB->D2_TIPO$"BD",GetAdvFVal("SA2",{"A2_CGC","A2_X_CT"},xFilial("SA2")+TRB->(D2_CLIENTE+D2_LOJA),1),GetAdvFVal("SA1",{"A1_CGC","A1_X_CT"},xFilial("SA1")+TRB->(D2_CLIENTE+D2_LOJA),1))
	aProduto  := GetAdvFVal("SB1",{"B1_X_CT","B1_GRTRIB","B1_T_CDDCP"},xFilial("SB1")+aProd[2],1) 
	aTransp   := GetAdvFVal("SA4",{"A4_CGC","A4_EST"},xFilial("SA4")+TRB->F2_TRANSP,1) 
    
	LDI->(RecLock("LDI",.T.))
	LDI->LDI_FILIAL		:= xFilial("LDI")
	LDI->LDI_ANOMES		:= mv_par02+mv_par01	//AAAAMM
	LDI->LDI_TPDEST		:= iif(TRB->D2_TIPO$"BD","F","C")
	LDI->LDI_CLIFOR		:= TRB->D2_CLIENTE
	LDI->LDI_LOJA		:= TRB->D2_LOJA
	LDI->LDI_CNPJ		:= cCNPJ[1]
	LDI->LDI_TPMOV		:= cTpReg
	LDI->LDI_DOC		:= TRB->D2_DOC
	LDI->LDI_SERIE		:= TRB->D2_SERIE
	LDI->LDI_EMISSA  	:= t_stod(TRB->D2_EMISSAO)
	LDI->LDI_COD		:= aProd[1]
	LDI->LDI_CODORI		:= aProd[2]
	LDI->LDI_QTDE		:= aQuant[1]
	LDI->LDI_QTDEOR 	:= aQuant[2]
	LDI->LDI_QTEDEV     := TRB->D2_QTDEDEV
	LDI->LDI_VLUNIT		:= TRB->D2_PRCVEN
	LDI->LDI_TOTAL		:= TRB->D2_TOTAL
	LDI->LDI_CFOP		:= TRB->D2_CF
	LDI->LDI_ITEM		:= TRB->D2_ITEM
	LDI->LDI_EST		:= TRB->D2_EST
	LDI->LDI_BASEST 	:= iif(TRB->D2_TIPO$"D/B",TRB->D2_BRICMS,iif(TRB->D2_EST $ cMVA,TRB->D2_BRICMSD,0)) 
	LDI->LDI_VICMPP 	:= TRB->D2_VALICM
	LDI->LDI_VICMST 	:= iif(TRB->D2_TIPO$"D/B",TRB->D2_ICMSRET,iif(TRB->D2_EST $ cMVA,TRB->D2_ICMRETD,0)) 
	LDI->LDI_DESTIN 	:= iif(Left(cCNPJ[1],8)=Left(SM0->M0_CGC,8),'2','1')
	LDI->LDI_FRETE		:= cFrete 
	LDI->LDI_CNPJOR 	:= cCNPJ[1]                            
	LDI->LDI_TPDORI		:= iif(TRB->D2_TIPO$"BD","C","F")	
	LDI->LDI_CTSAID 	:= aPedido[2]
	LDI->LDI_TPOP		:= TRB->C6_X_TPOP
	LDI->LDI_TES		:= TRB->D2_TES
	LDI->LDI_PLACA		:= aPedido[3] 
    LDI->LDI_PERC       := _nPerc  
    LDI->LDI_PMPFO      := t_cMargem(SM0->M0_ESTENT,aProduto[1],t_stod(TRB->D2_EMISSAO),TRB->C6_X_TPOP,TRB->D2_COD)
    LDI->LDI_PMPFD      := t_cMargem(TRB->D2_EST,aProduto[1],t_stod(TRB->D2_EMISSAO),TRB->C6_X_TPOP,TRB->D2_COD)
    LDI->LDI_ALIQO      := t_cAliquota(SM0->M0_ESTENT,t_stod(TRB->D2_EMISSAO),aProduto[1],TRB->C6_X_TPOP,2,cCNPJ[2])
    LDI->LDI_ALIQD      := t_cAliquota(TRB->D2_EST,t_stod(TRB->D2_EMISSAO),aProduto[1],TRB->C6_X_TPOP,2,cCNPJ[2])
    LDI->LDI_ESPECI     := TRB->F2_ESPECI1
    LDI->LDI_CNPJTP     := aTransp[1]
    LDI->LDI_UFTP       := aTransp[2]
    LDI->LDI_CODDCP     := aProduto[3]
    LDI->LDI_VLBCST     := iif(LDI->LDI_BASEST  > 0,"1","0") //1=impressao dos impostos no campo de impostos/0=impressao nos dados adicionais     
    LDI->LDI_QTDGA      := Iif ( aScan(_aGasA,{|x| x == aProd[1]}) > 0 ,aQuant[1], 0)
    LDI->LDI_BASEIC		:= TRB->D2_BASEICM  // Base de Calculo ICMS  
    LDI->LDI_CTORIG		:= aProduto[1]
	LDI->(MsUnlock())  

elseif cTpReg$"3/4" 
	LDI->(RecLock("LDI",.T.))
	LDI->LDI_FILIAL		:= xFilial("LDI")
	LDI->LDI_ANOMES		:= mv_par02+mv_par01	//AAAAMM
	LDI->LDI_TPMOV		:= cTpReg
	LDI->LDI_DOC		:= TRB->D3_DOC  //AQUI
	LDI->LDI_EMISSA  	:= t_stod(TRB->D3_EMISSAO)
	LDI->LDI_COD		:= aProd[1]
	LDI->LDI_CODORI		:= aProd[2] 
	LDI->LDI_QTDE		:= aQuant[1]
	LDI->LDI_QTDEOR 	:= aQuant[2]
	LDI->LDI_CFOP		:= TRB->D3_CF   //AQUI 
	LDI->LDI_EST		:= SM0->M0_ESTENT
	LDI->(MsUnlock())

endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ EditaLista       ³                                             ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EditaLista()

aCols		:= {}
aHeader		:= {} 

if LX5->(dbSeek(xFilial("LX5")+"IN"))
	do while LX5->(!eof() .and. LX5_TABELA="IN")
		LX5->(aAdd(aCols,{LX5_CHAVE,Left(LX5_DESCRI,15),.F.}))
		LX5->(dbSkip())
	enddo
endif

Aadd(aHeader,{"Chave","Chave","@!", 6,0,"ValidCpo('LX5','IN'+M->CHAVE,1)",,"C",})    //verifica se a chave existe na lista 
Aadd(aHeader,{"Produto","Produto","@!", 15,0,"ExistCpo('SB1')",,"C",})
				
@ 6,5 TO 350,340 DIALOG oDlg TITLE "Produtos para o Convenio 54"
@ 10,10 TO 150,150 MULTILINE MODIFY DELETE //FREEZE 1
@ 155,070 BmpButton Type 1 Action GrvLista()
@ 155,110 BmpButton Type 2 Action Close(oDlg)
ACTIVATE DIALOG oDlg CENTERED 

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ GrvLista         ³                                             ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrvLista()
Local i
Local cChave := "X-0001"    
                      
Close(oDlg)

For i:=1 to Len(aCols)
	if Empty(aCols[i,1]) .and. !Empty(aCols[i,2]) .and. !aCols[i,3]			//Registro novo
		do while LX5->(dbSeek(xFilial("LX5")+"IN"+cChave))
			cChave := soma1(cChave)
		enddo
		LX5->(RecLock("LX5",.T.))
		LX5->LX5_TABELA	:= "IN"
		LX5->LX5_CHAVE	:= cChave
		LX5->LX5_DESCRI	:= aCols[i,2]
		LX5->LX5_DESCSPA	:= aCols[i,2]
		LX5->LX5_DESCENG	:= aCols[i,2]
		LX5->(MsUnlock())
	elseif !empty(aCols[i,1]) .and. !Empty(aCols[i,2]) .and. !aCols[i,3]
	    If	LX5->(dbSeek(xFilial("LX5")+"IN"+aCols[i,1])) 
   			LX5->(RecLock("LX5",.F.)) 			//Registro alterado  
			LX5->LX5_DESCRI	:= aCols[i,2]
			LX5->LX5_DESCSPA	:= aCols[i,2]
			LX5->LX5_DESCENG	:= aCols[i,2]
			LX5->(MsUnlock()) 
		Else  
  			LX5->(RecLock("LX5",.T.)) 			//Registro novo
			LX5->LX5_TABELA		:= "IN"
			LX5->LX5_CHAVE		:= aCols[i,1]
			LX5->LX5_DESCRI		:= aCols[i,2]
			LX5->LX5_DESCSPA	:= aCols[i,2]
			LX5->LX5_DESCENG	:= aCols[i,2]
			LX5->(MsUnlock())  
	    Endif
	elseif !empty(aCols[i,1]) .and. aCols[i,3] .and. !AllTrim(aCols[i,1]) $ "GAS-A/ALC-A"	//Registro excluido - obs. nao excluir registros de GAS-A ou ALC-A
		If LX5->(dbSeek(xFilial("LX5")+"IN"+aCols[i,1]))
			LX5->(RecLock("LX5",.F.))
			LX5->(dbDelete())
			LX5->(MsUnlock())
		Endif
	endif
next
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ MontaLista       ³                                             ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaLista()

Local cRet := ""
if LX5->(dbSeek(xFilial("LX5")+"IN"))
	do while LX5->(!eof() .and. LX5_TABELA="IN")
		cRet += "'"+Left(LX5->LX5_DESCRI,15)+"',"
		LX5->(dbSkip())
	enddo
endif
cRet := Left(cRet,Len(cRet)-1)

Return(cRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ LOAnexo       ³ Por: Adalberto Moreno Batista    ³ Data ³ 05.05.2003 ³±±
±±ÃÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cabecalho dos anexos                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function LOAnexo(cTipo,nAnexo)
Local aRet := {}
if cTipo="C"
	if nAnexo = 1
		aAdd(aRet,'                                                                ANEXO I')
		aAdd(aRet,'                               RELATORIO DA MOVIMENTACAO DE COMBUSTIVEL DERIVADO DE PETROLEO')
		aAdd(aRet,'+----------+----------------+         +--------------+------------------------------------------+                 +------+-------+')
		aAdd(aRet,'| PERIODO: | #########/#### |         | COMBUSTIVEL: | ######################################## |                 | FLS: |   ##  |')
		aAdd(aRet,'+----------+----------------+         +--------------+------------------------------------------+                 +------+-------+')
		aAdd(aRet,'                                                    DADOS DO EMITENTE DO RELATORIO')
		aAdd(aRet,'+-------+---+               +---------------+---+                              +------------+---+                   +--------+---+')
		aAdd(aRet,'| TRR   | # |               | DISTRIBUIDORA | # |                              | IMPORTADOR | # |                   | OUTROS | # |')
		aAdd(aRet,'+-------+---+---------------+---------------+---+                              +------------+---+-------------------+--------+---+')
	elseif nAnexo = 2
		aAdd(aRet,'                                                                ANEXO II')
		aAdd(aRet,'                        RELATORIO DAS OPERACOES INTERESTADUAIS REALIZADAS COM COMBUSTIVEL DERIVADO DE PETROLEO')
		aAdd(aRet,'+-------+----------------+ +--------------------------+----+ +-----------+---------------------------------------------+ +---+-------+')
		aAdd(aRet,'|PERIODO| #########/#### | |UF DESTINATARIA DO PRODUTO| ## | |COMBUSTIVEL| ########################################### | |FLS|   ##  |')	//-11
		aAdd(aRet,'+-------+----------------+ +--------------------------+----+ +-----------+---------------------------------------------+ +---+-------+')
		aAdd(aRet,'                                                    DADOS DO EMITENTE DO RELATORIO')
		aAdd(aRet,'+-------+---+               +---------------+---+                              +------------+---+                       +--------+---+')
		aAdd(aRet,'| TRR   | # |               | DISTRIBUIDORA | # |                              | IMPORTADOR | # |                       | OUTROS | # |')
		aAdd(aRet,'+-------+---+---------------+---------------+---+                              +------------+---+---+-------------------+--------+---+')
	elseif nAnexo = 3                                                                      
		aAdd(aRet,'                                                                          ANEXO III')
		aAdd(aRet,'                                       RESUMO DAS OPERACOES INTERESTADUAIS REALIZADAS COM COMBUSTIVEL DERIVADO DE PETROLEO')
		aAdd(aRet,'+-------+----------------+       +--------------------------------------------------------------------+----+         +---+-------+')
		aAdd(aRet,'|PERIODO| #########/#### |       |                          UF DESTINATARIA DO PRODUTO                | ## |         |FLS|  ##   |')	//-11
		aAdd(aRet,'+-------+----------------+       +--------------------------------------------------------------------+----+         +---+-------+')
		aAdd(aRet,'                                                                    DADOS DO EMITENTE DO RELATORIO')
		aAdd(aRet,'+-------+---+                               +---------------+---+                              +------------+---+              +--------+---+')
		aAdd(aRet,'| TRR   | # |                               | DISTRIBUIDORA | # |                              | IMPORTADOR | # |              | OUTROS | # |')
		aAdd(aRet,'+-------+---+-------------------------------+---------------+---+                              +------------+---+---+----------+--------+---+')
	elseif nAnexo = 4
		aAdd(aRet,'                                                                ANEXO IV')
		aAdd(aRet,'      RELATÓRIO DAS OPERAÇÕES INTERESTADUAIS COM ÁLCOOL ETÍLICO ANIDRO COMBUSTÍVEL OU BIODIESEL-B100 RECEBIDO POR DISTRIBUIDORA')
		aAdd(aRet,'+----------+----------------+                        +-----------------------+----+                               +------+-------+')
		aAdd(aRet,'| PERIODO: | #########/#### |                        | UF DE ORIGEM DO AEAC: | ## |                               | FLS: |   ##  |')
		aAdd(aRet,'+----------+----------------+                        +-----------------------+----+                               +------+-------+')
		aAdd(aRet,'                                              1 - DADOS DO EMITENTE DO RELATORIO')
		aAdd(aRet,'+-------+---------------------------------------+                              +-------------------------------------------------+')
	elseif nAnexo = 5
		aAdd(aRet,'                                                                ANEXO V')
		aAdd(aRet,'   RESUMO DAS OPERAÇÕES INTERESTADUAIS COM ÁLCOOL ETÍLICO ANIDRO COMBUSTÍVEL OU BIODIESEL - B100 RECEBIDO POR DISTRIBUIDORA')
		aAdd(aRet,'+----------+----------------+                        +-----------------------+----+                               +------+-------+')
		aAdd(aRet,'| PERIODO: | #########/#### |                        | UF DE ORIGEM DO AEAC: | ## |                               | FLS: |   ##  |')
		aAdd(aRet,'+----------+----------------+                        +-----------------------+----+                               +------+-------+')
		aAdd(aRet,'                                              1 - DADOS DO EMITENTE DO RELATORIO')
		aAdd(aRet,'+-------+---------------------------------------+                              +-------------------------------------------------+')
	elseif nAnexo = 6
		aAdd(aRet,'                                                                ANEXO VIII')
		aAdd(aRet,'              							                      DEMONSTRATIVO DA APURAÇÃO DO ICMS A RECOLHER DECORRENTE ')
		aAdd(aRet,'                   DAS SAÍDAS INTERESTADUAIS DE AEAC MISTURADO À GASOLINA OU BIODIESEL - B100 MISTURADO AO ÓLEO DIESEL')
		aAdd(aRet,'+----------+----------------+    +---------------------------------+   +----------------------------------+       +------+-------+')
		aAdd(aRet,'| PERIODO: | #########/#### |    | COMBUSTÍVEL:| ################# |   | CATEGORIA:  | ################## |       | FLS: |   ##  |')
		aAdd(aRet,'+----------+----------------+    +---------------------------------+   +-------------+--------------------+       +--------------+')
		aAdd(aRet,'                                              1 - DADOS DO EMITENTE DO RELATORIO')
		aAdd(aRet,'+-------+---------------------------------------+                              +-------------------------------------------------+')
	endif
	aAdd(aRet,'| CNPJ  | ##################################### |                              | INSCRICAO ESTADUAL | ########################## |')
	aAdd(aRet,'+-------+------+--------------------------------+------------------------------+--------------------+----------------------------+')
	aAdd(aRet,'| RAZAO SOCIAL | ############################################################################################################### |')
	aAdd(aRet,'+----------+---+-------------------------------------------------------------------------------------------------------+----+----+')
	aAdd(aRet,'| ENDERECO | ########################################################################################################  | UF | ## |')
	aAdd(aRet,'+----------+-----------------------------------------------------------------------------------------------------------+----+----+')

elseif cTipo="R"
	aAdd(aRet,'+------------------------------------------------------------+---------------------------------------+---------------------------+')
	aAdd(aRet,'|Declaro, na forma e sob as penas da lei, que as informacoes | IDENTIFICACAO DO SIGNATARIO           |   VISTO DA FISCALIZACAO   |')
	aAdd(aRet,'|contidas neste relatorio sao a expressao da verdade e que   |------+--------------------------------|                           |')
	aAdd(aRet,'|as mesmas foram extraidas dos livros e documentos fiscais   |NOME  | ############################## |                           |')
	aAdd(aRet,'|do contribuinte emitente                                    |------+--------------------------------|                           |')
	aAdd(aRet,'|                                                            |CPF-MF| ############################## |                           |')
	aAdd(aRet,'|------------------------------------------------------------+------+----+-----------------+----+----|                           |')
	aAdd(aRet,'| LOCAL E DATA                                               |CEDULA DE  |                 |    |    |                           |')
	aAdd(aRet,'| ########################################################   |IDENTIDADE | ############### | UF | ## |                           |')
	aAdd(aRet,'+------------------------------------------------------------+------+----------------------+----+----|                           |')
	aAdd(aRet,'|ASSINATURA                                                  |CARGO | ############################## |                           |')
	aAdd(aRet,'|DO                                                          |------+--------------------------------|                           |')
	aAdd(aRet,'|RESPONSAVEL                                                 |FONES | ############################## |                           |')
	aAdd(aRet,'+------------------------------------------------------------+------+--------------------------------+---------------------------+')
	aAdd(aRet,'')
endif

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ IRodAnexo     ³ Por: Adalberto Moreno Batista    ³ Data ³ 05.05.2003 ³±±
±±ÃÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprime rodape dos anexos                                        ³±±
±±³          ³ _aDRod[1] - Nome                                                 ³±±
±±³          ³ _aDRod[2] - CPF                                                  ³±±
±±³          ³ _aDRod[3] - RG                                                   ³±±
±±³          ³ _aDRod[4] - UF do RG                                             ³±±
±±³          ³ _aDRod[5] - Cargo                                                ³±±
±±³          ³ _aDRod[6] - Telefone                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function IRodAnexo(_aLRod)
FmtLin({},						_aLRod[01],,,@nLin)
FmtLin({},						_aLRod[02],,,@nLin)
FmtLin({},						_aLRod[03],,,@nLin)
FmtLin({mv_nome},				_aLRod[04],,,@nLin)
FmtLin({},						_aLRod[05],,,@nLin)
FmtLin({mv_cpf},				_aLRod[06],,,@nLin)
FmtLin({},				  		_aLRod[07],,,@nLin)
FmtLin({},						_aLRod[08],,,@nLin)
FmtLin({AllTrim(SM0->M0_CIDENT)+", "+Str(Day(dDataBase),2)+" de "+t_NomeMes(Month(dDataBase))+" de "+Str(Year(dDataBase),4),;
		mv_rg,;
		mv_ufrg},				_aLRod[09],,,@nLin)
FmtLin({},						_aLRod[10],,,@nLin)
FmtLin({mv_cargo},				_aLRod[11],,,@nLin)
FmtLin({},						_aLRod[12],,,@nLin)
FmtLin({mv_fone},				_aLRod[13],,,@nLin)
FmtLin({},						_aLRod[14],,,@nLin)
FmtLin({},						_aLRod[15],,,@nLin)
Return()


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ ISemMovAnexo  ³ Por: Adalberto Moreno Batista    ³ Data ³ 05.05.2003 ³±±
±±ÃÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprime expressao 'sem movimento'                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function ISemMovAnexo()
Local i
for i:=1 to 3
	@ nLin++,50+i PSay "\"
next
@ nLin++,46 PSay "S E M    M O V I M E N T O"
for i:=1 to 3
	@ nLin++,61+i PSay "\"
next
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ SldFimCV54    ³ Por: Adalberto Moreno Batista    ³ Data ³ 25.07.2003 ³±±
±±ÃÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava o saldo final por produto e CNPJ na tabela LDZ             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function SldFimCV54(cPeriodo)
Local cQuery, cPerAnt, cCNPJmaior, cCNPJmenor := ""
Local nTotDisp, nEstFim, nMaiorProp, nBaseST, nMedia, nPos, i, k, cTpDest
Local aArea	  := GetArea()
Local aLista  := {}  
lOCAL aSldFim := {}
Local cLogAlt := Embaralha(Subs(cUsuario,7,15)+Save4in2(MsDate()-Ctod("01/01/96")),0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para gravar o saldo final do mes corrente sera necessario o saldo final do mes anterior ³
//³por CNPJ (LDZ)+ a somatoria das entradas por cnpj no mes corrente (LDI)                 ³
//³Fazer o calculo da proporcionalidade por fornecedor e identificar o fornecedor com maior³
//³proporcionalidade. Transferir o movimento dos fornecedores que possuirem menos que 1%   ³
//³de participacao para o fornec. de maior proporcao. Para isto deverá ser gravado o CNPJ  ³
//³deste fornecedor no campo LDI_CNPJ.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Estrutura do aSldFim
//[1] - CNPJ
//[2] - Estoque Inicial
//[3] - Recebimentos
//[4] - Total Disponivel
//[5] - Proporcao
//[6] - Estoque Final
//[7] - Base ST final do mes anterior
//[8] - Base ST do mes corrente

//Identificando o periodo anterior
if Right(cPeriodo,2)='01'
	cPerAnt := StrZero(Val(Left(cPeriodo,4))-1,4)+"12"
else
	cPerAnt := Left(cPeriodo,4)+StrZero(Val(Right(cPeriodo,2))-1,2)
endif

//Limpando o saldo final do mes corrente
#IFDEF TOP
	cQuery := "UPDATE "+RetSQLName("LDZ")+" "
	cQuery += "SET D_E_L_E_T_='*' "
	if !empty(GetAdvFVal("SX3","X3_CAMPO","LDZ_USERLGA",2))
	   cQuery += ", LDZ_USERLGA ='"+cLogAlt+"' "
	endif
	cQuery += "WHERE LDZ_FILIAL = '"+xFilial("LDZ")+"' AND LDZ_ANOMES = '"+cPeriodo+"' AND D_E_L_E_T_ <> '*'"
	TCSQlExec(cQuery)
#ELSE
	dbSelectArea("LDZ")
	dbSetOrder(1)
	dbSeek(xFilial("LDZ")+MV_PAR02+MV_PAR01,.T.)
	While LDZ->LDZ_ANOMES == cPeriodo .and. ! EOF()
		Reclock("LDZ",.F.)
	    DELETE RECORD RECNO()
  		MsUnlock()
		dbSkip()
	EnD 
#ENDIF	

//Identificando os produtos a serem processados
if LX5->(dbSeek(xFilial("LX5")+"IN"))
	do while LX5->(!eof() .and. LX5_TABELA="IN")
		aAdd(aLista, Left(LX5->LX5_DESCRI,15))
		LX5->(dbSkip())
	enddo
endif

LDZ->(dbSetOrder(1))
LDI->(dbSetOrder(1))

//Processo executado individualmente por produto
for i:=1 to len(aLista)
    
	aSldFim		:= {}
	nEstFim		:= 0	//inicializando o estoque final total
	nTotDisp	:= 0
	nMaiorProp	:= 0
	nBaseST		:= 0
		
	//Buscando o saldo final do mes anterior	
	LDZ->(dbSeek(xFilial("LDZ")+cPerAnt+aLista[i]))
	do while LDZ->(!eof() .and. LDZ_FILIAL=xFilial("LDZ") .and. LDZ_ANOMES=cPerAnt .and. LDZ_COD=aLista[i])
		
		if LDZ->LDZ_CNPJ <> 'MEDIA BASE-ST'
			nPos := aScan(aSldFim, {|x| x[1]=LDZ->LDZ_CNPJ})
			if nPos = 0
				LDZ->(aAdd(aSldFim,{LDZ_CNPJ,LDZ_QTDEFI,0,LDZ_QTDEFI,0,0,LDZ_BSTFIM,0,""}))
			else
				aSldFim[nPos,2] += LDZ->LDZ_QTDEFI
				aSldFim[nPos,4] += LDZ->LDZ_QTDEFI
				aSldFim[nPos,7] += LDZ->LDZ_BSTFIM
			endif
			
			//Somando o estoque inicial para identificar o estoque final do mes corrente
			nEstFim += LDZ->LDZ_QTDEFI
	
			//Calculando o total disponivel
			nTotDisp += LDZ->LDZ_QTDEFI
			
			//Somando a base st
			nBaseST += LDZ->LDZ_BSTFIM
		endif
						
		LDZ->(dbSkip())
	enddo

	//Buscando a movimentacao do mes corrente
	LDI->(dbSeek(xFilial("LDI")+cPeriodo+aLista[i]))
	do while LDI->(!eof() .and. LDI_FILIAL=xFilial("LDI") .and. LDI_ANOMES=cPeriodo .and. LDI_COD=aLista[i])
		
		if LDI->LDI_TPMOV = '1'	.and. LDI->LDI_TPDORI == 'F' //entradas (compras)

			nPos := aScan(aSldFim, {|x| x[1]=LDI->LDI_CNPJ})
			if nPos = 0
				LDI->(aAdd(aSldFim,{LDI_CNPJ,0,LDI_QTDE,LDI_QTDE,0,0,0,LDI_BASEST,LDI->LDI_TPDEST}))
			else
				aSldFim[nPos,3] += LDI->LDI_QTDE
				aSldFim[nPos,4] += LDI->LDI_QTDE
				aSldFim[nPos,8] += LDI->LDI_BASEST
				aSldFim[nPos,9] := iif(empty(aSldFim[nPos,9]),LDI->LDI_TPDEST,aSldFim[nPos,9])
			endif
           
			//Somando as entradas ao estoque final
			nEstFim += LDI->LDI_QTDE
			
			//Calculando o total disponivel
			nTotDisp += LDI->LDI_QTDE

			//Somando a base st
			nBaseST += LDI->LDI_BASEST

		elseif LDI->LDI_TPMOV = '1' .and. LDI->LDI_TPDORI == 'C' //notas de devolucao 

       		//soma a devolução ao estoque final 
       		nEstFim += LDI->LDI_QTDE

		elseif LDI->LDI_TPMOV = '2'	//saidas
			
			//Subtraindo as saidas do estoque final
			nEstFim -= LDI->LDI_QTDE
			
		elseif LDI->LDI_TPMOV = '3'	//ganhos
		
			//Subtraindo as perdas do estoque final
			nEstFim += LDI->LDI_QTDE
			
		elseif LDI->LDI_TPMOV = '4'	//perdas
		
			//Somando os ganhos ao estoque final
			nEstFim -= LDI->LDI_QTDE
			
		endif
		
		LDI->(dbSkip())
		
	enddo
	//Media unitaria ponderada da base st
	nMedia := Round(nBaseST/nTotDisp, t_DECIMAL("LDZ_MEDIA"))
	
	//Calculando a proporcionalidade e identificando o CNPJ com maior participacao
	for k := 1 to len(aSldFim)
		aSldFim[k,5] := Round(aSldFim[k,4] / nTotDisp,4)
		if aSldFim[k,5] > nMaiorProp
			nMaiorProp := aSldFim[k,5]
			cCNPJmaior := aSldFim[k,1]
			cTpDest	   := aSldFim[k,9]			
		endif
	next
	
	//Transferindo as movimentacoes dos fornecedores com menos de 1% de participacao
	for k := 1 to len(aSldFim)
		if aSldFim[k,5] < 0.01
			cCNPJmenor := aSldFim[k,1]
			do while LDI->(dbSeek(xFilial("LDI")+cPeriodo+aLista[i]+'1'+cCNPJmenor)) .and. !eof()
				//Executo o laco enquanto encontrar movimento de entrada no mes corrente para
				//o produto processado e o CNPJ com participacao menor que 1%
				LDI->(RecLock("LDI",.F.))
				LDI->LDI_CNPJ	:= cCNPJmaior
				LDI->LDI_TPDEST := cTpDest
				LDI->(MsUnlock())
				LDI->(dbSkip())//-> 02/09/04
				Loop
			enddo
			
			//Atualizar a qtde do fornec de maior proporc. com o conteudo do de menor proporc.
			nPos := aScan(aSldFim, {|x| x[1]=cCNPJmaior})
			aSldFim[nPos,2] += aSldFim[k,2]
			aSldFim[nPos,3] += aSldFim[k,3]
			aSldFim[nPos,4] := aSldFim[nPos,2]+aSldFim[nPos,3]
			aSldFim[nPos,5] := Round(aSldFim[nPos,4] / nTotDisp,4)
			aSldFim[nPos,7] += aSldFim[k,7]
			aSldFim[nPos,8] += aSldFim[k,8]
			
			//Zerando o CNPJ com participacao menor que 1%
			aSldFim[k,1] := space(14)
			aSldFim[k,2] := 0
			aSldFim[k,3] := 0
			aSldFim[k,4] := 0
			aSldFim[k,5] := 0
			aSldFim[k,6] := 0
			aSldFim[k,7] := 0
			aSldFim[k,8] := 0			
			
		endif
	next
	//Identificando o saldo final do produto e gravando na tabela de saldos
  
	for k := 1 to len(aSldFim)
		
		if !empty(aSldFim[k,1]) //.and. (aSldFim[k,6]*nMedia) > 0
		
			aProduto     := GetAdvFVal("SB1",{"B1_X_CT"},xFilial("SB1")+aLista[i],1)
			aSldFim[k,6] := nEstFim * aSldFim[k,5]
			
			LDZ->(RecLock("LDZ",.T.))
			LDZ->LDZ_FILIAL	:= xFilial("LDZ")
			LDZ->LDZ_ANOMES	:= cPeriodo
			LDZ->LDZ_COD	:= aLista[i]
			LDZ->LDZ_CNPJ	:= aSldFim[k,1]
			LDZ->LDZ_QTDEFI	:= aSldFim[k,6]
			LDZ->LDZ_BSTFIM	:= aSldFim[k,6]*nMedia
            LDZ->LDZ_CODSEF := aProduto[1]
			LDZ->(MsUnlock())
		
		endif

	next
	
	//Identificando a media ponderada e gravo na tabela de saldos
	if nMedia > 0
		aProduto     := GetAdvFVal("SB1",{"B1_X_CT"},xFilial("SB1")+aLista[i],1)
		LDZ->(RecLock("LDZ",.T.))
		LDZ->LDZ_FILIAL	:= xFilial("LDZ")
		LDZ->LDZ_ANOMES	:= cPeriodo
		LDZ->LDZ_COD	:= aLista[i]
		LDZ->LDZ_CNPJ	:= "MEDIA BASE-ST"
		LDZ->LDZ_MEDIA	:= nMedia
	    LDZ->LDZ_CODSEF := aProduto[1]
		LDZ->(MsUnlock())
	endif
	
next

RestArea(aArea)
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ Decimal       ³ Por: Adalberto Moreno Batista    ³ Data ³ 10.07.2003 ³±±
±±ÃÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o decimal do campo de acordo com o dicionario de dados   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function Decimal(cCampo)

Local aArea  := SX3->(GetArea())
Local nDecimal := 0
SX3->(dbSetOrder(2))
if SX3->(dbSeek(cCampo))
 nDecimal := SX3->X3_DECIMAL
endif
SX3->(RestArea(aArea))

Return(nDecimal)

/*/                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ STOD     ³ Por: Adalberto Moreno Batista ³ Data ³02.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Transforma o conteudo de campos data em banco de dados     ³±±
±±³          ³ formato aaaammdd caracter em data dd/mm/aa                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ t_STOD(cpo_data_txt, numero_digitos_ano)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico CILA do Brasil                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function STOD(_cData,_nDigAno)
Local _dData
if _nDigAno=NIL .or. _nDigAno<>2 .or. _nDigAno<>4
	_nDigAno := 4
endif
_dData :=Ctod(Right(_cData,2)+"/"+Substr(_cData,5,2)+"/"+Left(_cData,_nDigAno)) 

Return(_dData)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ NomeMes       ³ Por: Adalberto Moreno Batista    ³ Data ³ 05.05.2003 ³±±
±±ÃÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o nome do mes                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function NomeMes(nMes)
Local cMes := {"janeiro","fevereiro","marco","abril","maio","junho","julho","agosto","setembro","outubro","novembro","dezembro"}
Return(Upper(cMes[nMes]))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ cAliquota ³ Irina Sanches Pires               ³ 19/04/04   ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Descricao ³ Efetua a Busca da Aliquota Interna/Interestadual           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ t_cAliquota(_cUF,_cData,_cProduto,_cTpop,_cTipo,_cClastb)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function cAliquota(_cUF,_cData,_cProduto,_cTpop,_cTipo,_cClastb)
Local _AliqST := 0   

//Busca da Aliquota ST de Destino/Origem
dbSelectArea("LBX")
dbSetOrder(2)
If dbSeek(xFilial("LBX")+_cTpop)
	Do While !eof() .and. LBX_FILIAL = xFilial("LBX") .and. LBX_TPOP == _cTpop
	If  _cData >= LBX->LBX_DATADE .and. _cData <= LBX->LBX_DATAAT .and.;
	    _cProduto $ LBX->LBX_PROD .and. _cUF $ LBX->LBX_UF .and. _cClastb $ LBX->LBX_CTCLI
			_AliqST   := LBX->LBX_ICMSST
			exit
		Endif
		dbSelectArea("LBX")
		dbSkip()
	EnDdo
Endif

Return(_AliqST)

/*/                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ cMargem  ³ Por: Irina Sanches Pires      ³ Data ³16.04.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Busca o valor do PMPF ou da MVA                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ t_cMargem(_cUF,_cProduto,_cData,_cTpop)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function cMargem(_cUF,_cProduto,_cData,_cTpop,_cCodPro)
Private _Margem := nPrcRef := 0 

lNewTab := .T.

SX3->(dbSetOrder(2))
If !SX3->(dbSeek("LLA_PROD"))
	If (GetVersao(.F.)=="11" .Or. GetRpoRelease()<"12.1.016")
		lNewTab := .F.
	Else
		Final("Ambiente desatualizado. Entre em contato com o suporte.")
	Endif
Endif

If lNewTab
	//Buscando a margem de valor agregado e pmpf
	dbSelectArea("LLB")
	dbSetOrder(1)
	dbSeek(xFilial("LLB")+_cUF+_cProduto+_cTpop)
	While !Eof() .And. LLB->LLB_FILIAL = xFilial("LLB") .And. LLB->LLB_PROD == _cProduto .And.;
		_cUF == LLB->LLB_UF .And. LLB->LLB_TPOP == _cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		If _cData >= LLB->LLB_DATADE .And. _cData <= LLB->LLB_DATAAT
			If LLB->LLB_PMPF > 0
				_Margem := LLB->LLB_PMPF
			Else
				//busca preço de refinaria
				dbSelectArea("LLA")
				dbSetOrder(1)
				If Findfunction("T_cFA009PBASE")
					If LLA->(FieldPos("LLA_COD"))>0
						nPrcRef := T_CFA009PBASE(xFilial("LLA"),_cUf,_cProduto,_cCodPro,_cData,"LLA")
					Endif
				Else
					If dbSeek(xFilial("LLA")+_cUF+_cProduto)
						While !Eof() .And. LLA->LLA_FILIAL = xFilial("LLA") .And. LLA->LLA_PROD == _cProduto .And.;
							_cUF == LLA->LLA_UF
							//verificando os registros validos (data) e qual o tipo de operacao valido.
							If _cData >= LLA->LLA_DATADE .And. _cData <= LLA->LLA_DATAAT
								nPrcRef := LLA->LLA_PRBASE //preco base
							Endif
							dbSelectArea("LLA")
							dbSkip()
						EndDo
					Endif
				Endif
				dbSelectArea("LLB")
				If _cUF == SM0->M0_ESTENT // MVA Interna
					_Margem := (nPrcRef * (1+(LLB->LLB_MVAI/100)) * _nPerc)
				Else // MVA Interestadual
					_Margem := (nPrcRef * (1+(LLB->LLB_MVAE/100)) * _nPerc)
				Endif
			Endif
			Exit
		Endif
		dbSelectArea("LLB")
		dbSkip()
	EndDo
Else
	//Buscando a margem de valor agregado e pmpf
	dbSelectArea("LEZ")
	dbSetOrder(1)
	dbSeek(xFilial("LEZ")+_cUF+_cProduto+_cTpop)
	While !Eof() .And. LEZ->LEZ_FILIAL = xFilial("LEZ") .And. LEZ->LEZ_PROD == _cProduto .And.;
		_cUF == LEZ->LEZ_UF .And. LEZ->LEZ_TPOP == _cTpop
		//verificando os registros validos (data) e qual o tipo de operacao valido.
		If _cData >= LEZ->LEZ_DATADE .And. _cData <= LEZ->LEZ_DATAAT
			If LEZ->LEZ_PMPF > 0
				_Margem := LEZ->LEZ_PMPF
			Else
				//busca preço de refinaria
				dbSelectArea("LEY")
				dbSetOrder(1)
				If Findfunction("T_cFA009PBASE")
					If LEY->(FieldPos("LEY_COD"))>0
						nPrcRef := T_CFA009PBASE(xFilial("LEY"),_cUf,_cProduto,_cCodPro,_cData,"LEY")
					Endif
				Else
					If dbSeek(xFilial("LEY")+_cUF+_cProduto)
						While !Eof() .And. LEY->LEY_FILIAL = xFilial("LEY") .And. LEY->LEY_PROD == _cProduto .And.;
							_cUF == LEY->LEY_UF
							//verificando os registros validos (data) e qual o tipo de operacao valido.
							If _cData >= LEY->LEY_DATADE .And. _cData <= LEY->LEY_DATAAT
								nPrcRef := LEY->LEY_PRBASE //preco base
							Endif
							dbSelectArea("LEY")
							dbSkip()
						EndDo
					Endif
				Endif
				dbSelectArea("LEZ")
				If _cUF == SM0->M0_ESTENT // MVA Interna
					_Margem := (nPrcRef * (1+(LEZ->LEZ_MVAI/100)) * _nPerc)
				Else // MVA Interestadual
					_Margem := (nPrcRef * (1+(LEZ->LEZ_MVAE/100)) * _nPerc)
				Endif
			Endif
			Exit
		Endif
		dbSelectArea("LEZ")
		dbSkip()
	EndDo
Endif
Return(_Margem)

/*            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ TPFrete  ³ Por: Irina Sanches Pires      ³ Data ³19.05.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Busca o Tipo de Frete para Nota de Entrada/1=cif e 2=fob   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ t_TPFrete(_cNfori,_cSerori,_cFornece,_cLoja)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function TPFrete(_cNfori,_cSerori,_cFornece,_cLoja)
Local _cFrete := 0 

dbSelectArea("SF8")
dbSetOrder(2)
if dbSeek(xFilial("SF8")+_cNfori+_cSerori+_cFornece+_cLoja)
   _cFrete := "2"
else
   _cFrete := "1"
endif

Return(_cFrete)  

/*             
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GpToQry  ³ Por: Jorge José de Souza      ³ Data ³13.03.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Manupilação do parametro MV_TMGANHO e MV_TMPERDA 		  ³±±
±±³			 ³ para alimentar a Query - SD3 - ProcConv54		 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DCLFIS  										              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Function GpToQry()

Local cMVGanho	:= Alltrim(SuperGetMv("MV_TMGANHO",,"")) // Cód. Tipo de Movimento - Ganho separad por /
Local cMVPerda	:= Alltrim(SuperGetMv("MV_TMPERDA",,"")) // Cód. Tipo de Movimento - Perda separad por /
Local cTMGanPer := ""
Local cRetGP	:= ""
Local lGanho 	:= (SubStr(cMVGanho,Len(cMVGanho),1)=="/") // Verifica o ultimo caracter do parametro se é / 
Local lPerda 	:= (SubStr(cMVPerda,Len(cMVPerda),1)=="/") // Verifica o ultimo caracter do parametro se é / 
Local nX		:=	0

// Elimina a ultima barra para concatenação e tratamento da query
If lGanho 
	cMVGanho :=	SubStr(cMVGanho,1,Len(Alltrim(cMVGanho))-1)
Endif

If lPerda
	cMVGanho :=	SubStr(cMVPerda,1,Len(Alltrim(cMVPerda))-1)
Endif

//Tratamento para Query, concatenação e troca de / por ,              
cTMGanPer := cMVGanho+"/"+cMVPerda
cTMGanPer := SubStr( StrTran( cTMGanPer , "/" , "," ) , 1 )

If Len( cTMGanPer ) > 0 
	
	//Inserindo aspas e virgulas para a query
	cRetGP := "'"	
	
	For nX := 1 To Len( cTMGanPer )
		If SubStr( cTMGanPer , nX , 1 ) $ ";,-_|./" 				 
  	   		cRetGP += "','"
		Else                                                               
  	   		cRetGP += SubStr( cTMGanPer , nX , 1 )        
		Endif
  	Next	
	
	cRetGP += "'"	
Endif

Return cRetGP    


/*          
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GpToQry09  ³ Por: Jorge José de Souza    ³ Data ³14.03.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Manupilação do parametro MV_SCANC09 para desconsiderar     ³±±
±±³			 ³ determinada CFOP											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DCLFIS  										              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GpToQry09()

Local cScanc09	  := Alltrim(SuperGetMv("MV_SCANC09",,""))  
Local cRetS09	:= ""
Local cMVQrys09 := ""

Local lMvs09 	:= (SubStr(cScanc09,Len(cScanc09),1)=="\") // Verifica o ultimo caracter do parametro se é / 
Local nX		:=	0

// Elimina a ultima barra para concatenação e tratamento da query
If lMvs09 
	cScanc09 :=	SubStr(cScanc09,1,Len(Alltrim(cScanc09))-1)
Endif

//Tratamento para Query, concatenação e troca de / por ,              
cMVQrys09 := SubStr( StrTran( cScanc09 , "\" , "," ) , 1 )

If Len( cMVQrys09 ) > 0 
	
	//Inserindo aspas e virgulas para a query
	cRetS09 := "'"	
	
	For nX := 1 To Len( cMVQrys09 )
		If SubStr( cMVQrys09 , nX , 1 ) $ "\;,-_|./" 				 
  	   		cRetS09 += "','"
		Else                                                               
  	   		cRetS09 += SubStr( cMVQrys09 , nX , 1 )        
		Endif
  	Next	
	
	cRetS09 += "'"	
Endif

Return cRetS09    


/*              
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ListaIN  ³ Por: Jorge José de Souza    	³ Data ³17.03.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Identificação das 5 primeiras posições do campo Chave	   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DCLFIS  										              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ListaIN(cChave)   

Local aProdPX 	:= {}
Default cChave 	:= ""

IF LX5->(dbSeek(xFilial("LX5")+"IN"))
	Do While LX5->(!eof() .and. LX5_TABELA="IN")  
		If Substr( LX5->LX5_CHAVE,1,5 )==cChave
			AADD(aProdPX,LX5->LX5_DESCRI) 		
		Endif
		LX5->(dbSkip())
	enddo
endif

Return aProdPX
  
/*              
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ValidCpo  ³ Por: Jorge José de Souza    	³ Data ³17.03.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o campo Chave se existe na lista					   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DCLFIS  										              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ValidCpo(cX5,cChv,nInd)

Local lRet := .F.

If LX5->(dbSeek(xFilial(cX5)+cChv))
	Alert("Esta chave já existe na lista!")
Else
	lRet := .T.
Endif

return lRet              

/*              
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ValidSX1mv³ Por: Jorge José de Souza    	³ Data ³17.03.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida a existencia da chave na tabela LX5				   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DCLFIS  										              ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ cPar = mv_par atual no valid					              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValidSX1mv(cPar) 

Local lRet := .T.
Default cPar := ""

If !(LX5->(dbSeek(xFilial("LX5")+"IN"+cPar)))
	If !Empty(cPar) .And. !(Alltrim(Substr( LX5->LX5_CHAVE,1,5 ))==cPar)
		Alert("Esta chave não existe na tabela LX5 - Atualização de Anexos")        
		lRet := .F.
	Endif
Endif

return lRet
