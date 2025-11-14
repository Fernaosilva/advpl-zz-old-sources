#INCLUDE "TOTCC02.ch"
#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ TOTCC02    บ Autor บ Microsiga         บ Data บ AGO/2005 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Monitor para acompanhamento da inclusao/exclusao dos     บฑฑ
ฑฑบ           บ clientes da otica no SPC (uma inclusao por cliente)      บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function TOTCC02()

Private aCores 		:= {}
Private aLegenda 	:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("OTC")

// Determina cores para cada status
aCORES  := {{"A1_RISCO=='E'","Disable" },;
            {"A1_RISCO<>'E'","Enable" } } 

aLegenda:= {{"Disable",STR0001},; //"Incluso do SPC"
			{"Enable",STR0002} }  //"Liberado"

DBSELECTAREA('SA1')
DBSETORDER(2)
SET FILTER TO (SA1->A1_DIATRAS > 0) .or. (SA1->A1_RISCO == 'E')

aRotina := MenuDef()

cCadastro := STR0009 //"Monitor de Inclusao/Exclusao de clientes do SPC"

aCampos := { {STR0010  ,"A1_DIATRAS"},; //"Atraso"
             {STR0011  ,"A1_COD"},;     //"Codigo"
             {STR0012  ,"A1_NOME"},;    //"Cliente"
             {STR0013  ,"A1_TEL"},;     //"Telefone"
             {STR0014  ,"A1_END"},;     //"Endereco"
             {STR0015  ,'transform(A1_CGC,"@R 999.999.999-99")'},; //"CPF/CNPJ"
             {STR0016  ,"A1_GRAVSPC"} } //"Resp. SPC"

mBrowse(01,01,30,70,"SA1",aCampos,,,,,aCORES)
dbSelectArea('SA1')
dbCloseArea()
Return .T.
/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun็ใo    ณ MenuDef  ณ Autor ณ Conrado Q. Gomes      ณ Data ณ 12.12.06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Defini็ใo do aRotina (Menu funcional)                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ MenuDef()                                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ TOTCC02                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MenuDef()
	Local aRotina := {	{ STR0003	,'T_PesqCliente'		,0	,2	,0	,.F.	}	,;	//"&Pesquisar"
						{ STR0004	,'T_MS1()'				,0	,2	,0	,.T.	}	,;	//"&Incluir"
						{ STR0005	,'T_MS2()'				,0	,2	,0	,.T.	}	,;	//"&Excluir"
						{ STR0006	,'T_CalcSPC'			,0	,2	,0	,.T.	}	,;	//"&Recalcular"
						{ STR0007	,'T_ImprSPC'			,0	,2	,0	,.T.	}	,;	//"I&mprimir"
						{ STR0008	,'T_LegCell(aLegenda)'	,0	,2	,0	,.F.	}	}	//"&Legenda"
Return(aRotina)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFun็๕es de atalho pois o MenuFuncional nใo permite itensณ
//ณcom parโmetros.                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Template Function MS1() ; T_ManutSPC(1) ; Return(.T.)
Template Function MS2() ; T_ManutSPC(2) ; Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ ManutSPC   บ Autor บ Microsiga         บ Data บ AGO/2005 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Alteracao do status do cliente                           บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function ManutSPC(_nOpc)

  if _nOpc==1 .and. SA1->A1_RISCO=='E'
    MsgBox(STR0017) //'Cliente ja consta no SPC!'
  elseif _nOpc==2 .and. SA1->A1_RISCO<>'E'
    MsgBox(STR0018) //'Cliente nao consta no SPC!'
  else
    RecLock('SA1',.F.)
    SA1->A1_RISCO   := iif(_nOpc==1,'E','')
    SA1->A1_GRAVSPC := DTOC(DATE()) + ' ' + TIME() + ' ' + CUSERNAME
    msunlock('SA1')  
  endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ ManutSPC   บ Autor บ Microsiga         บ Data บ AGO/2005 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Recalculo dos dias de atraso dos clientes                บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function CalcSPC()

Private _dDtPesq := DATE()
Private _lExec   := .F.
Private _nDiasAt := 0
Private _nDiasAtN:= 0
// Interface para data inicial do calculo de dias de atraso
@ 01,01 To 90,265 Dialog dPesq Title OemToAnsi(STR0019) //"Calcular dias de atraso"
@ 10,10 Say OemToAnsi(STR0020) Size 35,10 //"Data inicial"
@ 10,60 Get _dDtPesq picture "@E 99/99/99"      Size 35,10
@ 25,40 BMPBUTTON TYPE 01 ACTION (_lExec := .T.,Close(dPesq))
@ 25,85 BMPBUTTON TYPE 02 ACTION (_lExec := .F.,Close(dPesq))
ACTIVATE DIALOG dPesq CENTERED
if _lExec
   Processa({|| Calculo(_dDtPesq)},STR0021) //"Calculando dias de atraso..."
endif
Return (NIL)
*---
STATIC FUNCTION Calculo(_dData)
*---
ProcRegua(RecCount())
_nAtraso := SuperGetMv('MV_DIATRAS')
dbSelectArea('SE1')
dbSetOrder(7)
dbGoTop()
if !dbSeek(xFilial("SE1")+DTOS(_dData))
   if !MsgYesNo(STR0022, OemToAnsi(STR0023)) //"Nao encontrei titulos com vencimento na data informada! Deseja recalcular toda a carteira?"###"RECALCULO DE DIAS DE ATRASO"
      Return
   endif
endif
// Verifica em todos os titulos a receber que esta' em aberto
// se o atraso e' superior ao determinado em parametro para inclusao
// no monitor de SPC. Se for, grava qtde de dias no SA1
While !EOF() .and. ((DATE()-SE1->E1_VENCREA) >= _nAtraso)
	if (SE1->E1_SALDO > 0)
		IncProc(DTOC(SE1->E1_VENCREA)+' - '+SE1->E1_NOMCLI)
		dbSelectArea('SA1')
		dbSetOrder(1)
		if !dbSeek(xFilial('SA1')+SE1->E1_CLIENTE)
			MsgBox(STR0024+SE1->E1_PREFIXO+SE1->E1_NUM) //'Nao foi possivel encontrar o cliente do titulo: '
		else
			// Grava somente o maior dia de atraso de cada cliente
			_nDiasAt := DATE()-SE1->E1_VENCREA
			if (_nDiasAt > _nDiasAtN)
				_nDiasAtN:=_nDiasAt
				RecLock('SA1',.F.)
	    	    SA1->A1_DIATRAS := iif(_nDiasAtN<=9999,_nDiasAtN,9999)
	    	    msunlock('SA1')
	    	endif
       endif
    endif
    dbSelectArea('SE1')
    dbSkip()
enddo
dbSelectArea('SE1')
dbCloseArea()
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหอออออออออออออหอออออออหออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ PesqCliente บ Autor บ Microsiga        บ Data บ AGO/2005 บฑฑ
ฑฑฬอออออออออออฬอออออออออออออสอออออออสออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Pesquisa do cliente pelo codigo                          บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function PesqCliente()

Private _cCodigo := space(6)
Private _lExec   := .F.
// Interface para pesquisa de cliente
// por codigo ou nome
@ 01,01 To 90,265 Dialog dTipo Title OemToAnsi(STR0025) //"Pesquisa de clientes"
@ 10,10 Say OemToAnsi(STR0012)  Size 35,10 //"Cliente"
@ 10,40 Get _cCodigo Size 50,10 F3 "SA1"
@ 25,40 BMPBUTTON TYPE 01 ACTION (_lExec := .T.,Close(dTipo))
@ 25,85 BMPBUTTON TYPE 02 ACTION (_lExec := .F.,Close(dTipo))
ACTIVATE DIALOG dTipo CENTERED
if _lExec
  DBSELECTAREA("SA1")
  DBSETORDER(1)
  if !dbSeek('  '+_cCodigo)
     MsgBox(STR0026) //'Nao foi possivel encontrar este cliente!'
  endif
  DBSETORDER(2)
endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ ImprSPC    บ Autor บ Microsiga         บ Data บ AGO/2005 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Emissao de relatorio de clientes que:                    บฑฑ
ฑฑบ           บ a) devem a Otica e nao estao inscritos                   บฑฑ
ฑฑบ           บ b) pagaram a Otica e ainda estao inscritos               บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function ImprSPC()

Local aOrd          := {}
Local cDesc1        := STR0027 //"Emissao de relatorio de clientes"
Local cDesc2        := ""
Local cDesc3        := ""
Local cPict         := ""
Local imprime       := .T.
Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 80
Private tamanho     := "P"
Private nomeprog    := "RELSPC" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private nLastKey    := 0
Private cPerg       := ""
Private titulo      := STR0028 //"Monitor de SPC"
Private nLin        := 80
Private Cabec1      := STR0029 //"SPC ATRASO CODIGO CLIENTE/ENDERECO                         TELEFONE"
Private Cabec2      := ""
Private aReturn     := { "Zebrado", 1,STR0028, 2, 2, 1, "", 9} //"Monitor de SPC"
Private CbTxt       := "Teste CbTxt"
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "RELSPC" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString     := ""
// Variaveis da caixa de dialogo
Private _lExec    := .F.
Private _cTipo
Private _aCombo   := {STR0030,STR0031} //"Inscritos no SPC que pagaram"###"Nao inscritos que tem atraso"
Private _nDiatras := SuperGetMv('MV_DIATRAS')

// Interface para pesquisa de cliente
// por codigo ou nome
@ 01,01 To 110,270 Dialog dTipo Title OemToAnsi(STR0032) //"Impressao de relatorio"
@ 10,10 Say OemToAnsi(STR0033)    Size 35,10 //"Clientes"
@ 10,40 ComboBox _cTipo Items _aCombo Size 85,20
@ 25,10 Say OemToAnsi(STR0034)  Size 35,10 //"Dias atraso"
@ 25,40 Get _nDiatras picture "9999"  Size 30,10
@ 40,40 BMPBUTTON TYPE 01 ACTION (_lExec := .T.,Close(dTipo))
@ 40,85 BMPBUTTON TYPE 02 ACTION (_lExec := .F.,Close(dTipo))
ACTIVATE DIALOG dTipo CENTERED
if _lExec
  wnrel := SetPrint("SA1",NomeProg,cPerg,@titulo,cDesc1,_cTipo,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)
  If nLastKey == 27
    Return
  Endif
  SetDefault(aReturn,"SA1")
  If nLastKey == 27
    Return
  Endif
  titulo := _cTipo
  _nTp := iif(_cTipo==STR0030,1,2) //"Inscritos no SPC que pagaram"
  Processa({|| Imprime(Cabec1,Cabec2,Titulo,nLin,_nTp,_nDiatras) },Titulo)
endif
Return

Static Function Imprime(Cabec1,Cabec2,Titulo,nLin,_nTp,_nDiatras)
Local _nTotCli := 0
ProcRegua(RecCount())
nLin := 80
dbSelectArea("SA1")
dbOrderNickname("SA1OTC1")
//dbSetOrder(7)

//"Inscritos no SPC que pagaram"
if _nTp==1
   dbSeek('  '+'E') // Posiciona sobre o primeiro cliente inscrito no SPC
   While !EOF() .and. SA1->A1_RISCO=='E' .and. SA1->A1_DIATRAS==0
       // Verifica o cancelamento pelo usuario
       If lAbortPrint
          @nLin,00 PSAY STR0035 //"*** CANCELADO PELO OPERADOR ***"
          Exit
       Endif
       // Salto de Pแgina
       If nLin > 52
          Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
          nLin := 8
       Endif
       IncProc(SA1->A1_RISCO +' '+ SA1->A1_COD+' - '+Substr(SA1->A1_NOME,1,25))
       // Impressao da linha com dados do cliente
	   //"SPC ATRASO CODIGO CLIENTE/ENDERECO                          TELEFONE"
	   //           1         2         3         4         5         6         7         8
	   // 012345678901234567890123456789012345678901234567890123456789012345678901234567890
  	   @nLin,01 PSAY SA1->A1_RISCO
  	   @nLin,05 PSAY SA1->A1_DIATRAS picture "9999"
  	   @nLin,11 PSAY SA1->A1_COD
  	   @nLin,18 PSAY Substr(SA1->A1_NOME,1,40)
  	   @nLin,60 PSAY Substr(Alltrim(SA1->A1_TEL),1,20)
       nLin++
       _nTotCli++
       // Posiciona no proximo cliente do monitor
       dbSelectArea("SA1")
       dbskip()
   enddo
//"Nao inscritos que tem atraso"
elseif _nTp==2
   IncProc(STR0036) //'Selecionando clientes ...'
   dbGoTop() // Posiciona sobre o primeiro cliente nao inscrito
   While !EOF() .and. SA1->A1_RISCO<'E'
       // Verifica o cancelamento pelo usuario
       If lAbortPrint
          @nLin,00 PSAY STR0035 //"*** CANCELADO PELO OPERADOR ***"
          Exit
       Endif
       // Salto de Pแgina
       If nLin > 52
          Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
          nLin := 8
       Endif
       IncProc(Str(SA1->A1_DIATRAS)+' - '+Substr(SA1->A1_NOME,1,35))
       // Impressao da linha com dados do cliente
       if SA1->A1_DIATRAS<=_nDiatras
		  //"SPC ATRASO CODIGO CLIENTE/ENDERECO                          TELEFONE"
		  //           1         2         3         4         5         6         7         8
		  // 012345678901234567890123456789012345678901234567890123456789012345678901234567890
  	      @nLin,01 PSAY SA1->A1_RISCO
  	      @nLin,05 PSAY SA1->A1_DIATRAS picture "9999"
  	      @nLin,11 PSAY SA1->A1_COD
  	      @nLin,18 PSAY Substr(SA1->A1_NOME,1,40)
  	      @nLin,60 PSAY Substr(Alltrim(SA1->A1_TEL),1,20)
          nLin++
          _nTotCli++
       endif
       // Posiciona no proximo cliente do monitor
       dbSelectArea("SA1")
       dbskip()
   enddo
endif
// Imprime totais de clientes
if _nTotCli > 0
   nLin++
   @nLin,00 PSAY Replicate('_',80)
   nLin++
   @nLin,00 PSAY STR0037 //'Total de clientes: '
   @nLin,20 PSAY _nTotCli picture "999,999"
endif
Eject
SET DEVICE TO SCREEN
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif
MS_FLUSH()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ LegCell    บ Autor บ Microsiga         บ Data บ AGO/2005 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Exibicao de legenda                                      บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LegCell(aLegenda)
   BrwLegenda(cCadastro,STR0038,aLegenda) //"Legenda"
Return
