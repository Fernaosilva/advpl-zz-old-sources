#INCLUDE "CALOP02A.ch"
#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#IFNDEF WINDOWS
	#DEFINE PSAY SAY
#ENDIF



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CALOP02A  ºAutor  ³Fernando Roquete    º Data ³  26/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Baixa de Ordem de Producao.                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template de Grade para Ind. de Calcados e Confeccoes       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CALOP02A()

CHKTEMPLATE("CAL")

cPerg :="CALOP2"
ValidPerg()

If  PARAMIXB=="P"
	Pergunte(cPerg,.T.)
Endif

If PARAMIXB=="S"
	aMP:={}
	Pergunte(cPerg,.F.)
	
	cNomArq  := ""
	aCampos  := {}
	aCampos2 := {}
	aErro    := {}
	aTam     := {}
	cChave   := "PEDIDO+CLIENTE+LJ+LINHA"
	cMsg     := OemToAnsi(STR0001) //"Baixa de Plano de Producao"
	I        := 1
	aOP      :={}
	
	_cStringb   :=cString
	_cCadastrob :=cCadastro
	_Alterab    :=Altera
	_Incluib    :=Inclui
	_Rotinab    := aRotina
	_cNomArqb   := ""
	_aErrob     := {}
	_aTamb      := {}
	_cMsgb      := OemToAnsi(STR0001) //"Baixa de Plano de Producao"
	_lExistb    :=.F.
	cCadastro   := STR0002 //"Plano de Producao"
	
	
	AADD(aCampos, { "OK"     ,"C",02,0})
	AADD(aCampos, { "PEDIDO" ,"C",06,0})
	AADD(aCampos, { "RAZAO"  ,"C",40,0})
	AADD(aCampos, { "LINHA"  ,"C",02,0})
	AADD(aCampos, { "PARES"  ,"N",10,0})
	AADD(aCampos, { "ENTREG" ,"D",08,0})
	AADD(aCampos, { "CLIENTE","C",06,0})
	AADD(aCampos, { "LJ"     ,"C",02,0})
	AADD(aCampos, { "PLANO"  ,"C",06,0})
	
	AADD(aCampos2,{"OK"     ,,"Ok"})
	AADD(aCampos2,{"PEDIDO" ,,STR0003}) //"No. Pedido"
	AADD(aCampos2,{"RAZAO"  ,,STR0004}) //"Razao Social"
	AADD(aCampos2,{"LINHA"  ,,STR0005}) //"Linha"
	AADD(aCampos2,{"PARES"  ,,STR0006}) //"Qtd Pares"
	AADD(aCampos2,{"ENTREG" ,,STR0007}) //"Data Faturamento"
	AADD(aCampos2,{"CLIENTE",,STR0008}) //"Cod. Cliente"
	AADD(aCampos2,{"LJ"     ,,STR0009}) //"Lj Cli"
	AADD(aCampos2,{"PLANO"  ,,STR0010}) //"Plano"
	
	cNomArq := CriaTrab(aCampos,.T.)
	dbUseArea(.T.,,cNomArq,"OP",.F.,.F.)
	IndRegua("OP",cNomArq,cChave,,,STR0011) //"Selecionando Registros ... "
	dbSetorder(1)
	
	dbSelectArea("SC2")
	dbOrderNickname("SC2_PLANO")
	dbSeek(xFilial("SC2")+StrZero(Val(Mv_Par01),6),.F.)
	While ! Eof() .And. SC2->C2_Filial==xFilial("SC2")    .And.;
		(SC2->C2_Plano >=StrZero(Val(Mv_Par01),6) .And. SC2->C2_Plano <=StrZero(Val(Mv_Par02),6))
		
		
		If  Empty(SC2->C2_DatRf)
			dbSelectArea("SC6")
			dbSetorder(1)
			dbSeek(xFilial("SC6")+SC2->C2_Pedido+SC2->C2_ItemPv,.F.)
			If Found()
				dbSelectArea("SB1")
				dbSetorder(1)
				dbSeek(xFilial("SB1")+SC2->C2_Produto,.F.)
				If Found()
					AADD(aOP,{SC6->C6_Num,SB1->B1_LinRef,SC2->C2_Quant-(SC2->C2_Quje+SC2->C2_Perda) ,SC6->C6_Entreg,SC6->C6_Cli,SC6->C6_Loja,SC2->C2_Plano})
				Endif
			Endif
		Endif
		dbSelectArea("SC2")
		dbSkip()
	End
	
	aSort( aOP,,, { |x, y| (x[1]+x[5]+x[6]+x[2] ) < (y[1]+y[5]+y[6]+y[2]) } )
	
	While I <= Len (aOP)
		_Pedido  :=aOP[I,1]
		_Cliente :=aOP[I,5]
		_Loja    :=aOP[I,6]
		_Linha   :=aOP[I,2]
		_Entreg  :=aOP[I,4]
		_Plano   :=aOP[I,7]
		_TotPar  := 0
		While I <= Len(aOP) .And.;
			_Pedido =aOP[I,1] .And.;
			_Cliente=aOP[I,5] .And.;
			_Loja   =aOP[I,6] .And.;
			_Linha  =aOP[I,2]
			_TotPar:=_TotPar+aOP[I,3]
			I++
		End
		
		dbSelectArea("SA1")
		dbSetorder(1)
		dbSeek(xFilial("SA1")+_Cliente+_Loja,.F.)
		If Found()
			dbSelectarea("OP")
			Reclock("OP",.T.)
			OP->Ok     :=""
			OP->Pedido :=_Pedido
			OP->Cliente:=_Cliente
			OP->Lj     :=_Loja
			OP->Razao  :=SA1->A1_Nome
			OP->Linha  :=_Linha
			OP->Pares  :=_TotPar
			OP->Entreg :=_Entreg
			OP->Plano  :=_Plano
			MsUnlock()
		Else
			MsgStop(STR0012+_Cliente+"/"+_Loja) //"Erro. Cliente nao cadastrado:"
		Endif
	End
	
	dbSelectArea("OP")
	dbgotop()
	
	_cmarca   := Getmark()
	aRotina   := {{STR0013      , 'ExecTemplate("CALOP02B",.f.,.f.,"C")', 0 , 3}} //"Baixa OP"
	
	cDelFunc  := ".T."
	cCadastro := STR0001 //"Baixa de Plano de Producao"
	
	Markbrow("OP","OK",,aCampos2,.f.,_cmarca,,,,)
	
	cString  :=_cStringb
	cCadastro:=_cCadastrob
	Altera   :=_Alterab
	Inclui   :=_Incluib
	aRotina  :=_Rotinab
	
	// Deleta Arquivo Temporario
	dbSelectArea("OP")
	cExt := OrdBagExt()
	dbCloseArea()
	Ferase(cNomArq+".DBF")
	Ferase(cNomArq+cExt)

	If Select("BAT") > 0
		BAT->(dbCloseArea())
	Endif	
	
Endif

dbSelectArea("SC2")

RETURN


TEMPLATE FUNCTION CALOP02B()


// Baixa Ordem Producao
_TmPad :=GetMV("MV_TMPAD")

dbSelectArea("SF5")
dbSetOrder(1)
dbSeek(xFilial("SF5")+_TmPad,.F.)
If Found() .And. SF5->F5_Filial==xFilial("SF5") .And.;
	SF5->F5_Tipo =="P"
	dbSelectArea("OP")
	dbgotop()
	While ! Eof()
		If Marked("OK")
			dbSelectArea("SC2")
			dbOrderNickname("SC2_PEDIDO")
			dbSeek(xFilial("SC2")+OP->Pedido,.F.)
			While ! Eof() .And. SC2->C2_Filial ==xFilial("SC2").And.;
				SC2->C2_Pedido ==OP->Pedido
				
				_posrec:=Recno()
				If  Empty(SC2->C2_DatRf)
					dbSelectArea("SB1")
					dbSetorder(1)
					dbSeek(xFilial("SB1")+SC2->C2_Produto,.F.)
					If Found() .And. SB1->B1_LinRef=OP->Linha
						_aVet2  := {}
						
						AADD(_aVet2,{"D3_FILIAL" ,xfilial("SD3")                      , Nil} )
						AADD(_aVet2,{"D3_TM" ,_TmPad                             , Nil} )
						AADD(_aVet2,{"D3_COD" ,SC2->C2_PRODUTO       , Nil} )
						AADD(_aVet2,{"D3_UM" ,SB1->B1_UM                      , Nil} )
						AADD(_aVet2,{"D3_CF" ,"PR0"                                , Nil} )
						AADD(_aVet2,{"D3_QUANT" ,SC2->C2_QUANT-(SC2->C2_QUJE+SC2->C2_PERDA), Nil} )
						AADD(_aVet2,{"D3_CONTA" ," " , Nil} )
						AADD(_aVet2,{"D3_OP" ,SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN, Nil} )
						AADD(_aVet2,{"D3_GRUPO" ,SB1->B1_GRUPO           , Nil} )
						AADD(_aVet2,{"D3_LOCAL" ,SB1->B1_LOCPAD, Nil} )
						AADD(_aVet2,{"D3_DOC" , SC2->C2_NUM                        , Nil} )
						AADD(_aVet2,{"D3_EMISSAO" ,ddatabase                    , Nil} )
						AADD(_aVet2,{"D3_PARCTOT" ,"T"                         , Nil} )
						AADD(_aVet2,{"D3_TIPO" ,  SB1->B1_TIPO                , Nil} )
						AADD(_aVet2,{"D3_USUARIO" ,substr(cUsuario,7,15)    , Nil} )
						AADD(_aVet2,{"D3_PERDA" , 0                       , Nil} )
						AADD(_aVet2,{"D3_CHAVE" ,"R0"                              , Nil} )
						AADD(_aVet2,{"D3_STSERV" ,"1"                              , Nil} )
						
						// Aponta a Produção (baixando os empenhos e dando entrada no Estoque do PA/PI)
						dbSelectArea("SC2")
						_posrec:=Recno()
						dbSetorder(1)
						lMsErroAuto := .F.
						
						MSExecAuto({|x,y| MATA250(x,y)},_aVet2,3)  //Inclusao
						
						If lMsErroAuto                                                               
							msgstop(STR0014+SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN) //"Erro. Op nao baixada:"
							MostraErro()
						Endif
	
					dbSelectArea("SC2")
					Endif
				Endif
				dbSelectArea("SC2")
				dbOrderNickname("SC2_PEDIDO")
				dbgoto(_posrec)
				dbSkip()
			End
			
			dbSelectarea("OP")
			Reclock("OP",.F.)
			dbdelete()
		Endif
		dbSelectarea("OP")
		dbskip()
	End
Else
	MsgSTop(STR0015) //"Tipo Movimentacao Nao Cadastrado ou Invalido"
Endif

Return

STATIC FUNCTION  ValidPerg()
Local j, I
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01",STR0016,STR0016,STR0016,"mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Plano De       ?"
AADD(aRegs,{cPerg,"02",STR0017,STR0017,STR0017,"mv_ch2","C",6,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Plano Ate      ?"
For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)
Return
