#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³COPYTES   ºAutor  ³Donizete            º Data ³  13/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Programa para copiar o TES posicionado.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Chamada através de gatilho no SF4.                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

// Criar campo virtual F4_ZZCOPY, com opções Sim/Não
// Modo de Edição: INCLUI==.T.

// Criar gatilho:
// Campo	: F4_ZZCOPY 
// Dominio	: F4_ZZCOPY
// Regra	: U_COPYTES()
// Condicao : INCLUI==.T..AND.M->F4_ZZCOPY =="S"

// Funcionamento:
// Este programa funciona como um gatilho de vários campos, jogando
// para os campos de memória o conteúdo do TES posicionado na tela.     
// Só funciona quando a opção for INCLUIR.

User Function CopyTes()

M->F4_FILIAL := SF4->F4_FILIAL
'M->F4_CODIGO := SF4->F4_CODIGO
M->F4_TIPO := SF4->F4_TIPO
M->F4_ICM := SF4->F4_ICM
M->F4_IPI := SF4->F4_IPI
M->F4_CREDICM := SF4->F4_CREDICM
M->F4_CREDIPI := SF4->F4_CREDIPI
M->F4_DUPLIC := SF4->F4_DUPLIC
M->F4_ESTOQUE := SF4->F4_ESTOQUE
M->F4_CF := SF4->F4_CF
M->F4_TEXTO := SF4->F4_TEXTO
M->F4_CFEXT := SF4->F4_CFEXT
M->F4_BASEICM := SF4->F4_BASEICM
M->F4_BASEIPI := SF4->F4_BASEIPI
M->F4_PODER3 := SF4->F4_PODER3
M->F4_LFICM := SF4->F4_LFICM
M->F4_LFIPI := SF4->F4_LFIPI
M->F4_DESTACA := SF4->F4_DESTACA
M->F4_INCIDE := SF4->F4_INCIDE
M->F4_COMPL := SF4->F4_COMPL
M->F4_IPIFRET := SF4->F4_IPIFRET
M->F4_ISS := SF4->F4_ISS
M->F4_LFISS := SF4->F4_LFISS
M->F4_NRLIVRO := SF4->F4_NRLIVRO
M->F4_UPRC := SF4->F4_UPRC
M->F4_CONSUMO := SF4->F4_CONSUMO
M->F4_FORMULA := SF4->F4_FORMULA
M->F4_AGREG := SF4->F4_AGREG
M->F4_INCSOL := SF4->F4_INCSOL
M->F4_CIAP := SF4->F4_CIAP
M->F4_DESPIPI := SF4->F4_DESPIPI
M->F4_LIVRO := SF4->F4_LIVRO
M->F4_ATUTEC := SF4->F4_ATUTEC
M->F4_ATUATF := SF4->F4_ATUATF
M->F4_TPIPI := SF4->F4_TPIPI
M->F4_STDESC := SF4->F4_STDESC
M->F4_BSICMST := SF4->F4_BSICMST
M->F4_CREDST := SF4->F4_CREDST
M->F4_BASEISS := SF4->F4_BASEISS
M->F4_DESPICM := SF4->F4_DESPICM
M->F4_SITTRIB := SF4->F4_SITTRIB
M->F4_PISCOF := SF4->F4_PISCOF
M->F4_PISCRED := SF4->F4_PISCRED
M->F4_TESDV := SF4->F4_TESDV
M->F4_BASEPIS := SF4->F4_BASEPIS
M->F4_BASECOF := SF4->F4_BASECOF
M->F4_IPILICM := SF4->F4_IPILICM
M->F4_MOVPRJ := SF4->F4_MOVPRJ
M->F4_ICMSDIF := SF4->F4_ICMSDIF
M->F4_TESP3 := SF4->F4_TESP3
M->F4_QTDZERO := SF4->F4_QTDZERO
M->F4_SLDNPT := SF4->F4_SLDNPT
M->F4_DEVZERO := SF4->F4_DEVZERO
M->F4_TIPOPER := SF4->F4_TIPOPER
M->F4_MSBLQL := SF4->F4_MSBLQL
M->F4_TRFICM := SF4->F4_TRFICM
M->F4_TESENV := SF4->F4_TESENV
M->F4_OBSICM := SF4->F4_OBSICM
M->F4_OBSSOL := SF4->F4_OBSSOL
M->F4_PICMDIF := SF4->F4_PICMDIF
M->F4_SELO := SF4->F4_SELO
M->F4_ISSST := SF4->F4_ISSST
M->F4_FINALID := SF4->F4_FINALID
M->F4_PISFISC := SF4->F4_PISFISC
M->F4_ICMSST := SF4->F4_ICMSST
M->F4_AGRRETC := SF4->F4_AGRRETC
M->F4_MKPCMP := SF4->F4_MKPCMP
M->F4_FRETAUT := SF4->F4_FRETAUT
M->F4_BENSATF := SF4->F4_BENSATF
M->F4_CRDEST := SF4->F4_CRDEST
M->F4_PISBRUT := SF4->F4_PISBRUT
M->F4_COFBRUT := SF4->F4_COFBRUT
M->F4_PISDSZF := SF4->F4_PISDSZF
M->F4_COFDSZF := SF4->F4_COFDSZF
M->F4_LFICMST := SF4->F4_LFICMST
M->F4_AGRPIS := SF4->F4_AGRPIS
M->F4_AGRCOF := SF4->F4_AGRCOF
M->F4_BCRDPIS := SF4->F4_BCRDPIS
M->F4_BCRDCOF := SF4->F4_BCRDCOF
M->F4_CRPRST := SF4->F4_CRPRST
M->F4_TRANFIL := SF4->F4_TRANFIL
M->F4_REGDSTA := SF4->F4_REGDSTA
M->F4_OPEMOV := SF4->F4_OPEMOV
M->F4_AFRMM := SF4->F4_AFRMM
M->F4_CRDPRES := SF4->F4_CRDPRES
M->F4_TPREG := SF4->F4_TPREG
M->F4_DSPRDIC := SF4->F4_DSPRDIC
M->F4_RETISS := SF4->F4_RETISS
M->F4_TESE3 := SF4->F4_TESE3
M->F4_IPIOBS := SF4->F4_IPIOBS
M->F4_CFPS := SF4->F4_CFPS
M->F4_CRDTRAN := SF4->F4_CRDTRAN
M->F4_MKPSOL := SF4->F4_MKPSOL
M->F4_ZZMEN1 := SF4->F4_ZZMEN1
M->F4_ZZMEN2 := SF4->F4_ZZMEN2
M->F4_ZZMEN3 := SF4->F4_ZZMEN3
M->F4_ZZTM := SF4->F4_ZZTM
M->F4_ZZCTB := SF4->F4_ZZCTB
M->F4_ZZCCOBR := SF4->F4_ZZCCOBR

Return
