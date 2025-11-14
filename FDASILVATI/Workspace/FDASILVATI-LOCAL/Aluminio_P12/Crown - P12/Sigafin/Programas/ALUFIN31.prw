#INCLUDE "Protheus.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIN31 ³ AUTOR ³ Fabrício Santos(MRC)  ³ DATA ³ 28/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Geração  Arquivo CSV com movimentacao Aplic./Emprestimos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio - Chamado pelo Menu                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro					         	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIN31
Local _cPerg := "ALUFIN31"
Local aSays :={}
Local aButtons:={}
Local nOpca := 0
Local cAlias := "SEI"
Local bProcess		:= {|oSelf,cAlias| ALUFI31P(oSelf) }
Local cFunction := "ALUFIN31"
Local cTitle := "Geração CSV Aplicação/Emprestimos"
Local cDescription := ;
"Esta rotina gera um arquivo CSV " + " " +;
"contendo a movimentação dos " + CHR(10) +;
"contratos de aplicação/emprestimos"

PutSx1(_cPerg,	"01","Do Contrato ?"		,"","","mv_ch1","C",06,0,1,"G","","","","S","mv_par01","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,	"02","Ate o Contrato ?"		,"","","mv_ch2","C",06,0,1,"G","","","","S","mv_par02","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,	"03","Da Emissao ?"			,"","","mv_ch3","D",08,0,1,"G","","","","S","mv_par03","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,	"04","Ate a Emissao ?"		,"","","mv_ch4","D",08,0,1,"G","","","","S","mv_par04","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,	"05","Da Dt. Movim. ?"		,"","","mv_ch5","D",08,0,1,"G","","","","S","mv_par05","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,	"06","Ate a Dt. Movim. ?"	,"","","mv_ch6","D",08,0,1,"G","","","","S","mv_par06","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,	"07","Do Banco ?"			,"","","mv_ch7","C",03,0,1,"G","","","","S","mv_par07","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,	"08","Ate o Banco ?"		,"","","mv_ch8","C",03,0,1,"G","","","","S","mv_par08","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,	"09","Somente Ativos ?"		,"","","mv_ch9","N",01,0,1,"C","","","","S","mv_par09","Sim","","","","Não","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,	"10","Tipo ?"				,"","","mv_cha","N",01,0,1,"C","","","","S","mv_par10","Aplicacao","","","","Emprestimo","","","","","","","","","","","",{},{},{})


SetKey( VK_F12, { |a,b| AcessaPerg(_cPerg,.T.) } )
pergunte(_cPerg,.F.)
tNewProcess():New(cFunction,cTitle,bProcess,cDescription,_cPerg,,,,,,.T.)

Return

Static Function ALUFI31P(oSelf)
Local _aCpos := {}
Local _nRegs := 0
Local _cQry := " SELECT "
Local _cArq := ""
Local _cEOL := Chr(13)+Chr(10)
Local _cDir := cGetFile('','Selecione o Diretório',0,,.F.,GETF_LOCALHARD+GETF_RETDIRECTORY+GETF_NETWORKDRIVE)
Private bContador

If Len(AllTrim(_cDir)) <= 0 .OR. !ExistDir(_cDir)
	MsgStop("Informe um diretório válido!")
	Return
EndIf


aAdd(_aCpos,{"EH_NUMERO"	,"CONTRATO"})
aAdd(_aCpos,{"EH_REVISAO"	,"REVISAO"})
aAdd(_aCpos,{"EH_DATA"		,"DATA EMISSAO"})
aAdd(_aCpos,{"EH_APLEMP"	,"APL/EMP"})
aAdd(_aCpos,{"EH_TIPO"		,"TIPO"})
aAdd(_aCpos,{"EH_A_HIST"	,"HISTORICO"})
aAdd(_aCpos,{"EH_MOEDA"		,"MOEDA"})
aAdd(_aCpos,{"EH_VALOR"		,"VALOR"})
aAdd(_aCpos,{"EH_A_TXMOE"	,"TX. MOEDA"})
aAdd(_aCpos,{"EH_VLCRUZ"	,"VALOR REAL"})
aAdd(_aCpos,{"EH_TAXA"		,"TAXA"})
aAdd(_aCpos,{"EH_A_COMIS"	,"COMISSAO"})
aAdd(_aCpos,{"EH_SALDO"		,"SALDO"})
aAdd(_aCpos,{"EI_DATA"		,"DATA MOVIMENTO"})
aAdd(_aCpos,{"EI_VALOR"		,"VALOR MOVIMENTO"})
aAdd(_aCpos,{"EI_TXMOEDA"	,"TX. MOEDA MOVIMENTO"})
aAdd(_aCpos,{"EI_VLMOED2"	,"VALOR MOVIMENTO 2"})
aAdd(_aCpos,{"EI_MOTBX"		,"TIPO MOVIMENTO"})
aAdd(_aCpos,{"EI_TIPODOC"	,"TIPO DOCUMENTO"})
aAdd(_aCpos,{"EI_HISTOR"	,"HISTORICO"})

For _I := 1 To Len(_aCpos)
	_cArq += _aCpos[_I,2]+";"
	_cQry += _aCpos[_I,1]
	If _I < Len(_aCpos)
		_cQry += ","
	EndIf
Next _I
_cArq += _cEOL
_cQry += " FROM "+RetSqlName("SEI")+" EI"
_cQry += " INNER JOIN "+RetSqlName("SEH")+" EH ON EH.D_E_L_E_T_ = ' ' AND EH_FILIAL = EI_FILIAL AND EH_NUMERO = EI_NUMERO AND EH_REVISAO = EI_REVISAO"
_cQry += " WHERE EI.D_E_L_E_T_ = ' '"
_cQry += " AND EI_FILIAL = '"+xFilial("SEI")+"'"
_cQry += " AND EI_STATUS <> 'C'"
_cQry += " AND EH_NUMERO BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
_cQry += " AND EH_DATA BETWEEN '"+DToS(MV_PAR03)+"' AND '"+DToS(MV_PAR04)+"'"
_cQry += " AND EI_DATA BETWEEN '"+DToS(MV_PAR05)+"' AND '"+DtoS(MV_PAR06)+"'"
_cQry += " AND EH_BANCO BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"
If MV_PAR09 == 1
	_cQry += " AND EH_SALDO > 0"
EndIf
_cQry += " AND EH_APLEMP = '"+IIf(MV_PAR10==1,"APL","EMP")+"'"
TcQuery _cQry New Alias "QRY"

dbSelectArea("QRY")
QRY->(dbGoTop())
dbEval( {|| _nRegs++ })
oSelf:SetRegua1( _nRegs )
bContador := {|| If(oSelf:lEnd, .F., ( oSelf:IncRegua1(""), .T. )) }
QRY->(dbGoTop())

oSelf:SaveLog("MENSAGEM: Iniciando processo de Geração CSV")
While !QRY->(EOF())
	For _I := 1 To Len(_aCpos)
		SX3->(dbSetOrder(2))
		SX3->(dbSeek(_aCpos[_I,1]))
		If SX3->X3_TIPO == "D"
			_cArq += DToC(SToD(QRY->(&(SX3->X3_CAMPO))))
		ElseIf SX3->X3_TIPO == "N"
			_cArq += StrTran(Str(QRY->(&(SX3->X3_CAMPO)),SX3->X3_TAMANHO,SX3->X3_DECIMAL),".",",")
		Else
			_cArq += AllTrim(QRY->(&(SX3->X3_CAMPO)))
		EndIf
		_cArq += ";"
	Next _I
	_cArq += _cEOL
	Eval( bContador)
	QRY->(dbSkip())
EndDo
_cNmArq := _cDir+DtoS(dDataBase)+"-"+StrTran(Time(),":","")+".CSV"
MemoWrite ( _cNmArq, _cArq )
MsgInfo("Arquivo "+_cNmArq+" criado com sucesso!")
oSelf:SaveLog("MENSAGEM: Finalizando processo de Geração CSV")
QRY->(dbCloseArea()())
Return






