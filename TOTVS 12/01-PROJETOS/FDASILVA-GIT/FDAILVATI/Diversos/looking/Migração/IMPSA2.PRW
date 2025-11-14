#INCLUDE "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณIMPSA2    ณ Autor ณ Donizete/Campinas     ณ Data ณ03/06/2006ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Programa para importa็ใo do plano de contas.               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Executado a partir do menu.                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAnalista Resp.ณ  Data  ณ  Manutencao Efetuada                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ              ณ  /  /  ณ                                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function ImpSA2()

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

// Variaveis Locais da Funcao

DEFINE MSDIALOG _oDlg TITLE "Importa็ใo do Cadastro Fornecedores" FROM C(273),C(245) TO C(445),C(628) PIXEL

// Cria as Groups do Sistema
@ C(005),C(004) TO C(066),C(190) LABEL "" PIXEL OF _oDlg

// Cria Componentes Padroes do Sistema
@ C(011),C(009) Say "Este programa farแ a importa็ใo do cad.fornecedores. " + ;
"O arquivo de origem dos dados deve estar no formato DBF " + ;
"e ter o nome FORN.DBF, localizado na pasta SYSTEM." ;
Size C(167),C(048) COLOR CLR_BLUE PIXEL OF _oDlg
@ C(070),C(109) Button "Importar" Size C(037),C(012) PIXEL OF _oDlg Action(OkProc())
@ C(070),C(151) Button "Cancelar" Size C(037),C(012) PIXEL OF _oDlg Action(_oDlg:End())

ACTIVATE MSDIALOG _oDlg CENTERED

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณOKPROC    บAutor  ณMicrosiga           บ Data ณ  06/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para gerar o arquivo de log e chamar a rotina de    บฑฑ
ฑฑบ          ณ processamento.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function OkProc

// Variแveis Private.
Private _cArqImp		:= "FORN.DTC" + Space(50)
Private _cArqTxt		:= "C:\IMP"

// Checa se arquivo de LOG jแ existe.
If File(_cArqTxt)
	If Aviso("Atencao !","Arquivo de LOG jแ existe. Sobrepor ?",{"Sim","Nao"}) == 2
		Return
	EndIf
EndIf

// Cria arquivo de LOG.
_cArq := fCreate(_cArqTxt,0)

// Cria o arquivo a ser descarregado o texto dos lan็amentos.
Use &_cArqImp Alias SA2X Exclusive New
dbGoTop()

// Inicaliza r้gua de processamento.
Processa({|| RunProc() },"Processando...")

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUNPROC   บAutor  ณMicrosiga           บ Data ณ  06/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de importa็ใo do plano de contas.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function RunProc

// Variแveis locais.
Local _aIncCad  	:= {}
Local _nTamCta		:= 0
Local _cCtaSup		:= Space(20)
Local _cClasse		:= ""
Local _lLog			:= .F.
Local _cRegra 		:= ""
Local _cObr			:= ""

// Variแveis private.
Private lMsErroAuto := .F.
Private lMsHelpAuto := .T.

// Ativa area de trabalho e define regua.
dbSelectArea("SA2X")
dbGoTop()
ProcRegua(SA2X->(RecCount()))

// Loop ref. a importacao dos dados.
While !Eof()
	
	//Incrementa r้gua.
	IncProc()
	
	// Reseta matriz.
	_aIncCad := {}
	
	// Valida็๕es...
	
	// Alimenta matriz com os dados do registro a ser criado.
	aAdd(_aIncCad, {"A2_FILIAL", xFilial("SA2"), Nil })
//	aAdd(_aIncCad, {"A2_FILIAL", xFilial("SA2"), Nil })
	aAdd(_aIncCad, {"A2_ZZTP", "0", Nil })
	aAdd(_aIncCad, {"A2_COD", SA2X->A2_COD, Nil })
	aAdd(_aIncCad, {"A2_LOJA", SA2X->A2_LOJA, Nil })
	aAdd(_aIncCad, {"A2_NOME", SA2X->A2_NOME, Nil })
	aAdd(_aIncCad, {"A2_NREDUZ", SA2X->A2_NREDUZ, Nil })
	aAdd(_aIncCad, {"A2_END", SA2X->A2_END, Nil })
	//aAdd(_aIncCad, {"A2_NR_END", SA2X->A2_NR_END, Nil })
	aAdd(_aIncCad, {"A2_BAIRRO", SA2X->A2_BAIRRO, Nil })
	aAdd(_aIncCad, {"A2_MUN", SA2X->A2_MUN, Nil })
	aAdd(_aIncCad, {"A2_EST", ALLTRIM(SA2X->A2_EST), Nil })
	//aAdd(_aIncCad, {"A2_ESTADO", SA2X->A2_ESTADO, Nil })
	aAdd(_aIncCad, {"A2_CEP", SA2X->A2_CEP, Nil })
	//aAdd(_aIncCad, {"A2_CX_POST", SA2X->A2_CX_POST, Nil })
	aAdd(_aIncCad, {"A2_TIPO", Alltrim(SA2X->A2_TIPO), Nil })
	aAdd(_aIncCad, {"A2_CGC", SA2X->A2_CGC, Nil })
	//aAdd(_aIncCad, {"A2_PFISICA", SA2X->A2_PFISICA, Nil })
	//aAdd(_aIncCad, {"A2_DDI", SA2X->A2_DDI, Nil })
	aAdd(_aIncCad, {"A2_DDD", SA2X->A2_DDD, Nil })
	aAdd(_aIncCad, {"A2_TEL", SA2X->A2_TEL, Nil })
	aAdd(_aIncCad, {"A2_FAX", SA2X->A2_FAX, Nil })
	aAdd(_aIncCad, {"A2_INSCR", Alltrim(SA2X->A2_INSCR), Nil })
	aAdd(_aIncCad, {"A2_INSCRM", SA2X->A2_INSCRM, Nil })
	//aAdd(_aIncCad, {"A2_CONTATO", SA2X->A2_CONTATO, Nil })
	//aAdd(_aIncCad, {"A2_BANCO", SA2X->A2_BANCO, Nil })
	//aAdd(_aIncCad, {"A2_AGENCIA", SA2X->A2_AGENCIA, Nil })
	//aAdd(_aIncCad, {"A2_NUMCON", SA2X->A2_NUMCON, Nil })
	//aAdd(_aIncCad, {"A2_SWIFT", SA2X->A2_SWIFT, Nil })
	//aAdd(_aIncCad, {"A2_NATUREZ", SA2X->A2_NATUREZ, Nil })
	//aAdd(_aIncCad, {"A2_TRANSP", SA2X->A2_TRANSP, Nil })
	//aAdd(_aIncCad, {"A2_PRIOR", SA2X->A2_PRIOR, Nil })
	//aAdd(_aIncCad, {"A2_RISCO", SA2X->A2_RISCO, Nil })
	//aAdd(_aIncCad, {"A2_COND", SA2X->A2_COND, Nil })
	//aAdd(_aIncCad, {"A2_LC", SA2X->A2_LC, Nil })
	//aAdd(_aIncCad, {"A2_MATR", SA2X->A2_MATR, Nil })
	//aAdd(_aIncCad, {"A2_MCOMPRA", SA2X->A2_MCOMPRA, Nil })
	//aAdd(_aIncCad, {"A2_METR", SA2X->A2_METR, Nil })
	//aAdd(_aIncCad, {"A2_MSALDO", SA2X->A2_MSALDO, Nil })
	//aAdd(_aIncCad, {"A2_NROCOM", SA2X->A2_NROCOM, Nil })
	//aAdd(_aIncCad, {"A2_PRICOM", SA2X->A2_PRICOM, Nil })
	//aAdd(_aIncCad, {"A2_ULTCOM", SA2X->A2_ULTCOM, Nil })
	//aAdd(_aIncCad, {"A2_SALDUP", SA2X->A2_SALDUP, Nil })
	//aAdd(_aIncCad, {"A2_DESVIO", SA2X->A2_DESVIO, Nil })
	//aAdd(_aIncCad, {"A2_SALDUPM", SA2X->A2_SALDUPM, Nil })
	//aAdd(_aIncCad, {"A2_CONTA", SA2X->A2_CONTA, Nil })
	//aAdd(_aIncCad, {"A2_TIPORUR", SA2X->A2_TIPORUR, Nil })
	//aAdd(_aIncCad, {"A2_RECISS", SA2X->A2_RECISS, Nil })
	//aAdd(_aIncCad, {"A2_PAIS", SA2X->A2_PAIS, Nil })
	//aAdd(_aIncCad, {"A2_PAISDES", SA2X->A2_PAISDES, Nil })
	//aAdd(_aIncCad, {"A2_DEPTO", SA2X->A2_DEPTO, Nil })
	//aAdd(_aIncCad, {"A2_ID_FBFN", SA2X->A2_ID_FBFN, Nil })
	//aAdd(_aIncCad, {"A2_STATUS", SA2X->A2_STATUS, Nil })
	//aAdd(_aIncCad, {"A2_GRUPO", SA2X->A2_GRUPO, Nil })
	//aAdd(_aIncCad, {"A2_ATIVIDA", SA2X->A2_ATIVIDA, Nil })
	//aAdd(_aIncCad, {"A2_ORIG_1", SA2X->A2_ORIG_1, Nil })
	//aAdd(_aIncCad, {"A2_ORIG_2", SA2X->A2_ORIG_2, Nil })
	//aAdd(_aIncCad, {"A2_ORIG_3", SA2X->A2_ORIG_3, Nil })
	//aAdd(_aIncCad, {"A2_VINCULA", SA2X->A2_VINCULA, Nil })
	//aAdd(_aIncCad, {"A2_REPRES", SA2X->A2_REPRES, Nil })
	//aAdd(_aIncCad, {"A2_REPCONT", SA2X->A2_REPCONT, Nil })
	//aAdd(_aIncCad, {"A2_REPRTEL", SA2X->A2_REPRTEL, Nil })
	//aAdd(_aIncCad, {"A2_REPRFAX", SA2X->A2_REPRFAX, Nil })
	//aAdd(_aIncCad, {"A2_REPR_CO", SA2X->A2_REPR_CO, Nil })
	//aAdd(_aIncCad, {"A2_REPR_EN", SA2X->A2_REPR_EN, Nil })
	//aAdd(_aIncCad, {"A2_REPBAIR", SA2X->A2_REPBAIR, Nil })
	//aAdd(_aIncCad, {"A2_REPRMUN", SA2X->A2_REPRMUN, Nil })
	//aAdd(_aIncCad, {"A2_REPREST", SA2X->A2_REPREST, Nil })
	//aAdd(_aIncCad, {"A2_REPRCEP", SA2X->A2_REPRCEP, Nil })
	//aAdd(_aIncCad, {"A2_REPPAIS", SA2X->A2_REPPAIS, Nil })
	//aAdd(_aIncCad, {"A2_ID_REPR", SA2X->A2_ID_REPR, Nil })
	//aAdd(_aIncCad, {"A2_REPR_BA", SA2X->A2_REPR_BA, Nil })
	//aAdd(_aIncCad, {"A2_REPR_AG", SA2X->A2_REPR_AG, Nil })
	//aAdd(_aIncCad, {"A2_REPR_EM", SA2X->A2_REPR_EM, Nil })
	//aAdd(_aIncCad, {"A2_REPRCGC", SA2X->A2_REPRCGC, Nil })
	//aAdd(_aIncCad, {"A2_RET_PAI", SA2X->A2_RET_PAI, Nil })
	//aAdd(_aIncCad, {"A2_COMI_SO", SA2X->A2_COMI_SO, Nil })
	aAdd(_aIncCad, {"A2_EMAIL", SA2X->A2_EMAIL, Nil })
	aAdd(_aIncCad, {"A2_HPAGE", SA2X->A2_HPAGE, Nil })
	//aAdd(_aIncCad, {"A2_CODMUN", SA2X->A2_CODMUN, Nil })
	//aAdd(_aIncCad, {"A2_CONTCOM", SA2X->A2_CONTCOM, Nil })
	aAdd(_aIncCad, {"A2_FATAVA", SA2X->A2_FATAVA, Nil })
 	aAdd(_aIncCad, {"A2_DTAVA", CTOD(SA2X->A2_DTAVA), Nil })
 	aAdd(_aIncCad, {"A2_DTVAL", CTOD(SA2X->A2_DTVAL), Nil })
	//aAdd(_aIncCad, {"A2_OK", SA2X->A2_OK, Nil })
	//aAdd(_aIncCad, {"A2_RECINSS", SA2X->A2_RECINSS, Nil })
	//aAdd(_aIncCad, {"A2_TELEX", SA2X->A2_TELEX, Nil })
	//aAdd(_aIncCad, {"A2_CODLOC", SA2X->A2_CODLOC, Nil })
	//aAdd(_aIncCad, {"A2_CODPAIS", SA2X->A2_CODPAIS, Nil })
	//aAdd(_aIncCad, {"A2_TPESSOA", SA2X->A2_TPESSOA, Nil })
	//aAdd(_aIncCad, {"A2_GRPTRIB", SA2X->A2_GRPTRIB, Nil })
	//aAdd(_aIncCad, {"A2_UNFEDRP", SA2X->A2_UNFEDRP, Nil })
	//aAdd(_aIncCad, {"A2_CONTAB", SA2X->A2_CONTAB, Nil })
	//aAdd(_aIncCad, {"A2_CLIQF", SA2X->A2_CLIQF, Nil })
	//aAdd(_aIncCad, {"A2_PLGRUPO", SA2X->A2_PLGRUPO, Nil })
	//aAdd(_aIncCad, {"A2_CODBLO", SA2X->A2_CODBLO, Nil })
	//aAdd(_aIncCad, {"A2_PAISORI", SA2X->A2_PAISORI, Nil })
	//aAdd(_aIncCad, {"A2_ROYALTY", SA2X->A2_ROYALTY, Nil })
	//aAdd(_aIncCad, {"A2_TXTRIBU", SA2X->A2_TXTRIBU, Nil })
	//aAdd(_aIncCad, {"A2_B2B", SA2X->A2_B2B, Nil })
	//aAdd(_aIncCad, {"A2_PLCRRES", SA2X->A2_PLCRRES, Nil })
	//aAdd(_aIncCad, {"A2_PLFIL", SA2X->A2_PLFIL, Nil })
	//aAdd(_aIncCad, {"A2_SIGLCR", SA2X->A2_SIGLCR, Nil })
	//aAdd(_aIncCad, {"A2_CONREG", SA2X->A2_CONREG, Nil })
	//aAdd(_aIncCad, {"A2_DATBLO", SA2X->A2_DATBLO, Nil })
	//aAdd(_aIncCad, {"A2_PLPEDES", SA2X->A2_PLPEDES, Nil })
	//aAdd(_aIncCad, {"A2_CIVIL", SA2X->A2_CIVIL, Nil })
	//aAdd(_aIncCad, {"A2_ROYMIN", SA2X->A2_ROYMIN, Nil })
	//aAdd(_aIncCad, {"A2_SATIV1", SA2X->A2_SATIV1, Nil })
	//aAdd(_aIncCad, {"A2_PAGAMEN", SA2X->A2_PAGAMEN, Nil })
	//aAdd(_aIncCad, {"A2_COD_MUN", SA2X->A2_COD_MUN, Nil })
	//aAdd(_aIncCad, {"A2_ENDCOMP", SA2X->A2_ENDCOMP, Nil })
	//aAdd(_aIncCad, {"A2_MSBLQL", SA2X->A2_MSBLQL, Nil })
	//aAdd(_aIncCad, {"A2_GRPDEP", SA2X->A2_GRPDEP, Nil })
	//aAdd(_aIncCad, {"A2_SUBCOD", SA2X->A2_SUBCOD, Nil })
	//aAdd(_aIncCad, {"A2_TIPAWB", SA2X->A2_TIPAWB, Nil })
	//aAdd(_aIncCad, {"A2_DTPAWB", SA2X->A2_DTPAWB, Nil })
	//aAdd(_aIncCad, {"A2_RECSEST", SA2X->A2_RECSEST, Nil })
	//aAdd(_aIncCad, {"A2_FILDEB", SA2X->A2_FILDEB, Nil })
	aAdd(_aIncCad, {"A2_RECPIS", If(Alltrim(SA2X->A2_RECPIS)=="S","1","2"), Nil })
	aAdd(_aIncCad, {"A2_RECCOFI", If(Alltrim(SA2X->A2_RECCOFI)=="S","1","2"), Nil })
	aAdd(_aIncCad, {"A2_RECCSLL", If(Alltrim(SA2X->A2_RECCSLL)=="S","1","2"), Nil })
	//aAdd(_aIncCad, {"A2_ABICS", SA2X->A2_ABICS, Nil })
	//aAdd(_aIncCad, {"A2_CODFAV", SA2X->A2_CODFAV, Nil })
	//aAdd(_aIncCad, {"A2_NUMDEP", SA2X->A2_NUMDEP, Nil })
	//aAdd(_aIncCad, {"A2_LOJFAV", SA2X->A2_LOJFAV, Nil })
	//aAdd(_aIncCad, {"A2_NOMFAV", SA2X->A2_NOMFAV, Nil })
	//aAdd(_aIncCad, {"A2_IBGE", SA2X->A2_IBGE, Nil })
	//aAdd(_aIncCad, {"A2_ZZTP", SA2X->A2_ZZTP, Nil })
	
	// Inclui o registro no cadastro.
	MATA020( _aIncCad , , 3)
	If lMsErroAuto
		MostraErro()
		Alert("Nใo foi possํvel incluir registro.")
	Endif
	
	// Processa pr๓ximo registro.
	dbSelectArea("SA2X")
	dbSkip()
Enddo

// Encerramento.
MsgInfo("Dados importados!")
fClose(_cArq)
_oDlg:End()

// Avisa que tem ocorr๊ncias.
If _lLog
	MsgInfo("Hแ ocorr๊ncias no arquivo de LOG.")
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ CriaLog  บ Autor ณ Donizete           บ Data ณ  23/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao que cria o log de divergencias.                     บฑฑ
ฑฑบ          ณ (Adaptado do modelo feito pela Adriana Buscarini.          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿/*/
Static Function CriaLog(_cTexto_do_Log)

fWrite(_cArq,_cTexto_do_Log + Chr(13) + Chr(10))
_lLog := .T.

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ   C()   ณ Autores ณ                        ณ Data ณ          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Funcao responsavel por manter o Layout independente da       ณฑฑ
ฑฑณ           ณ resolucao horizontal do Monitor do Usuario.                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor

If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
	nTam *= 0.8
ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
	nTam *= 1
Else	// Resolucao 1024x768 e acima
	nTam *= 1.28
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTratamento para tema "Flat"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "MP8" $ oApp:cVersion
	If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
		nTam *= 0.90
	EndIf
EndIf
Return Int(nTam)

