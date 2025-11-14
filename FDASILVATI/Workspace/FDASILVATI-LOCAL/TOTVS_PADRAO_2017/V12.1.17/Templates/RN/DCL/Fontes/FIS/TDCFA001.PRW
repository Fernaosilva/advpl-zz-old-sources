/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TDCFA001  ³ Por:Antonio Cordeiro de Moura ³ Data ³ABRIL/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina para cadastramento das regras da                    ³±±
±±³          ³ Classificacao Fiscal Automatica                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Template Combustivel / Fiscal                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"

Template Function TDCFA001()
Private cCadastro := "Regras para  Class. Fiscal Automatica"
Private aRotina

CHKTEMPLATE("DCLFIS")

aRotina := MenuDef()

dbSelectArea("LBV")
mBrowse(,,,,"LBV")

Return(.t.)

Static Function MenuDef()
Private aRotina :=	{	{ "Pesquisar" ,"AxPesqui",0,1},;
					 	{ "Visualizar","U_DCFA001(1)",0,2},;
						{ "Incluir",   "U_DCFA001(3)",0,3},;
						{ "Alterar",   "U_DCFA001(4)",0,4},;
						{ "Excluir",   "U_DCFA001(5)",0,5}}

Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ DCFA001      ³ Por: Antonio Cordeiro de Moura      ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DCFA001(_nOpc)
Local _i := 0		// variavel contadora para for next
Local _j := 0
Local _nUsoInc:= 0	// variavel auxiliar contador de campos na inclusao
Local _nPosCODIGO	// Variaveis identificadoras de posicao de campos no 'aCols'
Local _nOrdem := LBV->(IndexOrd())
Local _nI:=0
Private nOpcx := _nOpc	// Opcao de acesso para o modelo2 (valores
// Valores 3 ou 4 permitem alterar getdados e incluir linhas
// 6 somente permite alterar getdados e nao incluir linhas
// Qualquer outro valor somente visualiza
Private nUsado:= 0
Private aC	  :={}   // Array com descricao dos campos do Cabecalho do Modelo 2
// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.

Private aR		:={}    // Array com descricao dos campos do Rodape do Modelo 2
// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.
Private nLinGetD:=0	   // Variavel do Rodape do Modelo 2
Private aCGD	:= {71,1,135,317}		//Array com coordenadas da GetDados no modelo2
Private cTitulo := "Regras para Class. Fiscal Automatica" // Titulo da janela

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Cabecalho do Modelo 2                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cLinhaOk	:="U_DCFA001LinOK()"   //Validacao a cada linha da getdados
Private cTudoOk		:="U_DCFA001TudoOK()"  //Validacao ao confirmar
Private FISLBV_ESTADO, FISLBV_TIPOOP, FISLBV_CLASPR

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aHeader                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSELECTAREA("LBV")
SX3->(dbSetOrder(1))
aHeader:={}
SX3->(dbSeek("LBV"))
do while SX3->(!eof() .and. X3_ARQUIVO = "LBV")
	if x3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL .and. !AllTrim(SX3->X3_CAMPO)$"LBV_ESTADO/LBV_CLASPR/LBV_TIPOOP"
		//AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
		//x3_tamanho, x3_decimal,"ExecBlock('Md2valid',.f.,.f.)",;
		//x3_usado, x3_tipo, x3_arquivo, x3_context } )
		SX3->(aAdd(aHeader,{	Trim(X3_TITULO), X3_CAMPO, X3_PICTURE,;
		X3_TAMANHO, X3_DECIMAL,X3_VLDUSER,;
		X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } ))
	else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Array com descricao dos campos do Cabecalho do Modelo 2      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if AllTrim(SX3->X3_CAMPO)="LBV_ESTADO"
			FISLBV_ESTADO := space(SX3->X3_TAMANHO)
			aAdd(aC,{"FISLBV_ESTADO",{15,5},SX3->X3_TITULO,SX3->X3_PICTURE,"T_VALF3LX5('16',M->FISLBV_ESTADO)",SX3->X3_F3,iif(nOpcx=3,.T.,.F.)}) 
		elseif AllTrim(SX3->X3_CAMPO)="LBV_TIPOOP"
			FISLBV_TIPOOP := space(SX3->X3_TAMANHO)
			aAdd(aC,{"FISLBV_TIPOOP",{15,100},SX3->X3_TITULO,SX3->X3_PICTURE,"T_VALF3LX5('19',M->FISLBV_TIPOOP)",SX3->X3_F3,iif(nOpcx=3,.T.,.F.)})
		elseif AllTrim(SX3->X3_CAMPO)="LBV_CLASPR"
			FISLBV_CLASPR := space(SX3->X3_TAMANHO)
			aAdd(aC,{"FISLBV_CLASPR",{32,5},SX3->X3_TITULO,SX3->X3_PICTURE,,SX3->X3_F3,iif(nOpcX=3 .or. nOpcX=4,.T.,.F.)})
		endif
		
	endif
	SX3->(dbSkip())
enddo

nUsado := Len(aHeader)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Verificando Quando for INCLUSAO
if nOpcx = 3
	
	aCols:=Array(1,nUsado+1)
	SX3->(dbSeek("LBV"))
	do while SX3->(!eof() .and. X3_ARQUIVO = "LBV")
		if x3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL .and. !AllTrim(SX3->X3_CAMPO)$"LBV_ESTADO/LBV_TIPOOP/LBV_CLASPR"
			_nUsoInc++
			if SX3->X3_TIPO = "C"
				aCols[1][_nUsoInc] := space(SX3->X3_TAMANHO)
			elseif x3_tipo == "N"
				aCols[1][_nUsoInc] := 0
			elseif x3_tipo == "D"
				aCols[1][_nUsoInc] := ctod("")
			elseif x3_tipo == "M"
				aCols[1][_nUsoInc] := ""
			else
				aCols[1][_nUsoInc] := .F.
			endif
		endif
		SX3->(dbSkip())
	enddo
	aCols[1][nUsado+1] := .F.
	
else
	
	//para qualquer opcao diferente da INCLUSAO
	aCols := {}
	dbSelectArea("LBV")
	FISLBV_ESTADO := LBV->LBV_ESTADO
	FISLBV_TIPOOP := LBV->LBV_TIPOOP
	FISLBV_CLASPR := LBV->LBV_CLASPR
	dbSetOrder(1)
	dbSeek(xFilial("LBV")+FISLBV_ESTADO+FISLBV_TIPOOP+FISLBV_CLASPR)
	Do while !eof() .and. LBV_FILIAL==xFilial("LBV") .and.;
		LBV_ESTADO = FISLBV_ESTADO .and.;
		LBV_TIPOOP = FISLBV_TIPOOP .and.;
		LBV_CLASPR = FISLBV_CLASPR
		
		aAdd(aCols,Array(nUsado+1))
		For _ni:=1 to nUsado
			aCols[Len(aCols),_ni]:=FieldGet(FieldPos(aHeader[_ni,2]))
		Next
		aCols[Len(aCols),nUsado+1]:=.F.
		dbSkip()
		
	Enddo
	
endif

// No Windows existe a funcao de apoio CallMOd2Obj() que retorna o
// objeto Getdados Corrente Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk)

if Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk)

	_nPosCODIGO     := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBV_CODIGO" })
//	_nPosDESCR      := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBV_DESCR" })
//	_nPosMENS       := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBV_MENS" })
//	_nPosTES        := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBV_TES" })
//	_nPosCLASCLI    := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBV_CLASCL" })

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusao de regras de Class. Fiscal Automatica³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if nOpcX = 3

		for _i := 1 to Len(aCols)

			if !aCols[_i,Len(aHeader)+1]	// Considerar somente vetores nao excluidos
                DbSelectArea("LBV")
				dbSetOrder(2)
				do while .T.
					aCols[_i,_nPosCODIGO] := GetSXENum("LBV","LBV_CODIGO")
					ConfirmSX8()
					if !dbSeek(xFilial("LBV")+aCols[_i,_nPosCODIGO])
						Exit
					endif
				enddo
				RecLock("LBV",.T.)
				//Campos do cabecalho
				LBV->LBV_FILIAL          := xFilial("LBV")
				LBV->LBV_ESTADO          := FISLBV_ESTADO
				LBV->LBV_TIPOOP          := FISLBV_TIPOOP
				LBV->LBV_CLASPR          := FISLBV_CLASPR
				//Campos da aCols
				For _j := 1 To Len(aHeader)
					LBV->&(aHeader[_J,2]):=aCols[_i,_j]
				Next _j
//				LBV->LBV_CLASCL          := aCols[_i,_nPosCLASCLI]
//				LBV->LBV_TES             := aCols[_i,_nPosTES]
//				LBV->LBV_DESCR           := aCols[_i,_nPosDESCR]
//				LBV->LBV_MENS            := aCols[_i,_nPosMENS]
//				LBV->LBV_CODIGO          := aCols[_i,_nPosCODIGO]
				MsUnlock()
			endif

		next

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alteracao de regras de Class. Fiscal Automatica³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif nOpcX = 4	// Alteracao
		
		for _i := 1 to Len(aCols)
			
			if !aCols[_i,Len(aHeader)+1]	// Considerar somente vetores nao excluidos
				
				//Para linhas novas na alteracao
				if empty(aCols[_i,_nPosCODIGO])    
				 DbSelectArea("LBV")
			  	 dbSetOrder(2)
					do while .T.
						aCols[_i,_nPosCODIGO] := GetSXENum("LBV","LBV_CODIGO")
						ConfirmSX8()
						if !dbSeek(xFilial("LBV")+aCols[_i,_nPosCODIGO])
							Exit
						endif
					enddo
					RecLock("LBV",.T.)
					//Campos do cabecalho
					LBV->LBV_FILIAL          := xFilial("LBV")
					LBV->LBV_ESTADO          := FISLBV_ESTADO
					LBV->LBV_TIPOOP          := FISLBV_TIPOOP
					//Campos da aCols
//					LBV->LBV_CODIGO          := aCols[_i,_nPosCODIGO]
					For _j := 1 To Len(aHeader)
						LBV->&(aHeader[_J,2]):=aCols[_i,_j]
					Next _j

					//Para linhas ja existentes - Alteracao
				else
					DbSelectArea("LBV")
					dbSetOrder(2)
					dbSeek(xFilial("LBV")+aCols[_i,_nPosCODIGO])
					RecLock("LBV",.F.)
				endif
				//Campos da aCols
				For _j := 1 To Len(aHeader)
					LBV->&(aHeader[_J,2]):=aCols[_i,_j]
				Next _j
//				LBV->LBV_CLASPR := FISLBV_CLASPR
//				LBV->LBV_CLASCL := aCols[_i,_nPosCLASCLI]
//				LBV->LBV_TES    := aCols[_i,_nPosTES]
//				LBV->LBV_DESCR  := aCols[_i,_nPosDESCR]
//				LBV->LBV_MENS   := aCols[_i,_nPosMENS]
				MsUnlock()

				//Prevendo uma exclusao de linhas na alteracao
			elseif aCols[_i,Len(aHeader)+1] .and. !empty(aCols[_i,_nPosCODIGO])	// Quando aCols excluido e possuir codigo
				// buscar na base de dados para efetuar
				// sua exclusao. No Caso de a posicao
				// do codigo no acols estiver em branco
				// significa que o registro nao chegou a
				// ser incluido
				DbSelectArea("LBV")
				dbSetOrder(2)
				if dbSeek(xFilial("LBV")+aCols[_i,_nPosCODIGO])
					RecLock("LBV",.F.)
					dbDelete()
					MsUnLock()
				endif
			endif

		next
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclusao de regras de Class. Fiscal Automatica³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	elseif nOpcX = 5	// Exclusao
		
		dbSetOrder(1)
		dbSeek(xFilial("LBV")+FISLBV_ESTADO+FISLBV_TIPOOP+FISLBV_CLASPR)
		Do while !eof() .and. LBV_FILIAL==xFilial("LBV") .and.;
			LBV_ESTADO = FISLBV_ESTADO .and.;
			LBV_TIPOOP = FISLBV_TIPOOP .and.;
			LBV_CLASPR = FISLBV_CLASPR
			RecLock("LBV",.F.)
			dbDelete()
			MsUnlock()
			dbSkip()
		Enddo
		
	endif
	
endif

dbSetOrder(_nOrdem)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ DCFA001LinOk ³ Por: Antonio Cordeiro de Moura      ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DCFA001LinOk()
Local _lRet 	:= .T.
Local _nPosTES  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBV_TES" })
Local _nPosCli  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="LBV_CLASCL" })
Local _Mens		:= ""
Local I			:= 0

//+ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ+
//| Verificando se existe a tabela no LX5, senão, fazer a cópia do SX5 para LX5 |                                            
//+ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ+
	T_VERSX5LX5("18","I8")

if Empty(aCols[n,_nPosTES]) .and. !aCols[n,Len(aHeader)+1]
	Help("",1,"OBRIGAT")
	_lRet := .F.
endif

_Mens+=CHR(13)

// Valida Grupo de Produtos
_CtCli:=aCols[n,_nPosCli]
FOR I:=1 TO LEN(_CtCli)
	IF SUBSTR(_CtCli,I,1)=="/"  .AND. ! EMPTY(SUBSTR(_CtCli,I-2,2))
		IF ! LX5->(DBSEEK(XFILIAL()+"18"+SUBSTR(_CtCli,I-2,2)))
			_Mens+=" Grupo Cliente :"+SUBSTR(_CtCli,I-2,2)+" Nao Localizado na Tabela 18"+CHR(13)
			_lRet:=.F.
		Else
			lExiste:=.T.
		ENDIF
	ENDIF
NEXT
IF ! _lRet
	MsgBox (_Mens,"Dados Invalidos","Alert")
ENDIF
Return(_lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ DCFA001TudoOk ³ Por: Antonio Cordeiro de Moura     ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DCFA001TudoOk()
Local _lRet 	:= .T.
Local _Mens 	:= ""
Local I			:= 0

//+ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ+
//| Verificando se existe a tabela no LX5, senão, fazer a cópia do SX5 para LX5 |                                            
//+ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ+
	T_VERSX5LX5("16","I9")
	T_VERSX5LX5("17","I7")
	T_VERSX5LX5("19","I0")

if Empty(FISLBV_ESTADO) .or. Empty(FISLBV_TIPOOP)
	Help("",1,"OBRIGAT")
	_lRet := .F.
endif                 

// Valida Grupo de Produtos
FOR I:=1 TO LEN(FISLBV_CLASPR)
	IF SUBSTR(FISLBV_CLASPR,I,1)=="/"   .AND. ! EMPTY(SUBSTR(FISLBV_CLASPR,I-3,3))
		IF ! LX5->(DBSEEK(XFILIAL()+"17"+SUBSTR(FISLBV_CLASPR,I-3,3)))
			_Mens+=" Grupo Produto :"+SUBSTR(FISLBV_CLASPR,I-3,3)+" Nao Localizado na Tabela 17"+CHR(13)
			_lRet:=.F.
		Else
			lExiste:=.T.
		ENDIF
	ENDIF
NEXT

_Mens+=CHR(13)           
IF ! LX5->(DBSEEK(XFILIAL()+"16"+FISLBV_ESTADO))
	_Mens+=" Destino Invalido "+CHR(13)
	_lRet:=.F.
ENDIF

_Mens+=CHR(13)       
IF ! LX5->(DBSEEK(XFILIAL()+"19"+FISLBV_TIPOOP))
	_Mens+=" Tip.Operacao Invalido  "+CHR(13)
	_lRet:=.F.
ENDIF


IF ! _lRet
	MsgBox (_Mens,"Dados Invalidos","Alert")
Endif

Return(_lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TDCFA001  º Autor ³Luciana Pires Munhozº Data ³  02/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para validar a consulta do LXB                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Template DCL - Combustivel / Fiscal             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function VALF3LX5(_cTabela, _cCampo)
Local lRet := .F.

	If Len(AllTrim(_cCampo)) == 0
		lRet := .T.
	Else
		If EXISTCPO("LX5",_cTabela+_cCampo)
			lRet := .T.
		EndIf
	EndIf

Return lRet    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TDCFA001  º Autor ³Luciana Pires Munhozº Data ³  02/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para verificar se existe a tabela no LX5, senão,    º±±
±±º          ³ fazer a cópia do SX5 para LX5                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Template DCL - Combustivel / Fiscal             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function VERSX5LX5(_cTabLX5, _cTabSX5)

	If ! LX5->(DbSeek(xFilial() + _cTabLX5))
		If SX5->(DbSeek(xFilial() + _cTabSX5))
			Do While xFilial("LX5") + _cTabSX5 == SX5->X5_FILIAL + SX5->X5_TABELA
			dbSelectArea("LX5")
			dbSetOrder(1)
				RecLock("LX5",.T.)
				LX5->LX5_FILIAL := SX5->X5_FILIAL
				LX5->LX5_TABELA := _cTabLX5
				LX5->LX5_CHAVE  := SX5->X5_CHAVE
				LX5->LX5_DESCRI := SX5->X5_DESCRI
				LX5->LX5_DESCSP := SX5->X5_DESCSPA
				LX5->LX5_DESCEN := SX5->X5_DESCENG
				MsUnLock()			
				SX5->(DbSkip())                                              	
			EndDo
		Endif
	Endif

Return
