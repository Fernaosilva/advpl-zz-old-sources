#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"

USER FUNCTION POMGA110()

Private dDeData		:= Ctod("  /  /  ")
PRIVATE AlmoxProcesso	:= space(02)	//SPACE(2) // Armazem destino da transferencia
Private cNomeAlmox		:= SPACE(40)
Private cCodMaterial:= space(15)
Private cNomeMaterial:= space(40)
Private cCodTipoMovim    := space(100)
Private cNomeTipo   := space(40)
Private cCodGrupo   := space(100) //space(4)
Private cNomeGrupo  := space(40)
Private aCols        := {}
Private cTipoSim	:= space(100)
Private cAlmoxSim	:= space(100)
Private PrimaConsulta70	:= "20170822-PRIMA Utilitario Gera Requisição / Devolução VALOR TOTAL"
Private nQTDMov					:= 0
Private nVLRQTDMov		:= 0

PRIVATE _cOrigemSaldo 	:=  "Selecione Tipo Movimento"
PRIVATE _aOrigemSaldo		:= {"Selecione Tipo Movimento",;
                                "01-Requisição",;
                                "02-Devolução"}

PRIVATE _cOrdem 	:=  "01-Codigo"
PRIVATE _aOrdem		:= {"01-Codigo","02-Tipo","03-Grupo","04-Armazem","05-NCM"}

PRIVATE _cTipoSaldo 	:=  "01-Todos"
PRIVATE _aTipoSaldo		:= {"01-Todos",;
                             "02-Saldo/Custos Positivos",;
                             "03-Saldo/Custo Negativo",;
                             "04-Variação Custo Standart x Medio(Saldo Atual)"}                                

Public _cTipoSeparacao	:= "70-Consulta Posição Saldos"
Public GTRANSF064 := "N"

cTipoSim	:= "10 11 12 13 14 21 22 30 31 32 42 51 EQ SX"
cAlmoxSim	:= "01 90 99 EX MC PA PD RC RP RV TC TS EX PS"


//If ddatabase >= Ctod("30/12/2010")
//   Return()
//Endif   






///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Win2Start	:= .T.
While Win2Start	== .T.
      Win2Start()
Enddo
Return()

Static Function Win2Start()

private nOPCA   :=1


DEFINE MSDIALOG oDlg3Win TITLE OemToAnsi("20170822-PRIMA Utilitario Gera Requisição / Devolução " ) From 10,0 To 30,080
@ 030,5 Say OemToAnsi("Tipo Movimento") 				Size 70,8  COLOR CLR_HBLUE 

@ 050,5 Say OemToAnsi("Data Movimento") 			Size 70,8
@ 060,5 Say OemToAnsi("Armazem") 					Size 70,8
@ 070,5 Say OemToAnsi("TM") 						Size 70,8
@ 090,5 Say OemToAnsi("Codigo Material") 			Size 70,8
@ 100,5 Say OemToAnsi("Quantidade") 				Size 70,8
@ 110,5 Say OemToAnsi("VALOR TOTAL") 				Size 70,8


@ 030,062 ComboBox _cOrigemSaldo    Items _aOrigemSaldo    Size 160,1 
@ 050,062 Get dDeData                    Size 050,10 
@ 060,062 Get AlmoxProcesso    F3 "AL" 	 Size 045,10
@ 070,062 Get cCodTipoMovim    F3 "SF5"  SIZE 045,006		Valid ValiTM(cCodTipoMovim)
@ 090,062 Get cCodMaterial     F3 "SB1"  Size 76,10 		Valid ValiCodMat(cCodMaterial)
@ 090,150 Get cNomeMaterial              Size 150,10 When .F.
@ 100,062 Get nQTDMov          Picture("@E 99,999,999.99999")          Size 050,10 
@ 110,062 Get nVLRQTDMov       Picture("@E 99,999,999.99999")          Size 050,10 


@ 135,3 Say OemToAnsi("______________________________________________________________________________________________________________________________________________________________________") 						Size 600,8  COLOR CLR_HBLUE
@ 142,3 Say OemToAnsi("Prima Soluções Precisas em Gestão Empresarial                    Utilitario Gera Requisição / Devolução")    				Size 600,8  COLOR CLR_HBLUE
@ 144,3 Say OemToAnsi("______________________________________________________________________________________________________________________________________________________________________") 						Size 600,8  COLOR CLR_HBLUE

ACTIVATE DIALOG oDlg3Win ON INIT EnchoiceBar(oDlg3Win,{||oDlg3Win:End() },{||NOPCA:=2,oDlg3Win:End() }) CENTERED
If nOPCA==2
   Win2Start	:= .F.
   Return()
Endif
Win2Start	:= .T.

If Empty(dDeData)
   MsgBox("Informe a Data do Movimento")
   Return()
Endif   

If MsgBox("ATENCAO.." + substr(cUsuario,7,15) + "   Confirme sua intenção de gerar movimentos" ,"confirme ?...","YESNO") == .F.
   Return()
Endif

SRVCF14()
Return()	





////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////




//////////////////////////////////////////////////////////////
Static Function ValiCodMat(_cMaterial)                      //
//////////////////////////////////////////////////////////////

If Empty(_cMaterial)
   Return(.T.)
Endif
dbSelectArea("SB1")
dbSetOrder(1)
dbGotop()
If dbSeek(xfilial("SB1") + _cMaterial)
   cNomeMaterial := SB1->B1_DESC
   Return(.T.)
Endif
MsgBox("Codigo Material Informado nao foi encontrado no cadastro")      
Return(.T.)






Static Function ValiTM(cCodTipoMovim)

// Valida TM
If !Substr(_cOrigemSaldo,1,2) $ "01 02"
   MsgBox("Selecione o Tipo de Movimentação")
   Return(.T.)
Endif

dbSelectArea("SF5")
dbSetOrder(1)
dbGotop()
If !dbSeek(xfilial("SF5") + cCodTipoMovim)
   MsgBox("Codigo TM-Tipo Movimento não encontrado")
   Return()
Endif

Do Case
Case Substr(_cOrigemSaldo,1,2) == "01"
     If SF5->F5_TIPO <> "R"
        MsgBox("TM Requisição Informada não é de Requisição")
        Return(.F.)
     Endif
Case Substr(_cOrigemSaldo,1,2) == "02"
     If SF5->F5_TIPO <> "D"
        MsgBox("TM Requisição Informada não é de Devolução")
        Return(.F.)
     Endif
Endcase
Return(.T.)



*----------------------------------------------------------------------------*
Static Function SRVCF14()
*----------------------------------------------------------------------------*


// Inicio processo de atualização de PV Gerado pela rotina de manutenção de PV - SERVIÇO


cDOC    := NextNumero("SD3",2,"D3_DOC",.T.)
cDOC    := A261RetINV(cDoc)

cDocInforma	:= ""
cDocInforma	:= cDocInforma	+ "    "  + cDOC


       cCodigo		:= Alltrim(cCodMaterial)
       nQuantidade	:= nQTDMov
       cLocalOrigem	:= Alltrim(AlmoxProcesso)
       dDataMov     := dDeData

       dbSelectArea("SB2")
       dbSetOrder(1)
       dbGotop()
       dbSeek(xfilial("SB2") + cCodigo + cLocalOrigem)
       nCustoMedio	:= SB2->B2_CM1

       dbSelectArea("SB1")
       dbSetOrder(1)
       dbGotop()
       dbSeek(xfilial("SB1") + cCodigo)

       cNUMSEQ := ProxNum()

       ////////////////////////////////////////////////////////////////
       // GERA MOVIMENTO                                          ////////////////////////////////////////////////////////////////
       DBSELECTAREA('SD3')
       SD3->(RECLOCK("SD3",.T.))
       SD3->D3_FILIAL  := XFILIAL("SD3")
       SD3->D3_COD     := cCodigo
       SD3->D3_UM      := SB1->B1_UM
       SD3->D3_QUANT   := nQuantidade

       Do case
       Case Substr(_cOrigemSaldo,1,2) == "01"	//equisição"
            cTMreq	:= cCodTipoMovim
            DBSELECTAREA('SD3')
            SD3->D3_CF      := "RE0"
            SD3->D3_CHAVE   := "E0"
            SD3->D3_TM      := cTMreq        // "999"

       Case Substr(_cOrigemSaldo,1,2) == "02"	// evolução"
            cTMdev	:= cCodTipoMovim
            DBSELECTAREA('SD3')
            SD3->D3_CF      := "DE0"
            SD3->D3_CHAVE   := "E0"
            SD3->D3_TM      := cTMdev       // "999"
       Endcase


       SD3->D3_CONTA   := SB1->B1_CONTA
       SD3->D3_LOCAL   := cLocalOrigem
       SD3->D3_DOC     := cDOC
       SD3->D3_EMISSAO := dDataMov
       SD3->D3_GRUPO   := SB1->B1_GRUPO
       SD3->D3_CUSTO1  := nVLRQTDMov	// nQuantidade * nCustoMedio
       SD3->D3_CC      := SB1->B1_CC
       SD3->D3_NUMSEQ  := cNUMSEQ
       SD3->D3_USUARIO := "PRI_" + SubStr(cUsuario,7,15)

       SD3->D3_SEGUM   := SB1->B1_SEGUM
       SD3->D3_QTSEGUM := SD3->D3_QUANT * SB1->B1_CONV
       SD3->D3_TIPO    := SB1->B1_TIPO
       SD3->D3_CUSTO2  := SD3->D3_CUSTO1 / SM2->M2_MOEDA2
       SD3->D3_CUSTO3  := SD3->D3_CUSTO1 / SM2->M2_MOEDA3
       SD3->D3_CUSTO4  := SD3->D3_CUSTO1 / SM2->M2_MOEDA4
       SD3->D3_CUSTO5  := SD3->D3_CUSTO1 / SM2->M2_MOEDA5
       SD3->(MSUNLOCK())


MsgBox("Movimento Gerado")
Return()
