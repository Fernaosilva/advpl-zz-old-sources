#INCLUDE "TOTCM03.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "colors.ch"
STATIC _lTela
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบPrograma   บ TOTCM03    บ Autor บ Microsiga         บ Data บ AGO/2005 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบDescricao  บ Interface para digitacao da dioptria do cliente:         บฑฑ
ฑฑบ           บ _nOpt=1 : durante a venda para gravar a receita medica   บฑฑ
ฑฑบ           บ _nOpt=2 : durante a consulta e estoque por dioptria      บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        บ Template de Opticas                                      บฑฑ
ฑฑฬฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤนฑฑ
ฑฑบ                        ALTERACOES REALIZADAS						 บฑฑ
ฑฑฬฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤนฑฑ
ฑฑบProgramadorณ Data   ณ BOPS ณ  Motivo da Alteracao                     บฑฑ
ฑฑฬฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤนฑฑ
ฑฑณThiago H.  ณ06/04/06ณ96164 ณProblema corrigido na confirmacao do      ณฑฑ
ฑฑณ           ณ        ณ      ณcadastro de dioptria na tela de vendas    ณฑฑ
ฑฑณ           ณ        ณ      ณ(Venda Balcao / Venda Assistida)          ณฑฑ
ฑฑณ           ณ        ณ      ณO problema ocorria quando a venda         ณฑฑ
ฑฑณ           ณ        ณ      ณeh acionada atraves de outras rotinas     ณฑฑ
ฑฑณ           ณ        ณ      ณcomo por exemplo, quando eh chamada       ณฑฑ
ฑฑณ           ณ        ณ      ณpela rotina de Troca                      ณฑฑ
ฑฑศอออออออออออสออออออออสออออออสออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function TOTCM03( _nOpt )

Private _cReceita 	:= GetSXENum( "LF4", "LF4_RECEIT" )
Private _cProduto	:= Space(15)
Private _cCRM 		:= Criavar( "LF6_NUMCRM", .T. )
Private _cMedico 	:= space(35)
Private _cPaciente	:= SA1->A1_NOME
                                                
Private _nODLes 	:= Criavar( "LF4_LODESF", .T. )
Private _nODLci 	:= Criavar( "LF4_LODCIL", .T. )
Private _nODLei 	:= Criavar( "LF4_LODEIX", .T. )
Private _nODLdn 	:= Criavar( "LF4_LODDNP", .T. )
Private _nODLal 	:= Criavar( "LF4_LODALT", .T. )
Private _cODLpe 	:= Criavar( "LF4_LODPEL", .T. )
                                                
Private _nOELes 	:= Criavar( "LF4_LOEESF", .T. )
Private _nOELci 	:= Criavar( "LF4_LOECIL", .T. )
Private _nOELei 	:= Criavar( "LF4_LOEEIX", .T. )
Private _nOELdn 	:= Criavar( "LF4_LOEDNP", .T. )
Private _nOELal 	:= Criavar( "LF4_LOEALT", .T. )
Private _cOELpe 	:= Criavar( "LF4_LOEPEL", .T. )

Private _nODPes 	:= Criavar( "LF4_PODESF", .T. ) 
Private _nODPci 	:= Criavar( "LF4_PODCIL", .T. ) 
Private _nODPei 	:= Criavar( "LF4_PODEIX", .T. )
Private _nODPdn 	:= Criavar( "LF4_PODDNP", .T. )
Private _nODPal 	:= Criavar( "LF4_PODALT", .T. )
Private _cODPpe 	:= Criavar( "LF4_LOEPEL", .T. )

Private _nOEPes 	:= Criavar( "LF4_POEESF", .T. )
Private _nOEPci 	:= Criavar( "LF4_POECIL", .T. )
Private _nOEPei 	:= Criavar( "LF4_POEEIX", .T. )
Private _nOEPdn 	:= Criavar( "LF4_POEDNP", .T. )
Private _nOEPal 	:= Criavar( "LF4_POEALT", .T. )
Private _cOEPpe 	:= Criavar( "LF4_POEPEL", .T. )

Private _nAdicao 	:= Criavar( "LF4_ADICAO", .T. )
Private _cSrvCor 	:= 'N'
Private _lExec   	:= .F.
Private _mOBS       := ''
Private oProdut
Private _aArea

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("OTC")                    

If _lTela <> NIL .AND. _lTela
	RollBackSX8()
	Return
Endif
@ 001,001 To 470,430 Dialog dReceita Title OemToAnsi(STR0001) //"Optometria"
@ 010,010 Say OemToAnsi(STR0047) //"Dados da optometria" 
@ 010,167 Say DTOC(DATE()) + OemToAnsi(" - ") + Substr(TIME(),1,5)
@ 012,010 Say "___________________________________________________________________"
  
If _nOpt==1
	@ 020,010 Say OemToAnsi(STR0002) //"Nome do Cliente:"
	@ 030,010 Say SA1->A1_COD + OemToAnsi(" - ") + SA1->A1_NREDUZ
	@ 020,100 Say OemToAnsi(STR0004) //"Nome do Medico:"
	@ 030,100 Get _cCRM picture "@!"  F3 "LF6" valid !Empty(_cCRM) .and. T_VerMed()
	@ 030,133 Get Alltrim(_cMedico) size 75,15 valid alltrim(_cMedico)==alltrim(LF6->LF6_NOMEME)
	@ 040,010 Say OemToAnsi(STR0005) //"Paciente: "   
	@ 040,033 Get _cPaciente size 175,15 valid naovazio()
ElseIf _nOpt==2
	@ 020,010 Say OemToAnsi(STR0006) //"Produto"
	@ 020,030 Get _cProduto Picture PesqPict("SB1","B1_COD") F3 "SB1" Valid T_VerProd()
	ofont1:=TFont():New("MONO AS REGULAR",08,15,,.T.,,,,,.F.) //negrito(T)
	@ 020,080 Say " " Size 180,15 COLOR CLR_GREEN Object oProdut
	oProdut:ofont:=ofont1
Endif
@ 055,010 Say OemToAnsi(STR0007) //"Optometria - Longe"                           
@ 057,010 Say "___________________________________________________________________"

@ 065,030 Say OemToAnsi(STR0008) //"Esferico"
@ 065,060 Say OemToAnsi(STR0009) //"Cilindro"
@ 065,090 Say OemToAnsi(STR0010) //"Eixo"
@ 065,120 Say OemToAnsi(STR0011) //"DNP"
@ 065,150 Say OemToAnsi(STR0012) //"Altura"
@ 065,180 Say OemToAnsi(STR0013) //"Pelicula" /// ANTIGO CO

@ 072,016 Say OemToAnsi(STR0015) //"OD"
@ 072,030 Get _nODLes Picture PesqPict("LF4","LF4_LODESF") Valid PesqVld("LF4_LODESF") // "@R 999.99"
@ 072,060 Get _nODLci picture PesqPict("LF4","LF4_LODCIL") Valid PesqVld("LF4_LODCIL") //"@R 99.99"
@ 072,090 Get _nODLei picture PesqPict("LF4","LF4_LODEIX") Valid PesqVld("LF4_LODEIX") //"@R 999999"
@ 072,120 Get _nODLdn picture PesqPict("LF4","LF4_LODDNP") Valid PesqVld("LF4_LODDNP") //"@R 999.9"
@ 072,150 Get _nODLal picture PesqPict("LF4","LF4_LODALT") Valid PesqVld("LF4_LODALT") //"@R 999999"
@ 072,180 Get _cODLpe picture PesqPict("LF4","LF4_LODPEL") Valid PesqVld("LF4_LODPEL") //"@R 999999"//"@R 999999"

@ 082,016 Say OemToAnsi("OE")
@ 082,030 Get _nOELes picture PesqPict("LF4","LF4_LOEESF") Valid PesqVld("LF4_LOEESF") //"@R 999.99"
@ 082,060 Get _nOELci picture PesqPict("LF4","LF4_LOECIL") Valid PesqVld("LF4_LOECIL") //"@R 99.99"
@ 082,090 Get _nOELei picture PesqPict("LF4","LF4_LOEEIX") Valid PesqVld("LF4_LOEEIX") //"@R 999999"
@ 082,120 Get _nOELdn picture PesqPict("LF4","LF4_LOEDNP") Valid PesqVld("LF4_LOEDNP") //"@R 999.9"
@ 082,150 Get _nOELal picture PesqPict("LF4","LF4_LOEALT") Valid PesqVld("LF4_LOEALT") //"@R 999999"
@ 082,180 Get _cOELpe picture PesqPict("LF4","LF4_LOEPEL") Valid PesqVld("LF4_LOEPEL") //"@R 999999"

@ 094,010 Say OemToAnsi(STR0016) //"Optometria - Perto"
@ 096,010 Say "___________________________________________________________________"

@ 104,030 Say OemToAnsi(STR0008) //"Esferico"
@ 104,060 Say OemToAnsi(STR0009) //"Cilindrico"
@ 104,090 Say OemToAnsi(STR0010) //"Eixo"
@ 104,120 Say OemToAnsi(STR0011) //"DNP"
@ 104,150 Say OemToAnsi(STR0012) //"Altura"
@ 104,180 Say OemToAnsi(STR0013) //"Pelicula"

@ 111,016 Say OemToAnsi(STR0015) //"OD"
@ 111,030 Get _nODPes picture PesqPict("LF4","LF4_PODESF") Valid PesqVld("LF4_PODESF") //"@R 999.99"
@ 111,060 Get _nODPci picture PesqPict("LF4","LF4_PODCIL") Valid PesqVld("LF4_PODCIL") //"@R 99.99"
@ 111,090 Get _nODPei picture PesqPict("LF4","LF4_PODEIX") Valid PesqVld("LF4_PODEIX") //"@R 999999"
@ 111,120 Get _nODPdn picture PesqPict("LF4","LF4_PODDNP") Valid PesqVld("LF4_PODDNP") //"@R 999.9"
@ 111,150 Get _nODPal picture PesqPict("LF4","LF4_PODALT") Valid PesqVld("LF4_PODALT") //"@R 999999"
@ 111,180 Get _cODPpe picture PesqPict("LF4","LF4_PODPEL") Valid PesqVld("LF4_PODPEL") //"@R 999999"

@ 121,016 Say OemToAnsi(STR0017) //"OE"
@ 121,030 Get _nOEPes picture PesqPict("LF4","LF4_POEESF") Valid PesqVld("LF4_POEESF")//"@R 999.99"
@ 121,060 Get _nOEPci picture PesqPict("LF4","LF4_POECIL") Valid PesqVld("LF4_POECIL")//"@R 99.99"
@ 121,090 Get _nOEPei picture PesqPict("LF4","LF4_POEEIX") Valid PesqVld("LF4_POEEIX")//"@R 999999"
@ 121,120 Get _nOEPdn picture PesqPict("LF4","LF4_POEDNP") Valid PesqVld("LF4_POEDNP")//"@R 999.9"
@ 121,150 Get _nOEPal picture PesqPict("LF4","LF4_POEALT") Valid PesqVld("LF4_POEALT")//"@R 999999"
@ 121,180 Get _cOEPpe picture PesqPict("LF4","LF4_POEPEL") Valid PesqVld("LF4_POEPEL") //"@R 999999"

@ 134,010 Say OemToAnsi(STR0048) //"Optometria - Base"
@ 136,010 Say "___________________________________________________________________"

@ 145,010 Say OemToAnsi(STR0018) //"Adicao"
@ 145,030 Get _nAdicao picture PesqPict("LF4","LF4_ADICAO") Valid PesqVld("LF4_ADICAO") //"@R 999999"
@ 145,070 Say OemToAnsi(STR0019) //"Srv Cor"
@ 145,090 Get _cSrvCor valid pertence('S/N',_cSrvCor) size 5,15

@ 160,010 Say OemToAnsi(STR0049) //"Observacoes da optometria"
@ 170,010 GET _mObs MEMO size 195,40

@ 220,140 BMPBUTTON TYPE 01 ACTION (_lExec := .T.,Close(dReceita))
@ 220,180 BMPBUTTON TYPE 02 ACTION Close(dReceita)

_lTela := .T.
ACTIVATE DIALOG dReceita CENTERED

If _lExec
	If _nOpt==1
		RecLock('LF4',.T.)
		LF4->LF4_CLIENT	:= SA1->A1_COD
		LF4->LF4_LOJA   := SA1->A1_LOJA
		LF4->LF4_NOMECL := Substr(SA1->A1_NOME,1,30)
		LF4->LF4_DTCAD  := DATE()
		LF4->LF4_HRCAD  := TIME()
		LF4->LF4_RECEIT	:= _cReceita
		If FunName() $ "LOJA010|LOJA020"
			LF4->LF4_NUMORC := M->L1_NUM                
		Else
			LF4->LF4_NUMORC := M->LQ_NUM
		Endif
		LF4->LF4_CRMMED := _cCRM
		LF4->LF4_NOMEME	:= _cMedico
		LF4->LF4_NOMEPA	:= _cPaciente
		LF4->LF4_LODESF	:= _nODLes
		LF4->LF4_LODCIL	:= _nODLci
		LF4->LF4_LODEIX	:= _nODLei
		LF4->LF4_LODDNP := _nODLdn
		LF4->LF4_LODALT	:= _nODLal
		LF4->LF4_LODPEL := _cODLpe
		
		LF4->LF4_LOEESF	:= _nOELes
		LF4->LF4_LOECIL	:= _nOELci
		LF4->LF4_LOEEIX	:= _nOELei
		LF4->LF4_LOEDNP := _nOELdn
		LF4->LF4_LOEALT	:= _nOELal
		LF4->LF4_LOEPEL := _cOELpe
		
		LF4->LF4_PODESF	:= _nODPes
		LF4->LF4_PODCIL	:= _nODPci
		LF4->LF4_PODEIX	:= _nODPei
		LF4->LF4_PODDNP := _nODPdn
		LF4->LF4_PODALT	:= _nODPal
		LF4->LF4_PODPEL := _cODPpe
		
		LF4->LF4_POEESF	:= _nOEPes
		LF4->LF4_POECIL	:= _nOEPci
		LF4->LF4_POEEIX	:= _nOEPei
		LF4->LF4_POEDNP := _nOEPdn
		LF4->LF4_POEALT	:= _nOEPal
		LF4->LF4_POEPEL := _cOEPpe
		
		LF4->LF4_ADICAO	:= _nAdicao
		LF4->LF4_SERVCO	:= _cSrvCor 
		LF4->LF4_FILIAL := xFilial("LF4") 

		//GRAVA CAMPO MEMO                 
		MSMM(,TamSX3("LF4_OBS")[1],,_mObs,1,,,"LF4" ,"LF4_CODOBS")  
					
		MsUnlock()
		DbCommitAll()
		MsgBox(STR0020 + _cReceita + STR0021) //'Receita '###' gravada com sucesso!'
		ConfirmSX8()
		
		If ExistBlock("LJRECDG")
			ExecBlock("LJRECDG",.F.,.F.)
		Endif
		
	ElseIf _nOpt==2
		_aArea:=GetArea('SB1')
		cCodGen := SB1->B1_COD
		cNomGen := ALLTRIM(SB1->B1_DESC)
		cTipo   := SB1->B1_TIPO
		T_ConsEstoq( 'D', _nODLes, _nOELes, _nODLci, _nOELci )
		T_ConsEstoq( 'E', _nODLes, _nOELes, _nODLci, _nOELci )
		RestArea(_aArea)
	Endif
Else
	RollBackSX8()
	_cReceita := ""
Endif
_lTela := .F.
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ Verprod    บ Autor บ Microsiga         บ Data บ AGO/2005 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Seleciona-se o produto para verificar estoque            บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function VerProd()
Local _lValid := .F.

dbSelectArea('SB1')
DbSetOrder(1)
If MsSeek(xFilial('SB1')+_cProduto)
	If allTrim(SB1->B1_TIPO)=='LG'
		oProdut:cCaption:=Alltrim(SB1->B1_DESC)
		_lValid := .T.
	Else
		MSgStop(STR0022) //'Selecione uma lente generica!'
	Endif
Else
	MsgStop(STR0023) //'Produto nao encontrado!'
Endif
Return _lValid

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ VerMed     บ Autor บ Pricila Premici   บ Data บ OUT/2004 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Seleciona-se o medico                                    บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function VerMed()
Local lRet := .T.

LF6->(DbSetOrder(1))
If LF6->(MsSeek(xFilial('LF6')+_cCRM))
	_cMedico := LF6->LF6_NOMEME
Else
	MSgStop(STR0024) //'CRM nใo cadastrado !'
	_cMedico := Space(35)
	lRet := .F.
Endif


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ ConsEstoq  บ Autor บ Microsiga         บ Data บ AGO/2005 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Consulta estoque fora da venda                           บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function ConsEstoq(_cOlho,_nODLes,_nOELes,_nODLci,_nOELci)
Local lTransposicao := .F.
Local lRet 			:= .T.		// Retorno da funcao
// Verifica se o codigo digitado foi de uma lente generica. Se nao retorna a tela da venda balcao
If cTipo <> 'LG'
	lRet := .F.
Endif

If lRet
	// Procura Receita com confirmacao do grau para a lente procurada e armazena
	// a DIOPTRIA em variaveis
	nGrRecEsf := Iif(_cOlho=='D',_nODLes,_nOELes)
	nGrRecCil := Iif(_cOlho=='D',_nODLci,_nOELci)
	
	// Verifica qual o deposito que fornece para a loja que esta executando a venda,
	// analisando os parametros mv_dlloj01 e mv_dlloj02 ('dep padrao').
	cDepPad := T_GetDepPad(SM0->M0_CODFIL)
	If Empty(cDepPad)
		lRet := .F.
	Endif  
Endif

If lRet
	// Verifica lentes prontas que atendam receita (grau) no SB1
	aLentesL := {}
	aLentesA := {}
	
	While .T.
		SB1->(DbOrderNickname("SB1OTC3")) // Cod Generico + Tipo + Codigo
		If SB1->(MsSeek(xFilial('SB1')+cCodGen+'LP'))
			While !SB1->(EOF()) .AND. SB1->B1_CDGENER+SB1->B1_TIPO == cCodGen+'LP'
				// Testa se Grau da lente cadastrado no B1 eh igual ao da Receita
				// Procura Quantidades disponiveis em SB2
				If STR(SB1->B1_GRAUESF,6,2) == STR(nGrRecEsf,6,2) .and. ;
					STR(SB1->B1_GRAUCIL,6,2) == STR(nGrRecCil,6,2)
					If _nAdicao > 0 .AND. STR(SB1->B1_ADICAO ,6,2) <> STR(_nAdicao,6,2)
						SB1->(DbSkip())
					ElseIf !Empty(SB1->B1_OLHO) .AND. Alltrim(SB1->B1_OLHO) <> _cOlho
						SB1->(DbSkip())
					Else
						SB2->(DbSetOrder(1)) // Filial + Codigo + Local
						If SB2->(MsSeek(cDepPad+SB1->B1_COD))
							While !SB2->(EOF()) .AND. SB1->B1_COD == SB2->B2_COD
								//'C๓digo           Descri็ใo                                Refer๊ncia           Local          Atual         Reservado        Disponํvel'
								//'999999999999999 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAA AAAAAAAAAAAAAAAAAAAA 99    99999999999999    99999999999999    99999999999999
								AADD(aLentesL,SB1->B1_COD + Space(15 - Len(SB1->B1_COD)) + ' ' + SB1->B1_DESC + Space(30 -Len(SB1->B1_DESC)) + ' ' + SB1->B1_REFER + Space(20-Len(SB1->B1_REFER)) + ' ' + SB2->B2_LOCAL + Space(2-Len(SB2->B2_LOCAL)) + '   ' + STR(SB2->B2_QATU,14,2) + '   ' + STR(SB2->B2_RESERVA,14,2) + '   ' + if(SB2->(EOF()),'000.000.000,00',STR(SB2->B2_QATU-SB2->B2_RESERVA,14,2)))
								AADD(aLentesA,{SB1->B1_COD,SB1->B1_DESC,SB1->B1_REFER,SB2->B2_LOCAL,SB2->B2_QATU,SB2->B2_RESERVA,if(SB2->(EOF()),0.00,SB2->B2_QATU-SB2->B2_RESERVA)})
								SB2->(DbSkip())
							End
						Else
							AADD(aLentesL,SB1->B1_COD + Space(15 - Len(SB1->B1_COD))+ ' ' + SB1->B1_DESC + Space(30 -Len(SB1->B1_DESC)) + ' ' + SB1->B1_REFER + Space(20-Len(SB1->B1_REFER)) + ' ' + SB1->B1_LOCPAD + Space(2-Len(SB1->B1_LOCPAD)) + '   ' + '000.000.000,00' + '   ' + '000.000.000,00' + '   ' + '000.000.000,00')
							AADD(aLentesA,{SB1->B1_COD,SB1->B1_DESC,SB1->B1_REFER,SB1->B1_LOCPAD,0.00,0.00,0.00})
						Endif
						
					Endif
				Endif
				SB1->(DbSkip())
			End
		Endif
		
		If Len(aLentesL)>0
			SelLenBlo('L',.F.,_cOlho)
			Exit
		Else
			If lTransposicao == .T.
				//essa condicao serve para nao mostrar a mensagem duas vezes, ja que
				//pode ser calculada a transposicao e passar por aqui novamente
				MsgBox(STR0025+Alltrim(cCodGen)+STR0026+If(_cOlho=='D',STR0027,STR0028)+STR0029,STR0030) //'Nao ha lentes prontas associadas ao codigo '###' para o olho '###'DIREITO'###'ESQUERDO'###'. Blocos serao analisados !'###'Lentes Prontas nao cadastradas'
			Endif
			
			// Se Lente nao foi selecionada, procura blocos que atendam receita em LF3
			If !SB1->(MsSeek(xFilial('SB1')+cCodGen+'BL'))
				If lTransposicao == .T.
					MsgBox(STR0031+Alltrim(cCodGen)+STR0026+If(_cOlho=='D',STR0027,STR0028)+STR0032,STR0033) //'Nao ha blocos de Lentes associados ao codigo '###' para o olho '###'DIREITO'###'ESQUERDO'###'. Nao e possivel continuar !'###'Blocos nao cadastrados'
					exit
				Else
					nGrRecEsf := nGrRecEsf + nGrRecCil
					nGrRecCil := nGrRecCil * (-1)
					lTransposicao := .T.
				Endif
			Else
				aBlocosL := {}
				aBlocosA := {}
				While !SB1->(EOF()) .AND. SB1->B1_CDGENER+SB1->B1_TIPO == cCodGen+'BL'
					// Busca bloco no LF3 e verifica se grau eh atendido pela especificacao do Bloco
					// Procura Quantidades disponiveis em SB2
					If !Empty(SB1->B1_OLHO) .AND. SB1->B1_OLHO <> _cOlho
						SB1->(DbSkip())
					ElseIf LF3->(MsSeek(xFilial('LF3')+SB1->B1_COD))
						While LF3->LF3_PRODUT == SB1->B1_COD
							//Esse While foi criado para que seja procurado em todos os blocos
							//cadastrados uma dioptria que se encaixe na condicao abaixo
							If nGrRecEsf >= LF3->LF3_ESFMIN .AND. nGrRecEsf <= LF3->LF3_ESFMAX .AND. ;
								nGrRecCil >= LF3->LF3_CILMIN .AND. nGrRecCil <= LF3->LF3_CILMAX .AND. ;
								_nAdicao >= LF3->LF3_ADIMIN .AND. _nAdicao <= LF3->LF3_ADIMAX
								SB2->(DbSetOrder(1)) // Filial + Codigo + Local
								If SB2->(MsSeek(cDepPad+SB1->B1_COD))
									While !SB2->(EOF()) .AND. LF3->LF3_PRODUT == SB2->B2_COD
									AADD(aBlocosL,SB1->B1_COD + Space(15 - Len(SB1->B1_COD)) + ' ' + SB1->B1_DESC + Space(30 -Len(SB1->B1_DESC)) + ' ' + SB1->B1_REFER + Space(20-Len(SB1->B1_REFER)) + ' ' + SB2->B2_LOCAL + Space(2-Len(SB2->B2_LOCAL)) + '   ' + STR(SB2->B2_QATU,14,2) + '   ' + STR(SB2->B2_RESERVA,14,2) + '   ' + if(SB2->(EOF()),'000.000.000,00',STR(SB2->B2_QATU-SB2->B2_RESERVA,14,2)))
									AADD(aBlocosA,{SB1->B1_COD,SB1->B1_DESC,SB1->B1_REFER,SB2->B2_LOCAL,SB2->B2_QATU,SB2->B2_RESERVA,if(SB2->(EOF()),0.00,SB2->B2_QATU-SB2->B2_RESERVA)})
										SB2->(DbSkip())
									End
								Else
								AADD(aBlocosL,SB1->B1_COD + Space(15 - Len(SB1->B1_COD))+ ' ' + SB1->B1_DESC + Space(30 -Len(SB1->B1_DESC)) + ' ' + SB1->B1_REFER + Space(20-Len(SB1->B1_REFER)) + ' ' + SB1->B1_LOCPAD + Space(2-Len(SB1->B1_LOCPAD)) + '   ' + '000.000.000,00' + '   ' + '000.000.000,00' + '   ' + '000.000.000,00')
								AADD(aBlocosA,{SB1->B1_COD,SB1->B1_DESC,SB1->B1_REFER,SB1->B1_LOCPAD,0.00,00.00,0.00})
								Endif
							Endif
							LF3->(DbSkip())
						End
						SB1->(DbSkip())
					Else
						SB1->(DbSkip())
					Endif
				End
				
				If Len(aBlocosL) == 0
					// Tratamento de Transposicao
					If lTransposicao == .F.
						//caso essa variavel seja .F. significa que a transposicao ainda nao
						//foi feita. A transposicao caracteriza-se pela troca de dioptria
						//seguindo as regras abaixo:
						nGrRecEsf := nGrRecEsf + nGrRecCil
						nGrRecCil := nGrRecCil * (-1)
						lTransposicao := .T.
					else
						MsgBox(STR0034+If(_cOlho=='D',STR0027,STR0028)+'.',STR0035) //'Nao ha Blocos que atendam o Grau solicitado para o olho '###'DIREITO'###'ESQUERDO'###'Blocos nao atendem Dioptria'
						Exit
					Endif
				Else
					SelLenBlo('B',.F.,_cOlho)
					Exit
				Endif
			Endif
		Endif
	End
Endif


Return lRet

*-----
Static Function SelLenBlo(cTpSel,lBaixaSem,_cOlho)
// Browse e selecao de lentes prontas e blocos
*-----
oSelIte  := NIL
nSelIte  := 0
aSelIte  := If(cTpSel=='L', ACLONE(aLentesL) , ACLONE(aBlocosL) )
cTitSel  := If(cTpSel=='L',STR0036,STR0037)+If(_cOlho=='D',STR0027,STR0028) //'Lentes Prontas para o olho '###'Blocos (Bases) para o olho '###'DIREITO'###'ESQUERDO'
@ 200,001 TO 610,700 DIALOG oJanSelPro TITLE STR0038 + cTitSel //"Selecao de "
IW_Say(05,010,STR0039+ALLTRIM(cCodGen)+' - '+cNomGen) //'Produto Digitado : '
IW_Say(20,010,STR0040+Iif(_cOlho=='D',STR0041,STR0042)) //'Consulta Estoque : '###'OLHO DIREITO'###'OLHO ESQUERDO'
IW_Say(05,240,STR0043+ALLTRIM(STR(nGrRecEsf,6,2))+STR0044+ALLTRIM(STR(nGrRecCil,6,2))) //'Dioptria: ESF '###' ; CIL '
IW_Say(20,240,STR0045+ALLTRIM(STR(_nAdicao,6,2))) //'Adicao: '
IW_Say(35,012,STR0046) //'Codigo                 Descricao                                             Referencia                      Local     Atual  Reserv.   Disp.  '
@ 045,010 ListBox nSelIte Items aSelIte Size 320,120 Object oSelIte
@ 180,290 BMPBUTTON TYPE 02 ACTION Close(oJanSelPro)
Activate Dialog oJanSelPro Centered

Return .T.

//--

Static Function PesqVld(cCpo)

Local lRet   := .T.
Local cValid := ""

SX3->( DbSetOrder(2) )
If SX3->( MsSeek(cCpo) )
	&("M->"+SX3->X3_CAMPO) := &(ReadVar())
	cValid := RTrim(SX3->X3_VALID)+Iif(!Empty(SX3->X3_VALID) .And. !Empty(SX3->X3_VLDUSER)," .And. "+RTrim(SX3->X3_VLDUSER),Iif(!Empty(SX3->X3_VLDUSER),RTrim(SX3->X3_VLDUSER),""))
	lRet   := &(cValid)
Endif

Return(lRet)
